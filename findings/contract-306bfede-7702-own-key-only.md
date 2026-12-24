---
id: contract-306bfede-7702-own-key-only
format: 2
title: This account's logic accepts only its own key; real code would lock it
status: confirmed
severity: INFORMATIONAL
justification: Works while delegated; if the account takes this logic as real code, it can no longer sign or move
  its ETH.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x306bfeded9790b45133c4cbe06acb918a5f5468b'
  code: bytecode
  code_url: https://etherscan.io/address/0x306bfeded9790b45133c4cbe06acb918a5f5468b#code
  copies: 1
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH out, before giving this account real code.
evidence_level: bytecode
checks:
- id: delegation
  code: '0x306bfeded9790b45133c4cbe06acb918a5f5468b'
  is: delegation
  target: '0x42c861ea2f443c9f4fc582faae6058f39b0a4a62'
  says: the account holds an EIP-7702 delegation to the logic at 0x42c8...
  for:
  - action
  - what
  - whose
- id: ecrecover
  bytecode: '0x42c861ea2f443c9f4fc582faae6058f39b0a4a62'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: ec-self
  bytecode: '0x42c861ea2f443c9f4fc582faae6058f39b0a4a62'
  has: 811630145b6103e7576001600160e01b03196103f0565b630b135d3f60e11b
  says: the recovered address is compared with ADDRESS; a match returns 0x1626ba7e, anything else 0xffffffff
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-gate-1
  bytecode: '0x42c861ea2f443c9f4fc582faae6058f39b0a4a62'
  has: 33301461041e57
  says: function 0xaf388cdf reverts unless CALLER equals ADDRESS
  for:
  - justification
  - what
- id: self-gate-2
  bytecode: '0x42c861ea2f443c9f4fc582faae6058f39b0a4a62'
  has: 3330146104ae57
  says: function 0xf8f882c9 reverts unless CALLER equals ADDRESS
  for:
  - justification
  - what
- id: own-sig
  call: '0x306bfeded9790b45133c4cbe06acb918a5f5468b'
  data: '0x1626ba7e3aa0f4206270284a4f608db8e31acf28b841fc1ea2b8611595623a7b30af2b8500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d70512f7eadbd420df40c051b23a2815c3c45fc12cdb87c4ba585fd34d520f195bbebd05cd337858854a25d6b215cea57da72c1d4e068a3670e5152651fac08c1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account accepts the Permit2 signature (its own key) from its swap transaction
  for:
  - evidence-1
  - evidence-2
  - what
- id: other-sig
  call: '0x306bfeded9790b45133c4cbe06acb918a5f5468b'
  data: '0x1626ba7e3aa0f4206270284a4f608db8e31acf28b841fc1ea2b8611595623a7b30af2b85000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414cfe760c4502b40a47117e6647964b69c351cb22bd443af91db1c7b4fc6b5d9238509530ccbd2bc1be72ccd5c8843ec508373026fe259fade2a057c82ee3b2611b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the account refuses the same message signed by another key (a public test key)
  for:
  - evidence-1
  - what
- id: impl-own
  call: '0x42c861ea2f443c9f4fc582faae6058f39b0a4a62'
  data: '0x1626ba7e3aa0f4206270284a4f608db8e31acf28b841fc1ea2b8611595623a7b30af2b8500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d70512f7eadbd420df40c051b23a2815c3c45fc12cdb87c4ba585fd34d520f195bbebd05cd337858854a25d6b215cea57da72c1d4e068a3670e5152651fac08c1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: 'the same signature fails when the logic runs at its own address: it trusts the address it runs at, not
    a stored key'
  for:
  - evidence-1
- id: tx
  tx: '0x599008128e4bf450e7763a9638eb2418d644de99f301041dcd06e0b23b9d15f4'
  to: '0x306bfeded9790b45133c4cbe06acb918a5f5468b'
  ok: true
  says: the account called its own swap function 0xf8f882c9 and the transaction succeeded
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x306bfeded9790b45133c4cbe06acb918a5f5468b'
  is: '835616048331359'
  says: the account holds about 0.00084 ETH at the block
  for:
  - action
  - justification
  - what
- id: nonce
  nonce: '0x306bfeded9790b45133c4cbe06acb918a5f5468b'
  min: 16
  says: 'the account sends its own transactions: its key is held by a user'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-306bfede, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-20), candidate (bytecode only): the account is an EIP-7702
    delegation to 0x42c861ea, whose ERC-1271 check accepts only a signature recovering to the account itself and
    whose state-changing functions run only for self-calls; it breaks only if the account takes this logic as real
    code (0.00084 ETH). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check, including calls showing the account accepts its own Permit2 signature and refuses another key's: it breaks only if the account takes this logic as real code: PQ-20 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "dce12b8852cf9cdfce9041eb8cd6b9f9487fc16f2af25478b7451b8008be5af9"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic recovers the signer with ECDSA and returns the ERC-1271 value only when it is the account's own address. All 11 checks re-ran ok on the node at block 26,438,999."
  claims: "7b9d93aeefdb40308cae7655d494dafd0bbff0f2ec713be6301f83f9e65089d8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "1671a7e66314544c2072df2c091c26568824343d7af9752c8f287956c7d2ac0e"
related: []
---

## What happens

This account's delegated logic accepts a signature only when it recovers to the account itself, and runs its swap functions only when the account calls itself. As real code, its own signatures stop counting and it holds ETH it cannot move; an EIP-7702 delegation keeps working.

## Evidence

- [The logic](https://etherscan.io/address/0x42c861ea2f443c9f4fc582faae6058f39b0a4a62#code) recovers the signer with ECDSA and returns the ERC-1271 value only when it is the account's own address.
- [A swap](https://etherscan.io/tx/0x599008128e4bf450e7763a9638eb2418d644de99f301041dcd06e0b23b9d15f4) the account sent to itself carries a Permit2 signature that this logic accepts at the block.

## Reviewer notes

### Mechanism

The account 0x306b... holds an EIP-7702 delegation to unverified code at 0x42c8... (3,895 bytes, read from bytecode). isValidSignature (0x1626ba7e) takes a 65- or 64-byte signature, rejects high s, calls the ecrecover precompile with all remaining gas (offset 0x399), and returns 0x1626ba7e only when the recovered address is non-zero and equals ADDRESS (offsets 0x3b6-0x3ef); otherwise 0xffffffff. The two state-changing functions, 0xaf388cdf (offset 0x3fe) and 0xf8f882c9 (offset 0x48e, a swap through a router with a fee capped at 1,000 basis points), revert unless CALLER == ADDRESS. The rest are token-receiver hooks, supportsInterface and a plain ETH receive. No function lets another key act for the account. Under EIP-8151 a delegated account still recovers. If the account installs this logic as real code, the precompile returns nothing for it, so isValidSignature always fails, and an account with real code cannot send the transactions the self-only functions need, so the ETH it holds stays there.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 or stored-key path beside the own key: the only signature check compares the recovered address with ADDRESS (offsets 0x3d1-0x3ef); the same signature returns 0xffffffff when the logic runs at its own address 0x42c8..., and a signature of another key returns 0xffffffff at the account.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (offset 0x398), so nothing breaks under EIP-8151 while the delegation stays.
- Ruled out: an implementation unused alone: this address is an EOA with a delegation and its own transactions (nonce 20 at the block).
- Ruled out: holdings other than ETH were not read: no claim is made that the account holds nothing else.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
