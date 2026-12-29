---
id: breviseigen-9fc952bd-operator-bls-bn254
format: 2
title: "Brevis service manager trusts BN254 operator signatures quantum can forge"
status: candidate
severity: LOW
justification: "Forged keys mark any request verified, but no contract was found that still reads it: nothing can be taken here."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9fc952bdcbb7daca7d420fa55b942405b073a89d"
  name: "BrevisEigen"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9fc952bdcbb7daca7d420fa55b942405b073a89d#code
  proxy_of: "0xae7ebccb6c209ee392485866dcc0888d6d0b2699"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7808a8c116aa1a3c18291159018c708dee1c56fa"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the check to a post-quantum aggregate signature and have operators register post-quantum keys."
evidence_level: source
checks:
- id: call
  source: '0xae7ebccb6c209ee392485866dcc0888d6d0b2699'
  file: src/BrevisEigen.sol
  line: 47
  has: checkSignatures(
  says: verifyRequest checks the operators' aggregate BLS signature with checkSignatures
  for:
  - what
  - evidence-1
  - notes
- id: gate
  source: '0xae7ebccb6c209ee392485866dcc0888d6d0b2699'
  file: src/BrevisEigen.sol
  line: 41
  has: ') external {'
  says: "the function has no modifier, so anyone may submit a signed result"
  for:
  - notes
- id: record
  source: '0xae7ebccb6c209ee392485866dcc0888d6d0b2699'
  file: src/BrevisEigen.sol
  line: 57
  has: records[reqid] = true;
  says: after the check, it records the result
  for:
  - what
  - evidence-1
  - notes
- id: pairing
  source: '0xae7ebccb6c209ee392485866dcc0888d6d0b2699'
  file: src/libraries/BN254.sol
  line: 218
  has: staticcall(sub(gas(), 2000), 8
  says: the check ends in the BN254 pairing precompile (address 8)
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0x9fc952bdcbb7daca7d420fa55b942405b073a89d'
  fn: owner()(address)
  is: '0x0e4b4517fa32f682bc1e7e76b9f49cf32fe54264'
  says: the contract owner
  for:
  - notes
- id: rc
  call: '0x9fc952bdcbb7daca7d420fa55b942405b073a89d'
  fn: registryCoordinator()(address)
  is: '0x434621cfd8bcdbe8839a33c85ae2b2893a4d596c'
  says: the operators' BLS keys and stakes come from this RegistryCoordinator
  for:
  - notes
- id: last-use
  tx: '0x95ea118a3bc74d6c09d14d522668ad260e7a5a24659269e8079a2de9fc9e3546'
  ok: true
  says: a transaction that XATU's traces show calling this contract succeeded at block 20,586,965
  for:
  - notes
- id: proxy-admin-owner
  call: '0x7808a8c116aa1a3c18291159018c708dee1c56fa'
  fn: owner()(address)
  is: '0x0e4b4517fa32f682bc1e7e76b9f49cf32fe54264'
  says: the proxy admin's owner, who can upgrade the implementation and with it the signature check
  for:
  - notes
  - action
- id: admin-owner-key
  code: '0x0e4b4517fa32f682bc1e7e76b9f49cf32fe54264'
  is: empty
  says: the proxy admin's owner is a plain key at the block
  for:
  - notes
- id: reader-before
  call: '0x63a825add2129410628a8561ddd059646fb49ab0'
  fn: brevisEigen()(address)
  at: 21735336
  is: '0x9fc952bdcbb7daca7d420fa55b942405b073a89d'
  says: Brevis's request contract read this manager at block 21,735,336
  for:
  - what
  - notes
- id: reader-after
  call: '0x63a825add2129410628a8561ddd059646fb49ab0'
  fn: brevisEigen()(address)
  at: 21735337
  is: '0x0328635ba5ff28476118595234b5b7236b906c0b'
  says: and the other manager from the next block on
  for:
  - what
  - notes
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6c10cab2ea7b26dbf1ed227b0ca2cdb783940790/triage-questions/README.md
  says: "every contract that ever called this manager, with the function and the last block"
  for: [justification, what, notes]
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Brevis service manager marks a request verified after checking its operators' aggregate BLS signature on BN254. Their BLS public keys are on chain, so a quantum attacker could mark any request verified. Brevis's request contract, the only reader found, stopped using it at block 21,735,336.

## Evidence

- [verifyRequest](https://etherscan.io/address/0xae7ebccb6c209ee392485866dcc0888d6d0b2699#code) calls checkSignatures and then stores the result.
- [BN254.pairing](https://etherscan.io/address/0xae7ebccb6c209ee392485866dcc0888d6d0b2699#code) ends the check in the pairing precompile (address 8).

## Reviewer notes

### Mechanism

verifyRequest (src/BrevisEigen.sol line 37) checks the aggregate signature with checkSignatures (line 47), requires each quorum's signed stake to meet its threshold, then stores the result (line 57). The operator keys and stakes come from the RegistryCoordinator and BLSApkRegistry of this AVS. Anyone may call verifyRequest (no modifier), so the BLS quorum is the only gate.

### Checks

- Rating: LOW, a feature through which nothing can be taken. Every call since block 19,000,000 was read (check `search`): only the request contract 0x63a825ad ever read a verified request, and since block 21,735,337 it names another manager (`reader-after`).
- Upgrade path: the proxy admin 0x7808a8c1 is owned by 0x0e4b4517, a plain key, at the block.
- Path state: Idle: the latest use XATU's traces show is at block 20,586,965; no pause flag was read.
- Owner: an account 0x0e4b4517; the implementation sits behind a proxy whose admin (header) can upgrade it.
- eth_getCode at block 26,590,000: 2,151 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xae7ebccb6c209ee392485866dcc0888d6d0b2699
- EIP-1967 admin slot at block 26,590,000: 0x7808a8c116aa1a3c18291159018c708dee1c56fa
- Sourcify/Blockscout for 0x9fc952bdcbb7daca7d420fa55b942405b073a89d: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xae7ebccb6c209ee392485866dcc0888d6d0b2699: verified, name BrevisEigen
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1639: stays a candidate: same code as 0x0328635b, but the reader that makes it matter is not this address; proxy admin owner read.
- 2026-12-11: #1732: third reading: the request contract's switch away from this manager found at block 21,735,337 (bisected on the node); the reader question now names what to read.
- 2026-12-29: MEDIUM to LOW: every call to this manager was read, and only Brevis's request contract ever asked it, last in block 20,586,965; nothing can be taken through it (#6034).
