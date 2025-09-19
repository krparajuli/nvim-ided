# Debian image as base (unstable for newest software).
FROM nvim:latest

RUN apt-get install -y golang

COPY ./go.lua /root/.config/nvim/lua/plugins/

RUN nvim --headless -c ':GoInstallBinaries' -c 'qa'

# Avoid container exit.
CMD ["tail", "-f", "/dev/null"]