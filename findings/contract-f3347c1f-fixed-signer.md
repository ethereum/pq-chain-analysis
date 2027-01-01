---
id: contract-f3347c1f-fixed-signer
format: 2
title: Forwarded calls and reassignments need a fixed key, lost if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pool admins lose the co-signed call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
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
unfixed: third-party
action: Keep the account of key 0xaa0afc85bc509270345bb579e6b3f4dffe4d8777 free of real code while forwarded calls
  or reassignments may be needed.
evidence_level: bytecode
checks:
- id: fwd-pool
  bytecode: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  has: 73edef75523582b5c0ab24cecdec6c4b51faf399d863148b9557
  says: the pool delegate-calls library function 0x148b9557 for its forwarded call
  for:
  - what
- id: fwd-admin
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b6113ce87610be3565b6114b08784846040517f666f72776172645472616e73616374696f6e00000000000000000000000000
  says: 0x148b9557 first requires an admin caller, then hashes 'forwardTransaction' and the call
  for:
  - action
  - what
- id: fwd-verify
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 6040908101955093505050505180910390208561184d56
  says: the forwarded call's hash goes to the signature check at pc 0x184d
  for:
  - what
- id: fwd-call
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 90a185600160a060020a03166000861161157a575a61157c565b855b600086
  says: after the check the pool makes the call with the given gas, or all gas if none
  for:
  - notes
- id: onlyadmin
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b600160a060020a033316600090815260058201602052604090206002015460ff161515610c0f57600080fd5b5056
  says: the admin gate requires the caller's flag in the pool's mapping at slot 5
  for:
  - notes
- id: verify
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 601585015461188e90600160a060020a03168383613dbd56
  says: the signature check passes the key in slot 21 to the comparison helper
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: cmp
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b600080613dd2613dcc856146d7565b84614604565b600160a060020a0395861695169490941494935050505056
  says: the helper returns whether the recovered address equals that key
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b6001868285856040516000815260200160405260405193845260ff9092166020808501919091526040808501929092526060840192909252608090920191516020810390808403906000865af1
  says: the recovery is a CALL to address 1 given all remaining gas
  for:
  - evidence-1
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
  - evidence-1
  - what
- id: no1271-pool
  bytecode: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  has: 1626ba7e
  absent: true
  says: the pool holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: keywrite
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 60158a018054600160a060020a031916600160
  says: library function 0x7e8bd5fb writes the key in slot 21
  for:
  - evidence-2
  - justification
  - what
- id: nosetter
  bytecode: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  has: 7e8bd5fb
  absent: true
  says: the pool's code never names 0x7e8bd5fb, so it cannot call it
  for:
  - evidence-2
  - justification
  - what
- id: key
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0x15'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: slot 21 holds the signer key 0xaa0afc85bc509270345bb579e6b3f4dffe4d8777
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key-code
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the signer key's account has no code
  for:
  - action
  - justification
  - what
- id: key-nonce
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 223
  says: the signer key has nonce 223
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
- id: admin-code
  code: '0x1f85258d5e7d64559452831ac848562bc18672ce'
  is: empty
  says: that admin has no code
  for:
  - notes
- id: stage
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the pool is at stage 3
  for:
  - what
- id: stagereq
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b80600381111561182f57fe5b825460ff16600381111561183f57fe5b1461184957600080fd5b505056
  says: the stage helper reverts unless the low byte of slot 0 equals the stage asked for
  for:
  - notes
- id: depstage
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 60006124a387600061182356
  says: the deposit body (0x914293e7) requires stage 0
  for:
  - notes
- id: depsig
  bytecode: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  has: 5b73edef75523582b5c0ab24cecdec6c4b51faf399d86338ac816e600086866040517f6465706f7369740000000000
  says: the pool's deposit first checks a signature over 'deposit', the pool and the caller
  for:
  - notes
- id: nostage0
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: '6000613231'
  absent: true
  says: the library never calls its stage setter with a literal stage 0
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
  - what
  - whose
- id: payout
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000f3347c1feca81e9e42c263458ec8d6fea3662ea2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064fffe58a200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eec19cde18b4b9d3130999b0aa1fff7a5c13a11100000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000f3347c1feca81e9e42c263458ec8d6fea3662ea200000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 0xfffe58a2 with one contributor, sent by anyone, leaves the pool holding 0 ETH
  for:
  - what
  - whose
- id: p6
  storage: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  slot: '0x5af9a558e26cbe614227e562aed33e860d3016041d9246fdb8a1954cdace0229'
  is: '0x000000000000000000000000000000000000000000000000d02ab486cedc0000'
  says: contributor 0xeec19cde18b4b9d3130999b0aa1fff7a5c13a111 is recorded with 15 ETH
  for:
  - what
  - whose
- id: pay-allgas
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b600160a060020a03831615156133545781600160a060020a03168160405160006040518083038185875af1
  says: the pay-out helper sends ETH by a CALL with all remaining gas
  for:
  - what
- id: deptx
  tx: '0xf9ce32ff0c48d1ebc6cedc694d92ea49b2a8ef184a0eecd3e5997235736a70d7'
  to: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  ok: true
  says: a deposit to this pool at block 7,561,326 succeeded
  for:
  - notes
- id: rp-pool
  bytecode: '0xf3347c1feca81e9e42c263458ec8d6fea3662ea2'
  has: 73edef75523582b5c0ab24cecdec6c4b51faf399d86313347323
  says: the pool delegate-calls library function 0x13347323 for its contributor reassignment
  for:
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
  - action
  - what
- id: r-stage
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 5b600080808080885460ff1660038111156135ca57fe5b14156135d557600080fd
  says: the reassign routine reverts only when the stage is 0
  for:
  - action
  - what
- id: ra-key
  bytecode: '0xedef75523582b5c0ab24cecdec6c4b51faf399d8'
  has: 526020019850505050505050505060405180910390208561184d56
  says: the admin reassignment sends its hash to the key check at pc 0x184d
  for:
  - action
  - what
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
  - evidence-3
  - what
- id: admin-nonce
  nonce: '0x1f85258d5e7d64559452831ac848562bc18672ce'
  is: 339
  says: the admin has nonce 339
  for:
  - action
- id: "who-sends"
  tx: "0xd043d0a27f668cbfd01fdb1e403bd40d335a4fe4f7321f9615545b04604fdb07"
  to: "0xf3347c1feca81e9e42c263458ec8d6fea3662ea2"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3347c1f-rot-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified presale pool (281 copies, this the richest; library 0xedef...99d8). Moved rotate-signer
    -> fixed-signer, INFORMATIONAL PQ-17, liveness, candidate: the admin''s forwarded calls and both reassignment
    paths (contributor''s and admin''s; refused only at stage 0) need an ECDSA signature from the slot-21 key 0xaa0a...8777
    (no code), which nothing the pool calls can replace; no ERC-1271. Dormant at stage 3 since block 7,680,284;
    last recovery found at 7,570,547; the admin (nonce 339) could still act. 15 ETH recorded as a contributor''s,
    payable to it without signatures. Consistent with contract-937478e7-fixed-signer (same key). First refuter objected
    (missing reassignment paths, dormancy); the author redid; the same refuter agreed.'
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Forwarded calls and reassignments are refused acts; anyone can pay the 15 ETH to its contributor with no signature (checked), so no funds are locked; the key setter is unreachable; 39 checks pass."
  claims: "25e9fd41d65d172f5d432ede23019cb0bd85150dfc82201bb6b12203502b9113"
related: []
---

## What happens

This pool's admin calls and entry reassignments need an ECDSA signature from one stored key nothing replaces. If that key's account takes real code, both stop and pool admins can't make it vouch; a 7702 delegation still works. Anyone can pay out its 15 ETH without a signature.

## Evidence

- [The library](https://etherscan.io/address/0xedef75523582b5c0ab24cecdec6c4b51faf399d8#code) recovers each signature by ecrecover and accepts only the key in slot 21; no ERC-1271 path.
- [This pool](https://etherscan.io/address/0xf3347c1feca81e9e42c263458ec8d6fea3662ea2#code) never calls the library function that writes slot 21, so its key stays.
- [The admin's signed call at block 7,570,547](https://etherscan.io/tx/0xd043d0a27f668cbfd01fdb1e403bd40d335a4fe4f7321f9615545b04604fdb07), the last recovery found here, passed the key's check.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. The pool delegate-calls the constant library 0xedef7552…99d8, storage from slot 0. Six library paths check a signature through one routine (pc 0x184d): unused nonce, expiry block, ecrecover (address 1, all gas) of the eth-signed hash, equal to the key in slot 21. Deposit, payToPresale and the signed withdraw need stage 0 (helper 0x1823); the pool is at stage 3, and the stage setter is called only with 1, 2 and 3. Open at stage 3: the forwarded call (pool 0x1fb75dbf, library 0x148b9557; admin caller, flag byte 0 in the mapping at slot 5, then the key's signature, then the call), the contributor reassignment (pool 0x089fff19, library 0x13347323; the key's signature plus the contributor's own, entry moves to the caller) and the admin reassignment (pool 0xc519c77b, library 0x6c324928; admin caller plus the key's signature). Both reassignments end in routine 0x35b4, which reverts only at stage 0. Only library function 0x7e8bd5fb (pc 0x2081) writes slot 21; the pool never names it. 0xfffe58a2(address[]) pays ETH to listed contributors, no signature or caller check; at the block it sends all 15 ETH to 0xeec19cde…a111. Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 281 addresses run this code.
- Ruled out: a direct path: the forwarded call and the admin reassignment need an admin caller and the key's signature; the key has no admin flag.
- Ruled out: deposit, payToPresale and the signed withdraw need stage 0, closed at stage 3 (the setter is called only with 1, 2, 3). Earlier draft wrongly read routine 0x35b4 as needing stage 0; it reverts only at stage 0.
- Ruled out: the contributor's own second signature on the reassignment: a separate check, filed on this address under own-signature-only-exit (the signed-shortcut-lost row).
- Ruled out: fixed gas: the recovery forwards all gas. Locked funds: 0xfffe58a2 pays the 15 ETH to its contributor, any sender, all gas.
- Ruled out: dormancy: stage 2 at block 7,680,283, 3 at 7,680,284; last recovery found at 7,570,547 (dossier); admin 0x1f85258d…72ce has no code, nonce 339. Multicall3 did not exist in 2019, so no balance check is cited for then.
- Ruled out: the family: 281 addresses run this code; the study names this one the richest; each copy has its own state and row.
- Ruled out: consistency: the same key is the signer on contract-937478e7-fixed-signer (earlier pool version), also fixed-signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
