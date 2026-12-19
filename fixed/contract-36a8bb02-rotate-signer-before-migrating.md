---
id: contract-36a8bb02-rotate-signer-before-migrating
format: 2
title: Stored oracle key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed path accepts only the stored oracle key, by ECDSA alone, so it stops once that account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36a8bb023cadacfa376b1f7ecabf02f08818387e'
  code: bytecode
  code_url: https://etherscan.io/address/0x36a8bb023cadacfa376b1f7ecabf02f08818387e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe47c3e290303feff8893b6cc49538c6757286450'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Change the stored oracle key to an account that keeps no code before the current key's account takes real
  code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x36a8bb023cadacfa376b1f7ecabf02f08818387e'
  fn: owner()(address)
  is: '0xe47c3e290303feff8893b6cc49538c6757286450'
  says: the owner is this address
  for:
  - what
- id: oracle
  call: '0x36a8bb023cadacfa376b1f7ecabf02f08818387e'
  fn: oracle()(address)
  is: '0xe47c3e290303feff8893b6cc49538c6757286450'
  says: the stored oracle key is the same address as the owner
  for:
  - what
- id: okcode
  code: '0xe47c3e290303feff8893b6cc49538c6757286450'
  is: empty
  says: the oracle key's account has no code
  for:
  - notes
- id: oknonce
  nonce: '0xe47c3e290303feff8893b6cc49538c6757286450'
  min: 387
  says: the oracle key's account has sent transactions
  for:
  - notes
- id: pass
  call: '0x36a8bb023cadacfa376b1f7ecabf02f08818387e'
  data: '0xe860fbed000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450000000000000000000000000000000000000000000000000000000024cbd07691ae461d9ead09521fd8f1940492b3620e33357c92dcae718f92ac06dbf6f4f22000000000000000000000000000000000000000000000000000000006afd0f7d00000000000000000000000000000000000000000000000000000000018efaf500000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b3a6a93ca48e461547b467673974144cbbf4427a6f01f219b7f272433318d8a10c68899dbec4fc1552c4ede30a8723de1aaf77c381e2ab82d3afc595dd03cc1e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe47c3e290303feff8893b6cc49538c6757286450'
  override:
    '0x36a8bb023cadacfa376b1f7ecabf02f08818387e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000077566f7b42ebe9f36c658972b526e1c6a3d1659'
  is: 0x
  says: with the stored key set to a throwaway key, the signed function accepts that key's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrongkey
  call: '0x36a8bb023cadacfa376b1f7ecabf02f08818387e'
  data: '0xe860fbed000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450000000000000000000000000000000000000000000000000000000024cbd07691ae461d9ead09521fd8f1940492b3620e33357c92dcae718f92ac06dbf6f4f22000000000000000000000000000000000000000000000000000000006afd0f7d00000000000000000000000000000000000000000000000000000000018efaf500000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041fa4dd3e65cf07bcada966470f3f992a9c1354658a3416f75909c48217d7d28fc1810c4626934c57c54001fdf9c97589d8189e3917ddca2cdd067f708982aba981b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe47c3e290303feff8893b6cc49538c6757286450'
  override:
    '0x36a8bb023cadacfa376b1f7ecabf02f08818387e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000077566f7b42ebe9f36c658972b526e1c6a3d1659'
  reverts_with: Invalid oracle signature
  says: the same call signed by another key is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  call: '0x36a8bb023cadacfa376b1f7ecabf02f08818387e'
  data: '0xe860fbed000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450000000000000000000000000000000000000000000000000000000024cbd07691ae461d9ead09521fd8f1940492b3620e33357c92dcae718f92ac06dbf6f4f22000000000000000000000000000000000000000000000000000000006afd0f7d00000000000000000000000000000000000000000000000000000000018efaf500000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041fa4dd3e65cf07bcada966470f3f992a9c1354658a3416f75909c48217d7d28fc1810c4626934c57c54001fdf9c97589d8189e3917ddca2cdd067f708982aba981b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe47c3e290303feff8893b6cc49538c6757286450'
  override:
    '0x36a8bb023cadacfa376b1f7ecabf02f08818387e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000077566f7b42ebe9f36c658972b526e1c6a3d1659'
    '0x077566f7b42ebe9f36c658972b526e1c6a3d1659':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: Invalid oracle signature
  says: the same call is refused with ERC-1271-answering code at the stored key, so it is not asked
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setother
  call: '0x36a8bb023cadacfa376b1f7ecabf02f08818387e'
  fn: setOracle(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: Not owner
  says: an address that is not the owner cannot replace the oracle
  for:
  - what
- id: setowner
  call: '0x36a8bb023cadacfa376b1f7ecabf02f08818387e'
  fn: setOracle(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xe47c3e290303feff8893b6cc49538c6757286450'
  is: 0x
  says: the owner's call to replace the oracle succeeds
  for:
  - what
- id: expired
  call: '0x36a8bb023cadacfa376b1f7ecabf02f08818387e'
  data: '0xe860fbed000000000000000000000000e47c3e290303feff8893b6cc49538c6757286450000000000000000000000000000000000000000000000000000000024cbd07691ae461d9ead09521fd8f1940492b3620e33357c92dcae718f92ac06dbf6f4f22000000000000000000000000000000000000000000000000000000006ac7872d00000000000000000000000000000000000000000000000000000000018efaf500000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a9cc743e08ccf1e789b473cbae6ac4570c17a050bde7a244ca2cb69bcd0c364d27b82b02caebc899eecc9660323b81af94014aeec55c8e88bc686560fb31da851b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe47c3e290303feff8893b6cc49538c6757286450'
  reverts_with: Attestation expired
  says: a signature whose deadline is more than an hour old is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x36a8bb02, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled after the lead''s correction (#2282): whose describes value.usd by its basis; this
    address holds nothing, so whose is empty and the supply read no longer backs it; the text and the other checks
    are as the earlier accepted draft; a new reviewer verdict is recorded.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pass/wrongkey/no1271 differ in one variable each: only the stored key's ECDSA signature passes and ERC-1271 code is not asked; setowner/setother back the setter claim."
  claims: "d488293f9638010131860a225f7c47196893b26044d6f8a872d7be2619e9a1a6"
related: []
---

## What happens

A function checks an attestation signed by the stored oracle key with ECDSA. It never asks that account through ERC-1271, so an oracle account that takes real code is not accepted. A setter for the oracle runs for the owner, the same address as the oracle, and reverts for another account.

## Evidence

- [Contract code](https://etherscan.io/address/0x36a8bb023cadacfa376b1f7ecabf02f08818387e#code): with the oracle set to a throwaway key, only that key's signature passes.

## Reviewer notes

### Mechanism

Unverified code. pass, wrongkey and no1271 differ only in the signer or the stub code at the stored key: the signed function accepts the stored key's ECDSA signature and refuses another, whether or not the stored key's account answers ERC-1271. owner, oracle, setowner and setother show the owner is the oracle address and that the oracle setter runs for the owner and reverts for another account. expired shows a deadline window. okcode and oknonce show the key's account has no code and has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: no1271 shows the signer is not asked.
- Ruled out: A closed path: pass shows the signed function runs for a valid signature within the deadline window (expired).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
