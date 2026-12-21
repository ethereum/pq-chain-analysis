---
id: contract-4f3c3a8c-own-signature-only-exit
format: 2
title: NIL airdrop claims fail once the claiming key's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a claimant gives its key's Ethereum account real code before claiming; claims are
  open.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  code: decompiled
  code_url: code/0x51b65d7da9e21f74de3dd712951c8cb21f539936cf275d6db5a27badb369b2c9.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 142
impact: funds-locked
action: Tell claimants to claim before they move the Ethereum account of their Nillion key to real code.
evidence_level: executed
checks:
- id: tx-claim
  tx: '0xff3137081d761e3e5d19e2945ea1830e9e90d8e40b7456ad0ef39f60de9097b2'
  to: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  ok: true
  says: a real claim of 1,050.543975 NIL to its recipient succeeded
  for:
  - evidence-1
  - what
  - whose
- id: replay-today
  replay: '0xff3137081d761e3e5d19e2945ea1830e9e90d8e40b7456ad0ef39f60de9097b2'
  run: today
  ok: true
  says: the claim succeeds when replayed as sent
  for:
  - evidence-1
  - justification
- id: replay-code
  replay: '0xff3137081d761e3e5d19e2945ea1830e9e90d8e40b7456ad0ef39f60de9097b2'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the claiming key's account the claim reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replay-7702
  replay: '0xff3137081d761e3e5d19e2945ea1830e9e90d8e40b7456ad0ef39f60de9097b2'
  run: eip8151_signer_delegated
  ok: true
  says: under EIP-8151 with an EIP-7702 delegation at that account the claim succeeds
  for:
  - action
  - evidence-1
  - what
- id: rec27
  bytecode: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  has: 600060018a601b8787604051
  says: the code calls the ecrecover precompile (address 1) with v = 27
  for:
  - evidence-2
  - what
- id: rec28
  bytecode: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  has: 600060018b601c8888604051
  says: the code calls the ecrecover precompile again with v = 28
  for:
  - evidence-2
  - what
- id: badsig
  bytecode: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  has: 7f8baa579f
  says: the code reverts with InvalidSignature() (0x8baa579f) when the signature does not match
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-2
- id: no1271-legacy
  bytecode: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-2
- id: prefix
  call: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  fn: bech32Prefix()(string)
  is: nillion
  says: claims are for bech32 addresses with the prefix nillion
  for:
  - what
- id: token
  call: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  fn: token()(address)
  is: '0x7cf9a80db3b29ee8efe3710aadb7b95270572d47'
  says: the token paid out is 0x7cf9…2d47
  for:
  - what
- id: nil
  call: '0x7cf9a80db3b29ee8efe3710aadb7b95270572d47'
  fn: symbol()(string)
  is: NIL
  says: that token's symbol is NIL
  for:
  - notes
- id: bal
  call: '0x7cf9a80db3b29ee8efe3710aadb7b95270572d47'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  is: '5870267816813'
  says: the contract holds 5,870,267.816813 NIL still to be claimed
  for:
  - whose
- id: paused
  call: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused at the block
  for:
  - action
  - justification
- id: operator
  call: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  fn: operator()(address)
  is: '0x9d8030a2a6dcc0f4c3dc65538da8cd3187770742'
  says: the operator is the Safe 0x9d80…0742
  for:
  - notes
- id: not-paused-recover
  call: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  fn: recoverUnclaimedTokens()()
  from: '0x9d8030a2a6dcc0f4c3dc65538da8cd3187770742'
  reverts_with: '0x8dfc202b'
  says: the operator can take back unclaimed tokens only after pausing (ExpectedPause)
  for:
  - notes
- id: no-nil-rescue
  call: '0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7'
  fn: recoverERC20(address,address,uint256)()
  args:
  - '0x7cf9a80db3b29ee8efe3710aadb7b95270572d47'
  - '0x9d8030a2a6dcc0f4c3dc65538da8cd3187770742'
  - '1'
  from: '0x9d8030a2a6dcc0f4c3dc65538da8cd3187770742'
  reverts_with: '0x16b8682e'
  says: recoverERC20 refuses the claim token even for the operator
  for:
  - notes
- id: signer-fresh
  nonce: '0x0de2bdf4ddc3bffc2428983789875ec6c0c7c4f1'
  is: 0
  says: the claiming key's Ethereum account has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f3c3a8c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NIL airdrop (unverified): a claim needs an ECDSA signature recovering the claiming Nillion key''s
    own Ethereum account, no ERC-1271; claims open, 5.87M NIL held, the operator can sweep only after pausing; INFORMATIONAL
    PQ-16. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode tries ecrecover with v 27 and 28 and reverts InvalidSignature, no ERC-1271; claims open (paused false), 5.87M NIL held; the study's replay reverts with code at the claiming key's account"
  claims: "c8c9b7e921ad0b902cf3b26ed11b42e5dab3c95ec9eaeae37984113ff0a265a7"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the claimant sends the claim from the account the Nillion key recovers to, whose code vouches for that signature first in the same transaction.'
related: []
---

## What happens

This contract pays NIL airdrop allocations to Nillion addresses. A claim carries the Nillion public key and its signature; ECDSA recovery must give that key's Ethereum account. If that account has real code, the claim reverts; an EIP-7702 delegation keeps working.

## Evidence

- A [real claim](https://etherscan.io/tx/0xff3137081d761e3e5d19e2945ea1830e9e90d8e40b7456ad0ef39f60de9097b2) succeeds today, reverts with real code at the claiming key's account, and passes with an EIP-7702 delegation.
- The [bytecode](https://etherscan.io/address/0x4f3c3a8c6777bdb879b92ea8eec2be9232e43ae7#code) tries recovery ids 27 and 28, reverts with InvalidSignature if neither matches, and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code. Claim selector 0xf61f410b takes an index, an amount, a Merkle proof, a recipient, a 33-byte compressed secp256k1 public key, a 64-byte signature (r, s) and a bech32 address with prefix 'nillion'. The code decompresses the key (modexp precompile), derives the bech32 address with sha256 and ripemd160, and verifies the signature by calling ecrecover with v = 27 and then v = 28, comparing each result with the Ethereum address of the decompressed key; if neither matches it reverts InvalidSignature (0x8baa579f). In tx 0xff3137...b2 the key 038c62...a9b8 gives 0x0de2bdf4...c4f1, the recovered address in the trace, while the tokens went to the recipient 0x5c727ae6...7ce2, which sent the transaction. So the recovered address is the claimant's own key, named in the call, not a stored signer. The replay of that transaction succeeds today and under EIP-8151, reverts with real code at 0x0de2...c4f1, and succeeds with a 7702 delegation there. A second entry point (0xced7ccdf) also reaches an InvalidSignature revert; it was not traced. The operator, a Safe 1.4.1 (3 of 5) at 0x9d8030a2...0742, can pause, and only when paused can recoverUnclaimedTokens (decompiled lead: sends the whole NIL balance to the operator); recoverERC20 refuses NIL. No function pays a claimant without the signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key holder with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a direct claim without a signature: both claim entry points reach the InvalidSignature revert; the operator's functions pay only the operator (recoverERC20 reverts 0x16b8682e for NIL from the operator).
- Ruled out: a closed path: paused() is false at the block, the contract holds 5,870,267.816813 NIL, and claims recovered keys up to block 26,435,638.
- Ruled out: a fault under EIP-8151 alone: the replay's eip8151 run succeeds, and the recovery forwards all gas (GAS before STATICCALL).
- Ruled out: a stored or fixed signer: the recovered address is compared with the address of the public key passed in the call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
