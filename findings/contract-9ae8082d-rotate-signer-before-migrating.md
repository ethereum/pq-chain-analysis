---
id: contract-9ae8082d-rotate-signer-before-migrating
format: 2
title: Owner's liquidity removal stops if the router's signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the key before then.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  code: bytecode
  code_url: https://etherscan.io/address/0x9ae8082dc884be36d2e92976acd348ce647de99a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6ef857790c90de95989b45b70d28de427bc33abe'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: remove-entry
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 8063ffc677801461058957
  says: selector 0xffc67780, a liquidity removal that takes a bytes signature last, is dispatched to 0x0589
  for:
  - what
- id: eth-entry
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 638fac6d60146103f4
  says: selector 0xffc67780's ETH variant, 0x8fac6d60, is dispatched to 0x03f4
  for:
  - notes
- id: eth-same
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 308b8b61206456
  says: the ETH variant calls the same internal removal (0x2064) with the router itself as recipient
  for:
  - what
- id: verify
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 6120af33828761319e565b15156001146120d057
  says: the internal removal calls the signature check (0x319e) with the caller and the pair, and continues only
    if it returns true
  for:
  - evidence-1
  - justification
  - what
- id: struct
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 5b600354604080517f0d431a08a566bbfe8a
  says: the signature check hashes a typed struct that includes the nonce in slot 3
  for:
  - notes
- id: ecrec
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 6000600189858585604051600081526020016040526040516134d79493929190613be0565b6020604051602081039080840390855afa1580156134f957
  says: the check calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas, reading the answer
    from a zeroed word
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 600454919250906001600160a01b0316613224828861348b565b6001600160a01b031614
  says: the recovered address is compared for equality with the signer stored in slot 4
  for:
  - evidence-1
  - justification
  - what
- id: nonce-inc
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 5b6003546120de90600161417b565b600355
  says: after the check passes the nonce in slot 3 goes up by one
  for:
  - notes
- id: pull
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 6040516323b872dd60e01b81526001600160a01b038216906323b872dd
  says: the removal then pulls the pool shares with transferFrom
  for:
  - notes
- id: burn
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 600080826001600160a01b03166389afcb448a6040518263ffffffff
  says: the removal calls the pair's burn
  for:
  - notes
- id: junk-sig
  call: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  data: '0xffc67780000000000000000000000000b3777e500679ebf658992191397d5025d22a5346000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ef857790c90de95989b45b70d28de427bc33abe00000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6ef857790c90de95989b45b70d28de427bc33abe'
  reverts_with: invalid signature
  says: a removal by the owner with a signature not made by the stored signer reverts with 'invalid signature'
  for:
  - evidence-1
  - what
- id: sim-ok
  call: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  data: '0xffc67780000000000000000000000000b3777e500679ebf658992191397d5025d22a5346000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ef857790c90de95989b45b70d28de427bc33abe00000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c09d9c66a6f1182072d49cad771a56dea934c0e918ca9a5ace644246f58a8fd391874d03f62ce99d473af30fbf4ee5892170e2b2944635f5e6cb740ffcd4c8f78'
  from: '0x6ef857790c90de95989b45b70d28de427bc33abe'
  override:
    '0x9ae8082dc884be36d2e92976acd348ce647de99a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  is: '0x00000000000000000000000000000000000000000000002831732381b969a8460000000000000000000000000000000000000000000000000004cbb8d9ce6001'
  says: with slot 4 set to a test key, its signature lets the owner remove 1000000000000000000 shares; no other
    guard stops it
  for:
  - what
- id: signer
  storage: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  slot: 4
  is: '0xb85dc1eac7ef8d31b87580da29479a2a90e56119'
  says: the stored signer is 0xb85dc1eac7ef8d31b87580da29479a2a90e56119
  for:
  - what
- id: signer-code
  code: '0xb85dc1eac7ef8d31b87580da29479a2a90e56119'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xb85dc1eac7ef8d31b87580da29479a2a90e56119'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - notes
- id: nonce-slot
  storage: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  slot: 3
  is: 1
  says: the nonce in slot 3 is 1
  for:
  - notes
- id: chg-entry
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 63aad2b72314610442
  says: changeSigner(address) (0xaad2b723) is dispatched to 0x0442
  for:
  - evidence-2
- id: chg
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 5b611564612d39565b600480546001600160a01b0319166001600160a01b038316179055
  says: changeSigner runs the owner check (0x2d39) and writes the new address into slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: own
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 5b612d416133b5565b6001600160a01b0316612d52611461565b6001600160a01b031614610e5057
  says: the owner check requires the caller to equal the owner
  for:
  - action
  - evidence-2
  - what
- id: own-slot
  bytecode: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  has: 5b6000546001600160a01b03169056
  says: the owner is read from slot 0
  for:
  - action
- id: owner
  call: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  fn: owner()(address)
  is: '0x6ef857790c90de95989b45b70d28de427bc33abe'
  says: the owner is 0x6ef857790c90de95989b45b70d28de427bc33abe
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner-code
  code: '0x6ef857790c90de95989b45b70d28de427bc33abe'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x6ef857790c90de95989b45b70d28de427bc33abe'
  is: 15
  says: the owner's account has sent 15 transactions
  for:
  - notes
- id: chg-owner
  call: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  data: '0xaad2b7230000000000000000000000006ef857790c90de95989b45b70d28de427bc33abe'
  from: '0x6ef857790c90de95989b45b70d28de427bc33abe'
  is: 0x
  says: changeSigner called by the owner succeeds at the block
  for:
  - action
  - justification
  - what
- id: chg-other
  call: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  data: '0xaad2b7230000000000000000000000006ef857790c90de95989b45b70d28de427bc33abe'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: changeSigner called by anyone else reverts
  for:
  - evidence-2
- id: no-1271
  selector: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: no-rl
  selector: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  fn: removeLiquidity(address,address,uint256,uint256,uint256,address,uint256)
  absent: true
  says: the code has no unsigned removeLiquidity
  for:
  - notes
- id: no-rle
  selector: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  fn: removeLiquidityETH(address,uint256,uint256,uint256,address,uint256)
  absent: true
  says: the code has no unsigned removeLiquidityETH
  for:
  - notes
- id: no-rlp
  selector: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  fn: removeLiquidityWithPermit(address,address,uint256,uint256,uint256,address,uint256,bool,uint8,bytes32,bytes32)
  absent: true
  says: the code has no removeLiquidityWithPermit
  for:
  - notes
- id: no-rlep
  selector: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  fn: removeLiquidityETHWithPermit(address,uint256,uint256,uint256,address,uint256,bool,uint8,bytes32,bytes32)
  absent: true
  says: the code has no removeLiquidityETHWithPermit
  for:
  - notes
- id: no-rlef
  selector: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  fn: removeLiquidityETHSupportingFeeOnTransferTokens(address,uint256,uint256,uint256,address,uint256)
  absent: true
  says: the code has no fee-on-transfer removal
  for:
  - notes
- id: factory
  call: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  fn: factory()(address)
  is: '0x6b7dc714e73b7d06e7d496e0e18122f164a28091'
  says: the router's factory
  for:
  - notes
- id: pairs
  call: '0x6b7dc714e73b7d06e7d496e0e18122f164a28091'
  fn: allPairsLength()(uint256)
  is: '1'
  says: the factory has one pair
  for:
  - what
- id: pair0
  call: '0x6b7dc714e73b7d06e7d496e0e18122f164a28091'
  fn: allPairs(uint256)(address)
  args:
  - 0
  is: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  says: that pair is 0x6fccef5b799f7e1f21c424a66017c041c4e176a6
  for:
  - what
- id: pair-router
  call: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: router()(address)
  is: '0x9ae8082dc884be36d2e92976acd348ce647de99a'
  says: the pair names this address as its router
  for:
  - what
- id: pair-burn
  call: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: burn(address)(uint256,uint256)
  args:
  - '0x6ef857790c90de95989b45b70d28de427bc33abe'
  from: '0x6ef857790c90de95989b45b70d28de427bc33abe'
  reverts_with: Only Router!
  says: the pair's burn reverts when the owner calls it directly
  for:
  - notes
- id: supply
  call: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: totalSupply()(uint256)
  is: '27000000000000000000'
  says: 27000000000000000000 pool shares exist
  for:
  - what
  - whose
- id: owner-lp
  call: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ef857790c90de95989b45b70d28de427bc33abe'
  is: '26999999999999999000'
  says: the owner holds 26999999999999999000 of them
  for:
  - what
  - whose
- id: zero-lp
  call: '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the other 1000
  for:
  - whose
- id: pair-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  is: '36447156777000992'
  says: the pair holds 36447156777000992 WETH wei
  for:
  - notes
- id: pair-the
  call: '0xb3777e500679ebf658992191397d5025d22a5346'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6fccef5b799f7e1f21c424a66017c041c4e176a6'
  is: '20018690830403029483365'
  says: the pair holds 20018690830403029483365 units of its other token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9ae8082d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap router (bytecode, so a candidate), the same signer 0xb85d as router 0x47eff23a:
    removing liquidity needs an ECDSA signature equal to the signer in slot 4; there is no unsigned removal, and
    the pair burns only for this router. The owner 0x6ef8 (no code, 15 transactions) can rotate the key with changeSigner.
    Live (a slot-override simulation passes). The owner holds all but 1,000 of the 27e18 pool shares of the factory''s
    only pair, so whose is operator. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned checks establish live signature-gated removal, a nonzero EOA signer, owner-controlled signer rotation and nearly all shares owned; no duplicate is listed."
  claims: "382b13dce345690a4403252986b7bff0842ef4449e4fe36238d031e17ae42e47"
related: []
---

## What happens

To remove liquidity, this router needs an ECDSA signature from a stored signer key the owner can replace. The path is live. If the signer's account takes real code, removals revert until the owner sets a new key; an EIP-7702 delegation still works. The owner holds nearly all shares of its one pair.

## Evidence

- [Removal](https://etherscan.io/address/0x9ae8082dc884be36d2e92976acd348ce647de99a#code) recovers the signer with ecrecover and reverts with 'invalid signature' unless it equals the stored signer.
- [changeSigner](https://etherscan.io/address/0x9ae8082dc884be36d2e92976acd348ce647de99a#code) lets the owner, an account with no code, replace the signer.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style router (factory() is the factory with one pair, which names it as router). Selector 0xffc67780 removes liquidity with a bytes signature; 0x8fac6d60, the ETH variant, calls the same internal removal (0x2064) with the router as recipient. The internal removal checks the deadline, computes the pair and calls the signature check (0x319e) with the caller and the pair; unless it returns true it reverts with 'invalid signature'. The check hashes a typed struct of the caller, the pair and the nonce (slot 3, 1 at the block) under a domain whose verifying contract is the pair, decodes the bytes as (address, address, v, r, s), calls the ecrecover precompile by STATICCALL with all remaining gas, and compares the result with the signer in slot 4. Then the nonce goes up by one, the shares are pulled with transferFrom and the pair's burn is called. Under EIP-8151 a signer with real code recovers as zero, which does not equal slot 4, so removal reverts with 'invalid signature'. changeSigner (0xaad2b723) runs the owner check (caller equals slot 0) and writes slot 4; the owner is an account with no code and 15 transactions. Simulated at the block with slot 4 set to a test key, that key's signature lets the owner remove 1000000000000000000 shares, so no other guard closes the path: it is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector, and the comparison after the recovery has no code-size branch.
- Ruled out: a failure with nobody migrating: the STATICCALL to the precompile forwards all remaining gas.
- Ruled out: an unused implementation: it is not a proxy implementation; the factory's one pair names it as router, and its signer and owner are set.
- Ruled out: a direct path: the pair's burn reverts 'Only Router!' for the owner, and the router has none of the standard unsigned or permit removal selectors.
- Ruled out: an unset or contract signer: slot 4 holds an account with no code that has sent no transaction.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
