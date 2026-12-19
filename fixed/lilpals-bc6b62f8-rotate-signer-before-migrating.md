---
id: lilpals-bc6b62f8-rotate-signer-before-migrating
format: 2
title: 'LILPALS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both signed sales are phase-mismatched (saleConfig Public, whiteListConfig Paused); owner reopens.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  name: LILPALS
  code: verified
  code_url: https://etherscan.io/address/0xbc6b62f8a695aafc4f1965067ea981f8bc47924b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc3881f3dca26af4584ba1e07a43d6df80ee33e7f'
value:
  usd: 16
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  file: contracts/LILPALS.sol
  line: 161
  has: return (_recover(hash, signature) == signerAddress);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  file: contracts/LILPALS.sol
  line: 60
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: white-phase
  call: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  fn: whiteListConfig()(uint64,uint64,uint64,uint8)
  is: [0, 0, 0, 0]
  says: whiteListConfig.phase is Paused (0) at the block
  for:
  - what
  - evidence-1
  - evidence-3
  - justification
  - notes
- id: allow-phase
  call: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  fn: saleConfig()(uint64,uint64,uint64,uint8)
  is: [1654586331, 3000000000000000, 5, 3]
  says: saleConfig.phase is Public (3) at the block, not AllowList
  for:
  - what
  - evidence-1
  - evidence-3
  - justification
  - notes
- id: white-check
  source: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  file: contracts/LILPALS.sol
  lines: [82, 84]
  has: 'whiteListConfig.phase == phase && block.timestamp >= whiteListConfig.startTimestamp, "Sale phase mismatch."'
  says: whiteListAdopt's isAtSalePhaseWhite requires whiteListConfig.phase to equal WhiteList, before the signature check
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: allow-check
  source: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  file: contracts/LILPALS.sol
  lines: [71, 73]
  has: 'saleConfig.phase == phase && block.timestamp >= saleConfig.startTimestamp, "Sale phase mismatch."'
  says: allowListAdopt's isAtSalePhase requires saleConfig.phase to equal AllowList, before the signature check
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: white-setter
  source: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  file: contracts/LILPALS.sol
  line: 293
  has: 'function startWhiteListSale(uint64 price,uint64 startTime, uint64 maxMint)'
  says: The owner can open the WhiteList sale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: allow-setter
  source: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  file: contracts/LILPALS.sol
  line: 273
  has: 'function startAllowlistSale('
  says: The owner can open the AllowList sale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-call
  call: '0xbc6b62f8a695aafc4f1965067ea981f8bc47924b'
  fn: owner()(address)
  is: '0xc3881f3dca26af4584ba1e07a43d6df80ee33e7f'
  says: The owner can reopen either sale
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xc3881f3dca26af4584ba1e07a43d6df80ee33e7f'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xc3881f3dca26af4584ba1e07a43d6df80ee33e7f'
  min: 12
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
  note: "tools/verify_card.py, another model, from --prepare: whiteListConfig phase 0, saleConfig phase 3 (node); both signed mints gate on phase before _verify (LILPALS.sol:161, only recover); start*Sale onlyOwner"
  claims: "c153ee50f1873dcba065bb345ba19590357b7641991992e34806a3bef4235fb9"
related: []
---

## What happens

LILPALS' two signed mints are dormant: whiteListAdopt needs WhiteList phase (it is Paused), and allowListAdopt needs AllowList phase (it is Public). The owner can start either sale; both need the signer's ECDSA signature, refused if that signer takes real code. EIP-7702 delegations keep working.

## Evidence

- [whiteListAdopt and allowListAdopt](https://etherscan.io/address/0xbc6b62f8a695aafc4f1965067ea981f8bc47924b#code) each require their own sale phase active, then check the signature.
- [startWhiteListSale and startAllowlistSale](https://etherscan.io/address/0xbc6b62f8a695aafc4f1965067ea981f8bc47924b#code) open each sale; only the owner can call them.
- whiteListConfig.phase is Paused and saleConfig.phase is Public; the owner is [0xc388…e7f](https://etherscan.io/address/0xc3881f3dca26af4584ba1e07a43d6df80ee33e7f), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/LILPALS.sol, line 156) recovers a signer on line 161 and tests it on line 161 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/LILPALS.sol, line 60) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whiteListConfig.phase (read via whiteListConfig()) is Paused, so isAtSalePhaseWhite(WhiteList) in whiteListAdopt (line 180) always reverts; saleConfig.phase is Public, so isAtSalePhase(AllowList) in allowListAdopt (line 205) always reverts. The owner, an account without code with 12 transactions sent, can call startWhiteListSale (line 293) or startAllowlistSale (line 273) to reopen either; the paths are not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states both whiteListAdopt and allowListAdopt phase-mismatched, and the owner's start…Sale setters that reopen them; migration notice and rating stand.
