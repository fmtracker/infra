# fmtracker infrastructure

What runs fmtracker in production, as code for [podkit](https://github.com/podoes/podkit).

| File | What it is |
|---|---|
| `podkit.toml` | The apps (femme, its worker, kirsch the website, mbcache, ahorn, liebe), their databases, domains and network |
| `elisiei.cc.zone` | The DNS records of the two public addresses, the API and the website |
| `register-ahorn.sh` | Registers ahorn with femme and stores its client id in podkit |

Secrets are not in this repository. `podkit.toml` names them as `${secret:...}` and podkit holds the values.
Changing a file here deploys nothing: `podkit.toml` has to be applied to the server.

## License

[MIT](LICENSE)
