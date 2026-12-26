# fmtracker infrastructure

What runs fmtracker in production, as code for [podkit](https://github.com/podoes/podkit).

| File | What it is |
|---|---|
| `podkit.toml` | The apps (femme, its worker, kirsch the website, mbcache, ahorn, liebe), their databases, domains and network |
| `elisiei.cc.zone` | The DNS records of the two public addresses, the API and the website |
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

## License

[MIT](LICENSE)
