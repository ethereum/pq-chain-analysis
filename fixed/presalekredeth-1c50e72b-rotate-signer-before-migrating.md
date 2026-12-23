---
id: presalekredeth-1c50e72b-rotate-signer-before-migrating
format: 2
title: 'PresaleKredEth: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale ended in 2022. If the owner sets new times, a signer with real code breaks purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74'
  name: PresaleKredEth
  code: verified
  code_url: https://etherscan.io/address/0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74#code
  copies: 1
  upgradeable: 'no'
  admin: '0x929ba3345536503dbce86187c3a050e635b62a1e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74'
  file: PresaleKredEth.sol
  line: 63
  has: return recoverSigner(ethSignedMessageHash, _sign) == signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74'
  file: PresaleKredEth.sol
  line: 347
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: end-condition
  source: '0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74'
  file: PresaleKredEth.sol
  line: 228
  has: 'require(block.timestamp < preSaleEndTime, "PreSale: PreSale over");'
  says: buyTokenETH reverts after the presale end time
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: end-condition-token
  source: '0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74'
  file: PresaleKredEth.sol
  line: 267
  has: 'require(block.timestamp < preSaleEndTime, "PreSale: PreSale over");'
  says: buyToken reverts after the presale end time
  for:
  - what
  - evidence-1
  - notes
- id: ended
  call: '0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74'
  fn: preSaleEndTime()(uint256)
  is: 1642350900
  says: The presale ended at 1642350900 (January 2022)
  for:
  - what
  - evidence-3
  - notes
- id: time-setter
  source: '0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74'
  file: PresaleKredEth.sol
  lines:
  - 335
  - 341
  has: function setPublicPreSale(uint256 _startTime, uint256 _endTime) external onlyOwner { preSaleStartTime = _startTime; preSaleEndTime = _endTime;
  says: The owner can set new sale times
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74'
  fn: owner()(address)
  is: '0x929ba3345536503dbce86187c3a050e635b62a1e'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (line 63) ecrecovers and compares only with stored signer, no 1271 selector; changeSigner (line 347) is onlyOwner and owner 0x929b\u2026 is a live EOA"
  claims: "d0d7e1f142de3b995a8cd7bf2ea4c9833e9eaadb34fad878f19fcc1cf5a550cf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both buy functions revert after preSaleEndTime (PresaleKredEth.sol:228, 267), which is 1642350900; the owner can set new times with setPublicPreSale (line 335)."
  claims: "161bb5d0f51b0c7e1a9de7fac4de635c6538d30c85698daf08d0efc9ade064d9"
related: []
---

## What happens

PresaleKredEth checks the stored signer's ECDSA signature on every purchase, and the presale ended in January 2022. The owner can set new sale times; then purchases fail if that signer takes real code. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [buyTokenETH and buyToken](https://etherscan.io/address/0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74#code) check the signature by ECDSA recovery against the stored signer and revert after the presale end time.
- [setPublicPreSale](https://etherscan.io/address/0x1c50e72b9b7a44bf7e63fe7735d67d82c3e4bf74#code) sets new sale times; only the owner can call it.
- The presale ended in January 2022; the owner is [0x929b…2a1e](https://etherscan.io/address/0x929ba3345536503dbce86187c3a050e635b62a1e), an account without code.

## Reviewer notes

### Mechanism

verify (PresaleKredEth.sol, line 48) recovers a signer on line 63 and tests it on line 63 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (PresaleKredEth.sol, line 347) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleEndTime() is 1642350900, so buyTokenETH (line 228) and buyToken (line 267) revert after their signature check. The owner, an account without code that has sent transactions, can set new times with setPublicPreSale (line 335); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended presale and the owner's way to set new times; migration notice and rating stand.
