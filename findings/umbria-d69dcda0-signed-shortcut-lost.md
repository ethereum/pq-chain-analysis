---
id: umbria-d69dcda0-signed-shortcut-lost
format: 2
title: Umbria holders whose accounts take real code lose delegation by signature
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  name: Umbria
  code: bytecode
  code_url: https://etherscan.io/address/0xd69dcda0c110031394e3274b1846fdf118d9efcf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell UMBR holders to delegate by calling delegate from their own account once it takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  fn: name()(string)
  args: []
  is: Umbria
  says: the token names itself Umbria
  for:
  - name
  - what
- id: symbol
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  fn: symbol()(string)
  args: []
  is: UMBR
  says: the token's symbol is UMBR
  for:
  - what
- id: decimals
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  fn: decimals()(uint8)
  args: []
  is: 18
  says: the token has 18 decimals
  for:
  - evidence-3
- id: supply
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  fn: totalSupply()(uint256)
  args: []
  is: '10000000000000000000000000'
  says: the supply is 10000000000000000000000000 raw units (10,000,000 UMBR at 18 decimals)
  for:
  - evidence-3
- id: typehash
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  fn: DELEGATION_TYPEHASH()(bytes32)
  args: []
  is: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: the token signs delegations with the Compound Delegation type hash
  for:
  - what
- id: sel-bysig
  selector: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - what
- id: sel-delegate
  selector: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  fn: delegate(address)
  says: the code has delegate
  for:
  - evidence-2
  - what
- id: no-permit
  selector: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no permit
  for:
  - notes
- id: recover
  bytecode: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  has: '6000600182888888'
  says: delegateBySig sets up a call to the ecrecover precompile (address 1) with the digest, v, r and s
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: gas
  bytecode: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  has: 039080840390855afa
  says: the recovery STATICCALL is given all remaining gas (GAS before STATICCALL)
  for:
  - evidence-1
- id: nonzero
  bytecode: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  has: 14156110c757
  says: after the recovery the code goes on only when the recovered address is not zero, else it reverts
  for:
  - evidence-1
  - what
- id: nonce
  bytecode: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  has: '891461115657'
  says: the nonce argument must equal the signer's stored nonce, which is incremented
  for:
  - evidence-1
- id: expiry
  bytecode: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  has: '8742111561119957'
  says: the call reverts once block.timestamp is past the expiry
  for:
  - evidence-1
- id: to-delegate
  bytecode: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  has: 6111a3818b61177b56
  says: delegateBySig then jumps to the internal delegate step at 0x177b with the recovered signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  bytecode: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  has: 6108e8338261177b56
  says: delegate(address) jumps to the same internal delegate step with CALLER as the delegator
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: event
  bytecode: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  has: 3134e8a2e6d97e929a7e54011ea5485d7d196dd5f0ba4d4ef95803e8e3fc257f
  says: the code emits DelegateChanged
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, so it never asks a holder's account
  for:
  - notes
- id: zero-revert
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000000c01f31f330cedb8c87155d6a0239d121f68c2e3acd52b0a89d5ad671b843dccc66414b3c1bf6742ea8910d48445ec1ff0b364533a20d57ac93e1bbd8ecc274ed'
  reverts_with: 'Umbr::delegateBySig: invalid signature'
  says: 'a signature that recovers to zero (v = 0) is refused with Umbr::delegateBySig: invalid signature'
  for:
  - evidence-1
  - what
- id: bysig-live
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bc01f31f330cedb8c87155d6a0239d121f68c2e3acd52b0a89d5ad671b843dccc66414b3c1bf6742ea8910d48445ec1ff0b364533a20d57ac93e1bbd8ecc274ed'
  override:
    '0xd69dcda0c110031394e3274b1846fdf118d9efcf':
      stateDiff:
        '0x9a76b419377b9601425104b9b7d2661ddbf998f5b842fe40413d5e9c5413a523': '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: 0x
  says: 'a delegation signed by a fresh key with nonce 5 is accepted once that key''s stored nonce is 5: live, signer
    recovered'
  for:
  - what
- id: bysig-nonce
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bc01f31f330cedb8c87155d6a0239d121f68c2e3acd52b0a89d5ad671b843dccc66414b3c1bf6742ea8910d48445ec1ff0b364533a20d57ac93e1bbd8ecc274ed'
  reverts_with: 'Umbr::delegateBySig: invalid nonce'
  says: the same delegation without the override is refused for its nonce, since the key's stored nonce is 0
  for:
  - what
- id: direct-call
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1a56fa9dac5c1ea50c4f481d8cc75b27eb64d474'
  is: 0x
  says: a holder can delegate its votes by a direct call to delegate(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-log
  logs: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 10818318
  to: 10818318
  count: 1
  has: 1a56fa9dac5c1ea50c4f481d8cc75b27eb64d474
  says: at creation, block 10818318, the token's one Transfer went to 0x1a56fa9dac5c1ea50c4f481d8cc75b27eb64d474
  for:
  - evidence-3
- id: minter-bal
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a56fa9dac5c1ea50c4f481d8cc75b27eb64d474'
  is: '5832672999999999999968377'
  says: 0x1a56fa9dac5c1ea50c4f481d8cc75b27eb64d474 holds 5832672999999999999968377 raw units, more than half of
    the supply
  for:
  - evidence-3
- id: minter-eoa
  code: '0x1a56fa9dac5c1ea50c4f481d8cc75b27eb64d474'
  is: empty
  says: the minted-to account has no code
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  is: '0'
  says: the token contract holds 0 wei
  for:
  - notes
- id: self-bal
  call: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  is: '0'
  says: the token contract holds 0 of its own token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d69dcda0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Umbria (UMBR), unverified Compound-style token (bytecode, so a candidate): delegateBySig recovers
    with ECDSA only (all gas; a zero recovery reverts; no ERC-1271), and delegate does the same step by direct call.
    Live: the refuter''s fresh key signed nonce 0, and delegateBySig succeeds at the block with no override. LOW
    -> INFORMATIONAL PQ-19, liveness. The refuter agreed and explained the author''s nonce override (the author
    had signed nonce 5). The question of which contract counts the votes stays open.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned-block checks confirm live ECDSA-only delegateBySig and the same delegation by direct call, matching PQ-19; supply and holder checks pass, and no duplicate is listed."
  claims: "9bd02a543bb929720b2b9801aea2daa3a88ee3d25fc90b5ae2eb73b51d9784da"
related: []
---

## What happens

The Umbria (UMBR) token lets a holder delegate its votes with an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses only the signed way, which is live at the block; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xd69dcda0c110031394e3274b1846fdf118d9efcf#code) recovers the signer with ecrecover, refuses a zero result, checks nonce and expiry, then moves the signer's votes.
- [delegate](https://etherscan.io/address/0xd69dcda0c110031394e3274b1846fdf118d9efcf#code) moves the caller's votes through the same step, with no signature.
- [The mint](https://etherscan.io/tx/0x2b023f84a2b862254622e0f2459df58b30394b51182acddcb2b6409655303b7c) sent all 10,000,000 UMBR to an account without code; it holds more than half at the block.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode: a Compound-style governance token named Umbria (UMBR) with no owner, no pause and no permit. delegateBySig(delegatee, nonce, expiry, v, r, s) builds an EIP-712 digest from the Compound domain type hash, the name, the chain id and this address, and the Delegation type hash; it calls the ecrecover precompile (address 1) with all remaining gas. A zero result reverts with Umbr::delegateBySig: invalid signature, which is what a signer whose account has real code gets under EIP-8151. It then requires nonce == nonces[signer]++ (slot 5), else Umbr::delegateBySig: invalid nonce, and block.timestamp <= expiry, then jumps to the internal delegate step at 0x177b with the recovered signer. delegate(address) jumps to the same step with CALLER as the delegator. The step writes the delegate, emits DelegateChanged and moves the delegator's balance as votes. No flag, owner or window sits on either path: a delegation signed by a fresh key, whose stored nonce is set to 5 by a state override, is accepted at the block, and without the override it is refused for its nonce, so the signed path is live and the recovered signer is the key. The code has no ERC-1271 selector, so a holder's account is never asked. The whole supply of 10,000,000 UMBR was minted to an account without code, which holds more than half of it at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount on the recovery: the only STATICCALL forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed or dormant signed path: delegateBySig checks only the recovered signer, its nonce and the expiry, and a freshly signed delegation is accepted at the block.
- Ruled out: a permit or other signed approval: the code has no permit selector; approve is a direct call.
- Ruled out: a proxy or unused implementation: the tool found no DELEGATECALL and empty proxy slots, and the token's supply sits with holders.

### Questions

- Which contract, if any, counts UMBR votes (getPriorVotes)? The code is unverified and no dependent is recorded, so the reader cannot tell what delegation decides.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
