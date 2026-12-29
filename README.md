# An exact leading coefficient for diagonal K3 surfaces

[English research note](K3-Diagonal.pdf) · [Typst source](K3-Diagonal.typ) · [Computation](check_diagonal.py)

This draft studies a family of diagonal double planes. The worked example is

$$w^2=4389(x^6+y^6)-z^6.$$

The note evaluates the leading coefficient at the triple pole at $s=2$. Its discussion of the 139-primary Selmer group relies on the external results cited on pages 11–12. The integral comparison at all primes and the general K3 problem remain open here. The draft awaits independent review.

## Reproduce the calculation

Run `python3 check_diagonal.py` with Python 3.9 or later. The script uses only the standard library. It checks the integer certificate 1581304032, the rational multiplier 3336/1463 and 896 point counts. The mathematical proof of the denominator bound is on page 8.

To build a reading copy, use `typst compile K3-Diagonal.typ rebuilt.pdf`. Keep the original PDF for verification. Recompilation can change its bytes.

## Verify the timestamped originals

Two detached [DigiCert RFC 3161 timestamps](https://knowledge.digicert.com/general-information/rfc3161-compliant-time-stamp-authority-server) cover the following byte sequences.

| Object | Signed time (UTC) | SHA-256 |
| --- | --- | --- |
| [PDF](K3-Diagonal.pdf) | 2026-12-29 00:41:17 | `e3de782d426ab161ae1918d13f891470ae1c94cfdada86533f84dd50613c5f6f` |
| [SHA256SUMS](SHA256SUMS) | 2026-12-29 00:41:18 | `fd74d78de561f91ed33e1bbc4432b9bcc44f0023894354f992bf01199ed2b155` |

The manifest covers the original PDF, the Typst source and the verification script. Each `.tsq` is the request, and each `.tsr` is the signed response with certificates. The timestamps establish existence of the hashed material by the recorded times. They make no claim about authorship, originality or mathematical correctness.

From an unmodified checkout or archive, run the following in a POSIX shell with OpenSSL and GNU coreutils. Set `CAFILE` to an independently trusted CA bundle containing the DigiCert root. The example path is common on Debian and Ubuntu.

```sh
set -eu
CAFILE=/etc/ssl/certs/ca-certificates.crt
sha256sum -c SHA256SUMS
for f in K3-Diagonal.pdf SHA256SUMS
do
  openssl ts -verify -data "$f" -in "$f.tsr" -CAfile "$CAFILE"
  openssl ts -verify -queryfile "$f.tsq" -in "$f.tsr" -CAfile "$CAFILE"
  openssl ts -reply -in "$f.tsr" -text
done
```

Both verification commands should print `Verification: OK` for each object. The second also checks the request nonce. If a certificate has expired since issuance, use the recorded verification time with OpenSSL's `-attime` option for historical chain validation.
