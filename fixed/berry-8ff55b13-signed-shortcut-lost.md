---
id: berry-8ff55b13-signed-shortcut-lost
format: 2
title: Berry token holders whose accounts take real code lose gasless permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  name: Berry
  code: bytecode
  code_url: https://etherscan.io/address/0x8ff55b13f45ce3df760511f3e1b32a02b507d40c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x916f1497ad69f277c73f1de37e3f05dc01aeea96'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Tell holders to use approve directly, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: bytecode
checks:
- id: name
  call: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  fn: name()(string)
  is: Berry
  says: the token's on-chain name is Berry
  for:
  - name
  - what
- id: permit-sel
  selector: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: recover
  bytecode: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  has: 60805f60015afa93853d51036103f757
  says: permit staticcalls the ecrecover precompile with all gas and jumps to the revert when the result differs
    from the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  has: 63ddafbaef5f526004601cfd
  says: the jump target reverts with InvalidPermit()
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271oz
  bytecode: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-2
  - what
- id: approve
  call: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x916f1497ad69f277c73f1de37e3f05dc01aeea96'
  is: true
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  fn: totalSupply()(uint256)
  is: '255894269196277496655084170'
  says: the token's supply at the block
  for:
  - whose
- id: owner
  call: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  fn: owner()(address)
  is: '0x916f1497ad69f277c73f1de37e3f05dc01aeea96'
  says: the contract's owner
  for:
  - whose
- id: owner-bal
  call: '0x8ff55b13f45ce3df760511f3e1b32a02b507d40c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x916f1497ad69f277c73f1de37e3f05dc01aeea96'
  is: '200090000000000000000000000'
  says: the owner holds most of the supply and other holders the rest
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ff55b13, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BERRY token (bytecode evidence, candidate): permit recovers an ECDSA signature that
    must equal the holder (all gas forwarded; InvalidPermit otherwise), with no ERC-1271 selector in either form
    and no other signed path, beside a direct approve. A holder whose account takes real code loses only permit:
    a migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). whose is mixed: the owner, an
    account with no code, holds about 200.09M of the 255.9M supply. The name Berry comes from name(), backed by
    a check. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/invalid bytecode: ecrecover result compared with owner, else InvalidPermit; no 1626ba7e or 0b135d3f (absent:true); direct approve returns true; name Berry on chain"
  claims: "83911eb93de891a13bbe82aaaa0018598315104089c702886e72a176d93ab1d0"
related: []
---

## What happens

The Berry token lets a holder approve a spender with an ECDSA-signed permit, or with a direct approve call. Permit accepts only a signature that recovers to the holder, with no ERC-1271 path, so a holder whose account takes real code loses it; approve still works.

## Evidence

- The [contract's unverified code](https://etherscan.io/address/0x8ff55b13f45ce3df760511f3e1b32a02b507d40c#code) recovers the permit signer and reverts with InvalidPermit unless it is the holder.
- The [code](https://etherscan.io/address/0x8ff55b13f45ce3df760511f3e1b32a02b507d40c#code) has no ERC-1271 call; approve takes no signature.

## Reviewer notes

### Mechanism

Unverified Solady-style ERC20 (name Berry, symbol BERRY). permit (selector 0xd505accf) checks the deadline, builds the EIP-712 digest from the stored nonce and DOMAIN_SEPARATOR, and staticcalls the ecrecover precompile (address 1) forwarding all gas. It compares the returned address with the owner argument and jumps to revert InvalidPermit (0xddafbaef) on mismatch; otherwise it bumps the nonce, writes the allowance and emits Approval. Under EIP-8151 the precompile returns nothing for an owner with real code, so permit reverts for that owner. approve (0x095ea7b3) sets the allowance for msg.sender with no signature. The owner EOA 0x916f…ea96 holds 2.0009e26 of the 2.5589e26 supply; the rest sits with other holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor the shifted form 0x0b135d3f.
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 1, GAS, STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a proxy: the address runs its own 3,475-byte code; the scaffold found no implementation and no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
