---
id: ico-9f5de779-rotate-signer-before-migrating
format: 2
title: 'ICO: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No sale tier is open since 2018. If the owner reopens one, a signer with real code stops buys; it can be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  name: ICO
  code: verified
  code_url: https://etherscan.io/address/0x9f5de779b3509659c4c873029d0d4d929d261583#code
  copies: 1
  upgradeable: 'no'
  admin: '0x966917a4c19888a012786d3220126090b8236da2'
value:
  usd: 536
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setAllowedMultivest so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  file: ElyToken.sol
  line: 573
  has: 'function verify(bytes32 _hash, uint8 _v, bytes32 _r, bytes32 _s) internal pure returns (address) {'
  says: verify, called from multivestBuy, recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  file: ElyToken.sol
  lines:
  - 542
  - 543
  has: require(allowedMultivests[_addresss] == true);
  says: the recovered address must be on the allowedMultivests list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: signed-buy
  source: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  file: ElyToken.sol
  lines:
  - 569
  - 570
  has: require(_address == msg.sender && buy(msg.sender, msg.value) == true);
  says: multivestBuy recovers the signer of the buyer's address and needs buy to succeed
  for:
  - what
  - evidence-1
  - notes
- id: signed-buy-selector
  selector: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  fn: multivestBuy(address,uint8,bytes32,bytes32)
  says: the signed multivestBuy is in the code at this address
  for:
  - what
  - evidence-1
  - notes
- id: no-multivestmint
  selector: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  fn: multivestMint(address,uint256,uint8,bytes32,bytes32)
  absent: true
  says: multivestMint, of the Referral contract in the same source file, is not in the code at this address
  for:
  - notes
- id: tier-condition
  source: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  file: ElyToken.sol
  lines:
  - 1046
  - 1048
  has: if (activeTier == tiers.length) {
  says: buy returns false when no tier is open, so multivestBuy reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-active-tier
  call: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  fn: getActiveTier()(uint8)
  is: '4'
  says: getActiveTier returns 4 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: last-tier
  call: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  fn: tiers(uint256)(uint256,uint256,uint256,uint256)
  args:
  - '3'
  is:
  - 150000000000000000000000000
  - 12000
  - 1530514800
  - 1531119599
  says: the last tier ended at 1531119599 (2018-07-09)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: four-tiers
  call: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  fn: tiers(uint256)(uint256,uint256,uint256,uint256)
  args:
  - '4'
  reverts: true
  says: there are four tiers, so 4 means no tier is open
  for:
  - what
  - evidence-3
  - notes
- id: tier-setter
  source: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  file: ElyToken.sol
  line: 859
  has: function changeICODates(uint8 _tierId, uint256 _start, uint256 _end) public onlyOwner {
  says: the owner can set a tier's dates again
  for:
  - what
  - action
  - evidence-2
  - notes
- id: signer-setter
  source: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  file: ElyToken.sol
  lines:
  - 550
  - 551
  has: allowedMultivests[_address] = true;
  says: the owner adds a signer with setAllowedMultivest
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x9f5de779b3509659c4c873029d0d4d929d261583'
  fn: owner()(address)
  is: '0x966917a4c19888a012786d3220126090b8236da2'
  says: the owner can reopen a tier and change the signers
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x966917a4c19888a012786d3220126090b8236da2'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x966917a4c19888a012786d3220126090b8236da2'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getActiveTier 4 of 4 tiers, last ended 2018; buy returns false so multivestBuy reverts; owner changeICODates and setAllowedMultivest"
  claims: "1b13afd849f02a764738a5ddef3b4abc6fa2c8fd811702f588a17c9f6099d78d"
related: []
---

## What happens

ICO's signed purchase, multivestBuy, is dormant: no sale tier has been open since July 2018. If the owner sets new dates, buys need an ECDSA signature from an address on its signer list and fail if that signer takes real code; EIP-7702 delegations still work. The owner can change the list first.

## Evidence

- [multivestBuy](https://etherscan.io/address/0x9f5de779b3509659c4c873029d0d4d929d261583#code) needs an ECDSA signature from a listed signer, and buy fails while no sale tier is open.
- [changeICODates and setAllowedMultivest](https://etherscan.io/address/0x9f5de779b3509659c4c873029d0d4d929d261583#code) reopen a tier and add a signer; only the owner can call them.
- The last tier ended on 2018-07-09; the owner is [0x9669…6da2](https://etherscan.io/address/0x966917a4c19888a012786d3220126090b8236da2), an account without code.

## Reviewer notes

### Mechanism

multivestBuy (ElyToken.sol, line 564) recovers a signer through verify (line 573) on line 569 and lets the call through only when that address is on the allowedMultivests list; then buy (line 1042) must succeed, and it returns false while getActiveTier finds no open tier. Neither isValidSignature selector is in the code, so that account is never asked. setAllowedMultivest (line 550) adds a signer, onlyOwner. multivestMint (lines 1237-1246) belongs to the Referral contract in the same file and is not in this address's code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getActiveTier returns 4, the number of tiers, so buy (line 1047) returns false and multivestBuy (line 569) reverts. The owner, an account without code that has sent transactions, can set tier dates with changeICODates (line 859); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that no sale tier is open since 2018 and the owner's changeICODates that reopens it, and names multivestBuy, the signed function at this address; migration notice and rating stand.
