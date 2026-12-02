FROM marpteam/marp-cli:latest
ADD --chmod=644 https://github.com/google/fonts/raw/66a36c8c94b1a5d992ee4e7f392fccfe4945767c/ofl/notosansjp/NotoSansJP%5Bwght%5D.ttf /usr/share/fonts/truetype/NotoSansJP.ttf
RUN fc-cache -f
WORKDIR /slides

CMD ["marp"]
