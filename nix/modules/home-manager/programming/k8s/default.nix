{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    inputs.krewfile.homeManagerModules.krewfile
  ];

  home.packages = (
    with pkgs;
    [
      talosctl
      k9s
      # temporarily removed due to conflict with minikube
      #kubectl
      (wrapHelm kubernetes-helm {
        plugins = with pkgs.kubernetes-helmPlugins; [
          helm-secrets
          helm-diff
        ];
      })
      minikube
      kind
      cloud-provider-kind
      kube-linter
      kubeseal
      docker
      oras
      crane
      fluxcd
    ]
  );

  programs.krewfile = {
    enable = true;
    krewPackage = pkgs.krew;
    plugins = [
      "explore"
      "oidc-login"
      "view-secret"
      "whoami"
      "cnpg"
      "modify-secret"
      "neat"
      "ctx"
      "ns"
      "slice"
      "df-pv"
    ];
  };
}
