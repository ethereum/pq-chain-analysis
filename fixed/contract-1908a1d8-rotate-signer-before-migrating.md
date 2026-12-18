---
id: contract-1908a1d8-rotate-signer-before-migrating
format: 2
title: Port3 IFO deposits stop if its manager key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the manager's account takes real code, and the owner can set a new manager
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  project: port3
  code: bytecode
  code_url: https://etherscan.io/address/0x1908a1d860b0c23f114aabd9e6ec905fa8447688#code
  proxy_of: '0x70e7f44aac545044575f1db7a78d10f481c91870'
  copies: 2
  family: e1e7f977f5481a7ddff01241d587e5fe
  upgradeable: 'yes'
  admin: '0x8ab655d05a75ad83a65e4700cd85066452d21280'
value:
  usd: 740
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the manager key with setManager before moving the manager's account to real code.
evidence_level: bytecode
checks:
- id: manager
  call: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  fn: manager()(address)
  is: '0xfe98dca05a280d20cbb03d9b9936e2863bcfe5b3'
  says: the manager key the sale stores is 0xfe98dca0 at the block
  for:
  - action
  - what
- id: manager-code
  code: '0xfe98dca05a280d20cbb03d9b9936e2863bcfe5b3'
  is: empty
  says: 'the manager''s account has no code: an ECDSA key controls it'
  for:
  - action
- id: owner
  call: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  fn: owner()(address)
  is: '0x9f089f9f1e1874f0873b35aa6883d6d8164d66c8'
  says: the sale's owner is 0x9f089f9f at the block
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0x9f089f9f1e1874f0873b35aa6883d6d8164d66c8'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
- id: owner-live
  nonce: '0x9f089f9f1e1874f0873b35aa6883d6d8164d66c8'
  min: 155
  says: the owner has sent at least 155 transactions
  for:
  - notes
- id: invalid-signer
  call: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  fn: deposit(uint8,uint256,bytes)()
  args:
  - 0
  - 1
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  from: '0x0000000000000000000000000000000000000bbb'
  reverts_with: 'Port3IFO: invalid signer'
  says: a deposit carrying a well-formed signature of a key other than the manager reverts 'invalid signer'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x70e7f44aac545044575f1db7a78d10f481c91870'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x70e7f44aac545044575f1db7a78d10f481c91870'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: set-owner
  call: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  fn: setManager(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x9f089f9f1e1874f0873b35aa6883d6d8164d66c8'
  is: ''
  says: setManager called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  fn: setManager(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0xfe98dca05a280d20cbb03d9b9936e2863bcfe5b3'
  reverts_with: only admin is allowed
  says: setManager called by anyone but the owner (here the manager) reverts
  for:
  - evidence-2
  - justification
- id: pools
  storage: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  slot: 4
  is: 1
  says: the sale has one pool
  for:
  - what
- id: pool-0
  call: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  data: '0x1526fe270000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b504c9f92b0c98df65750455b30d918b7924b5640000000000000000000000000000000000000000000000000000000065bed3800000000000000000000000000000000000000000000000000000000065bf7c760000000000000000000000000000000000000000000000000000000065bf8a86000000000000000000000000000000000000000000000000009fdf42f6e48000000000000000000000000000000000000000000000000000063eb89da4ed00000000000000000000000000000000000000000000000000007a1fe16027700000000000000000000000000000000000000000000000084595161401484a00000000000000000000000000000000000000000000000000000573c10b17d711efc00000000000000000000000000000000000000000000000000000000000000001'
  says: 'poolInfo(0): deposits in ETH from 2024-02-03 20:35 UTC (0x65bed380) to 2024-02-04 12:00 UTC (0x65bf7c76)'
  for:
  - what
- id: reopen
  call: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  fn: setPoolTime(uint8,uint256,uint256,uint256)()
  args:
  - 0
  - 1900000000
  - 1900000100
  - 1900000200
  from: '0x9f089f9f1e1874f0873b35aa6883d6d8164d66c8'
  is: ''
  says: the owner can set new deposit times for the pool at the block
  for:
  - what
- id: domain
  call: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  fn: domainName()(string)
  is: Port3IFO
  says: the contract names itself Port3IFO on chain
  for:
  - project
  - what
- id: deposit-tx
  tx: '0x3972d2626d828afcc1943ea8f64057f32eb970832d9344051be0a9d5a6ae4930'
  to: '0x1908a1d860b0c23f114aabd9e6ec905fa8447688'
  ok: true
  says: a signed deposit into the sale succeeded at block 19,151,257
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1908a1d8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Port3''s IFO sale (a proxy; its implementation 0x70e7f44a is unverified and read from the bytecode;
    the contract names itself Port3IFO on chain and reverts ''Port3IFO: invalid signer''): deposits need an ECDSA
    signature that recovers the stored manager. A manager that takes real code stops deposits until the owner, a
    live account, calls setManager (an eth_call from it succeeds): a migration notice (PQ-17), re-rated from the
    old LOW to INFORMATIONAL, impact liveness. Dormant: its one pool closed in February 2024, and the owner can
    reopen it. A candidate: unverified code; whose stays empty. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit reverts 'Port3IFO: invalid signer' for a non-manager signature at the block, no 1271 selector in the code, and setManager/setPoolTime succeed only from the live EOA owner"
  claims: "05e066a4bc540397ec73a7780a0e670890d937dbf6bfa7a8e90b3c27113b9481"
related: []
---

## What happens

This Port3 IFO sale takes deposits only with a signature from the manager key it stores. Its one pool closed in February 2024; the owner can reopen it. If the manager's account takes real code, deposits are refused until the owner sets a new manager. An EIP-7702 delegation keeps working.

## Evidence

- [The sale's code](https://etherscan.io/address/0x70e7f44aac545044575f1db7a78d10f481c91870#code) refuses a deposit whose signature is not the manager's, and never asks the manager's account.
- [setManager](https://etherscan.io/address/0x1908a1d860b0c23f114aabd9e6ec905fa8447688#writeProxyContract) replaces the manager; only the owner, an account without code, can call it.
- [A deposit](https://etherscan.io/tx/0x3972d2626d828afcc1943ea8f64057f32eb970832d9344051be0a9d5a6ae4930) into the sale succeeded in February 2024.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) runs unverified code at 0x70e7f44a. deposit(uint8,uint256,bytes) is payable: it recovers the signature with OpenZeppelin ECDSA (revert strings 'ECDSA: invalid signature...') and reverts 'Port3IFO: invalid signer' unless the recovered address equals manager() (storage slot 3, 0xfe98dca0..., an account without code and nonce 0: it only signs off chain). A call with a well-formed signature of another key reverts with that string at the block, before any pool or time check. setManager(address) writes slot 3; it reverts 'only admin is allowed' for anyone but owner() (slot 2, 0x9f089f9f..., an account without code that has sent 155 transactions and also owns the ProxyAdmin). One pool exists (slot 4 = 1): ETH in, deposits open 2024-02-03 20:35 to 2024-02-04 12:00 UTC, claim from 13:00 UTC. claim(uint8) needs no signature. setPoolTime and addPool succeed when the owner calls them at the block, so the sale can be reopened. Under EIP-8151 a manager account with real code recovers nothing, so every deposit reverts until setManager names another key; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a closed path: the only pool ended in February 2024, but setPoolTime(0, ...) and addPool(...) called from the owner do not revert at the block, so the owner can reopen deposits; the card states the dormancy.
- Ruled out: a direct deposit without a signature: the selector list of the implementation has one deposit function, and it always checks the signature first (claim, setters and views take no deposit).
- Ruled out: an unused implementation: this address is the proxy, holds 0.41 ETH and took deposits in February 2024 (example transaction above); the dossier's recoveries before block 24.7M recover the manager 0xfe98dca0 258 times.
- Ruled out: a break with nobody migrating: the recovery call forwards all gas (GAS then STATICCALL), the scanner found no constant gas, and the family has no replays.
- Ruled out: copies: one more address runs this code; it is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
