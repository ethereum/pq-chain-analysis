---
id: contract-06fdcca0-7702-own-key-only
format: 2
title: This account's key stops working here if the account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account takes real code; the delegation keeps working and one fixed address keeps
  its path.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  code: bytecode
  code_url: https://etherscan.io/address/0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c#code
  copies: 21
  family: '0x25e36776d728917a5ce74c45b687e6b40c78e3c611d8e3bbb0c178e67bb5255a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Keep the delegation, or move anything the account holds out, before taking real code at its address.
evidence_level: bytecode
checks:
- id: code
  code: '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  is: delegation
  target: '0xd4d545e8a6625745866782ae44d8a5d3087c998d'
  bytes: 23
  says: the account's code is an EIP-7702 delegation to the wallet logic
  for:
  - justification
  - what
- id: selfcmp
  bytecode: '0xd4d545e8a6625745866782ae44d8a5d3087c998d'
  has: '0x306103b48585856106a1565b73ffffffffffffffffffffffffffffffffffffffff1614'
  says: the recovery's result is masked and compared with the address the code runs in, returning the ERC-1271 magic
    only on equality
  for:
  - evidence-1
  - what
- id: sigrefused
  call: '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x938d4190393bc87028bf052c46e3bdeec4926bd5c7e5553a91a7d01a3826a6d1'
  - '0x71594f1a8e0c999b1bbfd0acdfeb333b4fffaff827900cf54b6fa463f26c9ad736b873c70152eb47a1583f2866983de28e29bf0eab9252ffbd355be6c350baad1c'
  is: '0xffffffff'
  says: a valid signature by another address returns the ERC-1271 failure value, not the magic
  for:
  - evidence-1
  - what
- id: ownerget
  call: '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  fn: OWNER()(address)
  is: '0xf5a41eaa65dd5d64b85302e244c5a2655a1c5a79'
  says: the code returns one fixed address as its constant owner
  for:
  - what
- id: ownergate
  bytecode: '0xd4d545e8a6625745866782ae44d8a5d3087c998d'
  has: '0x3373ffffffffffffffffffffffffffffffffffffffff7f000000000000000000000000f5a41eaa65dd5d64b85302e244c5a2655a1c5a791614'
  says: the call function's gate compares the caller with the account itself and with the fixed address
  for:
  - what
- id: execfail
  call: '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  data: '0x91c18fd5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: '0x82b42900'
  says: the call function reverts for any other caller
  for:
  - evidence-2
- id: execowner
  call: '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  data: '0x91c18fd5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf5a41eaa65dd5d64b85302e244c5a2655a1c5a79'
  says: a call from the fixed address passes the gate and an empty batch returns nothing
  is: ''
  for:
  - evidence-2
  - justification
  - what
- id: execself
  call: '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  data: '0x91c18fd5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  says: a call from the account itself passes the gate
  is: ''
  for:
  - what
- id: deadline
  call: '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  data: '0x91c18fd5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf5a41eaa65dd5d64b85302e244c5a2655a1c5a79'
  reverts_with: '0x203d82d8'
  says: a batch whose deadline has passed reverts, so the second argument is a deadline
  for:
  - notes
- id: allgas
  bytecode: '0xd4d545e8a6625745866782ae44d8a5d3087c998d'
  has: '0x5afa'
  says: the precompile call is given all remaining gas, with no fixed gas amount
  for:
  - notes
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  is: '0'
  says: the account holds no ether
  for:
  - evidence-3
- id: usdc0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  is: '0'
  says: the account holds no USDC
  for:
  - evidence-3
- id: usdt0
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  is: '0'
  says: the account holds no USDT
  for:
  - evidence-3
- id: nonce1
  nonce: '0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c'
  is: 1
  says: the account's key has sent one transaction
  for:
  - evidence-3
- id: txlast
  tx: '0xecf83afaeafb2fb924f68e7fefd364bc4c89efdb9c6ede6f5b980fb8292e963a'
  to: '0xf5a41eaa65dd5d64b85302e244c5a2655a1c5a79'
  ok: true
  says: the account's last traced call sits in this successful batch transaction, sent to the fixed address
  for:
  - evidence-3
- id: eip8151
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06fdcca0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A game account running wallet logic by EIP-7702 delegation (unverified 3,316-byte logic; the
    decompiled reading misleads - it bakes the owner''s address in for address(this) and drops the self-comparison
    - disclosed in ruled_out, so the card is bytecode-level, judged from that bytecode with every behaviour re-run
    through the delegation): its ERC-1271 answer masks the recovered address and compares it with the account the
    code runs in, returning the failure value for any other signer (executed), and its execute gate admits only
    the account itself and one fixed OWNER() address (both executed). PQ-20 migration notice, INFORMATIONAL (the
    row was LOW), kept a candidate by its bytecode evidence with the refuter''s re-run as the second check: taking
    real code makes that recovery return nothing and EIP-3607 blocks the account''s transactions, so the key loses
    both paths while the fixed address''s path survives - nothing breaks at activation, since a delegation still
    recovers. Impact is liveness: the account holds no ether, USDC or USDT (checks), with the possible unpriced-token
    question honestly left open. Refuter agreed with no objections (19 attempts, its own re-reads of every fact);
    reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the account's code is an EIP-7702 delegation to the wallet logic (re-read), whose ERC-1271 answer masks the recovered address and compares it with the address the code runs in (bytecode check re-read), returning the failure value for any other signer (executed at the block); the execute gate admits only the account itself and the fixed OWNER() address (bytecode check re-read, refusal and acceptance both executed); the recovery is the code's only precompile call with all remaining gas (not PQ-14). Under EIP-8151 real code at the account makes that recovery return nothing, and EIP-3607 blocks its transactions - so the key loses both paths here while the fixed address's path survives, which is the PQ-20 shape (account logic accepting only its own key). The exception is check-backed: OWNER() returns the fixed address, and the account's three calls in the 90 days sat in successful batches that address sent. Nothing breaks at activation (delegation still recovers), impact is liveness - the account holds no ether, USDC or USDT (checks re-read), with the possible unpriced-token question honestly left open. The decompiled.sol's misleading reading (baking the owner in for address(this)) is disclosed in ruled_out. The card is bytecode-level and states it. No other card covers this address."
  claims: "e003c66575d0c755aff5a18ce43063e25dfebb1affe6ecc17518b13464d21df5"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed at block: 1271 answers only the account own key, execute gate is self or the fixed address; holdings 0; path state stated (live); no duplicate."
  claims: "1810e3516a675cf3741790dc20e0141fc8a307c36f0c4b9c9b8db1114121cfb4"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed at block: 1271 answers only the account own key, execute gate is self or the fixed address; holdings 0; path state stated (live); no duplicate."
  claims: "056ffb30be88b577447e9c5993c7d0387e8f76f6d6e0e740e7e85242f84402d7"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed at block: 1271 answers only the account own key, execute gate is self or the fixed address; holdings 0; path state stated (live); no duplicate."
  claims: "1b7c7b016f496f6326743f2b54ae3ce09f0a62fb96b7f327f52cb34c06bacd9b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 21, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "2a91cc41f7cf6ade1bf16ce1604c426ed9066d4650eecb9b25ef4900515e6c27"
related: []
---

## What happens

This account runs wallet logic by EIP-7702 delegation. Its signature check accepts only the account itself; its call function also serves one address fixed in the code. Taking real code makes that recovery return nothing and blocks its transactions; only the fixed address's path stays.

## Evidence

- The [logic](https://etherscan.io/address/0xd4d545e8a6625745866782ae44d8a5d3087c998d#code) compares the signature it recovers with the account it runs in; a signature by any other address returns the failure value.
- Its [call function](https://etherscan.io/address/0xd4d545e8a6625745866782ae44d8a5d3087c998d#code) refuses every caller but the account itself and [the fixed address](https://etherscan.io/address/0xf5a41eaa65dd5d64b85302e244c5a2655a1c5a79); a call from the fixed address goes through.
- The [account](https://etherscan.io/address/0x06fdcca0b6a73b47dee6796a9b5cc848e9d4c06c) holds no ether and no USDC or USDT; the account has sent one transaction, and its last traced call sits in a successful [batch](https://etherscan.io/tx/0xecf83afaeafb2fb924f68e7fefd364bc4c89efdb9c6ede6f5b980fb8292e963a) sent to the fixed address.

## Reviewer notes

### Mechanism

The account delegates by EIP-7702 to 0xd4d545e8a6625745866782ae44d8a5d3087c998d, unverified; this reading is from its bytecode, each behaviour re-run through the delegation. The code keeps no storage and exposes an ERC-1271 isValidSignature, an execute((address,bytes)[],uint256) and OWNER(), which returns the fixed address 0xf5a41eaa65dd5d64b85302e244c5a2655a1c5a79. isValidSignature recovers a 65-byte v,r,s (v of 27 or 28, s under the half-order) by STATICCALL to the ecrecover precompile at 0x01 with all remaining gas - the code's only precompile call, from one site - and returns the magic 0x1626ba7e only when the masked result equals address(this), else 0xffffffff. execute admits only the fixed address or address(this) (else Unauthorized), requires an unexpired deadline (else Expired) and code on each target, then makes zero-value CALLs and reverts CallFailed(index, returndata) on failure. Nothing breaks at activation: a delegation indicator still recovers under EIP-8151. If the account takes real code, ecrecover returns nothing for it and EIP-3607 stops its transactions, so the key can neither prove a signature nor drive the account; the fixed address's execute path survives. Use: the account's three calls in the 90 days to the block sit inside successful batch transactions the fixed address sent to itself, moving dust USDC and USDT.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 accounts delegate to this code.
- Ruled out: erc1271: the only precompile call is the ecrecover inside its own ERC-1271 answer, compared with address(this) only; execute asks no signature.
- Ruled out: wrong-code: the decompilation bakes the owner's address in for address(this); the bytecode and calls are the authority.
- Ruled out: key-state: the code reads no storage; the checked value is address(this), so no stored or contract key.
- Ruled out: setter: nothing replaces the comparison or the fixed address; no storage writes.
- Ruled out: direct-path: with real code EIP-3607 blocks the account's own transactions; the fixed address's path is the named exception.
- Ruled out: breaks-by-itself: the recovery gets all remaining gas and a delegation indicator still recovers; nothing fails at activation.
- Ruled out: unused-implementation: a live account (delegation set, one transaction sent, three calls in 90 days), not implementation behind proxies.
- Ruled out: rechecked-later: nobody holds a signature of this account to check later; the logic checks signatures only when asked.
- Ruled out: old rating LOW: a real-code loss is a migration notice, INFORMATIONAL.
- Ruled out: further holdings: ether, USDC and USDT read 0 at the block; a held unpriced token or NFT would change the impact, not the finding's shape.

### History

- 2026-11-19: reported.
- 2026-12-13: reviewed again; checks re-run.
- 2026-12-18: confirmed; holdings settled.
- 2026-12-24: copies 22 -> 21 (#3670).
