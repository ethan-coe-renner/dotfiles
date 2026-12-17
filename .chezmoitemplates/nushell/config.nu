# Environment
$env.config.show_banner = false
$env.LEDGER_FILE = "~/git/finance/current.journal"

# Tables
$env.config.table.missing_value_symbol = "_"
$env.config.table.header_on_separator = true

# Aliases
alias ch = chezmoi
alias hl = hledger

# Setup carapace
source $"($nu.cache-dir)/carapace.nu"

# Setup atuin
source ~/.atuin/init.nu

# Setup starship
mkdir ($nu.data-dir | path join "vendor/autoload")
starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")

# Setup zoxide
source $"($nu.cache-dir)/zoxide.nu"
