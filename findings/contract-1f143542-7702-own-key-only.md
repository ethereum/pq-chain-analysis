---
id: contract-1f143542-7702-own-key-only
format: 2
title: Account's signed transfers stop if it moves to real code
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
  address: '0x1f1435428abb0c0fee3e84747de16cbcb54a6380'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f1435428abb0c0fee3e84747de16cbcb54a6380#code
  copies: 6
  family: f52c3fc5d9e7f0ab570d1d82d478e4fd
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1f1435428abb0c0fee3e84747de16cbcb54a6380'
  is: delegation
  bytes: 23
  target: '0xf39016b765d81f06977f75ed28cb2cfede29ffde'
  says: the account's code is an EIP-7702 delegation to 0xf39016b7
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: gate-eth
  bytecode: '0xf39016b765d81f06977f75ed28cb2cfede29ffde'
  has: 5b6001600160a01b0316336001600160a01b0316141580610d33575030610d2761077f856102c3565b6001600160a01b031614155b15610d50576040516282b42960e81b815260040160405180910390fd
  says: the ETH transfer reverts unless the caller is the request's relayer and the signature recovers to the address
    the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate-tok
  bytecode: '0xf39016b765d81f06977f75ed28cb2cfede29ffde'
  has: 5b6001600160a01b0316336001600160a01b03161415806107c65750306107ba61077f85610490565b84848080601f0160208091040260200160405190810160405280939291908181526020018383808284375f92019190915250610fdf92505050565b6001600160a01b031614155b156107e3576040516282b42960e81b815260040160405180910390fd
  says: the token transfer reverts unless the caller is the request's relayer and the signature recovers to the
    address the code runs at
  for:
  - action
  - evidence-1
  - what
- id: send-eth
  bytecode: '0xf39016b765d81f06977f75ed28cb2cfede29ffde'
  has: 5b6001600160a01b031687602001356040515f6040518083038185875af1
  says: the ETH transfer function sends the request's amount to its recipient with a CALL that forwards all gas
  for:
  - evidence-1
  - what
- id: send-tok
  bytecode: '0xf39016b765d81f06977f75ed28cb2cfede29ffde'
  has: 5b60405163a9059cbb60e01b5f8181526001600160a01b038616600452602485905291602083604481808b5af1
  says: the token transfer function calls the token's transfer(address,uint256), forwarding all gas
  for:
  - evidence-1
  - what
- id: ec
  bytecode: '0xf39016b765d81f06977f75ed28cb2cfede29ffde'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - justification
- id: flag
  storage: '0x1f1435428abb0c0fee3e84747de16cbcb54a6380'
  slot: '0x49a8a0b03eafe6c47757f72864697b1ac9d1e6af41101e4e3a326e727eda8838'
  is: '0x0'
  says: the reentrancy flag both transfer functions test is clear at the account
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f1435428abb0c0fee3e84747de16cbcb54a6380'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: lasttx
  tx: '0x0f734d176073e84e9e56bbc429c84e39787f49853b464242203204beaa5d0e91'
  to: '0x1f1435428abb0c0fee3e84747de16cbcb54a6380'
  ok: true
  says: a transaction to the account succeeded
  for:
  - evidence-3
- id: f-nonce-used
  call: '0x1f1435428abb0c0fee3e84747de16cbcb54a6380'
  fn: nonceUsed(uint256)(bool)
  args:
  - '0xfb04d491a47b4cdb41552f1397f05f0fd4f215441a102e69373f146ec4f6a017'
  is: true
  says: the nonce of that transaction's signed request is marked used at the account
  for:
  - evidence-3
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
- who: r-1f143542, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account whose delegate moves ETH and tokens only on a signature that recovers to
    the account itself, sent by a relayer; the path is open at the block and a relayed transfer''s nonce reads as
    used. Re-rated from LOW to INFORMATIONAL (PQ-20): it stops only if the account moves to real code (impact liveness,
    it holds $0). Fix: keep the delegation or move to logic with another key first. Candidate at bytecode level.
    The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own-key gate on both transfer paths (gate-eth, gate-tok) and the delegation (deleg) read as stated; the path is open, flag 0 at the block"
  claims: "99d1fb1e413df207cd394b8252fb79e20835038e1480d492698e92fc122bcca4"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: transfers need the request relayer and a signature recovering to the account, 1271 self-only, path open (flag clear, last use succeeded), ETH 0; no duplicate."
  claims: "20a0f99cef1a084899533c0a92f05785a3ded3c24ad2331795ffe1b1dca3dc19"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: transfers need the request relayer and a signature recovering to the account, 1271 self-only, path open (flag clear, last use succeeded), ETH 0; no duplicate."
  claims: "42495682ebf78c68acf02ff9b55ec610e734c41602ce3220ae2b752d4301ee4c"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: transfers need the request relayer and a signature recovering to the account, 1271 self-only, path open (flag clear, last use succeeded), ETH 0; no duplicate."
  claims: "767ae6707d56ecab422d8d30065c73c0130243d698ae6b57f9ebb1fe74ad66e8"
related: []
---

## What happens

This account runs unverified code via an EIP-7702 delegation, which keeps working. It sends the account's ETH or tokens when a request's relayer presents the account's own signature; the path is open at the block. As real code, its own key would recover nothing and it could not send transactions.

## Evidence

- The [delegate](https://etherscan.io/address/0xf39016b765d81f06977f75ed28cb2cfede29ffde#code)'s ETH and token transfers revert unless the caller is the relayer named in the request and the signature recovers to the account itself.
- The [account](https://etherscan.io/address/0x1f1435428abb0c0fee3e84747de16cbcb54a6380) delegates to this code and holds 0 ETH.
- A [transaction](https://etherscan.io/tx/0x0f734d176073e84e9e56bbc429c84e39787f49853b464242203204beaa5d0e91) to the account succeeded, and the nonce of its signed request reads as used.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator for 0xf39016b7 (unverified, 5,216 bytes, read as bytes). Seven selectors; the fallback takes plain ETH, other calldata reverts. 0xf6899817 (request: to, amount, relayer, nonce, validAfter, validUntil, gas-price cap; then a signature) and 0xba8a8a71 (the same after a token) revert 0x3b77a1fd when run at the delegate itself, the recipient is zero or the account, the amount or cap is zero, the window is shut or over 3,600 s, or the gas price is above the cap. They then require msg.sender == relayer and that the EIP-712 digest (chain id, address(this)) recovers to address(this), else Unauthorized(). After a reentrancy flag (slot 0x49a8...8838) and a per-nonce flag (NonceUsed()), they send ETH by CALL or the token by transfer(address,uint256), and check both balances moved by the amount. isValidSignature answers 0x1626ba7e when the hash recovers to address(this). No stored key, no owner. As real code, ecrecover returns nothing for the account and EIP-3607 stops its transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a fixed gas amount: the precompile call and both CALLs forward all gas (ec, send-eth, send-tok).
- Ruled out: a signer asked another way: no ERC-1271 call out, no code-size test; the five static calls are four balanceOf and the precompile.
- Ruled out: a direct path: nothing moves ETH or tokens without the signature, whoever calls; as a delegated EOA the account still sends its own transactions.
- Ruled out: a second dispatcher: unknown selectors revert; no DELEGATECALL, CREATE or SELFDESTRUCT.
- Ruled out: a signature checked after someone relied on it: the relayer presents it in the call that uses it.
- Ruled out: a closed path: the reentrancy flag is 0 (flag); every other guard (nonce, window, cap, relayer) comes from each request, so the path is live.
- Ruled out: an unused account: tx 0x0f734d17 calls 0xf6899817; with relayer at +0x40 and nonce at +0x60 (0x0cf3, 0x0db6), word 3 is its sender 0x8204fd78 and word 4 a nonce nonceUsed (mapping 0x49a8...8837, set after the gate) reads true (f-nonce-used).
- Ruled out: the decompiled code: not used; the bytes were read.
- Ruled out: copies of this code: not read; the dossier names none by address.
- Settled, three scope notes: no code-fixed gas budget on the relayed path (both transfer paths and the recovery forward all remaining gas, as the ruled-out line above says; the replay record holds no run of this code, so a real relay is not re-run); no further holdings claimed (a held token would change the impact, not the finding's shape); no publisher named (no verified source; the EIP-712 name is held only as a hash), so the card names no project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed from re-run checks; questions settled as scope notes.
