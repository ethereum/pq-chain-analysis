---
id: candy-ee35e2db-rotate-signer-before-migrating
format: 2
title: 'Candy: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The airdrop is off. If the owner turns it on, a signer with real code breaks signed airdrop claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee35e2db18cd206539ed2c9becf4fe27e6c888f6'
  name: Candy
  code: verified
  code_url: https://etherscan.io/address/0xee35e2db18cd206539ed2c9becf4fe27e6c888f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5923bcbcbf5332911045b92374b8c60d62a88618'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xee35e2db18cd206539ed2c9becf4fe27e6c888f6'
  file: Candy.sol
  line: 175
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xee35e2db18cd206539ed2c9becf4fe27e6c888f6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xee35e2db18cd206539ed2c9becf4fe27e6c888f6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xee35e2db18cd206539ed2c9becf4fe27e6c888f6'
  file: Candy.sol
  line: 170
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xee35e2db18cd206539ed2c9becf4fe27e6c888f6'
  file: 'Candy.sol'
  line: 45
  has: 'require(airdropLive, "CLAIMING_IS_NOT_YET_ACTIVE");'
  says: 'airDrop, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xee35e2db18cd206539ed2c9becf4fe27e6c888f6'
  fn: 'airdropLive()(bool)'
  is: false
  says: 'At the block airdropLive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xee35e2db18cd206539ed2c9becf4fe27e6c888f6'
  file: 'Candy.sol'
  lines:
  - 64
  - 65
  has: 'function toggleAirdrop() external onlyOwner {'
  says: 'The owner can turn it on with toggleAirdrop'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xee35e2db18cd206539ed2c9becf4fe27e6c888f6'
  fn: 'owner()(address)'
  is: '0x5923bcbcbf5332911045b92374b8c60d62a88618'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isAuthorized (Candy.sol:175) compares ECDSA.recover with the stored signer and has no 1271 selector; owner-only setSigner (line 170) is callable by the owner, an account with no code (nonce 3)."
  claims: "0b8a329f55d4fe9c97c393ff3671cff961446c01d37a3ff3639ef253f0a82a91"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: airDrop, the signed entry, reverts unless this guard holds; At the block airdropLive() is false, so the guard fails; The owner can turn it on with toggleAirdrop; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "efdd0ea624c2d15afa13562e23874e25aabf988c97b9404566d732f553bdd5ca"
related: []
---

## What happens

Candy checks the signer's ECDSA signature for signed airdrop claims, but the airdrop is off. The owner can turn it on; then a signer that takes real code breaks signed airdrop claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isAuthorized](https://etherscan.io/address/0xee35e2db18cd206539ed2c9becf4fe27e6c888f6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and toggleAirdrop](https://etherscan.io/address/0xee35e2db18cd206539ed2c9becf4fe27e6c888f6#code) change the signer and turn the airdrop on, which is off; only the owner can call them.

## Reviewer notes

### Mechanism

isAuthorized (Candy.sol, line 174) recovers a signer on line 175 and tests it on line 175 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Candy.sol, line 170) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: airdropLive() is false, so airDrop, the signed entry, reverts at line 45. The owner, an account without code that has sent transactions, can turn it on with toggleAirdrop (line 64); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
