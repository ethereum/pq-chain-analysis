---
id: lifesajoke-6cb26df0-rotate-signer-before-migrating
format: 2
title: 'LifesAJoke: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhiteListMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cb26df0c825fece867a84658f87b0ecbcea72f6'
  name: LifesAJoke
  code: verified
  code_url: https://etherscan.io/address/0x6cb26df0c825fece867a84658f87b0ecbcea72f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff115304ae04c9405d831b5a636d57f258d85a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x6cb26df0c825fece867a84658f87b0ecbcea72f6'
  file: LifesAJoke.sol
  line: 1687
  has: '|| !hasRole(_MINTER_ROLE, ECDSA.recover('
  says: whiteListMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6cb26df0c825fece867a84658f87b0ecbcea72f6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6cb26df0c825fece867a84658f87b0ecbcea72f6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x6cb26df0c825fece867a84658f87b0ecbcea72f6'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x03d25d148bcb7684769919eacfccfb4b6ed5569e'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x6cb26df0c825fece867a84658f87b0ecbcea72f6'
  file: 'LifesAJoke.sol'
  lines: [1682, 1688]
  has: 'if (quantity == 0 || !isStartWhiteListSale || (quantity + minted[recipient]) > maxPerWallet || (quantity * mintPrice) > msg.value || (totalSupply() + quantity) > MAX_SUPPLY || !hasRole(_MINTER_ROLE, ECDSA.recover('
  says: 'whiteListMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x6cb26df0c825fece867a84658f87b0ecbcea72f6'
  fn: 'isStartWhiteListSale()(bool)'
  is: false
  says: 'isStartWhiteListSale at the block: whiteListMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x6cb26df0c825fece867a84658f87b0ecbcea72f6'
  file: 'LifesAJoke.sol'
  lines: [1729, 1731]
  has: 'function setPausesStates(bool _isStartPublicSale,bool _isStartWhiteListSale) external onlyOwner { isStartPublicSale = _isStartPublicSale; isStartWhiteListSale = _isStartWhiteListSale;'
  says: 'the owner can turn it on with setPausesStates'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x6cb26df0c825fece867a84658f87b0ecbcea72f6'
  fn: 'owner()(address)'
  is: '0xff115304ae04c9405d831b5a636d57f258d85a27'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whiteListMint is shut at the block (isStartWhiteListSale() read; LifesAJoke.sol:1682); the owner can reopen it with setPausesStates (line 1729); recovery against the signer, no 1271 selector."
  claims: "0b870b62c662d96bb844c3cfe1528e52b3cf13661e82b61762b3b2d85e8eb62f"
related: []
---

## What happens

LifesAJoke's whiteListMint checks the stored signer's ECDSA signature, and at the block whiteListMint is shut: isStartWhiteListSale is off. The owner can turn it on; then a signer that takes real code breaks whiteListMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whiteListMint](https://etherscan.io/address/0x6cb26df0c825fece867a84658f87b0ecbcea72f6#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- At the block isStartWhiteListSale is off; the owner can turn it on with [setPausesStates](https://etherscan.io/address/0x6cb26df0c825fece867a84658f87b0ecbcea72f6#code).
- The address recovered in its latest signature check on record is [0x03d2…569e](https://etherscan.io/address/0x03d25d148bcb7684769919eacfccfb4b6ed5569e), an account without code.

## Reviewer notes

### Mechanism

whiteListMint (LifesAJoke.sol, line 1677) recovers a signer on line 1687 and tests it on line 1687 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isStartWhiteListSale() is false at the block, so whiteListMint reverts (line 1682). The owner, an account without code that has sent transactions, can turn it on with setPausesStates (line 1729); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
