---
id: tkgasdelegate-2a7465b2-7702-own-key-only
format: 2
title: Account's funds lock if it takes its TKGasDelegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a7465b24b38458ec530439ac819f32cb234217d'
  name: TKGasDelegate
  code: verified
  code_url: https://etherscan.io/address/0xfa5a20d173801c9762c5dda2157e0133ed9ca32a#code
  copies: 4
  family: '0x7f939213c1104c30960f6c10b711229985fb6b8457c3c450cd023bd88b95521a'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x2a7465b24b38458ec530439ac819f32cb234217d'
  is: delegation
  target: '0xfa5a20d173801c9762c5dda2157e0133ed9ca32a'
  says: the account's code is an EIP-7702 delegation to the verified TKGasDelegate logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: cname
  source: '0xfa5a20d173801c9762c5dda2157e0133ed9ca32a'
  file: src/TKGasStation2/TKGasDelegate.sol
  line: 30
  has: contract TKGasDelegate is
  says: the verified logic the account delegates to is TKGasDelegate
  for:
  - name
  - what
- id: anonce
  nonce: '0x2a7465b24b38458ec530439ac819f32cb234217d'
  is: 2
  says: the account is an EOA that has sent transactions (nonce 2)
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a7465b24b38458ec530439ac819f32cb234217d'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a7465b24b38458ec530439ac819f32cb234217d'
  is: '980000'
  says: the account holds 0.98 USDC
  for:
  - evidence-3
- id: ctrnonce
  call: '0x2a7465b24b38458ec530439ac819f32cb234217d'
  fn: nonce()(uint128)
  is: '2'
  says: 'the logic''s nonce in this account is 2: two signed actions have run through it'
  for:
  - evidence-3
- id: slot
  storage: '0x2a7465b24b38458ec530439ac819f32cb234217d'
  slot: '0x0'
  is: '0x0000000000000000000000000000000200000000000000000000000000000000'
  says: the logic's one storage slot holds the nonce (2) and the timeboxed counter (0)
  for:
  - evidence-2
- id: state
  source: '0xfa5a20d173801c9762c5dda2157e0133ed9ca32a'
  file: src/TKGasStation2/TKGasDelegate.sol
  lines:
  - 66
  - 67
  has: uint128 public nonce;
  says: 'the logic''s only stored state is two counters: no owner or other key'
  for:
  - action
  - evidence-2
  - what
- id: no1271
  selector: '0xfa5a20d173801c9762c5dda2157e0133ed9ca32a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 reply
  for:
  - evidence-2
- id: own1
  source: '0xfa5a20d173801c9762c5dda2157e0133ed9ca32a'
  file: src/TKGasStation2/TKGasDelegate.sol
  lines:
  - 119
  - 120
  has: if (ECDSA.recover(hash, _signature) != address(this)) {
  says: execute reverts unless ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own2
  source: '0xfa5a20d173801c9762c5dda2157e0133ed9ca32a'
  file: src/TKGasStation2/TKGasDelegate.sol
  line: 618
  has: if (ECDSA.recover(hash, _signature) != address(this)) {
  says: executeBatch reverts unless ECDSA recovers the account's own address
  for:
  - evidence-1
  - what
- id: own3
  source: '0xfa5a20d173801c9762c5dda2157e0133ed9ca32a'
  file: src/TKGasStation2/TKGasDelegate.sol
  line: 296
  has: if (ECDSA.recover(hash, _signature) != address(this)) {
  says: executeTimeboxed reverts unless ECDSA recovers the account's own address
  for:
  - evidence-1
  - what
- id: own4
  source: '0xfa5a20d173801c9762c5dda2157e0133ed9ca32a'
  file: src/TKGasStation2/TKGasDelegate.sol
  line: 562
  has: if (ECDSA.recover(hash, _signature) != address(this)) {
  says: burnTimeboxedCounter reverts unless ECDSA recovers the account's own address
  for:
  - what
- id: own5
  source: '0xfa5a20d173801c9762c5dda2157e0133ed9ca32a'
  file: src/TKGasStation2/TKGasDelegate.sol
  line: 521
  has: if (ECDSA.recover(hash, _signature) != address(this)) {
  says: executeBatchTimeboxedArbitrary reverts unless ECDSA recovers the account's own address
  for:
  - evidence-1
  - what
- id: revert0
  source: '0xfa5a20d173801c9762c5dda2157e0133ed9ca32a'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 53
  - 74
  has: if returndatasize() { break }
  says: recover reverts when the precompile returns nothing
  for:
  - what
- id: plain
  call: '0x2a7465b24b38458ec530439ac819f32cb234217d'
  data: '0x4fa5001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x8baa579f'
  says: a plain caller without the account's signature cannot run a batch through the account
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a7465b2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to TKGasDelegate: every signed path requires a signature recovering
    to the account itself; no owner, no ERC-1271 reply. INFORMATIONAL PQ-20 notice, funds-locked if the account
    takes this logic as real code, as for the settled sibling tkgasdelegate-39c9fb02. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every signed path requires ECDSA.recover == address(this) (TKGasDelegate.sol 119-618), state is two counters, no ERC-1271; delegation, nonce and 0.98 USDC confirmed on node"
  claims: "53e92528a3b2de9fb6100d69a76d7a3c517355b000b0481b6ce20fcd5d20f7c8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 4, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "076ceba1cbeb52758df4b59908a2898d75ba93ec1bec8d3b8c9ecd2967755b2a"
related: []
---

## What happens

This account runs TKGasDelegate logic through an EIP-7702 delegation, which keeps working. Its signed calls, batches and counter burns run only if the signature recovers to the account itself. As real code it could not sign, and EIP-3607 stops it sending: its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xfa5a20d173801c9762c5dda2157e0133ed9ca32a#code) runs a signed call or batch only when ECDSA recovers the account's own address.
- The [same logic](https://etherscan.io/address/0xfa5a20d173801c9762c5dda2157e0133ed9ca32a#code) stores only two counters, no owner or other key, and has no ERC-1271 reply.
- The [account](https://etherscan.io/address/0x2a7465b24b38458ec530439ac819f32cb234217d) delegates to it, holds 0.98 USDC and no ETH, and has run 2 signed actions through it.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 2) whose code is the EIP-7702 indicator to 0xfa5a20d173801c9762c5dda2157e0133ed9ca32a (TKGasDelegate, verified, not a proxy). Every signed path is open to any caller and requires ECDSA.recover(hash, signature) == address(this): execute (lines 119, 157), burnNonce (201), executeTimeboxed (296, 336), executeBatchTimeboxed (379), executeTimeboxedArbitrary (441, 480), executeBatchTimeboxedArbitrary (521), burnTimeboxedCounter (562) and executeBatch (618). Solady's recover reverts when the precompile returns nothing (ECDSA.sol line 74). The only stored state is timeboxedCounter and nonce (lines 66-67, one slot: nonce 2, counter 0 at the block). The unsigned burnNonce() and burnTimeboxedCounter() need msg.sender == address(this) == tx.origin and only bump a counter. As real code, ecrecover would return nothing for the key, every signed path would revert, and EIP-3607 would stop the key sending ordinary transactions: the 0.98 USDC would lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 accounts delegate to this code.
- Ruled out: ERC-1271 or a stored key: the only state is two counters (lines 66-67) and the selector of isValidSignature (0x1626ba7e) is absent from the logic's code.
- Ruled out: a direct path: execute and executeBatch from a plain caller revert InvalidSignature; the unsigned burnNonce() and burnTimeboxedCounter() move nothing and need the account itself as sender.
- Ruled out: breaks-by-itself: no replay is listed for this code family, no fixed gas amount is given to the precompile (recover forwards gas()), and nobody called the account in the 90 days to the block.
- Ruled out: unused-implementation: this is the account itself (an EOA with nonce 2 and two signed actions), not the logic's implementation address; the family's other four accounts are their own rows.
- Ruled out: the recovery in transaction 0x31de...afaf recovered another address and the transaction failed; it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 5 -> 4, every account on the delegate at block 26,438,999 (#3670).
