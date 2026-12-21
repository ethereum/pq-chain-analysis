---
id: whowhostreehouse-c43a7d62-rotate-signer-before-migrating
format: 2
title: 'WhoWhosTreeHouse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Presale mint is shut at the block (sale closed). The owner can reopen it; then a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc43a7d62db13573315492f466f33b61ecee75081'
  name: WhoWhosTreeHouse
  code: verified
  code_url: https://etherscan.io/address/0xc43a7d62db13573315492f466f33b61ecee75081#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa647c9e171ba7a0eef5bf525c6fd08b5ba4bf8db'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc43a7d62db13573315492f466f33b61ecee75081'
  file: src/SignedMinting.sol
  line: 37
  has: address _signer = messageHash.recover(signature);
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc43a7d62db13573315492f466f33b61ecee75081'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc43a7d62db13573315492f466f33b61ecee75081'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc43a7d62db13573315492f466f33b61ecee75081'
  file: src/SignedMinting.sol
  line: 38
  has: return mintingSigner == _signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc43a7d62db13573315492f466f33b61ecee75081'
  file: src/WhoWhosTreeHouse.sol
  line: 113
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xc43a7d62db13573315492f466f33b61ecee75081'
  fn: mintingSigner()(address)
  is: '0x1b4137a3f2955fe3a6c278c1c4c0496aa4d96dfc'
  says: The signer it keeps in storage is 0x1b4137a3f2955fe3a6c278c1c4c0496aa4d96dfc at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0x1b4137a3f2955fe3a6c278c1c4c0496aa4d96dfc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: state-condition
  source: '0xc43a7d62db13573315492f466f33b61ecee75081'
  file: src/WhoWhosTreeHouse.sol
  lines:
  - 95
  - 98
  has: 'require( saleState == SaleState.PUBLIC || (saleState == SaleState.PRESALE && validateSignature(_signature, _to))'
  says: mint checks the signature only while saleState is PRESALE; with CLOSED it reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-now
  call: '0xc43a7d62db13573315492f466f33b61ecee75081'
  fn: saleState()(uint8)
  is: 0
  says: saleState is CLOSED (0) at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: state-setter
  source: '0xc43a7d62db13573315492f466f33b61ecee75081'
  file: src/WhoWhosTreeHouse.sol
  lines:
  - 164
  - 166
  has: 'function setSaleState(SaleState _saleState) public onlyAuthorized { require(preminted); saleState = _saleState;'
  says: setSaleState sets the sale state, once the premint is done
  for:
  - what
  - evidence-2
  - notes
- id: authorized
  source: '0xc43a7d62db13573315492f466f33b61ecee75081'
  file: src/WhoWhosTreeHouse.sol
  lines:
  - 223
  - 225
  has: 'require( _msgSender() == owner() || _msgSender() == developer, "Unauthorized"'
  says: only the owner or the developer passes onlyAuthorized
  for:
  - what
  - evidence-2
  - notes
- id: preminted
  call: '0xc43a7d62db13573315492f466f33b61ecee75081'
  fn: preminted()(bool)
  is: true
  says: the premint is done, so setSaleState can run
  for:
  - what
  - notes
- id: supply-now
  call: '0xc43a7d62db13573315492f466f33b61ecee75081'
  fn: totalSupply()(uint256)
  is: 1764
  says: 1,764 of the 7,777 maximum exist at the block, so a reopened presale has supply left
  for:
  - what
  - notes
- id: owner
  call: '0xc43a7d62db13573315492f466f33b61ecee75081'
  fn: owner()(address)
  is: '0xa647c9e171ba7a0eef5bf525c6fd08b5ba4bf8db'
  says: the owner at the block
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0xa647c9e171ba7a0eef5bf525c6fd08b5ba4bf8db'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xa647c9e171ba7a0eef5bf525c6fd08b5ba4bf8db'
  min: 1
  says: the owner's account has sent transactions, so it can reopen the presale
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: mint checks mintingSigner's ECDSA signature only in PRESALE (WhoWhosTreeHouse.sol:95-98, SignedMinting.sol:37-38); saleState 0, owner/developer can reopen via setSaleState:164; setMintSigner:113 rotates"
  claims: "84cbf6cc09ed1cee5f46ce4071828b29c9675c33791a2933bddc9d03dc2b05be"
related: []
---

## What happens

WhoWhosTreeHouse checks the stored signer's ECDSA signature for presale mints, but the path is shut at the block: the sale state is closed. The owner or developer can set it to presale again; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0xc43a7d62db13573315492f466f33b61ecee75081#code) checks the stored signer's ECDSA signature only in the presale state; setMintSigner replaces the signer.
- [setSaleState](https://etherscan.io/address/0xc43a7d62db13573315492f466f33b61ecee75081#code) changes the sale state; only the owner or the developer can call it.
- The sale state is closed at the block; the owner is [0xa647…f8db](https://etherscan.io/address/0xa647c9e171ba7a0eef5bf525c6fd08b5ba4bf8db), an account without code.

## Reviewer notes

### Mechanism

validateSignature (src/SignedMinting.sol, line 31) recovers a signer on line 37 and tests it on line 38 against the signer it keeps in storage (mintingSigner() returns 0x1b4137a3f2955fe3a6c278c1c4c0496aa4d96dfc). Neither isValidSignature selector is in the code, so that account is never asked. _setMintingSigner (src/SignedMinting.sol, line 19) writes it, called by setMintSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint (WhoWhosTreeHouse.sol line 90) checks the signature only when saleState is PRESALE (lines 95-98), and saleState() is 0 (CLOSED) at the block. The owner, an account without code that has sent transactions, or the developer (0xf26f…f9c9) can set PRESALE with setSaleState (line 164); preminted is true, so its require passes. Supply is 1,764 of 7,777. The path is not closed for good. In the PUBLIC state no signature is checked.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the closed sale state and that the owner or developer can reopen the presale; migration notice and rating stand.
