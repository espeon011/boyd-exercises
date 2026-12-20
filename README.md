# boyd-exercises

## Build

typst と pagefind, および PDF 用に[原ノ味フォント](https://github.com/trueroad/HaranoAjiFonts)が必要.
SSG として typst package の [haita](https://typst.app/universe/package/haita) を用いる. 

```shell
mkdir -p docs
find docs -mindepth 1 -delete
typst compile --features bundle,html --format bundle src/main.typ ./docs --root ./
pagefind --site ./docs
env -u SOURCE_DATE_EPOCH typst compile --features bundle,html --format pdf src/main.typ ./docs/cvxex-myans.pdf --root ./
```

nix 環境であれば

```shell
nix run .#compile
```
