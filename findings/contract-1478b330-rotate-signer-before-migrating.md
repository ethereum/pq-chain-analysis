---
id: contract-1478b330-rotate-signer-before-migrating
format: 2
title: Auction bid actions stop if the owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code; the owner can add a fresh signer first,
  or after.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1478b3300b4e284f4ca51075d37262360516a201'
  code: bytecode
  code_url: https://etherscan.io/address/0x1478b3300b4e284f4ca51075d37262360516a201#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
value:
  usd: 95
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a fresh signer key with addSigner and revoke the old one before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: code5781
  code: '0x1478b3300b4e284f4ca51075d37262360516a201'
  is: contract
  bytes: 5781
  says: the address holds a 5,781-byte contract
  for:
  - notes
- id: sel-make
  selector: '0x1478b3300b4e284f4ca51075d37262360516a201'
  fn: makeBid(uint64,bytes32,bytes32,uint8)
  says: makeBid's selector is in the runtime code
  for:
  - what
- id: sel-up
  selector: '0x1478b3300b4e284f4ca51075d37262360516a201'
  fn: upBid(uint64,bytes32,bytes32,uint8)
  says: upBid's selector is in the runtime code
  for:
  - what
- id: sel-cancel
  selector: '0x1478b3300b4e284f4ca51075d37262360516a201'
  fn: cancelBid(uint64,bytes32,bytes32,uint8)
  says: cancelBid's selector is in the runtime code
  for:
  - what
- id: sel-claim
  selector: '0x1478b3300b4e284f4ca51075d37262360516a201'
  fn: claimBid(uint64,bytes32,bytes32,uint8)
  says: claimBid's selector is in the runtime code
  for:
  - what
- id: sel-add
  selector: '0x1478b3300b4e284f4ca51075d37262360516a201'
  fn: addSigner(address)
  says: addSigner's selector is in the runtime code
  for:
  - action
  - justification
  - what
- id: sel-revoke
  selector: '0x1478b3300b4e284f4ca51075d37262360516a201'
  fn: revokeSigner(address)
  says: revokeSigner's selector is in the runtime code
  for:
  - action
- id: ecrecover
  bytecode: '0x1478b3300b4e284f4ca51075d37262360516a201'
  has: 5afa
  says: 'the runtime code holds the GAS STATICCALL pair: the recovery is not given a fixed gas amount'
  for:
  - evidence-1
  - what
- id: owner
  call: '0x1478b3300b4e284f4ca51075d37262360516a201'
  fn: owner()(address)
  is: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  says: the contract's owner
  for:
  - action
  - evidence-3
  - what
- id: ownereoa
  code: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  min: 1
  says: the owner's account has sent transactions
  for:
  - action
- id: setlen
  storage: '0x1478b3300b4e284f4ca51075d37262360516a201'
  slot: '0x1'
  is: 1
  says: the signer set holds one member
  for:
  - evidence-3
  - what
- id: setmember
  storage: '0x1478b3300b4e284f4ca51075d37262360516a201'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6'
  is: '0x000000000000000000000000f3f78a32b36299364aca311adf3b9eb91fddabe6'
  says: the set's only member is the owner's address
  for:
  - evidence-3
  - what
- id: setpos
  storage: '0x1478b3300b4e284f4ca51075d37262360516a201'
  slot: '0x18306290b76678952ff5f58cb0e175dfb0221c56359bc07653e2e5c84dbe23d7'
  is: 1
  says: the owner is enrolled in the set (its position is 1)
  for:
  - notes
- id: issigner
  call: '0x1478b3300b4e284f4ca51075d37262360516a201'
  fn: isSigner(address)(bool)
  args:
  - '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: true
  says: the contract itself answers that the owner is a signer
  for:
  - evidence-3
- id: bid15open
  storage: '0x1478b3300b4e284f4ca51075d37262360516a201'
  slot: '0xf60b7f6a315ec68a6ac240e69dca53652b38627f709a2caa217d9e18af4d7a60'
  is: 1
  says: bid 15's record holds status 1, an open bid
  for:
  - evidence-2
  - what
- id: bid15amount
  storage: '0x1478b3300b4e284f4ca51075d37262360516a201'
  slot: '0xf60b7f6a315ec68a6ac240e69dca53652b38627f709a2caa217d9e18af4d7a61'
  is: 52719143895876267
  says: bid 15's amount, the contract's whole ETH
  for:
  - evidence-2
  - what
  - whose
- id: bid2closed
  storage: '0x1478b3300b4e284f4ca51075d37262360516a201'
  slot: '0xc3a24b0501bd2c13a7e57f2db4369ec4c223447539fc0724a9d55ac4a06ebd4d'
  is: 2
  says: bid 2's record holds status 2, a closed bid
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1478b3300b4e284f4ca51075d37262360516a201'
  is: 52719143895876267
  says: the contract's ETH balance
  for:
  - evidence-2
  - what
  - whose
- id: mkbid15
  tx: '0x1b714559d161fbe62aa09b1d5da1b308b336bc149c59a2df8dbbc94c3122816c'
  to: '0x1478b3300b4e284f4ca51075d37262360516a201'
  ok: true
  says: the February 2021 bid creation that paid in the ETH still held
  for:
  - evidence-2
  - what
  - whose
- id: sim
  call: '0x1478b3300b4e284f4ca51075d37262360516a201'
  fn: makeBid(uint64,bytes32,bytes32,uint8)
  args:
  - 987654321
  - '0x4f69705a20e107d7305d72b3a4798941b7b40fa432c64c0f311ef2caeb68f8e7'
  - '0x1c0bf65a0c92362c22cdf280de7a6c9de2623da668bfa2548be51955752a7923'
  - 27
  reverts_with: bad-signature
  says: a fresh bid id with a signature from an address outside the set passes the status gate and is refused at
    the signer check
  for:
  - evidence-1
- id: addguard
  call: '0x1478b3300b4e284f4ca51075d37262360516a201'
  fn: addSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: changing the signer set is guarded only by ownership, not by a signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1478b330, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An auction bid contract (unverified 5,781-byte bytecode): all four bid actions (makeBid, upBid, cancelBid,
    claimBid) share one verifier that hashes the 64-bit bid id with one 32-byte word and recovers the signature
    with the ecrecover precompile given all remaining gas (the GAS STATICCALL pair sits in the code, so no fixed-gas
    defect), then requires the recovered address to sit in a stored signer set (an EnumerableSet: length at slot
    1, positions at keccak(abi.encode(member,2))); a foreign signer''s makeBid reverts ''bad-signature'' after passing
    the status gate, pinning the refusal to the signer check. Both ERC-1271 selectors are absent, so the code never
    asks an account with code. The set''s sole member is the contract''s owner (0xf3f78a32b36299364aca311adf3b9eb91fddabe6),
    a live codeless EOA (nonce 1145), so the signed path is open at the block though no use is known since February
    2021; the contract''s whole balance (0.0527 ETH) is one open bid''s deposit from that month, paid back by the
    signed cancel. addSigner/revokeSigner rewrite the set behind only ''Ownable: caller is not the owner'' - no
    signature, no set membership - so the owner can rotate the signer before or after its account takes real code
    and nothing is locked for good: the row''s rating stands INFORMATIONAL under the migration-notice rubric. The
    author read the storage layout from bytecode, simulated the foreign-signer refusal and the owner-only guard
    at the block, and traced the 2021 deposit tx. The refuter agreed after 20 checks of its own (all 5,781 bytes
    disassembled, cancelBid/claimBid on the open bid revert bad-signature, addSigner and revokeSigner succeed from
    the owner with no signature, ERC-1271 absent, the deposit''s maker is a user''s address, not the owner); no
    correction was needed. whose stays empty: the deposit''s maker is not one of the card''s own checks, so ownership
    is not established on chain by the card.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block. The signer-set mechanism holds: setlen reads 1, setmember and setpos enroll exactly the owner, issigner confirms from the contract itself, and the simulated makeBid with a foreign signer reverts 'bad-signature' after passing the status gate, which pins the refusal to the signer check. The owner is a live codeless EOA (ownereoa, ownernonce 1145), so the signed path is open at the block. The open bid and balance agree to the wei (bid15amount, balance, bid15open) and mkbid15 confirms the February 2021 deposit tx. The rotation path is unaffected by migration: addguard shows addSigner guarded only by 'Ownable: caller is not the owner', with no signature and no set membership required, so the owner can rotate before or after its account takes code - the card's justification and action, and the migration-notice condition (step 6) is stated through these guards. The GAS STATICCALL pair (ecrecover check) rules out a fixed-gas defect."
  claims: "fd7bdf483a53323ad17b2ee2e09d49cacfc1991c409f3db4683c3a20b21cc670"
related: []
---

## What happens

Bid actions here take a signature from a stored signer set holding one address: the contract's owner. If that account takes real code, the bid actions revert until the owner adds a fresh signer (no signature needed). The ETH here is one open bid, a user's deposit, paid back by the signed cancel.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1478b3300b4e284f4ca51075d37262360516a201#code) checks a bid's signature against the stored set and reverts 'bad-signature' when the signer is not in it.
- [A February 2021 bid](https://etherscan.io/tx/0x1b714559d161fbe62aa09b1d5da1b308b336bc149c59a2df8dbbc94c3122816c) is still open here; its deposit is this contract's whole balance.
- The [signer set](https://etherscan.io/address/0x1478b3300b4e284f4ca51075d37262360516a201#code) holds exactly one member, and the contract's owner() call returns that address.

## Reviewer notes

### Mechanism

Each bid function reads the bid's record from the mapping at slot 3 keyed by the 64-bit id (keccak(abi.encode(id, 3))): the record's low byte must be 0 for makeBid and upBid and 1 for cancelBid and claimBid, else the call reverts ('bid-reserved', 'bid-is-not-reserved'). It then packs the id into 8 bytes followed by one 32-byte word (msg.value for makeBid and upBid, zero for the other two), hashes the 40 bytes, and calls the ecrecover precompile through one static call preceded by GAS, so the sender's whole remaining limit is available and no fixed gas amount sits in the code. An empty precompile answer (an unparseable signature) reverts bare; otherwise the recovered address must sit in a stored signer set (an EnumerableSet: length at slot 1, positions at keccak(abi.encode(member, 2))), else the call reverts 'bad-signature'. makeBid and upBid then store msg.value as the bid's amount (slot+1) and set its status byte to 1; cancelBid sets 2 and sends the amount to the caller; claimBid sets 3 and sends the call's own msg.value. addSigner and revokeSigner rewrite the set behind only 'Ownable: caller is not the owner', with no signature, so the holder can rotate the signer before or after its account takes real code. At the block the set holds exactly the owner, an EOA with no code; the study's trace of three February 2021 bid transactions recovered that same address, and no use of the signed path is known after February 2021.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No fixed gas on the recovery: the precompile's static call is preceded by GAS, so the code fixes no gas amount and the gas half of the change cannot fail a call here by itself.
- Ruled out: No ERC-1271 path: the recovered address is compared only with the stored set; beside the two ETH payouts the runtime code's only subcall is the precompile (one GAS STATICCALL, two GAS CALL, no delegatecall).
- Ruled out: Not permanently locked: addSigner is guarded only by msg.sender, so even after the owner's account takes real code the owner can add a fresh signer, whose cancel pays the open bid out.
- Ruled out: An EIP-7702 delegation keeps working: the change refuses only accounts with real code, and the owner's account holds none at the block.
- Ruled out: One address runs this code (the dossier's family scan lists no copies and no dependents), so the card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
