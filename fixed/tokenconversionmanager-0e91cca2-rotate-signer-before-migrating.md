---
id: tokenconversionmanager-0e91cca2-rotate-signer-before-migrating
format: 2
title: 'TokenConversionManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  name: TokenConversionManager
  code: verified
  code_url: https://etherscan.io/address/0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637#code
  copies: 3
  family: e08317e18fdf01277091d2f23266b8f4
  upgradeable: 'no'
  admin: '0x3a02430d1740fff57c7cd10a51e97acc0c77b34c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateAuthorizer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  file: contracts/TokenConversionManager.sol
  line: 95
  has: address signAddress = ecrecover(message, v, r, s);
  says: conversionOut recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  file: contracts/TokenConversionManager.sol
  line: 96
  has: require(signAddress == conversionAuthorizer, "Invalid request or signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  file: contracts/TokenConversionManager.sol
  line: 53
  has: function updateAuthorizer
  says: updateAuthorizer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  fn: conversionAuthorizer()(address)
  is: '0xe3d21a2bd6890aaafc0ce34cbc52f9e1e7e724af'
  says: The signer it keeps in storage is 0xe3d21a2bd6890aaafc0ce34cbc52f9e1e7e724af at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0xe3d21a2bd6890aaafc0ce34cbc52f9e1e7e724af'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: limits-condition
  source: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  file: contracts/TokenConversionManager.sol
  line: 38
  has: require(amount >= perTxnMinAmount && amount <= perTxnMaxAmount, "Violates conversion limits");
  says: checkLimits reverts unless the amount lies between perTxnMinAmount and perTxnMaxAmount
  for:
  - what
  - evidence-1
  - notes
- id: limits-on-out
  source: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  file: contracts/TokenConversionManager.sol
  line: 84
  has: function conversionOut(uint256 amount, bytes32 conversionId, uint8 v, bytes32 r, bytes32 s) external checkLimits(amount) nonReentrant {
  says: conversionOut runs checkLimits before it recovers the signature
  for:
  - what
  - evidence-1
  - notes
- id: limits-on-in
  source: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  file: contracts/TokenConversionManager.sol
  line: 114
  has: function conversionIn(address to, uint256 amount, bytes32 conversionId, uint8 v, bytes32 r, bytes32 s) external checkLimits(amount) nonReentrant {
  says: conversionIn, the other signed function, runs checkLimits too
  for:
  - what
  - notes
- id: min-now
  call: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  fn: perTxnMinAmount()(uint256)
  is: 0
  says: the per-transaction minimum is 0 at the block
  for:
  - what
  - evidence-3
  - notes
- id: max-now
  call: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  fn: perTxnMaxAmount()(uint256)
  is: 0
  says: the per-transaction maximum is 0 at the block, so no positive amount passes checkLimits
  for:
  - what
  - evidence-3
  - notes
- id: limits-setter
  source: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  file: contracts/TokenConversionManager.sol
  line: 64
  has: function updateConfigurations(uint256 _perTxnMinAmount, uint256 _perTxnMaxAmount, uint256 _maxSupply) external onlyOwner {
  says: the owner can set the limits and the supply cap
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637'
  fn: owner()(address)
  is: '0x3a02430d1740fff57c7cd10a51e97acc0c77b34c'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-code
  code: '0x3a02430d1740fff57c7cd10a51e97acc0c77b34c'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - notes
- id: owner-live
  nonce: '0x3a02430d1740fff57c7cd10a51e97acc0c77b34c'
  min: 1
  says: the owner's account has sent transactions, so it can set the limits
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
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: conversionOut/conversionIn ecrecover against stored conversionAuthorizer (lines 95-96), no 1271 selector; owner-only updateAuthorizer (l.53)/updateConfigurations (l.64); limits 0 on node"
  claims: "2850df7fe38dac6e69787d40981d7bf4c2cd0fb002272cdf934a3abc9b401813"
related: []
---

## What happens

TokenConversionManager checks the stored signer's ECDSA signature for conversions, but they are shut at the block: both per-transaction limits are 0, so no positive amount passes. The owner can set new limits; then a signer that takes real code breaks them. EIP-7702 delegations still work.

## Evidence

- [conversionOut](https://etherscan.io/address/0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637#code) requires the amount within the per-transaction limits, then recovers the signature with ECDSA against the stored signer.
- [updateConfigurations and updateAuthorizer](https://etherscan.io/address/0x0e91cca219fcf72100f8c59c5bcbe7f0dc9f7637#code) set the limits and replace the signer; only the owner can call them.
- Both limits are 0 at the block; the owner is [0x3a02…b34c](https://etherscan.io/address/0x3a02430d1740fff57c7cd10a51e97acc0c77b34c), an account without code.

## Reviewer notes

### Mechanism

conversionOut (contracts/TokenConversionManager.sol, line 84) recovers a signer on line 95 and tests it on line 96 against the signer it keeps in storage (conversionAuthorizer() returns 0xe3d21a2bd6890aaafc0ce34cbc52f9e1e7e724af). Neither isValidSignature selector is in the code, so that account is never asked. updateAuthorizer (contracts/TokenConversionManager.sol, line 53) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: conversionOut and conversionIn (lines 84 and 114) run checkLimits, which requires perTxnMinAmount <= amount <= perTxnMaxAmount (line 38), and both limits are 0 at the block, so only a zero amount passes, which the signer does not sign. The owner, an account without code that has sent transactions, can set limits with updateConfigurations (line 64); the path is not closed for good. No signature recovery by this address is on record; 0 transactions called it in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states the zero per-transaction limits and the owner's way to set them; migration notice and rating stand.
