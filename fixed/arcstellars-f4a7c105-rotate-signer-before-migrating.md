---
id: arcstellars-f4a7c105-rotate-signer-before-migrating
format: 2
title: 'ARCStellars: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The coupon mint is paused. If the owner unpauses it, a signer with real code breaks it; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  name: ARCStellars
  code: verified
  code_url: https://etherscan.io/address/0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcba859fde1cdf08771d6612585e9c81d48813da6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 67
impact: liveness
action: Replace the signer with setCouponOwner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  file: contracts/ARCStellars.sol
  line: 153
  has: address signer = ECDSA.recover(digest, coupon.v, coupon.r, coupon.s);
  says: _isValidCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  file: contracts/ARCStellars.sol
  line: 154
  has: return (signer == _couponOwner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  file: contracts/ARCStellars.sol
  line: 121
  has: function setCouponOwner
  says: setCouponOwner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xd35cdbe842c923e01579b2b3fcb4fac066b4155e'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  file: contracts/ARCStellars.sol
  line: 198
  has: require(paused == false, "Mint paused");
  says: _mintAction, which mint calls after the signature check, runs only while not paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-calls
  source: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  file: contracts/ARCStellars.sol
  line: 247
  has: return _mintAction(msg.sender);
  says: mint ends in _mintAction
  for:
  - what
  - evidence-1
  - notes
- id: paused
  call: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  fn: paused()(bool)
  is: true
  says: The mint is paused at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: not-stopped
  call: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  fn: stopped()(bool)
  is: false
  says: The mint is not stopped for good
  for:
  - evidence-3
  - notes
- id: supply
  call: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  fn: totalSupply()(uint256)
  is: '888'
  says: 888 of the 1,688 tokens exist
  for:
  - notes
- id: pause-setter
  source: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  file: contracts/ARCStellars.sol
  lines:
  - 117
  - 118
  has: function setMintPaused(bool status) public onlyOwner { paused = status;
  says: The owner can unpause the mint
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade'
  fn: owner()(address)
  is: '0xcba859fde1cdf08771d6612585e9c81d48813da6'
  says: The owner can unpause the mint and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xcba859fde1cdf08771d6612585e9c81d48813da6'
  is: contract
  says: The owner is a contract, a Safe
  for:
  - what
  - evidence-3
  - notes
- id: owner-threshold
  call: '0xcba859fde1cdf08771d6612585e9c81d48813da6'
  fn: getThreshold()(uint256)
  is: '2'
  says: The Safe needs two of its owners
  for:
  - what
  - evidence-3
  - notes
- id: owner-safe-nonce
  call: '0xcba859fde1cdf08771d6612585e9c81d48813da6'
  fn: nonce()(uint256)
  is: '322'
  says: The Safe has run 322 transactions
  for:
  - evidence-3
  - notes
- id: safe-owner-1
  nonce: '0xff10b9306dc4e58e61326c6a0431e79a916d4aca'
  min: 1
  says: A Safe owner has sent transactions
  for:
  - notes
- id: safe-owner-2
  nonce: '0x216d6356a898f0dfb95a38ac37aa7d7630e2e764'
  min: 1
  says: Another Safe owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: mint checks coupon vs _couponOwner (ARCStellars.sol:153-154); paused true, stopped false; 2-of-6 Safe owner can setMintPaused and setCouponOwner"
  claims: "861897c1ca2553318ed1fbd94fcae775abef80b08e865a1c8def0b9305ce0cf0"
related: []
---

## What happens

ARCStellars's only signed function, the coupon mint, is paused. The owner, a 2-of-6 Safe, can unpause it; then it needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade#code) checks the coupon's ECDSA signature against the stored signer and then mints only while the sale is not paused.
- [setCouponOwner and setMintPaused](https://etherscan.io/address/0xf4a7c105cfdc6aabe9ae65bdf2d0df0a567a7ade#code) replace the signer and unpause the mint; only the owner can call them.
- The mint is paused, not stopped; the owner is a [2-of-6 Safe](https://etherscan.io/address/0xcba859fde1cdf08771d6612585e9c81d48813da6) that has run 322 transactions.

## Reviewer notes

### Mechanism

_isValidCoupon (contracts/ARCStellars.sol, line 145) recovers a signer on line 153 and tests it on line 154 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setCouponOwner (contracts/ARCStellars.sol, line 121) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true and mint reaches _mintAction, which requires paused == false (line 198); stopped() is false (line 196 would close it for good) and 888 of 1,688 tokens exist, so the public supply is not used up. The owner, a Safe (2 of 6, nonce 322; owners read: four without code, two EIP-7702 delegated, all have sent transactions), can unpause with setMintPaused (lines 117-118); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused coupon mint and the owner's way to unpause it; migration notice and rating stand.
