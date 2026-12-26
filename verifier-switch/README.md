# Switching the verifier, run on three LOW cards

Does the setting that a LOW card relies on end the forgery? Runs on a mainnet fork (anvil) at block 26,700,000. Every
contract runs its real code; only signer keys were replaced with test keys, and each setting is sent from the account
that can make it. `PqIsm` and the hash-based verifier in `PQ.sol` stand for a post-quantum check; none is deployed today.

## Two Hyperlane bridges (`low1.py`, `low1.log`)

| | `0x250ba4e7…` behind module `0xa461d036…` | `0x8932fe77…` behind module `0xd333998d…` |
|---|---|---|
| DAI held | 155,000,201 | 52,888,402 |
| DAI limit a day | 1,000,000 | 20,000,000 |
| Forged message with two test keys | pays 1,000,000 DAI | pays 20,000,000 DAI |
| Second forged message for the rest | booked as a claim of 154,000,201 DAI | booked as a claim of 32,888,402 DAI |
| The same message with the real validators | refused | refused |
| After the owner's `setDefaultIsm` to a hash-based module | forged messages refused, a hash-signed one pays | the same |
| The claim booked before that switch, a day later | pays another 1,000,000 DAI | pays another 20,000,000 DAI |
| The same claim with the bridge paused | refused | refused |
| The owner's key switching back | the forged message passes again | the same |

One account without code, `0x73d7297753f47414a436c1b4123c5113917a496d`, owns both bridges and both Mailboxes.

## Mantle's mETH adapter behind verifier `0xbb9a16db…` (`low3.py`, `low3.log`)

- With all three required verifiers forged, one message pays out all 3,026.46 mETH. With two of the three, nothing.
- The adapter's Safe drops `0xbb9a16db…`: the other two, forged, still pay out all 3,026.46 mETH.
- The Safe names a hash-based verifier alone instead: the three forged verifiers pay nothing, and a hash-signed message
  pays its user.

Run: `forge build` with `PQ.sol` in `pq/src/`, anvil forked at the block on port 8611 (or the port in `FP`), an archive node at the address in
`d1.py`, then the script. `low1.py` reads the two cards from `origin/main`.
