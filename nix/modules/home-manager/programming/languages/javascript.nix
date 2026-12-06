{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    # json
    jq
    jsonnet
    jsonnet-bundler
    gojsontoyaml

    # javascript
    pnpm
    eslint
    nodejs
    js-beautify
  ];
}
