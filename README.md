# Visual Subnet Calculator


![Subnet Visualizer](./img/visualsubnetcalc.jpg)

Visual subnetting tool for the terminal: divide and join subnets, see the address tree, export CSV. An HTML version (the original web calculator) is still available on request with `--web`.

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

```
$ subnetviz 10.0.0.0/16 -s 18 -d 10.0.64.0/18
#  Subnet                 Range of addresses         Usable IPs                 Hosts
   10.0.0.0/16            10.0.0.0 - 10.0.255.255
   ├─ 10.0.0.0/17         10.0.0.0 - 10.0.127.255
1  │  ├─ 10.0.0.0/18      10.0.0.0 - 10.0.63.255     10.0.0.1 - 10.0.63.254     16382
   │  └─ 10.0.64.0/18     10.0.64.0 - 10.0.127.255
2  │     ├─ 10.0.64.0/19  10.0.64.0 - 10.0.95.255    10.0.64.1 - 10.0.95.254     8190
3  │     └─ 10.0.96.0/19  10.0.96.0 - 10.0.127.255   10.0.96.1 - 10.0.127.254    8190
   └─ 10.0.128.0/17       10.0.128.0 - 10.0.255.255
4     ├─ 10.0.128.0/18    10.0.128.0 - 10.0.191.255  10.0.128.1 - 10.0.191.254  16382
5     └─ 10.0.192.0/18    10.0.192.0 - 10.0.255.255  10.0.192.1 - 10.0.255.254  16382
5 subnet(s) in 10.0.0.0/16 (65536 addresses)
```

Run with no arguments (or with `-i`) to work interactively: `d 3` divides subnet #3, `j 3` joins it back with its sibling, `s 24` splits everything into /24s, `w` opens the current layout in the browser, `?` lists all commands.

| Option | Description |
| --- | --- |
| `CIDR` | Base network, e.g. `10.0.0.0/16` (default `192.168.0.0/16`) |
| **Layout** | |
| `-s, --split BITS` | Split every subnet into `/BITS` subnets |
| `-d, --divide CIDR` | Divide `CIDR` in half (repeatable; carves it out first if needed) |
| **Terminal output** (default) | |
| `-i, --interactive` | Divide/join at a prompt (default when no CIDR is given) |
| `-f, --flat` | Plain table, no tree |
| `-m, --netmask` | Show the dotted netmask column |
| `--csv` | CSV output, one row per subnet |
| `--no-color` | Disable colors (also honors `NO_COLOR`) |
| **Web output** (only when asked) | |
| `-w, --web` | Open the HTML calculator in your browser with this layout |
| `--serve` | Like `--web`, but serve over HTTP with `python3` |
| `--docker` | Like `--web`, but run the nginx Docker image (Ctrl-C stops it) |
| `-p, --port PORT` | Port for `--serve` (8000) / `--docker` (5001); implies `--serve` |
| `-b, --bind ADDR` | Bind address for `--serve` / `--docker` (default `127.0.0.1`) |
| `-n, --no-open` | With web modes: print the URL instead of opening a browser |
| `-h, --help` / `-V, --version` | Help / version |

Examples:

```
subnetviz                                        # interactive, starting from 192.168.0.0/16
subnetviz 10.0.0.0/16 -s 20                      # 10.0.0.0/16 as 16 x /20
subnetviz 10.0.0.0/22 -s 24 -f -m                # flat table with netmasks
subnetviz 10.0.0.0/16 -d 10.0.0.0/24 -d 10.0.0.0/25   # carve out small subnets
subnetviz 10.0.0.0/20 -s 24 --csv > subnets.csv  # export
subnetviz 10.0.0.0/16 -s 20 --web                # same layout in the browser
subnetviz 172.16.0.0/12 --port 9000              # browser view served on :9000
```

## Run from a clone (no install)

```
git clone https://github.com/kmaqsudi/SubnetVisualizer.git
cd SubnetVisualizer
./subnetviz 10.0.0.0/16 -s 18   # same options as above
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
