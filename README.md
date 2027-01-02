# fmtracker infrastructure

What runs fmtracker in production, as code for [podkit](https://github.com/podoes/podkit).

| File | What it is |
|---|---|
| `podkit.toml` | The apps (femme, its worker, kirsch the website, mbcache, ahorn), their databases, domains and network |
| `fmtracker.net.zone` | The DNS records of the website and the API |
| `elisiei.cc.zone` | The DNS records of the old addresses |
| `register-ahorn.sh` | Registers ahorn with femme and stores its client id in podkit |

Secrets are not in this repository. `podkit.toml` names them as `${secret:...}` and podkit holds the values.
Changing a file here deploys nothing: `podkit.toml` has to be applied to the server.

## The bucket for images

femme keeps the pictures users send in a podkit storage bucket called `images`. podkit's files cannot
describe a bucket, so make it by hand on a new server, before applying `podkit.toml`: in the
environment `production`, create a **Storage bucket** named `images` with 5 GB, and leave public access
off. femme reads it over the private network and serves the pictures itself.

The bucket is part of the data, like the databases. Back up its volume along with femme's database:
one without the other shows broken pictures.

## The old website address

The website is at `fmtracker.net`. `fm.elisiei.cc` and `www.fmtracker.net` redirect there. podkit's
files cannot describe a redirect, so on a new server add it by hand: open **kirsch**, then **Edge**,
keep permanent redirects on, add this rule under **Redirect by expression** as `expression => target`, and deploy:

| Expression | Target |
|---|---|
| `^https?://(?:fm\.elisiei\.cc\|www\.fmtracker\.net)/(.*)` | `https://fmtracker.net/${1}` |

The API is at `api.fmtracker.net`. `api.femme.elisiei.cc` serves it too, without a redirect, because
scrobblers still send to it and a redirect would break them.

## License

[MIT](LICENSE)
