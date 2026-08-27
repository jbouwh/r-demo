FROM docker.io/rocker/rstudio:latest

USER root

RUN apt-get update && \
    apt-get install -y \
        sudo \
        zsh \
        git \
        curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN curl -sS https://starship.rs/install.sh | sh -s -- -y

RUN echo "rstudio ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/rstudio && \
    chmod 0440 /etc/sudoers.d/rstudio

RUN usermod -s /usr/bin/zsh rstudio

USER rstudio

RUN mkdir -p ~/.config && \
    echo 'add_newline = false' > ~/.config/starship.toml && \
    echo '' >> ~/.config/starship.toml && \
    echo 'format = "$directory $git_branch$character"' >> ~/.config/starship.toml && \
    echo '' >> ~/.config/starship.toml && \
    echo '[git_branch]' >> ~/.config/starship.toml && \
    echo 'symbol = " "' >> ~/.config/starship.toml && \
    echo 'format = "$branch "' >> ~/.config/starship.toml && \
    echo '' >> ~/.config/starship.toml && \
    echo '[directory]' >> ~/.config/starship.toml && \
    echo 'truncation_length = 3' >> ~/.config/starship.toml

RUN echo 'eval "$(starship init zsh)"' > ~/.zshrc