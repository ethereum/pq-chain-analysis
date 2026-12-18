---
id: contract-81e665a2-7702-own-key-only
format: 2
title: Rescue code locks an account that takes it as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an account takes this code as real code; keeping the EIP-7702 delegation keeps its
  key working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81e665a2d9099c726071566e0a2061db28e82701'
  code: bytecode
  code_url: https://etherscan.io/address/0x81e665a2d9099c726071566e0a2061db28e82701#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 345
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before taking this code as real
  code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x81e665a2d9099c726071566e0a2061db28e82701'
  has: 631626ba7e1461202c578063
  says: the isValidSignature selector 0x1626ba7e is dispatched, so this code answers ERC-1271 for the account it
    runs at
  for:
  - evidence-1
- id: own-address
  bytecode: '0x81e665a2d9099c726071566e0a2061db28e82701'
  has: 5b9091307f00000000000000000000000081e665a2d9099c726071566e0a2061db28e827016001600160a01b0316146104435730926001600160a01b03926124f39291906125a7565b1614
  says: at 0x24ab the code reverts when address(this) is the rescue contract, then recovers the signature and compares
    the result with address(this)
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: signer-compare
  bytecode: '0x81e665a2d9099c726071566e0a2061db28e82701'
  has: 6125a7565b16036103f857
  says: after a recovery the code subtracts the recovered address from the expected one and reverts with InvalidSignature
    when they differ
  for:
  - notes
- id: delegation-prefix
  bytecode: '0x81e665a2d9099c726071566e0a2061db28e82701'
  has: 62ef0100
  says: the code compares the account's code with the EIP-7702 delegation prefix 0xef0100
  for:
  - notes
- id: delegation-target
  bytecode: '0x81e665a2d9099c726071566e0a2061db28e82701'
  has: 7f00000000000000000000000081e665a2d9099c726071566e0a2061db28e82701
  says: and with this contract's own address, so only a delegation to this contract passes
  for:
  - notes
- id: all-gas
  bytecode: '0x81e665a2d9099c726071566e0a2061db28e82701'
  has: 60015afa
  says: the recovery forwards all gas, so no fixed amount is given to the precompile
  for:
  - notes
- id: rescue-refuses-real-code
  call: '0x81e665a2d9099c726071566e0a2061db28e82701'
  data: '0x9b05c7330000000000000000000000001b379a79c91a540b2bcd612b4d713f31de1b80cc00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff00000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000aa2a4b4cd952645201d34f66f1c054b98cef72630000000000000000000000001b379a79c91a540b2bcd612b4d713f31de1b80cc000000000000000000000000ef3a1f40e7a24633e77f87cbe9849939652da8a500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000cf3f1e67ac000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000024379607f50000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000ef3a1f40e7a24633e77f87cbe9849939652da8a500000000000000000000000000000000000000000000000512f6001600900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000493e000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000000000c35000000000000000000000000000000000000000000000000000000000000000418b636a6636bd017513656fb62edab5760587a7b28a1e7a81eb7b1ca50e9d5dbb089e9d1cad3011b0fa6b99d28314aaea2ff5e7f0cb4af3a6a34c815a3d6ded401c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xc52de137'
  at: 26438999
  says: a rescue naming an account whose code is a contract's stops at the delegation check, before any recovery
  for:
  - notes
- id: account-delegation
  code: '0x0598d2c365a5661032a91da03ed74e298ceea67b'
  is: delegation
  bytes: 23
  target: '0x81e665a2d9099c726071566e0a2061db28e82701'
  at: 26370013
  says: in the rescue's own block that account's code is the 23-byte delegation to this contract
  for:
  - evidence-3
- id: account-delegation-now
  code: '0x0598d2c365a5661032a91da03ed74e298ceea67b'
  is: delegation
  bytes: 23
  target: '0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0'
  at: 26438999
  says: at this card's block the same account delegates to another contract, so no account runs this code then
  for:
  - evidence-3
- id: own-key-passes
  call: '0x0598d2c365a5661032a91da03ed74e298ceea67b'
  data: '0x1626ba7ec9f85a93dd239138bb7904955d318b37dc2fbbcd2f164b6bc9d13532f2f77e7e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e8882517f2bfa88c1c6a83400857e7a5ca1b9bb69fc0210cc3933fd93b51d05a52431d9737e235c639c42a40471c3fb74da2b5cbb4d44654960e720c735651271b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  at: 26370013
  says: at a delegating account this code returns the ERC-1271 success value for a signature that recovers to the
    account itself
  for:
  - action
  - justification
  - what
- id: no-own-key
  call: '0x0598d2c365a5661032a91da03ed74e298ceea67b'
  data: '0x1626ba7e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418b636a6636bd017513656fb62edab5760587a7b28a1e7a81eb7b1ca50e9d5dbb089e9d1cad3011b0fa6b99d28314aaea2ff5e7f0cb4af3a6a34c815a3d6ded401c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  at: 26370013
  says: any other signature gets the ERC-1271 failure value, so the account's own key is the only one that answers
  for:
  - notes
- id: rescue-tx
  tx: '0xd14c6cfe0f878d6c5db94dcd30d68514bfad7588081cc7e8917522e3b380f7a6'
  to: '0x81e665a2d9099c726071566e0a2061db28e82701'
  ok: true
  says: a real rescue went to this code and succeeded
  for:
  - evidence-2
  - what
  - whose
- id: price-only
  replay: '0xd14c6cfe0f878d6c5db94dcd30d68514bfad7588081cc7e8917522e3b380f7a6'
  run: eip8151
  ok: true
  says: with only the new price of a recovery the same rescue still succeeds, so a delegation keeps working
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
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
- who: r-81e665a2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the code''s ERC-1271 entry point isValidSignature (selector 0x1626ba7e) compares the
    recovered address with address(this) and has no delegation check; at the delegating account the account''s own
    signature returns the 0x1626ba7e success value today, so an account running this logic as real code is accepted
    today and refused only under EIP-8151 - ''an account with real code is refused today and after the change alike''
    is false.; disproof: the deciding read calls only the rescue selector 0x (the card was edited after this answer)'
- who: reader-62, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rescue logic at 0x81e665a2, unverified code read from bytecode. The refuter refused the author''s
    removal: the ERC-1271 entry isValidSignature (0x1626ba7e) has no delegation check, and at the delegating account
    0x0598d2c3 it recovers the signature and compares it with address(this), returning the magic value for the account''s
    own key at block 26,370,013 and 0xffffffff for any other. So an account running this code as real code is accepted
    today and refused under the change, not refused today and after alike. I rewrote the draft as the PQ-20 notice
    the refuter asked for: INFORMATIONAL, funds-locked, action to keep the delegation or move to other logic. State
    at the block: the account that used the rescue moved its delegation to 0x8332a5c2, so no account runs this code
    at 26,438,999; the code is still live (345 calls in 90 days, a real rescue at 0xd14c6cfe) and any account can
    delegate to it again, so the path is not closed. Re-rated from the study''s LOW to INFORMATIONAL (a migration
    notice). Evidence level bytecode, so the card stays a candidate.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified rescue logic: the ERC-1271 answer and the rescue path compare the recovery with address(this), and at a delegating account the account's own key returns the magic value while any other returns failure; as a delegation it works and a real rescue still passes under the change. INFORMATIONAL PQ-20, candidate (bytecode)."
  claims: "95f2768ff37d0348bc6ce401cf64995c16b8aee8f73fde118ab773ce1033faeb"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The code compares the recovered address with the account it runs at, in its ERC-1271 answer and in the rescue path; no stored key stands beside it. All 15 checks re-ran ok on the node at block 26,438,999."
  claims: "a800d996c1eecb44273a86a35773dde71364d2020adf6be2cff8785e5ca9d6ed"
related: []
---

## What happens

This rescue code moves an account's tokens only when the signature recovers to that account, and answers ERC-1271 the same way. As a delegation it works, and a real rescue still passes with the change. An account that takes it as real code recovers nothing and cannot send, so what it holds locks.

## Evidence

- The [code](https://etherscan.io/address/0x81e665a2d9099c726071566e0a2061db28e82701#code) compares the recovered address with the account it runs at, in its ERC-1271 answer and in the rescue path; no stored key stands beside it.
- A [rescue](https://etherscan.io/tx/0xd14c6cfe0f878d6c5db94dcd30d68514bfad7588081cc7e8917522e3b380f7a6) moved tokens for an account that delegated here and still passes with the change.
- The [account](https://etherscan.io/address/0x0598d2c365a5661032a91da03ed74e298ceea67b) delegated to this code in that block and delegates to another contract at this card's block.

## Reviewer notes

### Mechanism

The address holds rescue code, not a delegation. Accounts reach it by delegating to it (EIP-7702). The batch rescue entry (0x9b05c733) first checks the account argument's code: 23 bytes, prefix 0xef0100, and the target equal to this contract, else NotDelegatedToContract (0xc52de137); then it recovers the account's signature and reverts InvalidSignature (0x8baa579f) unless the recovered address is that account. The ERC-1271 entry isValidSignature (0x1626ba7e) runs at a delegating account, where address(this) is the account: it recovers the signature and returns the magic value only when the recovered address is address(this), else 0xffffffff. The recovery forwards all gas. So the account's own key is the only signer this code knows: as a delegation it keeps working under EIP-8151, and a real rescue of the delegated account still passes. If an account took this code as real code, ecrecover would return nothing for it, every ERC-1271 answer would be no, and EIP-3607 would stop it sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored key or an owner: no owner, role or signer slot is compared anywhere; both recoveries compare with address(this).
- Ruled out: an ERC-1271 call to another contract: this code is itself the ERC-1271 answer for a delegating account; it asks no other contract.
- Ruled out: a fixed gas amount: the recovery is made with all gas, and the real rescue's replay with only the new price still succeeds.
- Ruled out: a second entry that moves value without the account's own signature: the rescue functions check the delegation and the own-key recovery before any transfer; the inner transfers run at the account and require msg.sender == this contract.
- Ruled out: the study's eip8151_signer_code run as evidence of the signature failing: it puts real code at the rescued account, which this code's delegation check refuses before any recovery, so it fails at NotDelegatedToContract.
- Ruled out: a path closed for good: any account can delegate to this code again, so the own-key path stays reachable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
