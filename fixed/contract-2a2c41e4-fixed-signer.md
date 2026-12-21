---
id: contract-2a2c41e4-fixed-signer
format: 2
title: Owner's payout pool stalls if its fixed key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key takes real code; the owner can setCaller(owner) and vouch in its own
  transaction.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a2c41e4939bdacf2118429138e22896f47d9e21#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0dca3ca0c8af018e00d11e2ebb44b7518e2fdf3b'
value:
  usd: 180
  whose: operator
  basis: held
activity: {}
impact: funds-locked
action: Keep the owner account free of real code, or have it call setCaller(owner) and pay out the 0.1 ETH pool
  first.
evidence_level: bytecode
checks:
- id: code
  code: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  is: contract
  bytes: 3533
  says: the address runs 3,533 bytes of contract code, not a delegation
  for:
  - action
- id: proxy-slot
  storage: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: owner-slot
  storage: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  slot: '0x0'
  is: '0x0000000000000000000000000dca3ca0c8af018e00d11e2ebb44b7518e2fdf3b'
  says: slot 0 holds the owner address 0x0dca3ca0…
  for:
  - action
  - evidence-3
  - justification
  - what
- id: caller-slot
  storage: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  slot: '0x1'
  is: '0x00000000000000000000000020b99f17262dfccd67d3230153ae5f1e011f9bae'
  says: slot 1 holds the allowed caller 0x20b99f17…
  for:
  - notes
- id: amount-slot
  storage: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  slot: '0x2'
  is: '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  says: slot 2 holds the payout amount 0.1 ETH
  for:
  - notes
- id: owner
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  fn: owner()(address)
  is: '0x0dca3ca0c8af018e00d11e2ebb44b7518e2fdf3b'
  says: owner() returns 0x0dca3ca0…
  for:
  - what
- id: caller
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  fn: caller()(address)
  is: '0x20b99f17262dfccd67d3230153ae5f1e011f9bae'
  says: caller() returns the claim contract 0x20b99f17…
  for:
  - evidence-2
  - what
- id: amount
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  fn: amount()(uint256)
  is: 100000000000000000
  says: amount() is 0.1 ETH
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  is: 100000000000000000
  says: the contract holds 0.1 ETH, one payout
  for:
  - what
  - whose
- id: prefix
  bytecode: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code contains the Ethereum signed-message prefix
  for:
  - evidence-1
  - what
- id: sel-transfer
  bytecode: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  has: 6314047ab3
  says: the dispatcher contains the payout selector 0x14047ab3
  for:
  - notes
- id: sel-verify
  bytecode: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  has: 631ecd37c1
  says: the dispatcher contains the verifier selector 0x1ecd37c1
  for:
  - notes
- id: hash
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  fn: createHash(address,uint256)(bytes32)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 12345
  is: '0xd0471acc0d3a9514c586ce631d8847a6ba4eb06d5a716897dadc532f4fd3da34'
  says: createHash binds this contract, the recipient and the value
  for:
  - evidence-1
  - what
- id: sig-ok
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  data: '0x1ecd37c10000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000001b309b1e208ca186d64d4aa51b13d3a1575b495fa40a86434cb4798617e138e41758ef5c2868a837a734a25155dd041072461d3faf26f257c8fa9d86cf4595c3f91b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x2a2c41e4939bdacf2118429138e22896f47d9e21':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: with slot 0 set to a test signer, the signature verifies as true
  for:
  - evidence-1
  - what
- id: sig-bad
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  data: '0x1ecd37c10000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000001b309b1e208ca186d64d4aa51b13d3a1575b495fa40a86434cb4798617e138e41758ef5c2868a837a734a25155dd041072461d3faf26f257c8fa9d86cf4595c3f91b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature is false against the real owner in slot 0
  for:
  - evidence-1
  - what
- id: payout-ok
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  from: '0x20b99f17262dfccd67d3230153ae5f1e011f9bae'
  data: '0x14047ab30000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000001b309b1e208ca186d64d4aa51b13d3a1575b495fa40a86434cb4798617e138e41758ef5c2868a837a734a25155dd041072461d3faf26f257c8fa9d86cf4595c3f91b'
  is: ''
  override:
    '0x2a2c41e4939bdacf2118429138e22896f47d9e21':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: from the allowed caller, a matching signature pays the recipient
  for:
  - notes
- id: payout-revert
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  from: '0x20b99f17262dfccd67d3230153ae5f1e011f9bae'
  data: '0x14047ab30000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000001b309b1e208ca186d64d4aa51b13d3a1575b495fa40a86434cb4798617e138e41758ef5c2868a837a734a25155dd041072461d3faf26f257c8fa9d86cf4595c3f91b'
  reverts_with: Invalid signature
  says: against the real owner the payout reverts with Invalid signature
  for:
  - justification
  - what
- id: caller-gate
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x14047ab30000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000001b309b1e208ca186d64d4aa51b13d3a1575b495fa40a86434cb4798617e138e41758ef5c2868a837a734a25155dd041072461d3faf26f257c8fa9d86cf4595c3f91b'
  reverts_with: Only authorized caller can request transfer
  override:
    '0x2a2c41e4939bdacf2118429138e22896f47d9e21':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: another sender is refused by the allowed-caller check
  for:
  - notes
- id: disp-slot2
  storage: '0x20b99f17262dfccd67d3230153ae5f1e011f9bae'
  slot: '0x2'
  is: '0x0000000000000000000000002a2c41e4939bdacf2118429138e22896f47d9e21'
  says: the claim contract stores this contract as its dispenser
  for:
  - evidence-2
  - what
- id: disp-link
  call: '0x20b99f17262dfccd67d3230153ae5f1e011f9bae'
  data: '0x7320f13e'
  is: '0x0000000000000000000000002a2c41e4939bdacf2118429138e22896f47d9e21'
  says: the claim contract's getter returns this contract
  for:
  - evidence-2
- id: disp-sel
  bytecode: '0x20b99f17262dfccd67d3230153ae5f1e011f9bae'
  has: 63eb127e84
  says: the claim contract's dispatcher has the claim selector
  for:
  - evidence-2
- id: disp-call
  bytecode: '0x20b99f17262dfccd67d3230153ae5f1e011f9bae'
  has: 14047ab3dd5386c34d78e17f5a569e59a372e69bef77ec37e95f89443981c442
  says: the claim code embeds this contract's payout selector
  for:
  - evidence-2
- id: claim-ok
  call: '0x20b99f17262dfccd67d3230153ae5f1e011f9bae'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xeb127e8400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000000000001c38f54c1d368d4160d078476c8b885c9ce1b2592731f97a1bf8609a15d1a1a0186058eed0d38fc43d707cff0f54ac4274e40ea8bda3d026c9b5d7d37423f0668600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: ''
  override:
    '0x2a2c41e4939bdacf2118429138e22896f47d9e21':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: a user's claim succeeds when slot 0 matches the signer
  for:
  - evidence-2
  - what
- id: claim-revert
  call: '0x20b99f17262dfccd67d3230153ae5f1e011f9bae'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xeb127e8400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000000000001c38f54c1d368d4160d078476c8b885c9ce1b2592731f97a1bf8609a15d1a1a0186058eed0d38fc43d707cff0f54ac4274e40ea8bda3d026c9b5d7d37423f0668600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Dispenser call failed
  says: against the real owner the claim fails because the payout reverts
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x0dca3ca0c8af018e00d11e2ebb44b7518e2fdf3b'
  is: empty
  says: the owner account holds no code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x0dca3ca0c8af018e00d11e2ebb44b7518e2fdf3b'
  is: 26
  says: the owner account has sent 26 transactions
  for:
  - evidence-3
- id: no-setowner
  selector: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  fn: setOwner(address)
  absent: true
  says: the dispatcher has no setOwner function
  for:
  - action
  - justification
  - what
- id: no-transfer
  selector: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  fn: transferOwnership(address)
  absent: true
  says: the dispatcher has no transferOwnership function
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - what
- id: payout-owner-sim
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x14047ab30000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000001b309b1e208ca186d64d4aa51b13d3a1575b495fa40a86434cb4798617e138e41758ef5c2868a837a734a25155dd041072461d3faf26f257c8fa9d86cf4595c3f91b'
  is: ''
  override:
    '0x2a2c41e4939bdacf2118429138e22896f47d9e21':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: a key holding slots 0 and 1 can pay the whole 0.1 ETH to a recipient of its choice
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: setcaller-owner-ok
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  fn: setCaller(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0dca3ca0c8af018e00d11e2ebb44b7518e2fdf3b'
  is: ''
  says: the owner can change the allowed caller
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: setcaller-owner-only
  call: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  fn: setCaller(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only owner can call this function
  says: setCaller is refused to a non-owner
  for:
  - evidence-3
  - whose
- id: no-deposit
  selector: '0x2a2c41e4939bdacf2118429138e22896f47d9e21'
  fn: deposit()
  absent: true
  says: the dispatcher has no deposit function for users
  for:
  - what
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: an account with real code can vouch for its signature from its own code in the transaction that uses it
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a2c41e4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $180 held is the operator''s own payout pool, not users'' funds: the owner alone can
    call setCaller(owner) and sign a payout to a recipient of its choice, and no function accepts users'' deposits;
    the card should say whose: operator.; unfixed: with the held funds the operator''s own, the PQ-17 ruling of
    2026-12-19 makes the signer''s own transaction with a vouch cover this contract, so unfixed: third-party does
    not hold; the card should drop it and sit with the covered cards. (the card was edited after this answer)'
- who: reader-174, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, with the reader''s corrections: the dispenser 0x2a2c41e4 pays 0.1 ETH of the owner''s own payout
    pool to a claimer when selector 0x14047ab3 recovers the owner 0x0dca3ca0... with ECDSA over this contract, the
    recipient and the value; the owner is fixed in slot 0 with no setter or upgrade. The refuter objected that the
    funds are the operator''s own (no deposit function; balance equals amount(); the owner can call setCaller(owner)
    and pay the whole balance out) and that with the operator''s own money the PQ-17 ruling of 2026-12-19 makes
    this covered, not unfixed: third-party. I accepted both objections: the card now says whose: operator, drops
    unfixed, and states that the owner can setCaller(owner) and vouch in its own transaction under the amended text;
    the card is a covered PQ-17 migration notice (candidate, bytecode evidence) and moves to fixed/. The title,
    what, evidence, justification and action were reworded for the operator''s own funds and the coverage; the mechanism
    and ruled-out notes say so.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The dispenser pays 0.1 ETH of the owner's own payout pool on an ECDSA recovery compared with the fixed owner; the owner can call setCaller(owner) and vouch for its signature in its own transaction under the amended text, so the card is covered."
  claims: "9a1a11c981390c255e424f0ec306fc94c1cb2c7b2db5e81adf95ab0ad95cc4ed"
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends the transaction: it calls setCaller(owner) and then the claim call with itself as recipient, and its own account's code vouches for its ECDSA signature; the 0.1 ETH pool is the operator's own."
related: []
---

## What happens

Users claim via 0x20b99f17…, which calls this contract and pays 0.1 ETH of the owner's own funds on its ECDSA signature. The owner is fixed in slot 0 with no setter or upgrade. If it takes real code, claims revert; the owner can setCaller(owner) and vouch itself, so the amended text covers it.

## Evidence

- The [contract's code](https://etherscan.io/address/0x2a2c41e4939bdacf2118429138e22896f47d9e21#code) recovers an ECDSA signer over its own address, the recipient and value, and compares it with slot 0.
- The [claim contract](https://etherscan.io/address/0x20b99f17262dfccd67d3230153ae5f1e011f9bae#code) at 0x20b99f17… is the allowed caller; its claim function calls this contract and pays the caller.
- The owner is [0x0dca3ca0…](https://etherscan.io/address/0x0dca3ca0c8af018e00d11e2ebb44b7518e2fdf3b), an account with no code; it can call setCaller(owner) and pay out the pool itself.

## Reviewer notes

### Mechanism

Selector 0x14047ab3 (d0, recipient, v, r, s) requires msg.sender == slot 1 (caller() = 0x20b99f17…). It builds createHash = keccak256(abi.encodePacked(address(this), recipient, d0)), prefixes it with the Ethereum signed-message prefix, calls the ecrecover precompile 0x01 with (digest, v, r, s), and compares the returned word with slot 0 (owner). On mismatch it reverts Invalid signature; it then requires selfbalance >= slot 2 (0.1 ETH) and calls recipient with slot 2 wei. setAmount(uint256) writes slot 2 and setCaller(address) writes slot 1; both require msg.sender == slot 0. No function writes slot 0, which is set at deployment; the code has no DELEGATECALL and the EIP-1967 slot is empty. The claim contract 0x20b99f17 stores this address in slot 2; its claim(...,v,r,s) calls 0x14047ab3 with (deadline, msg.sender, v, r, s) when deadline > block.timestamp, so the recipient is the user who called claim. Under EIP-8151 ecrecover returns no data for an account with real code; the zeroed output word compares as 0 against the nonzero owner and the call reverts. The owner is an EOA with no code and nonce 26. The 0.1 ETH is the operator's own payout pool: the balance equals amount(), no function accepts deposits, and the owner can call setCaller(owner) and pay the whole balance out. Under the amended EIP-8151 the owner's own code can vouch for its signature in a transaction the owner sends, after setCaller(owner), so the contract is covered; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No fixed gas: the ecrecover STATICCALL uses GAS, so all gas is forwarded; warming changes nothing.
- Ruled out: An empty return is not a match: the output word is zeroed and slot 0 is nonzero.
- Ruled out: No ERC-1271 path: the verifier compares the 0x01 precompile result with slot 0 and never calls the signer.
- Ruled out: No upgrade or owner change: no DELEGATECALL, EIP-1967 slot empty, no upgradeTo, setOwner or transferOwnership; setAmount and setCaller are owner-only and write slots 2 and 1.
- Ruled out: No other copy runs this code (copies = 1).
- Ruled out: The claim contract's other branch (deadline <= now) forwards the caller's msg.value and never calls this contract.
- Ruled out: The 0.1 ETH is the operator's own payout pool: balance equals amount(), there is no deposit function, and a key holding slots 0 and 1 pays the whole balance out (payout-owner-sim).
- Ruled out: Covered: setCaller is owner-only and succeeds for the owner (setcaller-owner-only, setcaller-owner-ok), so the owner can become the allowed caller and send the payout itself, where its own code can vouch for its signature.

### Questions

- No call history for this address was available; whether claims have been made recently is not established.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
