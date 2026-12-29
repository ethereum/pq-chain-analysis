---
id: contract-7519a6bd-rotate-signer-before-migrating
format: 2
title: Bridge withdrawals stop if the one minter key takes real code first
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the minter's account takes real code; the live admin replaces that key by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2#code
  proxy_of: "0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d"
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0x2060affb8124d052321c45559c24ebb8a69adbe9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Have the admin set another key with setMinter before the minter's account takes real code."
evidence_level: bytecode
checks:
- id: minter
  call: "0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2"
  fn: getMinter()(address)
  is: "0xd9abe192864e81c61bec7650fcd3d838643d194d"
  says: one minter key is stored
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: minter-code
  code: "0xd9abe192864e81c61bec7650fcd3d838643d194d"
  is: empty
  says: the minter is an account without code
  for:
  - justification
  - notes
- id: withdraw
  call: "0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2"
  data: "0x02e4781a000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000a79cefa21ed42d6e8a236f215d38e86f58ecd99b0000000000000000000000000000000000000000000000000000000000989680000000000000000000000000000000000000000000000000000000000000044000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000859d64832d5f496ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056d757573640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041936b6ab6c9f4e6a31e89d269a3d4298bfb9d67b6c65accd59b7d99111e9299af2151a97512b98c9f1b260f18230c686f95739f9d866c947491f0a3cfc85541160000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2060affb8124d052321c45559c24ebb8a69adbe9"
  at: 23349346
  is: "0x"
  says: a real signed withdrawal, replayed one block before it ran
  for:
  - what
  - evidence-1
  - notes
- id: withdraw-other
  call: "0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2"
  data: "0x02e4781a000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000a79cefa21ed42d6e8a236f215d38e86f58ecd99b0000000000000000000000000000000000000000000000000000000000989680000000000000000000000000000000000000000000000000000000000000044000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000859d64832d5f496ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056d757573640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041936b6ab6c9f4e6a31e89d269a3d4298bfb9d67b6c65accd59b7d99111e9299af2151a97512b98c9f1b260f18230c686f95739f9d866c947491f0a3cfc85541160000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2060affb8124d052321c45559c24ebb8a69adbe9"
  at: 23349346
  override:
    "0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x000000000000000000000000000000000000000000000000000000000000dead"
  reverts_with: invalid minter
  says: the same withdrawal is refused once another minter is stored
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: withdraw-tx
  tx: "0xbf4df1729b3ad47630fbd9c04918afa420bb7153b3e095e88e4dd0483f1fcd34"
  to: "0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2"
  ok: true
  says: that withdrawal succeeded
  for:
  - evidence-1
  - notes
- id: set-minter
  call: "0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2"
  data: "0xfca3b5aa000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
  from: "0x2060affb8124d052321c45559c24ebb8a69adbe9"
  is: "0x"
  says: the admin replaces the minter by a direct call
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: set-minter-other
  call: "0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2"
  data: "0xfca3b5aa000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: invalid sender for changing
  says: any other account is refused
  for:
  - evidence-2
  - notes
- id: admin-code
  code: "0x2060affb8124d052321c45559c24ebb8a69adbe9"
  is: empty
  says: the admin is an account without code
  for:
  - justification
  - action
  - notes
- id: admin-live
  nonce: "0x2060affb8124d052321c45559c24ebb8a69adbe9"
  min: 71
  says: and has sent transactions
  for:
  - justification
  - action
  - notes
- id: no-1271
  selector: "0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: "the code never asks the minter's account for an ERC-1271 answer"
  for:
  - what
  - notes
- id: logic
  storage: "0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: "0x0000000000000000000000004b7fcffb69b07347f43e433bb2da8eea6c677b7d"
  says: the ZeppelinOS implementation slot
  for:
  - proxy_of
  - upgradeable
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for:
  - what
  - justification
  - notes
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c06e-142a-77b0-b217-b1805477a5da, GLM"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-ran clean: the stored minter's signature pays and a swapped minter reverts, and only the live admin's setMinter passes, so the key rotates before migrating."
  claims: "f0f78226000de471fc5b18709bd1093eb785f47afc9ca93888d5a6b1b41e0875"
related: []
---

## What happens

This bridge pays a withdrawal only with the ECDSA signature of its one stored minter key. If that account takes real code, its signatures are refused and withdrawals stop until the admin stores another key by a direct call. An EIP-7702 delegation keeps working.

## Evidence

- A [real withdrawal](https://etherscan.io/tx/0xbf4df1729b3ad47630fbd9c04918afa420bb7153b3e095e88e4dd0483f1fcd34) passes with the stored minter's signature and is refused when another minter is stored.
- [setMinter](https://etherscan.io/address/0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2#code) replaces the key; only the admin [0x2060…dbe9](https://etherscan.io/address/0x2060affb8124d052321c45559c24ebb8a69adbe9) can call it, and the call passes at the block.

## Reviewer notes

### Mechanism

A ZeppelinOS proxy of unverified code. withdrawToken (0x02e4781a) recovers the signer of its arguments with the ecrecover precompile and compares it with slot 2, the minter; a mismatch reverts 'invalid minter'. setMinter needs the caller to be slot 1, the admin, which is also the proxy's admin. Under EIP-8151 a minter with real code recovers to nothing. The admin replaces it by a direct call behind a plain caller check, before or after, so the amended text covers the card (PQ-17).

### Checks

- eth_getCode at block 26,732,540: 1,054 bytes
- ZeppelinOS implementation slot at block 26,732,540: 0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d
- ZeppelinOS admin slot at block 26,732,540: 0x2060affb8124d052321c45559c24ebb8a69adbe9
- Sourcify and Etherscan for 0x7519a6bdf2b9b6b66d4e0eaecc635612f0c890a2: not verified
- Sourcify and Etherscan for 0x4b7fcffb69b07347f43e433bb2da8eea6c677b7d: not verified
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- Another proxy runs the same code: 0x5113a66280f00b0e591ab7df144d660a706d67c9, with 10 USDC. Its last upgrade, in block 23,336,989, no longer matches its stored fields: setMinter refuses its proxy admin there, and this proxy was deployed 188 blocks later. The proxy admin can still upgrade it.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: filed for #6053.
