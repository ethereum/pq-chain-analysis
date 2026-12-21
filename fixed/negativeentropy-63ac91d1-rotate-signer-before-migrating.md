---
id: negativeentropy-63ac91d1-rotate-signer-before-migrating
format: 2
title: 'NegativeEntropy: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The series is sold out. If the owner raises the cap, a signer with real code breaks mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  name: NegativeEntropy
  code: verified
  code_url: https://etherscan.io/address/0x63ac91d179afb27d0730e781a2461eb14aeee010#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd7b0d9d288e2f958c958bcd328b64812989259c'
value:
  usd: 271
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  file: negative-entropy/NegativeEntropy.sol
  line: 163
  has: return hasRole(MINTER_ROLE, addressFromSignature(seed, tokenURI, account, v, r, s));
  says: _signedByMinter recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xdd7b0d9d288e2f958c958bcd328b64812989259c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  file: 'negative-entropy/NegativeEntropy.sol'
  line: 106
  has: 'require(counter < maxQuantity, "NegativeEntropy: All NFTs have been claimed for this series");'
  says: 'mint, the only signed function, needs the counter below the cap'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap
  call: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  fn: 'maxQuantity()(uint256)'
  is: '101'
  says: 'The cap is 101'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: count
  call: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  fn: 'getTokenCount()(uint256)'
  is: '101'
  says: 'The counter is 101, so the series is sold out at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  file: 'negative-entropy/NegativeEntropy.sol'
  lines:
  - 253
  - 255
  has: 'function setMaxQuantity(uint256 quant) onlyOwner() public { assert(hasRole(MINTER_ROLE, _msgSender())); maxQuantity = quant;'
  says: 'The owner, if it holds the minter role, can raise the cap'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-minter
  call: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  fn: 'hasRole(bytes32,address)(bool)'
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xdd7b0d9d288e2f958c958bcd328b64812989259c'
  is: 'true'
  says: 'The owner holds the minter role'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x63ac91d179afb27d0730e781a2461eb14aeee010'
  fn: 'owner()(address)'
  is: '0xdd7b0d9d288e2f958c958bcd328b64812989259c'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xdd7b0d9d288e2f958c958bcd328b64812989259c'
  is: 'empty'
  says: 'The owner is an account without code'
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xdd7b0d9d288e2f958c958bcd328b64812989259c'
  min: 1
  says: 'The owner has sent transactions'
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
  note: "tools/verify_card.py, another model, from --prepare: _signedByMinter (NegativeEntropy.sol:163) checks MINTER_ROLE via ECDSA, no 1271; counter 101 = cap 101; owner EOA holds minter role, can setMaxQuantity and grantRole"
  claims: "4dc5feb3319911138532ef6c1c8dff0c78eec0f40724dfecd0b594bfa1d432d1"
related: []
---

## What happens

NegativeEntropy's mint, its only signed function, is shut: all 101 tokens of the series are minted. The owner can raise the cap; then mints need a minter's ECDSA signature and fail if that minter takes real code. EIP-7702 delegations still work. The owner can change the minters first.

## Evidence

- [mint](https://etherscan.io/address/0x63ac91d179afb27d0730e781a2461eb14aeee010#code) needs the counter below the cap and recovers the signature with ECDSA against the minter role.
- [setMaxQuantity](https://etherscan.io/address/0x63ac91d179afb27d0730e781a2461eb14aeee010#code) raises the cap; only the owner holding the minter role can call it, and the owner holds it.
- Counter and cap are both 101; the owner is [0xdd7b…259c](https://etherscan.io/address/0xdd7b0d9d288e2f958c958bcd328b64812989259c), an account without code.

## Reviewer notes

### Mechanism

_signedByMinter (negative-entropy/NegativeEntropy.sol, line 155) recovers a signer on line 163 and tests it on line 163 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getTokenCount() and maxQuantity() are both 101 and mint needs counter < maxQuantity (line 106). The owner, an account without code that has sent transactions and holds the minter role, can raise the cap with setMaxQuantity (line 253); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sold-out series (counter equals cap) and the owner's setMaxQuantity that reopens it; migration notice and rating stand.
