---
id: contract-e44a2179-fixed-signer
format: 2
title: A trading bot runs relayed instructions only if one fixed key signed
status: candidate
severity: INFORMATIONAL
justification: The signer is a code literal with no setter; the bot stops accepting it only if that key's account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe44a2179edab1e638eac86079fe4ed850ca77b6c'
  code: decompiled
  code_url: code/0xf75fac13716649d3fba72d96fd6fe6886125a3a4b9768c3b294d906f0d16eafb.sol
  copies: 1
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a successor bot with a replaceable signer before moving 0x1440...c961's account to real code; this
  one cannot replace it.
evidence_level: bytecode
checks:
- id: constbc
  bytecode: '0xe44a2179edab1e638eac86079fe4ed850ca77b6c'
  has: 7314400c746c6137268317f8017bf7560756e9c9615f5103
  says: the runtime code pushes the signer as a literal and subtracts the recovered address from it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gasall
  bytecode: '0xe44a2179edab1e638eac86079fe4ed850ca77b6c'
  has: 60205f60808160015afa
  says: the ecrecover call forwards all remaining gas
  for:
  - justification
- id: relayer
  bytecode: '0xe44a2179edab1e638eac86079fe4ed850ca77b6c'
  has: 730febccc5473b307f159b8901a3d633629fe54b9d33
  says: the signed branch is gated on CALLER equal to 0x0febcc...4b9d
  for:
  - what
  - whose
- id: directbranch
  bytecode: '0xe44a2179edab1e638eac86079fe4ed850ca77b6c'
  has: 73f61df1c4506a62ef85abb7ae90607bc28704bd3733
  says: a branch is gated on CALLER equal to 0xf61df1...bd37 with no recovery
  for:
  - what
  - whose
- id: keyeoa
  code: '0x14400c746c6137268317f8017bf7560756e9c961'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
- id: relaytx
  tx: '0xe149cd3e6371d22c42a1974e7aa42381ac914e1e48facc021b3df10a0a3a9a1f'
  to: '0xe44a2179edab1e638eac86079fe4ed850ca77b6c'
  ok: true
  says: a relayed call to this bot succeeded
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe44a2179edab1e638eac86079fe4ed850ca77b6c'
  is: '275236673329777'
  says: the bot holds about 0.000275 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e44a2179, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A trading bot runs relayed instructions only if one fixed key signed. When 0x0feb...4b9d calls
    this bot, it runs the instruction only if ecrecover returns the key 0x1440...c961, fixed in the code. If that
    key''s account takes real code, these calls revert; an EIP-7702 delegation keeps working, and 0xf61d...bd37
    still moves ETH and WETH directly. Deploy a successor bot with a replaceable signer before moving 0x1440...c961''s
    account to real code; this INFORMATIONAL PQ-17 (candidate), re-rated from the old MEDIUM entry. Refuter agreed.'
related: []
---

## What happens

When 0x0feb...4b9d calls this bot, it runs the instruction only if ecrecover returns the key 0x1440...c961, fixed in the code. If that key's account takes real code, these calls revert; an EIP-7702 delegation keeps working, and 0xf61d...bd37 still moves ETH and WETH directly.

## Evidence

- [Runtime code](https://etherscan.io/address/0xe44a2179edab1e638eac86079fe4ed850ca77b6c#code) pushes 0x1440...c961 as a literal and compares it with the ecrecover result.
- [A relayed call](https://etherscan.io/tx/0xe149cd3e6371d22c42a1974e7aa42381ac914e1e48facc021b3df10a0a3a9a1f) from 0x0feb...4b9d to this bot succeeded.

## Reviewer notes

### Mechanism

Unverified code, no selectors: one fallback branches on raw calldata. After branches gated on tx.origin and msg.sender equal to 0xf61df1c4506a62ef85abb7ae90607bc28704bd37 (WETH withdraw/deposit and an ETH transfer, no recovery), it requires CALLER == 0x0febccc5473b307f159b8901a3d633629fe54b9d (else revert), hashes 0x30 bytes, calls the ecrecover precompile with all remaining gas (GAS STATICCALL), reverts if the call fails, and reverts unless the result equals the literal PUSH20 0x14400c746c6137268317f8017bf7560756e9c961; then it calls two addresses taken from calldata. No SLOAD backs the key, so nothing can replace it; the bot has no upgrade path (not a proxy, the two DELEGATECALL bytes in the disassembly sit in data after the code). The key has nonce 0 and no code: it only signs. A filed-card twin is 0x80eabd6df366b62fbb970029363c3e52eff00953 with the same key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS then STATICCALL), so there is no PQ-14 fault.
- Ruled out: a wrong verdict: a bad or absent signature fails the equality check and the call reverts.
- Ruled out: funds-locked: the direct branch for 0xf61df1...bd37 needs no signature, so the bot's ETH stays reachable whatever the signer does.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
