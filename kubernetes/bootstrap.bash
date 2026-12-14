#!/usr/bin/env bash
set -euo pipefail

ciliumBootstrapCerts() {
	local tmpdir
	tmpdir=$(mktemp -d) || return 1

	# Clean up temporary files on exit
	trap 'rm -rf "$tmpdir"' RETURN

	# == Bootstrap certificate ==
	openssl genrsa -out "$tmpdir/bootstrap-private.key" 2048 || return 1

	cat >"$tmpdir/openssl.conf" <<'EOF'
[ req ]
distinguished_name = req_distinguished_name
x509_extensions = v3_ca
prompt = no

[ req_distinguished_name ]
O = cluster.local

[ v3_ca ]
subjectKeyIdentifier = hash
authorityKeyIdentifier = keyid:always,issuer
basicConstraints = CA:FALSE
keyUsage = digitalSignature, keyEncipherment
extendedKeyUsage = serverAuth, clientAuth
subjectAltName = @alt_names

[alt_names]
DNS.1 = localhost
EOF

	openssl req -x509 -new -nodes \
		-key "$tmpdir/bootstrap-private.key" \
		-sha256 -days 3650 \
		-out "$tmpdir/bootstrap-root.crt" \
		-config "$tmpdir/openssl.conf" || return 1

	# == CA ==
	openssl genrsa -out "$tmpdir/ca-private.key" 2048 || return 1

	cat >"$tmpdir/openssl.conf" <<'EOF'
[ req ]
distinguished_name = req_distinguished_name
x509_extensions = v3_ca
prompt = no

[ req_distinguished_name ]
O = cluster.local

[ v3_ca ]
subjectKeyIdentifier = hash
authorityKeyIdentifier = keyid:always,issuer
basicConstraints = critical, CA:true
keyUsage = critical, digitalSignature, cRLSign, keyCertSign
EOF

	openssl req -x509 -new -nodes \
		-key "$tmpdir/ca-private.key" \
		-sha256 -days 3650 \
		-out "$tmpdir/ca-root.crt" \
		-config "$tmpdir/openssl.conf" || return 1

	# == Kubernetes Secret ==
	kubectl --namespace kube-system create secret generic cilium-ztunnel-secrets \
		--from-file=bootstrap-private.key="$tmpdir/bootstrap-private.key" \
		--from-file=bootstrap-root.crt="$tmpdir/bootstrap-root.crt" \
		--from-file=ca-private.key="$tmpdir/ca-private.key" \
		--from-file=ca-root.crt="$tmpdir/ca-root.crt"
}

setupCNI() {
	kubectl apply -k infrastructure/networking/gatewayapi/base

	ciliumBootstrapCerts

	helm repo add cilium https://helm.cilium.io/
	helm repo update

	helm install \
		cilium \
		cilium/cilium \
		--namespace kube-system \
		--values apps/base/infrastructure/networking/cilium/values.yaml \
		--wait
}

setupOLMv1() {
	kubectl apply -k infrastructure/networking/certmanager/base
	kubectl -n cert-manager rollout status deployment/cert-manager --timeout=120s
	kubectl -n cert-manager rollout status deployment/cert-manager-webhook --timeout=120s
	kubectl -n cert-manager rollout status deployment/cert-manager-cainjector --timeout=120s

	kubectl apply -k infrastructure/operators/olmv1/base
	kubectl -n olmv1-system rollout status deployment/operator-controller-controller-manager --timeout=120s
	kubectl apply -k infrastructure/operators/olmv1/environment/prod
	kubectl -n olmv1-system rollout status deployment/catalogd-controller-manager --timeout=120s
}

setupFluxcd() {
	kubectl apply -k infrastructure/operators/fluxcd
	kubectl -n flux-system rollout status deployment/flux-operator --timeout=120s

	kubectl apply -k infrastructure/ci-cd/flux/environments/prod/
	kubectl wait --for=condition=Ready -n flux-system fluxinstance/flux --timeout=120s
}

setupCSI() {
	kubectl apply -k apps/base/infrastructure/storage/longhorn
	sleep 30s
	kubectl -n longhorn-system rollout status deployment/longhorn-manager --timeout=120s

}

setupCNI
setupOLMv1
setupFluxcd
setupCSI
