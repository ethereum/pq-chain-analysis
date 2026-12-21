---
id: egg-235ef1d8-rotate-signer-before-migrating
format: 2
title: Egg's golden sale needs a new validator before its key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator moves its account to real code; the owner can approve a new validator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  name: Egg
  code: verified
  code_url: https://etherscan.io/address/0x235ef1d871e1b2374723fc642adb8b1ca6308504#code
  copies: 1
  admin: '0xd540e390400ed66b935f9b0f2cd20d61a5715ad5'
value:
  usd: 253
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new validator with setValidator before the current validator's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  file: project:/contracts/Egg.sol
  line: 105
  has: require(validator == ecrecover(hash, v, r, s), "Invalid signature");
  says: the recovered address must equal the named validator, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: isvalreq
  source: '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  file: project:/contracts/Egg.sol
  line: 101
  has: require(isValidator[validator], "Validator is not valid");
  says: the named validator must be on the stored list
  for:
  - evidence-1
  - what
- id: disabledreq
  source: '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  file: project:/contracts/Egg.sol
  line: 100
  has: require(!disabledGolden, "Golden egg sale is finish");
  says: the golden purchase refuses while disabledGolden is set
  for:
  - what
- id: setdisabled
  source: '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  file: project:/contracts/Egg.sol
  lines:
  - 65
  - 67
  has: function setGoldenDisabled(bool status) external onlyOwner {
  says: the owner can switch the golden sale on or off
  for:
  - what
- id: setter
  source: '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  file: project:/contracts/Egg.sol
  lines:
  - 52
  - 55
  has: isValidator[validator] = status;
  says: setValidator, owner only, adds or removes a validator
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  file: project:/contracts/Egg.sol
  lines:
  - 117
  - 118
  has: function withdrawEther() external onlyOwner {
  says: only the owner can take the ETH the sale collected
  for:
  - whose
- id: disabled
  call: '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  fn: disabledGolden()(bool)
  is: true
  says: the golden sale is switched off at the block
  for:
  - what
- id: isval
  call: '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  fn: isValidator(address)(bool)
  args:
  - '0x654bb0385db2eeccb2803cf9159aa1e43ac3d1dc'
  is: true
  says: the validator seen in past recoveries is still on the list
  for:
  - what
- id: valcode
  code: '0x654bb0385db2eeccb2803cf9159aa1e43ac3d1dc'
  is: empty
  says: that validator's account has no code at the block
  for:
  - what
- id: owner
  call: '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  fn: owner()(address)
  is: '0xd540e390400ed66b935f9b0f2cd20d61a5715ad5'
  says: the owner who can set validators and the sale switch
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xd540e390400ed66b935f9b0f2cd20d61a5715ad5'
  is: 37
  says: the owner is an account that has sent 37 transactions
  for:
  - action
  - evidence-2
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x235ef1d871e1b2374723fc642adb8b1ca6308504'
  is: 140000000000000000
  says: the contract holds 0.14 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-235ef1d8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Egg golden sale needs a validator''s ECDSA signature; the live owner can set a new validator:
    INFORMATIONAL under PQ-17 (was LOW). Sale switched off but reopenable. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchaseGolden requires an isValidator entry equal to ecrecover (Egg.sol:100-105), no ERC-1271; owner EOA can setValidator (52-55) and re-enable the sale; node reads match"
  claims: "c6b33d415d14b2ecae8cb1b87d82c6956d246bafe34fac2a651e3fea66d35099"
related: []
---

## What happens

Egg sells golden eggs to buyers who bring an ECDSA signature from a validator on its stored list. The golden sale is switched off at the block; the owner can switch it on again. A validator whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.

## Evidence

- [purchaseGolden](https://etherscan.io/address/0x235ef1d871e1b2374723fc642adb8b1ca6308504#code) requires the named validator to be on the list and to be what ecrecover returns.
- [setValidator](https://etherscan.io/address/0x235ef1d871e1b2374723fc642adb8b1ca6308504#code) lets the owner, an account that has sent 37 transactions, add or remove validators.

## Reviewer notes

### Mechanism

purchaseGolden (Egg.sol, lines 91-114) requires disabledGolden to be false, the named validator to be in isValidator, and ecrecover over the hash of the typehash, amount, validator, buyer and max to return that validator; then it checks supply and price and credits the buyer. The comparison is a plain equality with the recovered address, with no ERC-1271 fallback. setValidator (lines 52-55, onlyOwner) adds or removes validators; setGoldenDisabled (lines 65-67, onlyOwner) switches the golden sale. At the block disabledGolden is true, the contract is not paused, 9 of 500 golden eggs are sold, the validator seen in 2023 recoveries (0x654bb0385db2eeccb2803cf9159aa1e43ac3d1dc) is still on the list with no code, and the owner is an EOA with nonce 37. The 0.14 ETH held is sale proceeds that only the owner can withdraw (withdrawEther, lines 117-120).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: purchaseGolden compares the ecrecover result directly (line 105) and has none.
- Ruled out: path closed for good: the golden sale is disabled, but the owner is a live EOA (nonce 37) and setGoldenDisabled (lines 65-67) can switch it on again.
- Ruled out: a rated signature-rechecked issue: a buyer's signature is checked when the buyer pays in the same call, and the owner can remove a validator at any time without migrating, so nothing a party already acted on is rechecked later.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover call that forwards all gas.
- Ruled out: a direct path: purchaseOrdinal (lines 82-88) sells ordinal eggs without a signature, but golden eggs are sold only through purchaseGolden.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
