---
id: factorymanager-f28fa49b-rotate-signer-before-migrating
format: 2
title: New tokenizations stop if the factory's report signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the reporter key takes real code; the factory's admin can grant the role to another key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf28fa49b40411028292517f5131d6861277f562b"
  name: "FactoryManager"
  project: brickken
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf28fa49b40411028292517f5131d6861277f562b#code
  proxy_of: "0x7bf4bb1ed81e63ebe209b0662ad1ede569d76474"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Grant the off-chain reporter role to a key that stays without code before the current signer migrates.
evidence_level: source
checks:
- id: new-tokenization
  source: "0x7bf4bb1ed81e63ebe209b0662ad1ede569d76474"
  file: contracts/factory/FactoryManager.sol
  lines: [69, 70]
  has: "_validateOffchainReport(offchainReport);"
  says: newTokenization first validates a signed off-chain report
  for: [what, evidence-1]
- id: role-check
  source: "0x7bf4bb1ed81e63ebe209b0662ad1ede569d76474"
  file: contracts/factory/Factory.sol
  lines: [190, 191]
  has: "require(hasRole(FactoryRoles.FACTORY_OFFCHAIN_REPORTER_ROLE, signer), SignatureErrors.InvalidSigner(signer));"
  says: the report's signer must hold the off-chain reporter role
  for: [what, evidence-1]
- id: recover
  source: "0x7bf4bb1ed81e63ebe209b0662ad1ede569d76474"
  file: contracts/utils/SignatureAuth.sol
  line: 52
  has: "signer = ECDSA.recoverCalldata(_hashTypedDataV4(structHash), signature);"
  says: the signer is recovered with ECDSA
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x7bf4bb1ed81e63ebe209b0662ad1ede569d76474"
  has: "1626ba7e"
  absent: true
  says: the implementation has no ERC-1271 call
  for: [what]
- id: reporter
  call: "0xf28fa49b40411028292517f5131d6861277f562b"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb587c615f3f1630f72865f3f98e28db88c093a90cb2faaeb2ad694452cba5956", "0xb8912c444df799e3cf405417734cae16a86d3114"]
  is: "true"
  says: 0xb8912c44 is the off-chain reporter
  for: [what, evidence-2]
- id: reporter-eoa
  code: "0xb8912c444df799e3cf405417734cae16a86d3114"
  is: empty
  says: the reporter has no code at the block
  for: [notes]
- id: grant
  call: "0xf28fa49b40411028292517f5131d6861277f562b"
  fn: grantRole(bytes32,address)()
  args: ["0xb587c615f3f1630f72865f3f98e28db88c093a90cb2faaeb2ad694452cba5956", "0x000000000000000000000000000000000000dead"]
  from: "0xfa7578ce42858d0b93fcd490d59231c0c05c84de"
  is: ""
  says: the default admin grants the role to another key at the block
  for: [justification, action, evidence-2]
- id: grant-stranger
  call: "0xf28fa49b40411028292517f5131d6861277f562b"
  fn: grantRole(bytes32,address)()
  args: ["0xb587c615f3f1630f72865f3f98e28db88c093a90cb2faaeb2ad694452cba5956", "0x000000000000000000000000000000000000dead"]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: anyone else is refused
  for: [justification]
- id: team
  source: "0x7bf4bb1ed81e63ebe209b0662ad1ede569d76474"
  file: contracts/factory/FactoryManager.sol
  line: 17
  has: "/// @custom:security-contact tech@brickken.com"
  says: the verified source names Brickken as its security contact
  for: [project]
- id: not-paused
  call: "0xf28fa49b40411028292517f5131d6861277f562b"
  fn: paused()(bool)
  is: "false"
  says: the factory is not paused at the block
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: newTokenization requires an ECDSA report from a reporter-role holder (Factory.sol:190-191, SignatureAuth.sol:52); the admin's grantRole goes through at the block"
  claims: "34c25bab52607c778eeff66120a62b4f5457fb5eb8fa3fe843304ac02a12e0ff"
related: []
---

## What happens

This tokenization factory deploys a new token only with a report signed by a holder of its off-chain reporter role, recovered with ECDSA. If that key's account takes real code, its reports stop counting and no tokenization can be made until the admin grants the role to another key.

## Evidence

- [newTokenization](https://etherscan.io/address/0x7bf4bb1ed81e63ebe209b0662ad1ede569d76474#code) requires a report recovered with ECDSA from an off-chain reporter.
- [The factory](https://etherscan.io/address/0xf28fa49b40411028292517f5131d6861277f562b#readContract) names one reporter key; its admin grants the role.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of FactoryManager 0x7bf4bb1e. newTokenization (lines 69-94) calls _validateOffchainReport (Factory lines 187-192), which recovers the report's signer through SignatureAuth (ECDSA.recoverCalldata, line 52) and requires FACTORY_OFFCHAIN_REPORTER_ROLE; no other function deploys a tokenization. Under EIP-8151 a reporter with real code is not recovered; the default admin grants the role to another key.

### Checks

- Header facts at block 26,590,000; row 423 of the post-snapshot proxy rows (#524), family `0x6c07481b`, alone in its family.
- RoleGranted and RoleRevoked logs from creation (block 26,456,219) to the block: 0xb8912c44 got the reporter role at creation, nothing revoked; the default admin is the contract 0xfa7578ce. The factory is not paused. The verified source names Brickken (security contact).
- eth_getCode at block 26,590,000: 76 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x7bf4bb1ed81e63ebe209b0662ad1ede569d76474
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0x7bf4bb1ed81e63ebe209b0662ad1ede569d76474 can upgrade: _authorizeUpgrade in FactoryManager does not always revert
- Sourcify/Blockscout for 0xf28fa49b40411028292517f5131d6861277f562b: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x7bf4bb1ed81e63ebe209b0662ad1ede569d76474: verified, name FactoryManager
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation and its role logs (task #561).
- 2026-12-10: second reading (#1449): team named from the verified source; pause state read.
