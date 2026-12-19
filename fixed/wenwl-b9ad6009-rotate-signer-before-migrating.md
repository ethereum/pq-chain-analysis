---
id: wenwl-b9ad6009-rotate-signer-before-migrating
format: 2
title: 'WenWL: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut at the block (public sale off). The owner can reopen it; then a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9ad60090c283359f94797e88152ace1f28182d6'
  name: WenWL
  code: verified
  code_url: https://etherscan.io/address/0xb9ad60090c283359f94797e88152ace1f28182d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x096f693ca5493f3361961ec28ee071c8b3dbdf54'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb9ad60090c283359f94797e88152ace1f28182d6'
  file: contracts/WenWL.sol
  line: 139
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb9ad60090c283359f94797e88152ace1f28182d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb9ad60090c283359f94797e88152ace1f28182d6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb9ad60090c283359f94797e88152ace1f28182d6'
  file: contracts/WenWL.sol
  line: 134
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-condition
  source: '0xb9ad60090c283359f94797e88152ace1f28182d6'
  file: contracts/WenWL.sol
  line: 45
  has: require(RUBYPUBLIC_IS_ACTIVE, "RUBY_PUBLIC_MINT_IS_NOT_YET_ACTIVE");
  says: the public mint, the only function that checks the signature, reverts unless the public sale flag is on
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-now
  call: '0xb9ad60090c283359f94797e88152ace1f28182d6'
  fn: RUBYPUBLIC_IS_ACTIVE()(bool)
  is: false
  says: the public sale flag is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-setter
  source: '0xb9ad60090c283359f94797e88152ace1f28182d6'
  file: contracts/WenWL.sol
  lines:
  - 108
  - 109
  has: function setRubyPublicSaleStatus() external onlyOwner { RUBYPUBLIC_IS_ACTIVE = !RUBYPUBLIC_IS_ACTIVE;
  says: the owner can switch the public sale flag back on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xb9ad60090c283359f94797e88152ace1f28182d6'
  fn: owner()(address)
  is: '0x096f693ca5493f3361961ec28ee071c8b3dbdf54'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x096f693ca5493f3361961ec28ee071c8b3dbdf54'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x096f693ca5493f3361961ec28ee071c8b3dbdf54'
  min: 1
  says: the owner's account has sent transactions, so it can switch the sale back on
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
  note: "tools/verify_card.py, another model, from --prepare: mintRubyPublic (WenWL.sol:69-72) gates on RUBYPUBLIC_IS_ACTIVE (false at block) and ECDSA.recover == signer (l.139); owner-only toggle (l.108) and setSigner (l.134) exist"
  claims: "13543f627f4b1afb502f40f2a41ba3eff620b36ef509af08bf105a7b626a5f06"
related: []
---

## What happens

WenWL checks the stored signer's ECDSA signature for public mints, but that mint is shut at the block: the public sale is switched off. The owner can switch it back on; then a signer that takes real code breaks mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintRubyPublic](https://etherscan.io/address/0xb9ad60090c283359f94797e88152ace1f28182d6#code) requires the public sale to be on, then recovers the signature with ECDSA and accepts only the stored signer.
- [setRubyPublicSaleStatus and setSigner](https://etherscan.io/address/0xb9ad60090c283359f94797e88152ace1f28182d6#code) switch the public sale and replace the signer; only the owner can call them.
- The public sale is off at the block; the owner is [0x096f…df54](https://etherscan.io/address/0x096f693ca5493f3361961ec28ee071c8b3dbdf54), an account without code.

## Reviewer notes

### Mechanism

isAuthorized (contracts/WenWL.sol, line 138) recovers a signer on line 139 and tests it on line 139 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/WenWL.sol, line 134) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintRubyPublic requires RUBYPUBLIC_IS_ACTIVE (line 45), which is false at the block; supply (139 of 643) does not stop it. The owner, an account without code that has sent transactions, can switch the flag back on with setRubyPublicSaleStatus (line 108); the path is not closed for good.
- Ruled out: No signature recovery by this address is on record; 1 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the public sale switched off and the owner's way to switch it back on; migration notice and rating stand.
