---
id: homie-8ab8c42b-rotate-signer-before-migrating
format: 2
title: 'Homie: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Sold out at its cap of 1,888. If the owner raises it, a signer with real code breaks the sale; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  name: Homie
  code: verified
  code_url: https://etherscan.io/address/0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe0c8c5dc83df3f215516259a380bc756321b1842'
value:
  usd: 50
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  file: Homie.sol
  line: 132
  has: address recovered = hash.toEthSignedMessageHash().recover(signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  file: Homie.sol
  line: 133
  has: require(recovered == signer, 'Invalid signature.');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  file: Homie.sol
  line: 185
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  fn: signer()(address)
  is: '0x5f56e5ade609d0869351bd43b768568bc690c6f9'
  says: The signer it keeps in storage is 0x5f56e5ade609d0869351bd43b768568bc690c6f9 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5f56e5ade609d0869351bd43b768568bc690c6f9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply-condition
  source: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  file: Homie.sol
  line: 80
  has: "require(_totalMinted() + quantity <= maxSupply, 'Out of stock!');"
  says: Every mint, the signed one included, must stay within maxSupply
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: max-supply
  call: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  fn: maxSupply()(uint16)
  is: '1888'
  says: The cap is 1,888 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply
  call: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  fn: totalSupply()(uint256)
  is: '1888'
  says: 1,888 tokens exist at the block, so the minted count has reached the cap
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-setter
  source: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  file: Homie.sol
  lines:
  - 172
  - 174
  has: maxSupply = value;
  says: The owner can raise the cap while it is not locked
  for:
  - what
  - action
  - evidence-2
  - notes
- id: supply-unlocked
  call: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  fn: maxSupplyLocked()(bool)
  is: 'false'
  says: The cap is not locked at the block
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f'
  fn: owner()(address)
  is: '0xe0c8c5dc83df3f215516259a380bc756321b1842'
  says: The owner can raise the cap and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xe0c8c5dc83df3f215516259a380bc756321b1842'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xe0c8c5dc83df3f215516259a380bc756321b1842'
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
  note: "tools/verify_card.py, another model, from --prepare: totalSupply 1888 = maxSupply 1888, unlocked setMaxSupply and setSigner onlyOwner; signer EOA checked at Homie.sol:133, no 1271"
  claims: "e704a032a13e675f7d60e8e0a8dc0f2e81f47045e30b88d693ce534efd17cb47"
related: []
---

## What happens

Homie's signed sale is dormant: 1,888 tokens exist and the cap is 1,888. The owner can raise the cap; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f#code) checks an ECDSA signature against the stored signer in the signed sale states, and every mint must stay within the cap.
- [setMaxSupply and setSigner](https://etherscan.io/address/0x8ab8c42bf87ef3deaa33d2efebdc1e6d675ae32f#code) raise the cap (not locked) and replace the signer; only the owner can call them.
- 1,888 tokens exist and the cap is 1,888; the owner is [0xe0c8…1842](https://etherscan.io/address/0xe0c8c5dc83df3f215516259a380bc756321b1842), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (Homie.sol, line 130) recovers a signer on line 132 and tests it on line 133 against the signer it keeps in storage (signer() returns 0x5f56e5ade609d0869351bd43b768568bc690c6f9). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Homie.sol, line 185) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signature path is dormant: mint is the only function that recovers, and 1,888 tokens exist against a cap of 1,888; the owner (no code, 117 transactions) can raise the cap with setMaxSupply, which is not locked.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the cap reached (1,888 of 1,888) and how it reopens; migration notice and rating stand.
