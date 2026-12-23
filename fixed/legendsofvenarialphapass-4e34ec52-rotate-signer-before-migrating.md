---
id: legendsofvenarialphapass-4e34ec52-rotate-signer-before-migrating
format: 2
title: 'LegendsOfVenariAlphaPass: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off; the owner can reopen it with flipPresaleState before a signer takes code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e34ec528a663194f4dfe40641e8a3a98abb6e84'
  name: LegendsOfVenariAlphaPass
  code: verified
  code_url: https://etherscan.io/address/0x4e34ec528a663194f4dfe40641e8a3a98abb6e84#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b6121e1ed4a63f003f3a0fee536c6f2976983bf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 31
impact: liveness
action: Replace the signer with setSignVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4e34ec528a663194f4dfe40641e8a3a98abb6e84'
  file: Users/jingsongdu/Documents/lov-smart-contracts/contracts/LegendsOfVenariAlphaPass.sol
  line: 187
  has: ECDSA.recover(message, sig) == signVerifier,
  says: partnerMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4e34ec528a663194f4dfe40641e8a3a98abb6e84'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4e34ec528a663194f4dfe40641e8a3a98abb6e84'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4e34ec528a663194f4dfe40641e8a3a98abb6e84'
  file: Users/jingsongdu/Documents/lov-smart-contracts/contracts/LegendsOfVenariAlphaPass.sol
  line: 127
  has: function setSignVerifier
  says: setSignVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf79e8a0d24cf91ee36c8a7e7db8aa95fbf7d6a8f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0x4e34ec528a663194f4dfe40641e8a3a98abb6e84'
  file: 'Users/jingsongdu/Documents/lov-smart-contracts/contracts/LegendsOfVenariAlphaPass.sol'
  line: 173
  has: 'require(_isPresaleActive, "Presale not active");'
  says: 'partnerMint, the signed entry, requires the presale active'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-closed
  call: '0x4e34ec528a663194f4dfe40641e8a3a98abb6e84'
  fn: 'getPreSaleState()(bool)'
  is: 'False'
  says: 'The presale is off at the block'
  for:
  - what
  - evidence-3
  - notes
- id: presale-setter
  source: '0x4e34ec528a663194f4dfe40641e8a3a98abb6e84'
  file: 'Users/jingsongdu/Documents/lov-smart-contracts/contracts/LegendsOfVenariAlphaPass.sol'
  lines:
  - 271
  - 272
  has: 'function flipPresaleState() external onlyOwner {'
  says: 'The owner can reopen the presale'
  for:
  - what
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: partnerMint needs presale, off; owner 0x8b61..83bf (no code, nonce 575 on node) can flipPresaleState and setSignVerifier"
  claims: "3b0b1ff2ab450176523fcb69930984c7b61b0fa2eb5950281d84fdf356e4fa21"
related: []
---

## What happens

LegendsOfVenariAlphaPass accepts a call to partnerMint only with an ECDSA signature of the signer it keeps in storage. partnerMint also needs the presale active; it is off. The owner can turn it back on and replace the signer first.

## Evidence

- [partnerMint](https://etherscan.io/address/0x4e34ec528a663194f4dfe40641e8a3a98abb6e84#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [flipPresaleState and setSignVerifier](https://etherscan.io/address/0x4e34ec528a663194f4dfe40641e8a3a98abb6e84#code) reopen the presale and replace the signer; only the owner can call them.
- The presale is off; the owner is [0x8b61…83bf](https://etherscan.io/address/0x8b6121e1ed4a63f003f3a0fee536c6f2976983bf), an account without code.

## Reviewer notes

### Mechanism

partnerMint (Users/jingsongdu/Documents/lov-smart-contracts/contracts/LegendsOfVenariAlphaPass.sol, line 168) recovers a signer on line 187 and tests it on line 187 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignVerifier (Users/jingsongdu/Documents/lov-smart-contracts/contracts/LegendsOfVenariAlphaPass.sol, line 127) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getPreSaleState() is false and partnerMint (line 173) needs it true. The owner, an account without code that has sent transactions, can reopen it with flipPresaleState (line 271); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states presale off and owner can reopen and how it reopens; migration notice and rating stand.
