---
id: contract-88cf4a80-fixed-signer
format: 2
title: Operator bot's signed paths stop once its fixed signer keys take real code
status: candidate
severity: INFORMATIONAL
justification: Works until the fixed key's account takes real code; the code cannot replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47'
  code: bytecode
  code_url: https://etherscan.io/address/0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Deploy a replacement with new keys before either fixed key's account takes real code; the code cannot change
  them.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47'
  has: 573d6000803e3d6000fd5b505050602060405103516001600160a01b031673f96d10598ef6aeb1de197163f92d6866c7404e65
  says: the precompile's answer is masked to an address and compared with the key; the shape repeats 4 times
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  bytecode: '0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47'
  has: 6001600160a01b031673f96d10598ef6aeb1de197163f92d6866c7404e656001600160a01b031614
  says: a recovered address is checked for equality with the key 0xf96d… written into the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notproxy
  code: '0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47'
  is: contract
  bytes: 8828
  says: plain runtime code at the address, so the constant key can only change with new code
  for:
  - action
  - justification
- id: keycode
  code: '0xf96d10598ef6aeb1de197163f92d6866c7404e65'
  is: empty
  says: the key's account has no code at the block
  for:
  - what
- id: keynonce
  nonce: '0xf96d10598ef6aeb1de197163f92d6866c7404e65'
  is: 0
  says: the key's account has sent no transaction
  for:
  - notes
- id: gate
  bytecode: '0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47'
  has: 336001600160a01b037f000000000000000000000000d5cfae7da2a5c32bdebd17ffbfbaba9a6cec9e8116
  says: entry points require the caller to be the immutable operator 0xd5cfae7d…
  for:
  - what
  - whose
- id: operator
  nonce: '0xd5cfae7da2a5c32bdebd17ffbfbaba9a6cec9e81'
  min: 2245
  says: 'the operator account is in use: 2,245 transactions by the block'
  for:
  - what
  - whose
- id: second-key-recover
  bytecode: '0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47'
  has: fa158015611480573d6000803e3d6000fd5b5050604051601f19015191505073039aaba00acbc2558738bdd1cf2023bec13b0eee
  says: a staticcall's output is loaded and compared with a second constant key 0x039aaba0…
  for:
  - what
- id: second-key-cmp
  bytecode: '0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47'
  has: 73039aaba00acbc2558738bdd1cf2023bec13b0eee6001600160a01b038216146114b6
  says: the recovered address must equal 0x039aaba0… or the call reverts
  for:
  - action
  - what
- id: sel-dfdebc54
  bytecode: '0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47'
  has: 63dfdebc5414
  says: the dispatcher matches selector 0xdfdebc54 of the second-key path
  for:
  - what
- id: slot0-gate
  bytecode: '0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47'
  has: 6000546001600160a01b0316331461130657
  says: that path requires CALLER to equal storage slot 0, not the immutable operator
  for:
  - what
- id: slot0-owner
  storage: '0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47'
  slot: '0x0'
  is: '0x000000000000000000000000ff01550b57499510316976f99f745d5dba289303'
  says: slot 0 holds 0xff01550b…, another account than the operator
  for:
  - what
- id: owner-code
  code: '0xff01550b57499510316976f99f745d5dba289303'
  is: contract
  bytes: 793
  says: the slot-0 owner is a contract
  for:
  - what
- id: key2-code
  code: '0x039aaba00acbc2558738bdd1cf2023bec13b0eee'
  is: empty
  says: the second fixed key's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-88cf4a80, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: there are two constant keys: path 0xdfdebc54 accepts only 0x039aaba00acbc2558738bdd1cf2023bec13b0eee
    before a token transfer; what-1: the 0xdfdebc54 path is gated by the storage-slot-0 owner 0xff01550b57499510316976f99f745d5dba289303
    (a contract), not the operator; action: left empty; it should say the team can only redeploy with new keys (the
    card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified operator bot: four paths gated on an immutable operator accept signatures only from
    the constant key 0xf96d…4e65, and a fifth path gated on the slot-0 owner (a contract) only from a second constant
    key 0x039a…0eee; all recoveries forward all gas, no proxy, no ERC-1271. Re-rated MEDIUM -> INFORMATIONAL PQ-17
    (migration notice: the keys must move their accounts to code; both have no code; holds dust ETH). Candidate
    on bytecode evidence. Reader corrections from the refuter: the card named one key and one caller; it now names
    the second key and the owner-gated path (refuter''s checks plus a code check of the second key), and an action
    (redeploy with new keys).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares ecrecover (precompile 1) output with PUSH20 keys 0xf96d\u20264e65 and 0x039a\u20260eee, the only signer constants; no proxy, keys have no code"
  claims: "761d15aff6f3ffbed18e9eaaf1e54c2ec83f4f8ad9c98f8d3e64278ab2b82da3"
related: []
---

## What happens

This unverified bot answers one operator account, and on one path its slot-0 owner, a contract. Its signed paths accept only keys 0xf96d…4e65 and 0x039a…0eee, both fixed in its code. If either key's account takes real code, its paths refuse it; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x88cf4a8047b5ab9278ef1a15dd22f30fef04dc47#code) compares the recovered signer with the constant 0xf96d10598ef6aeb1de197163f92d6866c7404e65 four times.

## Reviewer notes

### Mechanism

Unverified runtime code (8,828 bytes). Most entry points first require CALLER to equal an immutable operator, 0xd5cfae7da2a5c32bdebd17ffbfbaba9a6cec9e81, an account without code that has sent 2,245 transactions by the block. Four paths hash their arguments with keccak256, call the ecrecover precompile (target 1) forwarding all gas, and require the returned address to equal the PUSH20 constant 0xf96d10598ef6aeb1de197163f92d6866c7404e65. The constant is part of the code; the code has no DELEGATECALL and the proxy slots are empty, so nothing can replace the key. The key's account has no code and nonce 0 at the block. One recovery path sits next to a WETH withdraw(uint256) call; what each signed path does beyond that was not decoded. A fifth recovery path, selector 0xdfdebc54, requires CALLER to equal the storage slot-0 owner 0xff01…9303 (a contract) and the recovered address to equal a second constant, 0x039aaba00acbc2558738bdd1cf2023bec13b0eee, before a token transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: every recovery forwards all gas (GAS before STATICCALL), so the higher price alone breaks nothing.
- Ruled out: an ERC-1271 or code-size branch for the signer: the recovered address goes straight into an equality check with the constant.
- Ruled out: a proxy or upgrade: the tool found empty proxy slots and no DELEGATECALL or upgrade selector.

### Questions

- Who holds the key 0xf96d10598ef6aeb1de197163f92d6866c7404e65 (its account has never sent a transaction), and whether the operator can do the same acts without the signature, is not decoded from the unverified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
