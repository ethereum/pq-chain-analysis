---
id: contract-0c3bb7bf-7702-own-key-only
format: 2
title: Account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0#code
  proxy_of: null
  copies: 12
  family: '0xefbec6536fc2f12f5aed8478065e0f9bb6f826fca6bc9fc83baa36248f58b68a'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  is: delegation
  target: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  says: the account's code is an EIP-7702 delegation to 0x8da00456
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  is: 6
  says: the account's nonce is 6
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  is: '44804858285274'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  data: '0x1626ba7e3ba3282942322b43c428d34fc06645ba5843ea9bf6cdef49dc1e94d5664872c000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041fb4ad60fbf9087ff5b0ad8d540810d2f6088c09b80e167a4bb33f54896749a1c4674f02c16bc6acecae10ab90290ed8df6c290eb1cb04fcdf093f942110a1a8a1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02'
  data: '0x1626ba7e3ba3282942322b43c428d34fc06645ba5843ea9bf6cdef49dc1e94d5664872c0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414dcc2d38ef1eed4eb100f532ab600ab41764fd7e359d8945dbdac33c8364379d3a849b6191097a28f9543985916747de60ddc7f164f65d8192cb53ad5654eac51c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x2953f16ee5c9d8be2a3d141ad24b5854eb69edd184de45d6dfec0b7db3181b63'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  has: 40830152606082015282805260015afa156109d5
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: ctrl-code
  code: '0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1'
  is: contract
  says: the gated caller is a live contract
  for: [notes]
- id: ctrl-owner
  call: '0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1'
  fn: owner()(address)
  is: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  says: the inheritance manager's owner is an EOA
  for: [notes]
- id: ctrl-owner-code
  code: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  is: empty
  says: the owner is an EOA, not a contract
  for: [notes]
- id: ctrl-owner-nonce
  nonce: '0xf6e22abb52013aab032c496e5edd313d1b533323'
  is: 40
  says: the owner's key has sent 40 transactions
  for: [notes]
- id: gate-in-code
  bytecode: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  has: 000000000000000000000000f362080ff1c17bc9f7a00acc3c091806e0cb98e1
  says: the delegate's code fixes the gated caller 0xf362080f
  for: [notes]
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25bae-faff, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-check as another model family (Zhipu GLM vs Claude finder) after trimming the Reviewer notes to the size limit; no claim changed. All checks re-ran ok at block 26590000, including the reads on the gated caller 0xf362080f (live contract, EOA owner 0xf6e22abb with 40 transactions) and the bytecode check fixing it in the delegate. INFORMATIONAL unchanged."
  claims: "b3d95b4a6ea7794258c72731709107db42d1a9c1b1c33e0ee5402b3b44ea7a9c"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x2953f16ee5c9d8be2a3d141ad24b5854eb69edd184de45d6dfec0b7db3181b63) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x0c3bb7bf0585c101c70970757c5d2b8dd058fb02) delegates to this code, has nonce 6 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0. From the decompiled code: isValidSignature recovers the signer; validateUserOp (0x19822f7c) answers only EntryPoint 0.8; the execute functions (0xb61d27f6, 0x34fcd5be) run only for the account itself or EntryPoint 0.8; two functions (0x6296a5dc, 0xdbe8fa83) are gated only on caller 0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1 and end in an ETH transfer to a target the caller names; nothing else in their bodies runs. The gated caller is an unverified inheritance manager for EIP-7702 accounts: it checks the delegation marker 0xef0100 on account code, keeps per-account settings, and exposes touch() heartbeats, getState, cancelInheritance, rescueERC20 and pause controls; its owner is read in Checks. executeFromExecutor (0xd691c964) answers only MetaMask's DelegationManager 0xdb9b1e94, which redeems delegations the account signs. The delegate's other entry points are the three ERC-721 and ERC-1155 receiver hooks, a touch() relay to the manager (0x27bea2c6) and view helpers. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 3 new accounts delegating to 0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0; type-4 authorizations since 2026-10-20 show 4 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x2953f16ee5c9d8be2a3d141ad24b5854eb69edd184de45d6dfec0b7db3181b63: the hash keccak256(0x05 || rlp([1, delegate, 5])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- The gated caller read in full (2026-12-09, for #852): the decompile of 0xf362080f shows an Ownable, pausable contract with touch() heartbeats, getState(address), cancelInheritance, rescueERC20 and per-account settings keyed by account; its owner() and pause authority read 0xf6e22abb…3323, an EOA with 40 transactions (checks ctrl-owner, ctrl-owner-code, ctrl-owner-nonce).

### History

- 2026-12-09: scaffolded at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 4 of the post-snapshot proxy rows of #524).
- 2026-12-09: checked for #852 by parithosh:01a25bae-faff; closed both open questions: 0xf362080f is a live unverified dead-man's-switch manager owned by EOA 0xf6e22abb, and through the two gated functions it can only send the account's ETH to targets it names.
- 2026-12-24: copies 3 -> 12 (#3670).
