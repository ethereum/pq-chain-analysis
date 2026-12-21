---
id: metagodsweapons-7f1391ef-rotate-signer-before-migrating
format: 2
title: 'MetaGodsWeapons: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut at the block (supply cap reached). The owner can raise it; then a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  name: MetaGodsWeapons
  code: verified
  code_url: https://etherscan.io/address/0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52#code
  copies: 1
  admin: '0xb423d9916d7d9ed88472fb85c716b63077b9681d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  file: MetaGodsWeapons.sol
  line: 1381
  has: address receivedAddress = ECDSA.recover(message, signature_);
  says: _validateMintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  file: MetaGodsWeapons.sol
  line: 1382
  has: require(receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  file: MetaGodsWeapons.sol
  line: 1312
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x336274b52aa45115b88c01443b0fbb9477175a86'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - notes
  - justification
  - what
- id: supply-condition
  source: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  file: MetaGodsWeapons.sol
  line: 1293
  has: require(totalSupply + amount_ <= currentSupply, "SUPPLY REACHED");
  says: mint reverts unless the supply plus the amount stays within currentSupply
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: supply-now
  call: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  fn: totalSupply()(uint256)
  is: 350
  says: 350 tokens exist at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-now
  call: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  fn: currentSupply()(uint256)
  is: 350
  says: the current supply cap is 350 at the block, so no positive mint fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  file: MetaGodsWeapons.sol
  lines:
  - 1316
  - 1318
  has: function setCurrentSupply(uint256 _newCurrentSupply) external onlyOwner { require(_newCurrentSupply <= MAX_SUPPLY); currentSupply = _newCurrentSupply;
  says: the owner can raise the cap up to MAX_SUPPLY
  for:
  - what
  - action
  - evidence-2
  - notes
- id: cap-max
  source: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  file: MetaGodsWeapons.sol
  line: 1264
  has: uint256 public constant MAX_SUPPLY = 2000;
  says: the cap can go up to 2,000
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52'
  fn: owner()(address)
  is: '0xb423d9916d7d9ed88472fb85c716b63077b9681d'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xb423d9916d7d9ed88472fb85c716b63077b9681d'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xb423d9916d7d9ed88472fb85c716b63077b9681d'
  min: 1
  says: the owner's account has sent transactions, so it can raise the cap
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all claims settled: ECDSA.recover must equal stored signerAddress, no 1271 selector, cap 350=350 raisable to 2000 by live owner, setSignerAddress replaces signer"
  claims: "e745ddca5cce9fc71d7c018825a21c8449d39a8efa03b05229f62cc0f036f0bb"
related: []
---

## What happens

MetaGodsWeapons checks the stored signer's ECDSA signature for mints, but mint is shut at the block: its 350-token supply cap is full. The owner can raise the cap to 2,000; then a signer that takes real code breaks mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52#code) requires the supply plus the amount to stay within currentSupply, then recovers the signature with ECDSA against the stored signer.
- [setCurrentSupply and setSignerAddress](https://etherscan.io/address/0x7f1391ef2d13854aef191dc56c6dbcc77e2d6b52#code) raise the cap (up to 2,000) and replace the signer; only the owner can call them.
- Supply and cap are both 350 at the block; the owner is [0xb423…681d](https://etherscan.io/address/0xb423d9916d7d9ed88472fb85c716b63077b9681d), an account without code.

## Reviewer notes

### Mechanism

_validateMintSignature (MetaGodsWeapons.sol, line 1376) recovers a signer on line 1381 and tests it on line 1382 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (MetaGodsWeapons.sol, line 1312) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint requires totalSupply + amount <= currentSupply (line 1293), and totalSupply() and currentSupply() are both 350 at the block. The owner, an account without code that has sent transactions, can raise currentSupply up to MAX_SUPPLY 2,000 with setCurrentSupply (line 1316); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the full supply cap and the owner's way to raise it; migration notice and rating stand.
