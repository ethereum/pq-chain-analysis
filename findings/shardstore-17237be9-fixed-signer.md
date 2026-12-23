---
id: shardstore-17237be9-fixed-signer
format: 2
title: Shard purchases stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no function replaces the key and buyers cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  name: ShardStore
  code: verified
  code_url: https://etherscan.io/address/0x17237be9cd126e58d3a0f798d3d55651c0e57aaa#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5ff4b7473e5078680b3ac4ea8711fc6ff13f127'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, deploy a new store with another signer and authorise it in
  the shard and LOOMI contracts.
evidence_level: source
checks:
- id: ctor
  source: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  file: contracts/shard-store/ShardStore.sol
  lines:
  - 34
  - 40
  has: signer = _signer;
  says: the constructor sets the signer, the one write to it in the source
  for:
  - action
  - justification
  - what
- id: nosetter
  selector: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner
  for:
  - justification
- id: gate
  source: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  file: contracts/shard-store/ShardStore.sol
  line: 57
  has: require(_validateData(shards, nonce, signature), "Invalid Data Provided");
  says: a purchase reverts unless the signature is accepted
  for:
  - evidence-1
- id: digest
  source: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  file: contracts/shard-store/ShardStore.sol
  line: 83
  has: keccak256(abi.encodePacked(_shards, _nonce, _msgSender()))
  says: the signed message names the caller
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  file: contracts/shard-store/ShardStore.sol
  lines:
  - 86
  - 87
  has: receivedAddress == signer
  says: the recovered signer must be the stored key; there is no other check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: shards
  source: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  file: contracts/shard-store/ShardStore.sol
  line: 65
  has: MysteryBox.addShards(i, 1, _msgSender());
  says: the caller receives the shards
  for:
  - what
- id: spend
  source: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  file: contracts/shard-store/ShardStore.sol
  line: 70
  has: loomi.spendLoomi(_msgSender(), finalPrice);
  says: the price is taken from the caller's LOOMI balance
  for:
  - what
  - whose
- id: open
  call: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  fn: isPaused()(bool)
  is: false
  says: the store is not paused
  for:
  - evidence-2
  - what
- id: signer
  call: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  fn: signer()(address)
  is: '0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc'
  says: the signer at the block
  for:
  - notes
- id: signercode
  code: '0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: loomi
  call: '0xeb57bf569ad976974c1f861a5923a59f40222451'
  fn: symbol()(string)
  is: LOOMI
  says: purchases are paid in LOOMI
  for:
  - what
- id: mbok
  call: '0x05c1fda8ccd7f392c0fe6555a9ee1214bf9bfb4a'
  data: '0x957e819a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000a11c'
  from: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  is: 0x
  says: the shard contract still accepts this store
  for:
  - what
- id: mbauth
  call: '0x05c1fda8ccd7f392c0fe6555a9ee1214bf9bfb4a'
  data: '0x957e819a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000a11c'
  from: '0x000000000000000000000000000000000000a11c'
  reverts_with: Not Authorised
  says: the shard contract refuses an account it has not authorised
  for:
  - action
- id: look
  call: '0xeb57bf569ad976974c1f861a5923a59f40222451'
  data: '0xbfd77e2b000000000000000000000000000000000000000000000000000000000000a11c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  is: 0x
  says: LOOMI still accepts this store
  for:
  - what
- id: loauth
  call: '0xeb57bf569ad976974c1f861a5923a59f40222451'
  data: '0xbfd77e2b000000000000000000000000000000000000000000000000000000000000a11c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000a11c'
  reverts_with: Not Authorised
  says: LOOMI refuses an account it has not authorised
  for:
  - action
- id: used
  tx: '0xa46fd822e6f85a6dd34bc39788b955fbe705d4791c861c43d84a9e1d542b120b'
  to: '0x17237be9cd126e58d3a0f798d3d55651c0e57aaa'
  ok: true
  says: a purchase of 25 July 2022 went through
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17237be9, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: ShardStore: shard purchases need a signature of one key set at deployment, and players submit
    it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). The store is open. Refuter
    agreed.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: ShardStore: shard purchases need a signature of one key set at deployment, and players submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-pa"
  claims: "50a1cdce8d0cd4c66e163bd902371fce2fe64592a3598252c0678b1eaa7785f3"
related: []
---

## What happens

Players buy game shards here with LOOMI; each purchase needs a signature of one key set at deployment. The store is open; one purchase is from July 2022. If that key's account takes real code, purchases revert: players send them and cannot make the key vouch. An EIP-7702 delegation keeps working.

## Evidence

- [purchaseShard](https://etherscan.io/address/0x17237be9cd126e58d3a0f798d3d55651c0e57aaa#code) reverts unless the signature, which names the caller, recovers to the stored signer.
- [This purchase](https://etherscan.io/tx/0xa46fd822e6f85a6dd34bc39788b955fbe705d4791c861c43d84a9e1d542b120b) went through in July 2022; the store is not paused at the block.

## Reviewer notes

### Mechanism

purchaseShard (lines 50-73) requires a nonce above the caller's last one and _validateData (78-88), which hashes the shards, the nonce and the caller, recovers the signer with OpenZeppelin ECDSA and requires it to equal signer. An empty recovery reverts in the library. signer is written in the constructor (37) and nowhere else; the owner's functions set the price and the pause (93-102), and the address is not a proxy. The player is the caller, so the key's account cannot send the purchase for it, and the player cannot make that account vouch: third-party.

State: open. isPaused is false, and this store is still authorised in the shard contract and in LOOMI: calls to addShards and spendLoomi succeed from it and revert from another account. The signer has no code and nonce 0. The last purchase found is of 25 July 2022 (a lead from XATU). A refused purchase spends no LOOMI.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared (line 87).
- Ruled out: a setter or upgrade for the key: signer has one write, in the constructor.
- Ruled out: closed for good: nothing is capped or dated, and both contracts it calls still accept it.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that takes the LOOMI.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas.
- Ruled out: other ways to get shards in the shard contract were not reviewed; the card is about this store.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
