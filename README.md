# Visual Subnet Calculator


![Subnet Visualizer](./img/visualsubnetcalc.jpg)

Interactive visual subnetting tool that lets you iteratively divide / join subnets and bookmark the resulting layout via a query string.

## Install (Homebrew)

```
brew tap kmaqsudi/subnetvisualizer https://github.com/kmaqsudi/SubnetVisualizer
brew install --HEAD subnetviz
```

Upgrade later with `brew upgrade --fetch-HEAD subnetviz`.

## Usage

```
subnetviz [CIDR] [options]
```

| Option | Description |
| --- | --- |
| `CIDR` | Base network to load, e.g. `10.0.0.0/16` (default `192.168.0.0/16`) |
| `-s, --split BITS` | Pre-divide the base network into `/BITS` subnets (max 12 levels deep) |
| `--serve` | Serve over HTTP with `python3` instead of opening the file directly |
| `-p, --port PORT` | Port for `--serve` (default 8000) or `--docker` (default 5001). Implies `--serve` |
| `-b, --bind ADDR` | Address to bind with `--serve` / `--docker` (default `127.0.0.1`) |
| `--docker` | Build and run the nginx Docker image (foreground, Ctrl-C stops it) |
| `-n, --no-open` | Don't launch a browser; just print the URL |
| `-h, --help` / `-V, --version` | Help / version |

Examples:

```
subnetviz                              # open the calculator
subnetviz 10.0.0.0/16 --split 20       # 10.0.0.0/16 already split into 16 x /20
subnetviz 172.16.0.0/12 --port 9000    # serve on http://127.0.0.1:9000
subnetviz --docker                     # run in Docker on http://127.0.0.1:5001
subnetviz 10.0.0.0/8 -s 12 -n          # just print the bookmarkable URL
```

## Run from a clone (no install)

```
git clone https://github.com/kmaqsudi/SubnetVisualizer.git
cd SubnetVisualizer
./subnetviz            # same options as above
```

Or skip the script entirely: the app is fully static (HTML + JS + images), so you can just open `subnets.html` in a browser.

## Docker (manual)

`subnetviz --docker` does this for you, but if you prefer to run it by hand:

```
docker build -t subnets .
docker run -d --name subnets -p 5001:80 subnets
# http://localhost:5001/
```

The image is `nginx:alpine` serving `subnets.html` as `index.html`, with gzip, image caching and a `HEALTHCHECK`.

`index.php` and `gennum.php` are legacy and not used; the pre-generated glyph images in `img/` make `gennum.php` unnecessary.

---
Credit: Based on Davidc's subnets project.
