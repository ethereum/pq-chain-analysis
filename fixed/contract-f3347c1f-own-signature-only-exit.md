---
id: contract-f3347c1f-own-signature-only-exit
format: 2
title: Contributors lose signed reassignment of entries once accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a contributor's account takes real code; the admin can still reassign it with the
  key's signature.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  code: decompiled
  code_url: code/0x7c9f98e3fdfdfb59e2d86f057690863ea96516091cede2f567e6aa05c835aa2a.sol
  copies: 270
  family: '783e1802c31241de99e6809648988858'
value:
  usd: 27068
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell contributors to reassign entries before their accounts take real code; afterwards the admin can move
  one with the key's signature.
evidence_level: bytecode
checks:
- id: verify
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 601585015461188e90600160a060020a03168383613dbd56
  says: the signature check passes the key in slot 21 to the comparison helper
  for:
  - what
- id: cmp
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b600080613dd2613dcc856146d7565b84614604565b600160a060020a0395861695169490941494935050505056
  says: the helper returns whether the recovered address equals that key
  for:
  - notes
- id: rec
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b6001868285856040516000815260200160405260405193845260ff9092166020808501919091526040808501929092526060840192909252608090920191516020810390808403906000865af1
  says: the recovery is a CALL to address 1 given all remaining gas
  for:
  - what
- id: no1271-lib
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-lib-legacy
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 20c13b0b
  absent: true
  says: the library holds no legacy isValidSignature selector
  for:
  - what
- id: no1271-pool
  bytecode: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  has: 1626ba7e
  absent: true
  says: the pool holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: key
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0x15'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: slot 21 holds the signer key 0xaa0afc85bc509270345bb579e6b3f4dffe4d8777
  for:
  - action
- id: key-code
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the signer key's account has no code
  for:
  - action
- id: key-notadmin
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0xba14a628ab53254f165de8d4ad152bc936e747edee89d7a96368534d333d1378'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer key has no admin flag, so it cannot call 0x148b9557 itself
  for:
  - notes
- id: admin
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0xf0cde0f38273326369a6c0bbb09450ade28d7820b2b106fe81084aca8b29982d'
  is: '0x0000000000000000000000000000000000000000000000000000000000010001'
  says: 0x1f85258d5e7d64559452831ac848562bc18672ce has the admin flag (byte 0) set
  for:
  - action
  - what
- id: stage
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the pool is at stage 3
  for:
  - evidence-2
  - what
- id: stagereq
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b80600381111561182f57fe5b825460ff16600381111561183f57fe5b1461184957600080fd5b505056
  says: the stage helper reverts unless the low byte of slot 0 equals the stage asked for
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  is: '15000000000000000000'
  says: the pool holds 15 ETH
  for:
  - whose
- id: payout
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000f3347c1feca81e9e42c263458ec8d6fea3662ea2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064fffe58a200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eec19cde18b4b9d3130999b0aa1fff7a5c13a11100000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000f3347c1feca81e9e42c263458ec8d6fea3662ea200000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 0xfffe58a2 with one contributor, sent by anyone, leaves the pool holding 0 ETH
  for:
  - whose
- id: p6
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0x5af9a558e26cbe614227e562aed33e860d3016041d9246fdb8a1954cdace0229'
  is: '0x000000000000000000000000000000000000000000000000d02ab486cedc0000'
  says: contributor 0xeec19cde18b4b9d3130999b0aa1fff7a5c13a111 is recorded with 15 ETH
  for:
  - whose
- id: pay-allgas
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b600160a060020a03831615156133545781600160a060020a03168160405160006040518083038185875af1
  says: the pay-out helper sends ETH by a CALL with all remaining gas
  for:
  - notes
- id: part-sig
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b6135986135928561456b565b87614604565b600160a060020a0398891698169790971497965050505050505056
  says: that check recovers an eth-signed hex message and compares it with the address passed in
  for:
  - action
  - evidence-1
  - justification
  - what
- id: part-hash
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 8281526020019750505050505050506040518091039020846133e156
  says: it then sends the same hash and a second signature to the check at pc 0x33e1
  for:
  - evidence-1
  - what
- id: part-move
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b151561132157600080fd5b61132d878733886135b456
  says: after both checks it calls the reassign routine with the named contributor and the caller
  for:
  - action
  - evidence-1
  - what
- id: rp-pool
  bytecode: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  has: 73edef75523582b5c0ab24cecdec6c4b51faf399d86313347323
  says: the pool delegate-calls library function 0x13347323 for its contributor reassignment
  for:
  - evidence-2
  - what
- id: ra-pool
  bytecode: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  has: 73edef75523582b5c0ab24cecdec6c4b51faf399d8636c324928
  says: the pool delegate-calls library function 0x6c324928 for the admin reassignment
  for:
  - what
- id: rp-key
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 97505050505050505060405180910390208561184d56
  says: the contributor reassignment sends its hash to the key check at pc 0x184d
  for:
  - evidence-1
  - what
- id: r-stage
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b600080808080885460ff1660038111156135ca57fe5b14156135d557600080fd
  says: the reassign routine reverts only when the stage is 0
  for:
  - evidence-2
  - what
- id: r-flags
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b600160a060020a03871660009081526005890160205260409020600281015490945062010000900460ff16151561360b57600080fd5b600160a060020a03861660009081526005890160205260409020600281015490935062010000900460ff161561364057600080fd
  says: it requires the first address to be a contributor and the second not to be one
  for:
  - what
- id: ra-gate
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b611dcb87610be356
  says: the admin reassignment first requires an admin caller
  for:
  - action
  - justification
  - what
- id: ra-key
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 526020019850505050505050505060405180910390208561184d56
  says: the admin reassignment sends its hash to the key check at pc 0x184d
  for:
  - action
  - justification
  - what
- id: ra-move
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b611eaf878787876135b456
  says: it then calls the reassign routine with the two addresses given
  for:
  - action
  - justification
  - what
- id: p3
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0xb0a9cac778a78242309933680f2759088473da90088081d8a309acd87fd55dae'
  is: '0x000000000000000000000000000000000000000000000000d02ab486cedc0000'
  says: contributor 0x5c6863ca0d1fbd003d106b84125e6a8c462fd635 is recorded with 15 ETH
  for:
  - whose
- id: p3-flag
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0xb0a9cac778a78242309933680f2759088473da90088081d8a309acd87fd55db0'
  is: '0x0000000000000000000000000000000000000000000000000000000000010000'
  says: that contributor's entry has the contributor flag set
  for:
  - whose
- id: stage-before
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0x0'
  at: 7680283
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the pool was at stage 2 at block 7,680,283
  for:
  - what
- id: stage-then
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0x0'
  at: 7680284
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: it moved to stage 3 at block 7,680,284 (2019-05-02)
  for:
  - what
- id: lasttx
  tx: '0xd043d0a27f668cbfd01fdb1e403bd40d335a4fe4f7321f9615545b04604fdb07'
  to: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  ok: true
  says: the admin's signed call 0xa71b00d0 at block 7,570,547, the last recovery found here, succeeded
  for:
  - notes
- id: admin-nonce
  nonce: '0x1f85258d5e7d64559452831ac848562bc18672ce'
  is: 339
  says: the admin has nonce 339
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3347c1f-ssl-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified presale pool (same address as the fixed-signer card). Moved signed-shortcut-lost (removal
    proposed) -> own-signature-only-exit, INFORMATIONAL PQ-16, liveness, candidate: reassignByParticipant (open
    at stage 3) checks the slot-21 key''s co-signature and then the participant''s own ECDSA signature against the
    participant named in the call before handing its entry to the caller; no direct call does the same (reassignByAdmin
    needs an admin and the key); no ERC-1271. Funds are not locked (0xfffe58a2 pays contributors without signatures).
    First refuter objected to the removal (stage helper misread); the author redid as PQ-16; the same refuter agreed.'
related: []
---

## What happens

A contributor can move its entry here to the caller's address only with its own ECDSA signature plus the pool key's. Once its account takes real code, that stops; an EIP-7702 delegation keeps working, and the admin can still move it with the key. Stage 3, reached in May 2019, keeps this path open.

## Evidence

- [The library](https://etherscan.io/address/0xedef75523582b5c0ab24cecdec6c4b51faf399d8#code) checks the pool key's signature, then the contributor's own, then gives the caller the entry; no ERC-1271.
- [This pool](https://etherscan.io/address/0xf3347c1feca81e9e42c263458ec8d6fea3662ea2#code) routes 0x089fff19 to that path; its reassign routine reverts only at stage 0, and the pool is at stage 3.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. Pool 0x089fff19 delegate-calls library 0x13347323 (body pc 0x1180): it hashes 'reassignByParticipant', the pool, a contributor address A from the call, the caller and further arguments; checks that hash at pc 0x184d against the key in slot 21 (0xaa0afc85…8777, unused nonce, expiry block); then at pc 0x33e1 recovers a second signature over the hash as an eth-signed 64-character hex message (ecrecover, all gas) and requires it to equal A; then calls routine 0x35b4 with A as the old holder and the caller as the new one. 0x35b4 reverts only at stage 0, requires A to have the contributor flag (byte 2 of its flags in the mapping at slot 5) and the caller not to, and moves the entry. The only other caller of 0x35b4 is library 0x6c324928 (pool 0xc519c77b): admin caller (flag byte 0; 0x1f85258d…72ce has it, nonce 339, no code) plus the slot-21 key's signature, moving any entry between two addresses given. The pool is at stage 3 since block 7,680,284. Payouts (0xfffe58a2) go to the contributor's address with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 281 addresses run this code.
- Ruled out: the earlier removal: it read routine 0x35b4 as needing stage 0; it reverts only at stage 0, so the path is open at stage 3.
- Ruled out: a direct call (PQ-19): 0x35b4 is entered only from pc 0x1329 (this path) and pc 0x1eab (admin reassignment); no function lets a contributor move its own entry without its signature.
- Ruled out: ERC-1271: neither pool nor library holds 0x1626ba7e; the library has no 0x20c13b0b.
- Ruled out: the slot-21 key that co-signs: filed on contract-f3347c1f-fixed-signer; this card covers only the contributor's own signature.
- Ruled out: locked funds: 0xfffe58a2 pays a contributor's ETH to its address from any sender with all gas and no signature, so migrating loses only the reassignment.
- Ruled out: the family: 281 addresses run this code; the study names this one the richest; each copy has its own state and row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
