ZSH_DIR := $(HOME)/.zsh
ZSHRC := $(HOME)/.zshrc
ZSH_COMPLETIONS := $(ZSH_DIR)/zsh-completions
ZSH_Z := $(ZSH_DIR)/z
ZSH_AUTOSUGGESTIONS := $(ZSH_DIR)/zsh-autosuggestions
ZSH_HISTORY_SUBSTRING_SEARCH := $(ZSH_DIR)/zsh-history-substring-search

.PHONY: all link install completions z autosuggestions history_substring_search clean

all: link install 

install: completions z autosuggestions history_substring_search

link:
	ln -fs $(HOME)/.config/zsh/zshrc $(HOME)/.zshrc

completions:
	@echo "Installing zsh-completions..."
	@git clone https://github.com/zsh-users/zsh-completions.git $(ZSH_COMPLETIONS)

z:
	@echo "Installing z..."
	@git clone https://github.com/rupa/z.git $(ZSH_Z)

autosuggestions:
	@echo "Installing zsh-autosuggestions..."
	@git clone https://github.com/zsh-users/zsh-autosuggestions $(ZSH_AUTOSUGGESTIONS)

history_substring_search:
	@echo "Installing zsh-history-substring-search..."
	@git clone https://github.com/zsh-users/zsh-history-substring-search $(ZSH_HISTORY_SUBSTRING_SEARCH)

clean:
	@echo "Cleaning up..."
	@rm -rf $(ZSH_COMPLETIONS) $(ZSH_Z) $(ZSH_AUTOSUGGESTIONS) $(ZSH_HISTORY_SUBSTRING_SEARCH) $(ZSH_VI_MODE)
