# Terraform blast radius

[![check](https://github.com/chavo1/terraform-blast-radius/actions/workflows/check.yml/badge.svg)](https://github.com/chavo1/terraform-blast-radius/actions/workflows/check.yml)

Examples for the article [Small applies, small outages](https://chavo.eu/2026/12/24/terraform-blast-radius/).

You need [OpenTofu](https://opentofu.org/docs/intro/install/) 1.11 or later (tested with 1.13.13), [Conftest](https://www.conftest.dev/install/) (tested with 0.62.0), Bash and `make`. No cloud account is needed.

```bash
git clone https://github.com/chavo1/terraform-blast-radius.git
cd terraform-blast-radius
bash demo.sh
```

The script works in a temporary folder:

1. It creates a placeholder resource.
2. It renames the resource. The plan now deletes it, and the policy refuses.
3. It adds a `moved` block. The plan changes nothing, and the policy passes.

| Path | What it holds |
| --- | --- |
| `before` | The original resource |
| `after` | The renamed resource, and the `moved` block that makes the rename safe |
| `policy/deletes.rego` | The rule that refuses any plan containing a delete |
| `policy/deletes_test.rego` | Tests for that rule |

## Use the policy on your own code

```bash
tofu plan -out=tfplan
tofu show -json tfplan > plan.json
conftest test plan.json
```

Real pipelines also need an approved way to allow intended deletes.

## How this repo is checked

`make check` runs the same steps as the pipeline: formatting, validation and tests. Tool versions and GitHub Actions are pinned, and the pipeline has read-only permissions and no cloud credentials.

This is a teaching example, not a production module. Never commit state files, plans or passphrases.

## License

MIT
