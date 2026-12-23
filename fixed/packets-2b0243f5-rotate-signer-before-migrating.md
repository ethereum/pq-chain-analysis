---
id: packets-2b0243f5-rotate-signer-before-migrating
format: 2
title: 'Packets: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Presale minting is off and has no supply at the block. If an admin reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b0243f5a0f8c690bcdae0e00c669e45e44d6a0d'
  name: Packets
  code: verified
  code_url: https://etherscan.io/address/0x79436b6e87b7360b72a2bcafea2367581697ba08#code
  proxy_of: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  copies: 2
  family: 0719c9ab764d5374010cf7a2ab6357e3
  upgradeable: 'yes'
  admin: '0x5aabeabcb964533e3bda32c7944ef56f764fa659'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  file: '@chocolate-factory/contracts/signer/SignerUpgradeable.sol'
  line: 33
  has: address recoveredSigner = digest.recover(signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  file: '@chocolate-factory/contracts/signer/SignerUpgradeable.sol'
  line: 34
  has: return signer == recoveredSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  file: contracts/src/contracts/Packets.sol
  line: 330
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2b0243f5a0f8c690bcdae0e00c669e45e44d6a0d'
  fn: signer()(address)
  is: '0xe499e4803953c3c070b4a8e05107b2cc35ac5316'
  says: The signer it keeps in storage is 0xe499e4803953c3c070b4a8e05107b2cc35ac5316 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe499e4803953c3c070b4a8e05107b2cc35ac5316'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  file: 'contracts/src/contracts/Packets.sol'
  line: 172
  has: 'require(activeIndex == index, "Not live");'
  says: 'a function marked isLive(index) reverts unless activeIndex is that index'
  for: [what, justification, notes]
- id: shut-condition-2
  source: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  file: 'contracts/src/contracts/Packets.sol'
  lines: [209, 210]
  has: 'verifyRequest(request, signature) isLive(1)'
  says: 'presaleMint, the function that checks the signature, runs only while activeIndex is 1'
  for: [what, justification, notes]
- id: shut-condition-3
  source: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  file: 'contracts/src/contracts/Packets.sol'
  lines: [268, 269]
  has: 'require(_totalSupply[id] - amount >= 0, "Exceeds Supply"); _totalSupply[id] -= amount;'
  says: 'a mint subtracts its amount from the supply left, and reverts when it exceeds it'
  for: [what, justification, notes]
- id: shut-condition-4
  source: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  file: 'contracts/src/contracts/Packets.sol'
  line: 253
  has: 'require(id < 5 && id > 0, "Invalid ID");'
  says: 'presaleMint accepts only packet ids 1 to 4'
  for: [what, notes]
- id: shut-flag
  call: '0x2b0243f5a0f8c690bcdae0e00c669e45e44d6a0d'
  fn: 'activeIndex()(uint256)'
  is: 0
  says: 'activeIndex is 0 at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-flag-2
  call: '0x2b0243f5a0f8c690bcdae0e00c669e45e44d6a0d'
  fn: 'totalSupply(uint256)(uint256)'
  args: [1]
  is: 0
  says: 'no supply is left for packet 1 at the block'
  for: [what, evidence-2, notes]
- id: shut-flag-3
  call: '0x2b0243f5a0f8c690bcdae0e00c669e45e44d6a0d'
  fn: 'totalSupply(uint256)(uint256)'
  args: [2]
  is: 0
  says: 'no supply is left for packet 2 at the block'
  for: [what, evidence-2, notes]
- id: shut-flag-4
  call: '0x2b0243f5a0f8c690bcdae0e00c669e45e44d6a0d'
  fn: 'totalSupply(uint256)(uint256)'
  args: [3]
  is: 0
  says: 'no supply is left for packet 3 at the block'
  for: [what, evidence-2, notes]
- id: shut-flag-5
  call: '0x2b0243f5a0f8c690bcdae0e00c669e45e44d6a0d'
  fn: 'totalSupply(uint256)(uint256)'
  args: [4]
  is: 0
  says: 'no supply is left for packet 4 at the block (ids 1 to 4 are the only ones a mint accepts)'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  file: 'contracts/src/contracts/Packets.sol'
  lines: [186, 187]
  has: 'function setActiveIndex(uint256 index) external onlyAdmin { activeIndex = index;'
  says: 'an admin can set the live phase back to 1 with setActiveIndex'
  for: [what, evidence-2, notes]
- id: shut-setter-2
  source: '0x79436b6e87b7360b72a2bcafea2367581697ba08'
  file: 'contracts/src/contracts/Packets.sol'
  lines: [435, 440]
  has: 'function setTotalSupply( uint256[] memory ids, uint256[] memory values ) external onlyAdmin { for(uint256 i; i < ids.length; i++) { _totalSupply[ids[i]] = values[i];'
  says: 'an admin can set new supply with setTotalSupply'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x2b0243f5a0f8c690bcdae0e00c669e45e44d6a0d'
  fn: 'isAdmin(address)(bool)'
  args: ['0xf02dd82d4f5062e00fcd55b4501055faa8f2fe2c']
  is: true
  says: 'this account is an admin at the block'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0xf02dd82d4f5062e00fcd55b4501055faa8f2fe2c'
  is: delegation
  says: 'the admin is an EIP-7702 account'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0xf02dd82d4f5062e00fcd55b4501055faa8f2fe2c'
  min: 56
  says: 'the admin has sent transactions'
  for: [what, notes]
- id: shut-owner-call
  call: '0x2b0243f5a0f8c690bcdae0e00c669e45e44d6a0d'
  data: '0x8be2227b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf02dd82d4f5062e00fcd55b4501055faa8f2fe2c'
  is: '0x'
  says: 'a simulated setActiveIndex(1) from the admin succeeds at the block'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint's _verify (SignerUpgradeable.sol:33-34) checks the stored EOA signer 0xe499\u20265316; setSigner is onlyAdmin; activeIndex 0 and supply 0 but a live admin can reopen"
  claims: "9ea16473ed583c326154eb6638b90f3cb79d5e8bf6414217bf01176cae1a1f48"
related: []
---

## What happens

Packets' presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: its phase is not live and no supply is left. An admin can reopen both; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x79436b6e87b7360b72a2bcafea2367581697ba08#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x79436b6e87b7360b72a2bcafea2367581697ba08#code) changes the signer; only a role holder can call it. presaleMint is shut at the block (phase 0, no supply); an admin reopens it with [setActiveIndex and setTotalSupply](https://etherscan.io/address/0x79436b6e87b7360b72a2bcafea2367581697ba08#code).
- The signer at the block is [0xe499…5316](https://etherscan.io/address/0xe499e4803953c3c070b4a8e05107b2cc35ac5316), an account without code.

## Reviewer notes

### Mechanism

_verify (@chocolate-factory/contracts/signer/SignerUpgradeable.sol, line 28) recovers a signer on line 33 and tests it on line 34 against the signer it keeps in storage (signer() returns 0xe499e4803953c3c070b4a8e05107b2cc35ac5316). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/src/contracts/Packets.sol, line 330) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: activeIndex() is 0 at the block, so presaleMint reverts at isLive(1) (lines 172, 210), and totalSupply is 0 for ids 1 to 4, so any mint reverts on the supply check (line 268). The admin 0xf02d…fe2c, an EIP-7702 account that has sent transactions (isAdmin true), can reopen it with setActiveIndex (line 186; a simulated call succeeds) and setTotalSupply (line 435); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
