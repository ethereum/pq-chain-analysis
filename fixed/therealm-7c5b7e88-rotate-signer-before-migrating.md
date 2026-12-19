---
id: therealm-7c5b7e88-rotate-signer-before-migrating
format: 2
title: 'TheRealm: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'preSaleIsActive is off. If the owner turns it on, a signer with real code breaks presaleMint; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450'
  name: TheRealm
  code: verified
  code_url: https://etherscan.io/address/0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450#code
  copies: 1
  upgradeable: 'no'
  admin: '0xca0108c1b42737d2c4c87eedac61f927cc9219d1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450'
  file: home/paras/the-realm/contracts/TheRealm.sol
  line: 170
  has: require(_signerAddress == hashAddress(msg.sender).toEthSignedMessageHash().recover(signature), "Invalid signat
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450'
  file: home/paras/the-realm/contracts/TheRealm.sol
  line: 106
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9da855ae60135e2e81e73162f3ec071704cb9575'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450'
  file: home/paras/the-realm/contracts/TheRealm.sol
  line: 166
  has: 'require(preSaleIsActive, "Pre-sale not live");'
  says: 'presaleMint requires preSaleIsActive before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state
  call: '0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450'
  fn: 'preSaleIsActive()(bool)'
  is: false
  says: 'preSaleIsActive is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450'
  file: home/paras/the-realm/contracts/TheRealm.sol
  line: 140
  has: 'function flipPreSaleState() public onlyOwner {'
  says: 'Only the owner can turn preSaleIsActive back on with flipPreSaleState'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450'
  fn: 'owner()(address)'
  is: '0xca0108c1b42737d2c4c87eedac61f927cc9219d1'
  says: 'The owner can turn the switch on and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xca0108c1b42737d2c4c87eedac61f927cc9219d1'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xca0108c1b42737d2c4c87eedac61f927cc9219d1'
  min: 1
  says: 'The owner has sent transactions, so its key can still call flipPreSaleState'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint needs preSaleIsActive (false at block); owner's flipPreSaleState reopens, setSignerAddress (line 106) rotates; no 1271"
  claims: "6f72f7b895cbf168d504cc19e2547bebb1d724d5564eb8b3a41714c37d671b5b"
related: []
---

## What happens

TheRealm's presaleMint is dormant: preSaleIsActive is off. The owner can turn it on with flipPreSaleState; then calls need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [presaleMint](https://etherscan.io/address/0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450#code) requires preSaleIsActive, then checks an ECDSA signature against the stored signer.
- [flipPreSaleState](https://etherscan.io/address/0x7c5b7e883ed82ea883d0f38da7c2fbab8c62c450#code) turns preSaleIsActive back on; only the owner can call it.
- preSaleIsActive is off at the block; the owner is [0xca01…19d1](https://etherscan.io/address/0xca0108c1b42737d2c4c87eedac61f927cc9219d1), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

presaleMint (home/paras/the-realm/contracts/TheRealm.sol, line 165) recovers a signer on line 170 and tests it on line 170 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (home/paras/the-realm/contracts/TheRealm.sol, line 106) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleIsActive is off at the block and presaleMint (line 166) requires it. The owner, an account without code that has sent transactions, can turn it on with flipPreSaleState (line 140); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states preSaleIsActive off at the block and how it reopens; migration notice and rating stand.
