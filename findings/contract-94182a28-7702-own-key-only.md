---
id: contract-94182a28-7702-own-key-only
format: 2
title: The account's own key stops working if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  set another key first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  code: bytecode
  code_url: https://etherscan.io/address/0x94182a281bab6f36077c77a9fd8f6fc63bfa0492#code
  copies: 22
  family: '0x8810d4261d66978ae3df873ec259489dec1eef464b84ecd28ff79bee5ef6373c'
  admin: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Keep the EIP-7702 delegation, or set another owner key with transferOwnership, before this account takes
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  is: delegation
  target: '0x78608e7a956fe1ca4af4a31138fd67779b08f9b5'
  bytes: 23
  says: the account's code is the EIP-7702 delegation to 0x78608e7a956fe1ca4af4a31138fd67779b08f9b5
  for:
  - justification
  - what
- id: impl
  code: '0x78608e7a956fe1ca4af4a31138fd67779b08f9b5'
  is: contract
  bytes: 11603
  says: the delegate is 11,603 bytes of code
  for:
  - what
- id: is1271
  selector: '0x78608e7a956fe1ca4af4a31138fd67779b08f9b5'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate holds the ERC-1271 isValidSignature function
  for:
  - evidence-3
- id: ec
  bytecode: '0x78608e7a956fe1ca4af4a31138fd67779b08f9b5'
  has: 8201520152565b838052039060015afa15612953
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-3
- id: own1271
  call: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  data: '0x1626ba7e7dd8f3504211a5ea3956f209b3252be69a694209496af70a2301cd66b19d62e6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418d5fd085ff4f4171e8d28a51a4cff98dba67f5c08161f486e95a3bd0310b28496312a85b18380f4dd7cf452172da4f4f6e621e1e0978691df33141bee08adabb1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts the signature of its own key (its EIP-7702 authorization)
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: other1271
  call: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  data: '0x1626ba7e7dd8f3504211a5ea3956f209b3252be69a694209496af70a2301cd66b19d62e600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041da935462fc5440ede4d8232de6021b45d8029a536b7c12a2e6e07352b4e4d4036f317337d38eb09160c6e1e0189139e7a6b7774cc37f860986714336fc01cfff1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - evidence-1
  - what
- id: owner
  call: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  fn: owner()(address)
  is: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  says: the account's owner is the account itself
  for:
  - what
- id: oslot
  storage: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  slot: '0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a7260f'
  is: 0
  says: no owner key is stored, so the code falls back to the account itself
  for:
  - what
  - whose
- id: rot
  call: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  is: 0x
  says: a call from the account itself sets another owner key with transferOwnership
  for:
  - action
  - what
- id: rotgate
  call: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x8e4a23d6'
  says: a stranger's call to transferOwnership reverts Unauthorized
  for:
  - what
- id: ownevent
  bytecode: '0x78608e7a956fe1ca4af4a31138fd67779b08f9b5'
  has: 8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0
  says: the delegate carries the OwnershipTransferred event topic
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  is: '49999999999998'
  says: the account holds 0.00005 ETH
  for:
  - evidence-2
  - whose
- id: authtx
  tx: '0xb6285ac591e6ecf2fc7d047ae024aa44ba4a0463ff89b49306534f3e8f81ce3c'
  to: '0x000000000000000000000000000000000000dEaD'
  ok: true
  says: the transaction that carried the account's EIP-7702 authorization succeeded
  for:
  - evidence-2
- id: before
  code: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  is: empty
  at: 26393818
  says: the account had no code in the block before the authorization
  for:
  - evidence-2
- id: after
  code: '0x94182a281bab6f36077c77a9fd8f6fc63bfa0492'
  is: delegation
  target: '0x78608e7a956fe1ca4af4a31138fd67779b08f9b5'
  at: 26393819
  says: the delegation is in place in the block of that transaction
  for:
  - evidence-2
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
- who: r-94182a28, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The account 0x94182a28 is an EIP-7702 delegation to 0x78608e7a (read three times at the block,
    identical). Its ERC-1271 check accepts exactly the key of its own 7702 authorization and returns 0xffffffff
    for another valid signature; the owner slot is zero, owner() falls back to the account, and transferOwnership
    writes that slot and answers only the account. So if the account ever takes this delegate as real code its signatures
    recover nothing and it cannot send, while keeping the delegation or setting another owner key avoids that: PQ-20
    migration notice, INFORMATIONAL rather than the study''s LOW. The refuter re-read the delegation three times,
    confirmed every part and raised no objection; the only unverified point is the 90-day transaction count, which
    is not a card part. The same address''s rotate-signer row has no separate signer key to rotate (the owner is
    unset), so that row is settled covered by this card. Card checked with tools/verify_card.py; unverified code,
    so it is a candidate.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the account's ERC-1271 check accepts only the key of its own 7702 authorization, the owner slot is unset, and the account can set an owner before taking real code."
  claims: "1ec571b7e7de5226a500a7ad68839fc2dcffe648020fcc88caa6c9254553ae9f"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the account is a 7702 delegation whose ERC-1271 check accepts only its own key, the owner slot is unset, and transferOwnership answers the account itself."
  claims: "1ec571b7e7de5226a500a7ad68839fc2dcffe648020fcc88caa6c9254553ae9f"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: ERC-1271 accepts only the key of the account's own 7702 authorization, owner slot zero so the fallback key is the account itself; no other finding filed."
  claims: "69c02002dd9283c87bc90a1d9a7b611ee9095da6159fcfc676c242b9cb274ea5"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (15 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "d48d43cd2d43c89d7e3f907e9b76e8115a93d9c613a1ba10bd7c623e2749a5c9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 22, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "fd0be4a88ac340adb759d00bdf8fec21accbe6d59af040224bc9adec9eb314ee"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its signature check accepts the account's own key and refuses another key's; no owner key is set, and the account can set one. As real code, its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x94182a281bab6f36077c77a9fd8f6fc63bfa0492)'s ERC-1271 check accepts its own key's signature and refuses the same hash signed by another key.
- The signature it accepts is the [EIP-7702 authorization](https://etherscan.io/tx/0xb6285ac591e6ecf2fc7d047ae024aa44ba4a0463ff89b49306534f3e8f81ce3c) that set this delegation; the account holds 0.00005 ETH.
- Its [delegate](https://etherscan.io/address/0x78608e7a956fe1ca4af4a31138fd67779b08f9b5#code) is unverified bytecode that recovers signatures with all remaining gas.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x78608e7a956fe1ca4af4a31138fd67779b08f9b5 (unverified, 11,603 bytes). The delegate reads an owner from storage slot 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a7260f through a helper that returns the account itself when the slot is zero. isValidSignature (0x1626ba7e) recovers the signature with the ecrecover precompile (a staticcall to 0x01 with all remaining gas) over the hash and, failing that, over its EIP-191 form, and returns the magic value only when the recovered address equals that owner; otherwise it returns 0xffffffff. At the block the slot is zero, so the account's own key is the only signer, and a call with its own authorization signature returns the magic value. The stored-owner path is dormant: transferOwnership (0xf2fde38b) writes the slot and answers only the current owner, which here is the account itself, so a stranger's call reverts Unauthorized while a call from the account succeeds. The signature is the (r, s, yParity) of the authorization in transaction 0xb6285ac5 (delegate 0x78608e7a956fe1ca4af4a31138fd67779b08f9b5, nonce 7), which recovers to this account. Under EIP-8151 a recovery for an account with real code returns nothing, while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 22 accounts delegate to this code.
- Ruled out: Not a fixed gas amount: the recovery is a staticcall to 0x01 with all remaining gas, not a constant.
- Ruled out: Not a sender gas limit here: the family's only replay (0x55389b6e) belongs to another account, 0x75e732608bc17b23d01f01728562ee844196dcc3, and this address has no replay in the dossier, so none is cited.
- Ruled out: The stored-owner path is dormant, not closed: the owner slot is zero and transferOwnership, which writes it, answers only the current owner (the account itself) at the block.
- Ruled out: The same address's rotate-signer-before-migrating row: no separate signer key is set here, so the only key to replace is the account's own; this card covers that issue and the reader settles that row as covered.
- Ruled out: No ERC-1271 call to the owner: the check recovers twice and never calls the owner, so an owner with real code would not be asked.
- Ruled out: Guard unset (guard() is zero), so no guard hook stands on the path read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 27 -> 22, every account on the delegate at block 26,438,999 (#3670), and one card's account that joined later.
