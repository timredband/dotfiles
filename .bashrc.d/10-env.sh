export PATH="$HOME/.cargo/bin/:$HOME/.dotnet/:$HOME/.local/share/bob/nvim-bin:$HOME/.local/bin:$HOME/go/bin:$PATH"
export GOPATH="$HOME/go"

export BROWSER="$HOME/links/chrome.exe"
export EDITOR=nvim
export FZF_DEFAULT_COMMAND='fd'
export MANPAGER="nvim +Man!"
export USE_GKE_GCLOUD_AUTH_PLUGIN=True

export CURL_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt
export GRPC_DEFAULT_SSL_ROOTS_FILE_PATH=/etc/ssl/certs/ca-certificates.crt
export NODE_EXTRA_CA_CERTS=/etc/ssl/certs/ca-certificates.crt
export REQUESTS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt
export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt

# pnpm
export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
*":$PNPM_HOME:"*) ;;
*) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
