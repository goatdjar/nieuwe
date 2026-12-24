{
  description = "OpenTofu + AWS DevSecOps devshell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          # Scoped exception for a transitive dep of boto3/checkov.
          # CVE-2024-23342 (ecdsa side-channel). Dev shell only — do NOT
          # copy this into CI or system config.
          # Revisit: remove boto3/checkov from the shell and drop this block.
          config.permittedInsecurePackages = [
            "python3.14-ecdsa-0.19.2"
          ];
        };

        # Tools the shell exposes, in one place, so `toolversions` and the
        # devShell cannot drift apart.
        tools = with pkgs; [
          opentofu
          tflint
          checkov
          trivy
          gitleaks
          pre-commit
          jq
          yq-go
          python3Packages.python
          python3Packages.boto3
          awscli2
          terraform-ls
          open-policy-agent
          conftest
        ];
      in {
        devShells.default = pkgs.mkShell {
          packages = tools;

          shellHook = ''
            echo "tofu: $(tofu version | head -n1)"
            echo "Run 'pre-commit install' to enable hooks."
            echo "Run 'nix run .#toolversions' to see all pinned tool versions."
            echo ""
            echo "WARNING: python3.14-ecdsa-0.19.2 allowed (CVE-2024-23342)."
            echo "Scope: local dev shell only. Do not use ecdsa for signing."
            echo "Revisit: drop boto3/checkov from flake.nix to remove this."
          '';
        };

        # Prints the exact versions CI must match (.github/versions.env).
        # Use in the workflow's 'verify-tools' step to catch drift.
        packages.toolversions = pkgs.writeShellScriptBin "toolversions" ''
          set -euo pipefail
          echo "tofu:    $(tofu version | head -n1)"
          echo "tflint:  $(tflint --version | head -n1)"
          echo "trivy:   $(trivy --version | head -n1)"
          echo "gitleaks:$(gitleaks version)"
          echo "opa:     $(opa version | head -n1)"
          echo "conftest:$(conftest --version)"
          echo "aws:     $(aws --version 2>&1)"
          echo "jq:      $(jq --version)"
          echo "yq:      $(yq --version)"
          echo "python:  $(python3 --version)"
          echo "boto3:   $(python3 -c 'import boto3; print(boto3.__version__)')"
          echo "checkov: $(checkov --version 2>/dev/null | tail -n1)"
        '';

        formatter = pkgs.nixpkgs-fmt;
      });
}
