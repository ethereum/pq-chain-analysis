---
id: mysticwizards-be6a2f59-rotate-signer-before-migrating
format: 2
title: 'MysticWizards: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Presale is off (isPublic is true). If the owner reopens it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  name: MysticWizards
  code: verified
  code_url: https://etherscan.io/address/0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2491bcfb6c05c8596bf35352ca99367aae0aaf9'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the signer with setVerifySigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  file: Hashku.sol
  line: 284
  has: return _messageHash.toEthSignedMessageHash().recover(_signature) == verifySigner;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  file: Hashku.sol
  line: 273
  has: function setVerifySigner
  says: setVerifySigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  fn: verifySigner()(address)
  is: '0x9441ac38201d9249ae2568b5fa4dddd8f6850df7'
  says: The signer it keeps in storage is 0x9441ac38201d9249ae2568b5fa4dddd8f6850df7 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x9441ac38201d9249ae2568b5fa4dddd8f6850df7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  file: MysticWizards.sol
  line: 82
  has: 'require(!isPublic, "is_public");'
  says: The signed shop runs only while the public sale is off, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: public-on
  call: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  fn: isPublic()(bool)
  is: 'true'
  says: The public sale is on at the block, so the signed shop reverts
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: closed-flag
  call: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  fn: isClosed()(bool)
  is: 'false'
  says: The sale is not closed
  for:
  - notes
- id: supply-next
  call: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  fn: nextToken()(uint256)
  is: '752'
  says: 752 tokens minted
  for:
  - notes
- id: supply-max
  call: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  fn: maxTokens()(uint256)
  is: '7777'
  says: The cap is 7,777
  for:
  - notes
- id: public-price
  call: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  fn: price()(uint256)
  is: '60000000000000000'
  says: The public price is 0.06 ETH while the public sale is on
  for:
  - notes
- id: presale-price
  call: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  fn: presalePrice()(uint256)
  is: '50000000000000000'
  says: The presale price is 0.05 ETH
  for:
  - notes
- id: public-setter
  source: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  file: Hashku.sol
  lines:
  - 225
  - 226
  has: 'function setIsPublic(bool _public) external virtual onlyOwner { isPublic = _public;'
  says: The owner can turn the public sale off and the presale back on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7'
  fn: owner()(address)
  is: '0xc2491bcfb6c05c8596bf35352ca99367aae0aaf9'
  says: The owner can reopen the presale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xc2491bcfb6c05c8596bf35352ca99367aae0aaf9'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xc2491bcfb6c05c8596bf35352ca99367aae0aaf9'
  min: 1
  says: The owner's transaction count at the block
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
  note: "tools/verify_card.py, another model, from --prepare: signed shop needs !isPublic (MysticWizards.sol:82), isPublic true; live EOA owner can setIsPublic(false) and setVerifySigner (Hashku.sol:225,273)"
  claims: "824d8fea130d187f7c98e88b634793cb9c24639f08abbc2e91d1aa4489434fa4"
related: []
---

## What happens

MysticWizards's presale shop, its only signed function, is closed while the public sale is on. The owner can reopen the presale; then shop needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [shop(amount, signature)](https://etherscan.io/address/0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7#code) runs only while isPublic is false, then checks an ECDSA signature against the stored signer.
- [setIsPublic and setVerifySigner](https://etherscan.io/address/0xbe6a2f5960b27c7fde12e073d61b962d9c6c3cb7#code) reopen the presale and replace the signer; only the owner can call them.
- isPublic is true at the block; the owner is [0xc249…0af9](https://etherscan.io/address/0xc2491bcfb6c05c8596bf35352ca99367aae0aaf9), an account without code.

## Reviewer notes

### Mechanism

verifySignature (Hashku.sol, line 279) recovers a signer on line 284 and tests it on line 284 against the signer it keeps in storage (verifySigner() returns 0x9441ac38201d9249ae2568b5fa4dddd8f6850df7). Neither isValidSignature selector is in the code, so that account is never asked. setVerifySigner (Hashku.sol, line 273) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPublic() is true and shop(amount, signature) requires !isPublic (MysticWizards.sol line 82); recovery runs only in verifySignature. isClosed is false and supply leaves room (752 of 7,777). The unsigned public shop costs 0.06 ETH against the presale's 0.05 ETH, so it is not the same terms. The owner, an account without code that has sent transactions, can call setIsPublic(false) (Hashku.sol lines 225-226); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale closed while isPublic is true and the owner's setIsPublic to reopen it; migration notice and rating stand.
