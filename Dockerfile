# Docker file for base Neovim image.
#
# @author Maciej Bedra

# Debian image as base (unstable for newest software).
FROM debian:trixie

# Set image locale.
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV TZ=US/Pacific

# Define which Neovim COC extensions should be installed.
ARG COC='coc-css coc-eslint coc-html coc-json coc-sh coc-sql coc-tsserver coc-yaml'

# Update repositories and install software:
# 1. curl.
# 2. fzf for fast file search.
# 3. ripgrep for fast text occurrence search.
# 4. tree for files tree visualization.
# 5. Git.
# 6. Lazygit for Git visualization.
# 7. xclip for clipboard handling.
# 8. Python 3.
# 9. pip for Python.
# 10. NodeJS.
# 11. npm for NodeJS.
# 12. tzdata to set default container timezone.
# 13. Lazygit
# 14. python3-pynvim # Corporate nvim with puthon
# 15 Everything needed to install Neovim from source.
RUN apt-get update && apt-get -y install curl fzf ripgrep tree git \
    xclip python3 python3-pip nodejs \
    npm tzdata lazygit python3-pynvim ninja-build gettext \
    libtool libtool-bin autoconf automake cmake g++ pkg-config zip unzip \
    --fix-missing

# Cooperate NodeJS with Neovim.
RUN npm i -g neovim

# Install Neovim from source.
RUN mkdir -p /root/TMP
RUN cd /root/TMP && git clone https://github.com/neovim/neovim
RUN cd /root/TMP/neovim && git checkout stable && make -j4 && make install
RUN rm -rf /root/TMP

# Install AstroNVIM
RUN git clone --depth 1 https://github.com/AstroNvim/template ~/.config/nvim && \
    rm -rf ~/.config/nvim/.git

# Create directory for projects (there should be mounted from host).
RUN mkdir -p /root/workspace

# Set default location after container startup.
WORKDIR /root/workspace

RUN nvim --headless -c 'luafile ~/.config/nvim/init.lua' -c 'qa'

RUN echo "vim.opt.shell = '/bin/bash'" >> ~/.config/nvim/init.lua

# Expose ports byu default
EXPOSE 8080 8081 8082 8083 8084 8085

# Avoid container exit.
CMD ["tail", "-f", "/dev/null"]