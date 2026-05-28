# config.nu
#

# Installed by:
# version = "0.112.1"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R
source "~/.cargo/env.nu"

# Starship prompt integration (NEW syntax)

$env.PROMPT_COMMAND = {||
    starship prompt | str trim
}

$env.PROMPT_COMMAND_RIGHT = {||
    starship prompt --right | str trim
}
def astro [...args] {
    with-env { NVIM_APPNAME: "astronvim-test" } {
        nvim ...$args
    }
}

def lazy [...args] {
    with-env { NVIM_APPNAME: "lazyvim" } {
        nvim ...$args
    }
}

