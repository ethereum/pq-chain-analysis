---
id: nanoz-41f2550b-rotate-signer-before-migrating
format: 2
title: 'Nanoz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Sold out. If the owner raises the cap, a signer with real code breaks the private mint; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41f2550b2faafde96218d182091df6e1dab06963'
  name: Nanoz
  code: verified
  code_url: https://etherscan.io/address/0x41f2550b2faafde96218d182091df6e1dab06963#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb258a2289b2bc76f997774757de835547d320f7b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x41f2550b2faafde96218d182091df6e1dab06963'
  file: contracts/ERC721.sol
  line: 114
  has: return keccak256(abi.encodePacked(mintRequest.to,mintRequest.nonce,mintRequest.price,mintRequest.amount)).toEt
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x41f2550b2faafde96218d182091df6e1dab06963'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x41f2550b2faafde96218d182091df6e1dab06963'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x41f2550b2faafde96218d182091df6e1dab06963'
  file: contracts/ERC721.sol
  line: 136
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x41f2550b2faafde96218d182091df6e1dab06963'
  fn: signer()(address)
  is: '0xbe50b30e098a5c17c5f993b832914ba682200c20'
  says: The signer it keeps in storage is 0xbe50b30e098a5c17c5f993b832914ba682200c20 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xbe50b30e098a5c17c5f993b832914ba682200c20'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply-condition
  source: '0x41f2550b2faafde96218d182091df6e1dab06963'
  file: contracts/ERC721.sol
  line: 98
  has: 'require(totalSupply().add(_amount) <= maxSupply, "Out of supply");'
  says: A private mint must keep the supply within maxSupply
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: supply-total
  call: '0x41f2550b2faafde96218d182091df6e1dab06963'
  fn: totalSupply()(uint256)
  is: '2450'
  says: 2,450 tokens exist at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-cap
  call: '0x41f2550b2faafde96218d182091df6e1dab06963'
  fn: maxSupply()(uint256)
  is: '2450'
  says: maxSupply is 2,450 at the block, so no positive amount fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-setter
  source: '0x41f2550b2faafde96218d182091df6e1dab06963'
  file: contracts/ERC721.sol
  lines:
  - 144
  - 145
  has: 'function setMaxSupply(uint256 _maxSupply) external onlyOwner { maxSupply = _maxSupply;'
  says: The owner can raise the cap
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x41f2550b2faafde96218d182091df6e1dab06963'
  fn: owner()(address)
  is: '0xb258a2289b2bc76f997774757de835547d320f7b'
  says: The owner can raise the cap and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xb258a2289b2bc76f997774757de835547d320f7b'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xb258a2289b2bc76f997774757de835547d320f7b'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPrivate's verify (ERC721.sol:114) is the only recover; supply 2450 = cap; live EOA owner can setMaxSupply and setSigner"
  claims: "4d41fcd9b845e3816f41cbc7f295edaac8d33e9ebbc92e1492e4d03e22cf8d96"
related: []
---

## What happens

Nanoz's private mint, the signed function, is dormant: the supply cap of 2,450 is reached. The owner can raise it; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mintPrivate](https://etherscan.io/address/0x41f2550b2faafde96218d182091df6e1dab06963#code) needs the supply to stay within the cap and checks an ECDSA signature against the stored signer.
- [setMaxSupply and setSigner](https://etherscan.io/address/0x41f2550b2faafde96218d182091df6e1dab06963#code) raise the cap and replace the signer; only the owner can call them.
- Supply and cap are both 2,450; the owner is [0xb258…0f7b](https://etherscan.io/address/0xb258a2289b2bc76f997774757de835547d320f7b), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/ERC721.sol, line 113) recovers a signer on line 114 and tests it on line 114 against the signer it keeps in storage (signer() returns 0xbe50b30e098a5c17c5f993b832914ba682200c20). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/ERC721.sol, line 136) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() and maxSupply() are both 2,450, and mintPrivate (line 98) needs a positive amount within the cap. The owner, an account without code that has sent transactions, can raise it with setMaxSupply (line 144); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the reached supply cap of 2,450 and the owner's setMaxSupply that reopens it; migration notice and rating stand.
