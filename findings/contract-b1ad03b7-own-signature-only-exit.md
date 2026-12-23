---
id: contract-b1ad03b7-own-signature-only-exit
format: 2
title: Depositor vouchers stop paying if the depositor's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a depositor moves to real code; its voucher stops paying, while it can still refund
  after expiry.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  code: bytecode
  code_url: https://etherscan.io/address/0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2f67a6b65e8d1280397e24cf4e6509a0014b04d'
value:
  usd: 1031
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Refund any deposit or have its payee claim it before moving the depositor's account to real code.
evidence_level: bytecode
checks:
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  is: '571284641110000010'
  says: the contract's ETH balance at the block is 0.57128464111000001 ETH
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  fn: owner()(address)
  is: '0xB2f67A6b65e8D1280397E24cf4E6509a0014B04d'
  says: owner() returns 0xB2f67A6b65e8D1280397E24cf4E6509a0014B04d
  for:
  - notes
- id: feeacct
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  fn: feeAccount()(address)
  is: '0xB2f67A6b65e8D1280397E24cf4E6509a0014B04d'
  says: feeAccount() is the owner address
  for:
  - notes
- id: feepct
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  fn: feePercentage()(uint16)
  is: '2000'
  says: feePercentage() returns 2000 basis points (20%)
  for:
  - what
- id: impl
  storage: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: adminslot
  storage: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: selclaim
  bytecode: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  has: 63d0386d97
  says: the contract has the claim function selector 0xd0386d97
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seldeposit
  bytecode: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  has: 636e9fb851
  says: the contract has the deposit function selector 0x6e9fb851
  for:
  - what
  - whose
- id: selrefund
  bytecode: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  has: 63c48f28ed
  says: the contract has the refund function selector 0xc48f28ed
  for:
  - action
  - justification
  - what
  - whose
- id: selearly
  bytecode: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  has: 63fc17e940
  says: the contract has the early-refund function selector 0xfc17e940
  for:
  - notes
- id: sigerr
  bytecode: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  has: 5369676e617475726520696e636f727265637420666f7220676976656e2076616c7565732e
  says: the code holds the signature rejection message "Signature incorrect for given values."
  for:
  - evidence-1
- id: expiryerr
  bytecode: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  has: 65787069727954696d657374616d70206d757374206265203e20626c6f636b2e74696d657374616d702e
  says: the code holds the expiry rejection message "expiryTimestamp must be > block.timestamp."
  for:
  - notes
- id: ecr
  bytecode: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  has: 855afa158015610f50573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16141515610fc857
  says: the claim function calls ecrecover with all gas and compares the returned address with the expected signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: paycall
  bytecode: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  has: 60405173ffffffffffffffffffffffffffffffffffffffff8c16906108fc8315029083906000818181858888f1
  says: the claim function sends the payout with a 2,300-gas call
  for:
  - what
- id: feecall
  bytecode: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  has: 60025460405173ffffffffffffffffffffffffffffffffffffffff9091169083156108fc029084906000818181858888f1
  says: the claim function sends the fee to slot 2 with a 2,300-gas call
  for:
  - what
- id: call-good
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  data: '0xd0386d97000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000186a000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001869f000000000000000000000000000000000000000000000000000000000000001bd82320241b312afd7e60cee8d1e90b9770373c354a806cfb4e66d261c1c947e52ced94ec27bfd4a19918a4c90712bcb8b0bcec747187527845dde64d1cba07ff'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  reverts_with: expiryTimestamp must be > block.timestamp.
  says: a valid signature by the address in the 7th argument passes the signature check and stops at the expired-order
    check
  for:
  - evidence-1
  - what
- id: call-bad
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  data: '0xd0386d97000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000186a000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001869f000000000000000000000000000000000000000000000000000000000000001ca324c2538d0425f1ecae99ca2a0c10ae9ae978aa70d8b823f895f4a37a083597351e30814eea869e0b2a6b3035a0be60af6c82058c7633e3100fb818b57199b2'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  reverts_with: Signature incorrect for given values.
  says: a signature recovering a different address is rejected with the signature message
  for:
  - evidence-1
  - justification
  - what
- id: claimtx
  tx: '0x103fb565e02319763b40b11a0016ce1cb107e6b074df6ba9877af8e1ee115a9e'
  to: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  ok: true
  says: a 2020 transaction to the contract succeeded
  for:
  - evidence-3
  - what
- id: claimorder
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  fn: deposits(bytes32)(uint96,uint32,uint32)
  args:
  - '0xe512e141bbb2760cf5d8b5795c1fcda73223569d46b98a042fe18a5b4a621cac'
  is:
  - 0
  - 1591873402
  - 100000
  says: the order named by the 2020 claim transaction is fully claimed at the block
  for:
  - evidence-3
  - what
- id: deposit
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  fn: deposits(bytes32)(uint96,uint32,uint32)
  args:
  - '0x66b35f125be4a9430f5f800fe19322e744b95d6c9159ec315519ed23a507e215'
  is:
  - 312600000000000000
  - 1579282300
  - 0
  says: the 0.3126 ETH deposit 0x66b35f12 is still credited in full at the block
  for:
  - evidence-2
  - what
  - whose
- id: deposit-tx
  tx: '0xff5a971b1d5d521bb021098af238269c3c082d680f270319b13e38a472f205e5'
  to: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  ok: true
  says: the deposit transaction succeeded
  for:
  - evidence-2
  - what
- id: refundtx
  tx: '0x913a8b08631e46202ded286cdbadbd2e49bb496050aa3f51f815cb30d5513bce'
  to: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  ok: true
  says: a 2020 transaction to the contract succeeded
  for:
  - notes
- id: depositor
  code: '0x44280da6c3def888a67c98221f8a61b7183c295c'
  is: empty
  says: the depositor in the 2020 claim has no code at the block
  for:
  - notes
- id: no1271
  selector: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature function
  for:
  - justification
- id: upgrade1
  selector: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - justification
- id: upgrade2
  selector: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own code vouches; an EIP-7702
    delegation recovers
  for:
  - action
  - justification
  - what
- id: deposit-expiry-past
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  fn: deposit(bytes32,uint32,uint32)
  args:
  - '0x66b35f125be4a9430f5f800fe19322e744b95d6c9159ec315519ed23a507e215'
  - 200000
  - 1584466288
  reverts_with: expiryTimestamp must be > block.timestamp.
  says: 'deposit with the 2020 deposit''s units and expiry 1584466288 reverts: expiryTimestamp must be > block.timestamp'
  for:
  - evidence-2
  - what
- id: claim-2020-expired
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  data: '0xd0386d973ee328ea17efbb83b8d1126626d123efb7c6595b5c5788cf3a1e78c4ce8cf5d000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000e35fa931a0000000000000000000000000000000000000000000000000000000000005f099bcd63fc445065dcb62a82d197890c0b2673000000000000000000000000000000000000000000000000000000009e6f1c8cf9f050967b54282d10af4e096f25faaf00000000000000000000000044280da6c3def888a67c98221f8a61b7183c295c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001869f000000000000000000000000000000000000000000000000000000000000001c8f5a59e190aea724441e612eca2d5cac7042f13f95825f94f7d1f43f07cd64274b27ab1ec51c6ea8421ab63b65fe340cb28f65dc06cc31e4f29b4b64572d1a35'
  from: '0x9e6f1c8cf9f050967b54282d10af4e096f25faaf'
  reverts_with: expiryTimestamp must be > block.timestamp.
  says: the real 2020 claim voucher (expiry 1594465229) passes the signature check and reverts at the expiry guard
  for:
  - what
- id: refund-depositor-ok
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  data: '0xc48f28ed111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000186a000000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000001222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb'
  from: '0x00000000000000000000000000000000000000bb'
  is: 0x
  override:
    '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d':
      stateDiff:
        '0x46b8539b9a65275b4b02ad3d152802a97c864425d5513e25245d498164d6b9a0': '0x00000000000000000000000000000000000030390000000000038d7ea4c68000'
  says: a refund call from the depositor succeeds with no signature after expiry, against a hypothetical credited
    deposit set by state override
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refund-payee-reverts
  call: '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d'
  data: '0xc48f28ed111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000186a000000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000001222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Insufficient requirements to claim refund.
  override:
    '0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d':
      stateDiff:
        '0x46b8539b9a65275b4b02ad3d152802a97c864425d5513e25245d498164d6b9a0': '0x00000000000000000000000000000000000030390000000000038d7ea4c68000'
  says: 'the same refund call from the payee address reverts: only the depositor caller in the deposit ID can take
    the deposit'
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b1ad03b7, the row's refuter
  date: 2026-12-19
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-15 is wrong; the depositor can already take the deposit back without migrating via
    refund 0xc48f28ed after the expiry timestamp (state-override call from the depositor succeeds, from the payee
    reverts), and the only credited deposit''s expiryTimestamp was 2020-03-17; it should be a migration notice (PQ-16).;
    severity: CRITICAL is wrong for the same reason; the signer can already take back the deposit and the only evidenced
    voucher is expired, so the card should be INFORMATIONAL (a not (the card was edited after this answer)'
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified escrow (6,591 bytes): claim 0xd0386d97 recovers the depositor''s ECDSA signature over
    the voucher and pays w5 less 20% fee; refund 0xc48f28ed has no signature and checks msg.sender, paying the remaining
    deposit after expiry; deposit 0x6e9fb851 is open and requires a future expiry. The only credited deposit evidenced,
    0x66b3 (0.3126 ETH), was made with expiry 1584466288 (2020-03-17), so its depositor can refund it alone at the
    block; the 2020 claim order is fully claimed. The refuter objected that PQ-15/CRITICAL was wrong because the
    signer can take the evidenced deposit back without migrating and the only evidenced voucher is expired; corrected
    the draft to PQ-16 (own-signature-only-exit, migration notice, INFORMATIONAL, liveness, unfixed third-party):
    the recovered address is w6, the user named in the call, releasing the depositor''s own funds, and the payee
    cannot make it vouch. The verify_card check rejected the first correction as false because real code does not
    stop the signatureless refund or lock the deposit; corrected impact to liveness and the refund sentences, reopened
    and settled again. The open question on future-expiry deposits remains, so candidate.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: claim 0xd0386d97 checks ecrecover == w6 with all gas; refund 0xc48f28ed is signatureless and depositor-only after expiry; the evidenced deposit expired in 2020; unfixed third-party fits."
  claims: "a8ad2fc60ff2173c69f152e083c16e21dbf9a6461d0f4fc0a7db83c30b39002c"
related: []
---

## What happens

Deposits pay a payee on the depositor's ECDSA voucher; the depositor can refund after expiry. Real code at the depositor's account stops the voucher, so a payee loses payment; the depositor can still refund through its code. The payee cannot make it vouch; the only evidenced deposit expired in 2020.

## Evidence

- [The claim code](https://etherscan.io/address/0xb1ad03b75bd9e5ab89968d7a37d99f9dd220796d#code) recovers the depositor's signature with ecrecover and rejects any other signer.
- [The 0.3126 ETH deposit](https://etherscan.io/tx/0xff5a971b1d5d521bb021098af238269c3c082d680f270319b13e38a472f205e5) is credited, but its 2020-03-17 expiry passed and only its depositor can refund it.
- [This 2020 claim](https://etherscan.io/tx/0x103fb565e02319763b40b11a0016ce1cb107e6b074df6ba9877af8e1ee115a9e) named an order now fully claimed; the contract holds 0.571 ETH.

## Reviewer notes

### Mechanism

Claim 0xd0386d97 takes 12 words: w0, w1, w2, w3 expiry, w4, w5 recipient, w6 signer, w7/w8, v, r, s. It hashes packed w0..w4||msg.sender||w6 to H1, then keccak256(H1||w7||w8) and calls ecrecover with all gas. It requires recovered == w6 ('Signature incorrect for given values.') and w3 > block.timestamp ('expiryTimestamp must be > block.timestamp.'). It loads the deposit at keccak256(H1||1) (slot 1: amount, deposit time, next unit), pays the claim to w5 less a 20% fee. Deposit 0x6e9fb851 stores msg.value, block.timestamp and 0 under keccak256(depositID||1), requires a future expiry, and depositID = H1 binds msg.sender and w6. Refund 0xc48f28ed has no signature: the depositor (msg.sender is in H1) can take the remaining deposit after w3 <= now or next unit == w1. The only credited deposit evidenced, 0x66b3 (0.3126 ETH), has expiry 1584466288 (2020-03-17), refundable by its depositor alone; the 2020 claim order 0xe512 is claimed. Under EIP-8151 real code at the depositor's account stops the match, so the voucher stops paying. Refund 0xc48f28ed has no signature and checks msg.sender, so the depositor's account with code can still call it after expiry. The recovered address is compared with w6, the user named in the call, releasing the depositor's funds: PQ-16. No live voucher is shown; deposit reopens it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-15: the signer can take the evidenced deposit back without migrating (depositor-only refund after expiry), and the only evidenced voucher is expired (2020-03-17); the check compares w6, the user named in the call: PQ-16.
- Ruled out: No ERC-1271 path: claim calls only ecrecover (0x01), compares the recovered address with w6, and has no isValidSignature.
- Ruled out: Not a fixed-gas failure: claim forwards all gas to ecrecover, so the amended price does not change this path.
- Ruled out: Not closed for good: deposit 0x6e9fb851 is open with a future expiry, so a new deposit creates a live voucher.
- Ruled out: The 2020 claim's depositor (0x44280da6) has no code at the block; the voucher works today and stops once it takes real code.
- Ruled out: Real code does not lock the deposit: refund 0xc48f28ed has no signature and checks msg.sender, so the depositor's account with code can call it after expiry.
- Ruled out: No upgrade path: EIP-1967 slots are empty, no upgrade selector, and the owner can only set the fee account or transfer ownership.
- Ruled out: Early refund 0xfc17e940 recovers the payee's signature but only enables a refund before expiry; the depositor can still refund with 0xc48f28ed.

### Questions

- Whether any deposit record has an expiry timestamp after the block: records are keyed by order hash and the contract emits no events, so they cannot be listed from code and storage alone.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
