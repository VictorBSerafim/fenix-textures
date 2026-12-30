# Fenix Textures

[![Switch to English](https://img.shields.io/badge/English-30363d?style=for-the-badge)](README.md)
[![Português](https://img.shields.io/badge/Portugu%C3%AAs-1f6feb?style=for-the-badge)](README.pt-BR.md)

O pacote de texturas único do meu servidor de Minecraft 1.21.4. Ele junta as texturas de todos os meus plugins, para os jogadores baixarem um arquivo só.

## Pastas

- `packs/NOME`: as texturas de um plugin.
- `packs/shared`: arquivos que mais de um plugin usa, como o `copper_ingot.json`.
- `dist`: os pacotes prontos. Um arquivo publicado nunca muda, porque servidores podem estar usando o link dele.

## Montar o pacote

Você precisa do JDK 21 e de um terminal com `sh` (Git Bash no Windows).

```sh
./build.sh PASTA_BIN_DO_JDK21 VERSAO
```

O resultado é `dist/fenix-textures-VERSAO.zip`, e o comando mostra o sha1 dele. A montagem para se duas pastas tiverem o mesmo arquivo.

## Licenças

Cada pasta mantém a própria licença, que também vai dentro do zip:

- `packs/chestpack`: [GPL-3.0](packs/chestpack/LICENSE.txt), porque usa texturas do [Iron Chests](https://github.com/progwml6/ironchest). Veja os [créditos](packs/chestpack/CREDITS.txt).
- As outras pastas: MIT. Veja o `LICENSE.txt` de cada uma.
