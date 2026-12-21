---
id: whitesandsparcelpasspresaleminter-692883f2-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Presale is shut (window over, supply full). The pass owner can reopen it; then a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x692883f2e58359fa4019164b809fcf8646100c71'
  name: WhiteSandsParcelPassPresaleMinter
  code: verified
  code_url: https://etherscan.io/address/0x692883f2e58359fa4019164b809fcf8646100c71#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf915598272aa22d72477a46d3eee721cf3a95c91'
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
  source: '0x692883f2e58359fa4019164b809fcf8646100c71'
  file: WhiteSandsParcelPassPresaleMinter.sol
  line: 584
  has: return hash.toEthSignedMessageHash().recover(signature) == signer;
  says: _verifySignerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x692883f2e58359fa4019164b809fcf8646100c71'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x692883f2e58359fa4019164b809fcf8646100c71'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x692883f2e58359fa4019164b809fcf8646100c71'
  file: WhiteSandsParcelPassPresaleMinter.sol
  line: 543
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: forward
  source: '0x692883f2e58359fa4019164b809fcf8646100c71'
  file: WhiteSandsParcelPassPresaleMinter.sol
  line: 564
  has: 'whiteSandsParcelPass.mintPresale{value: cost}(1, 1, _signature);'
  says: mintPresale mints through the parcel pass contract's presale function
  for:
  - what
  - evidence-1
  - notes
- id: pass-address
  call: '0x692883f2e58359fa4019164b809fcf8646100c71'
  fn: whiteSandsParcelPass()(address)
  is: '0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad'
  says: the parcel pass contract it mints through
  for:
  - what
  - evidence-2
  - notes
- id: window-condition
  source: '0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad'
  file: contracts/parcelpass/WhiteSandsParcelPass.sol
  line: 96
  has: 'require(block.timestamp < state.presaleEnd, "Presale has closed");'
  says: the pass contract's presale mint reverts once presaleEnd has passed
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: window-now
  call: '0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad'
  fn: getSaleStart()(uint64)
  is: 1647884029
  says: presaleEnd is 1647884029, long before the block's timestamp 1794969479
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-condition
  source: '0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad'
  file: contracts/parcelpass/WhiteSandsParcelPass.sol
  line: 142
  has: 'require(state.totalSupply + count <= state.supplyLimit, "mint: not enough supply");'
  says: a mint reverts unless the supply plus the count stays within supplyLimit
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: supply-now
  call: '0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad'
  fn: totalSupply()(uint256)
  is: 3000
  says: 3,000 passes exist at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: limit-now
  call: '0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad'
  fn: getTokenSupplyLimit()(uint32)
  is: 3000
  says: the supply limit is 3,000 at the block, so no mint fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-setter
  source: '0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad'
  file: contracts/parcelpass/WhiteSandsParcelPass.sol
  lines:
  - 165
  - 167
  has: 'function setPresaleDetails(uint64 startTime, uint64 durationInHours) external onlyUnlocked { state.presaleStart = startTime; state.presaleEnd = startTime + (durationInHours * 1 hours);'
  says: setPresaleDetails sets a new presale window
  for:
  - what
  - evidence-2
  - notes
- id: limit-setter
  source: '0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad'
  file: contracts/parcelpass/WhiteSandsParcelPass.sol
  lines:
  - 194
  - 195
  has: 'function setTokenSupplyLimit(uint32 limit) external onlyUnlocked { state.supplyLimit = limit;'
  says: setTokenSupplyLimit raises the supply limit
  for:
  - what
  - evidence-2
  - notes
- id: owner-passes
  source: '0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad'
  file: contracts/common/DeveloperAccessControl.sol
  lines:
  - 34
  - 36
  has: 'modifier onlyUnlocked() { if (_msgSender() != owner()) { require(!locked, "DeveloperAccessControl: developer access is locked");'
  says: the owner passes onlyUnlocked even when the contract is locked
  for:
  - what
  - evidence-2
  - notes
- id: pass-owner
  call: '0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad'
  fn: owner()(address)
  is: '0x814858ad31778589a2049b3399963fb3ba942c76'
  says: the pass contract's owner at the block
  for:
  - what
  - evidence-3
  - notes
- id: pass-owner-code
  code: '0x814858ad31778589a2049b3399963fb3ba942c76'
  is: empty
  says: that owner is an account without code
  for:
  - evidence-3
  - notes
- id: pass-owner-live
  nonce: '0x814858ad31778589a2049b3399963fb3ba942c76'
  min: 1
  says: that owner's account has sent transactions, so it can reopen the presale
  for:
  - what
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
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale checks signer via ECDSA recover (line 584), no 1271; setSigner (line 543) rotates it; pass presale shut (getSaleStart returns presaleEnd, past; supply 3000/3000), owner can reopen"
  claims: "8bd4146e0b347afe8728b01d48c8c04e8bc0cdde051f73b462bcbcdbc6d951be"
related: []
---

## What happens

This contract checks the stored signer's ECDSA signature for presale mints, but the path is shut at the block: the parcel pass contract it mints through has closed its presale window and filled its 3,000 supply. Its owner can reopen both; then a signer with real code breaks mints.

## Evidence

- [mintPresale](https://etherscan.io/address/0x692883f2e58359fa4019164b809fcf8646100c71#code) requires the stored signer's ECDSA signature, then mints through the parcel pass contract; setSigner (owner only) replaces the signer.
- [The parcel pass contract](https://etherscan.io/address/0x7feb477600a03fd6ab1fe451cb3c7836a420f4ad#code) refuses presale mints after presaleEnd or above its supply limit; its owner can reset both.
- At the block presaleEnd is past and supply is 3,000 of 3,000; the pass owner is [0x8148…2c76](https://etherscan.io/address/0x814858ad31778589a2049b3399963fb3ba942c76), an account without code.

## Reviewer notes

### Mechanism

_verifySignerSignature (WhiteSandsParcelPassPresaleMinter.sol, line 583) recovers a signer on line 584 and tests it on line 584 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (WhiteSandsParcelPassPresaleMinter.sol, line 543) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintPresale (line 555) calls the parcel pass contract's mintPresale (line 564), which requires block.timestamp < presaleEnd (WhiteSandsParcelPass.sol line 96) and totalSupply + count <= supplyLimit (line 142). At the block presaleEnd is 1647884029, before the block's timestamp 1794969479, and supply and limit are both 3,000; mintActive is true. The pass owner, an account without code that has sent transactions, can set a new window with setPresaleDetails (line 165) and raise the limit with setTokenSupplyLimit (line 194); onlyUnlocked lets the owner through even when locked. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the closed presale window and full supply of the parcel pass contract and that its owner can reopen both; migration notice and rating stand.
