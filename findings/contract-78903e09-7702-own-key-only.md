---
id: contract-78903e09-7702-own-key-only
format: 2
title: Account's funds lock if it takes its batch logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation keeps
  it working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78903e0991d0ec57a0d92b642a4a8b02bc704778'
  code: decompiled
  code_url: code/0x958e0dc1572aa08103d972c43d8bfb7bf63ffb7a753ed7334086c683e98ed796.sol
  copies: 2
  family: '0xfeb32eaf96a981821884d3cf6e1c03540adbeecb8a7582ea2720cc8b6b2a2f45'
value:
  usd: 6571
  whose: users
  basis: held
activity:
  txs_90d: 73
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds out, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x78903e0991d0ec57a0d92b642a4a8b02bc704778'
  is: delegation
  target: '0x4174451576e30fd3ca0a867c584abe1422107394'
  says: the account's code is an EIP-7702 delegation to 0x41744515
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x78903e0991d0ec57a0d92b642a4a8b02bc704778'
  is: 1447
  says: 'the account has sent 1,447 transactions: an EOA in use by its holder'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x78903e0991d0ec57a0d92b642a4a8b02bc704778'
  is: '58858287429523564'
  says: the account holds about 0.059 ETH
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x78903e0991d0ec57a0d92b642a4a8b02bc704778'
  is: '6000000558'
  says: the account holds about 6,000 USDC
  for:
  - evidence-2
- id: ec
  bytecode: '0x4174451576e30fd3ca0a867c584abe1422107394'
  has: 602081039080840390855afa158015
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: self1271
  bytecode: '0x4174451576e30fd3ca0a867c584abe1422107394'
  has: 3073ffffffffffffffffffffffffffffffffffffffff166001888386866040515f8152602001604052
  says: isValidSignature puts the account's own address on the stack before calling the precompile at address 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp1271
  bytecode: '0x4174451576e30fd3ca0a867c584abe1422107394'
  has: 73ffffffffffffffffffffffffffffffffffffffff160361041e57631626ba7e60e01b
  says: isValidSignature returns the ERC-1271 magic value only when the recovered address equals the account's own
    address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x4174451576e30fd3ca0a867c584abe1422107394'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146104a157
  says: executeBatch continues only when the caller is the account itself
  for:
  - action
  - evidence-1
  - what
- id: notselfmsg
  bytecode: '0x4174451576e30fd3ca0a867c584abe1422107394'
  has: 6e6f742073656c66
  says: the revert reason 'not self' is in the delegate's code
  for:
  - evidence-1
  - what
- id: ownbatch
  tx: '0x8c34a2f9ddcf1eaf6a37a6d1637f6dbe3167459e819555e337582ebab924bbb3'
  to: '0x78903e0991d0ec57a0d92b642a4a8b02bc704778'
  ok: true
  says: the account's latest batch succeeded, sent by the account to itself
  for:
  - evidence-3
  - whose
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78903e09, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-20), impact funds-locked, candidate on bytecode. The
    account delegates by EIP-7702 to unverified code at 0x41744515 that accepts a signature only from the account''s
    own address and runs a batch only when the account calls itself; taken as real code, it would lock the account''s
    0.059 ETH and 6,000 USDC. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate bytecode returns the ERC-1271 magic value only when ecrecover equals ADDRESS and runs executeBatch only for CALLER == ADDRESS; delegation, ETH and USDC read on node"
  claims: "91462bc736250ee570db242c5ff3a97fb12dc84606db1ecc02d7edeee227505f"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate's bytecode answers ERC-1271 only for the account's own address and runs a batch only if the caller is the account. All 12 checks re-ran ok on the node at block 26,438,999."
  claims: "77bd026ab39051f4b3cc4df94bc84c772031dff3980de3e8c264d6f174ad9ae3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "ad4c2d8ffec42251200335eddfb09d85e412fbbe61911140d83f780a28bda85d"
related: []
---

## What happens

This account runs batch-call logic through an EIP-7702 delegation, which keeps working. A batch runs only when the account sends it to itself, and signature checks accept only the account's own key. As real code, its key would recover nothing and it could not send transactions, so its funds lock.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x4174451576e30fd3ca0a867c584abe1422107394#code) answers ERC-1271 only for the account's own address and runs a batch only if the caller is the account.
- [The account](https://etherscan.io/address/0x78903e0991d0ec57a0d92b642a4a8b02bc704778) delegates to this code and holds about 0.059 ETH and 6,000 USDC.
- [Its latest batch](https://etherscan.io/tx/0x8c34a2f9ddcf1eaf6a37a6d1637f6dbe3167459e819555e337582ebab924bbb3) is a transaction the account sent to itself.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1,447) whose code is the EIP-7702 indicator to 0x4174451576e30fd3ca0a867c584abe1422107394 (unverified, 4,249 bytes). It has six entry points: supportsInterface, the ERC-721 and ERC-1155 receiver hooks, isValidSignature (0x1626ba7e) and executeBatch (0x34fcd5be); any other call reverts. isValidSignature takes a 65-byte signature, puts ADDRESS on the stack (0x38f), calls the ecrecover precompile with all remaining gas (GAS, STATICCALL at 0x3d7) and returns the magic value only when the recovered address equals ADDRESS (0x408); otherwise 0xffffffff. executeBatch requires CALLER == ADDRESS (0x434-0x463), else reverts with 'not self', then makes up to 20 calls, none to the account itself. There is no stored key, owner or second signer. Under EIP-8151 a delegation keeps recovering. If the account took this logic as real code, ecrecover would return nothing for its key, so its ERC-1271 signatures would stop counting, and EIP-3607 would stop it sending the transactions executeBatch needs: what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: an ERC-1271 path or a second key: the only recovery (STATICCALL at 0x3d8) compares with ADDRESS, and the bytecode has no SLOAD or SSTORE, so no stored key exists.
- Ruled out: a direct path for another party: executeBatch reverts unless the caller is the account itself, and the fallback reverts on any other selector.
- Ruled out: breaking by itself: the precompile call passes all remaining gas (GAS before STATICCALL), and as a delegation the account keeps recovering under EIP-8151; the dossier lists no replay.
- Ruled out: a transaction of another sender (0x0747c1ef…, to 0x0729e2a4…) lists this account only as an argument; it does not run this account's code path in question.
- Ruled out: copies: the study counts 3 addresses running this code; this card is this account's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
