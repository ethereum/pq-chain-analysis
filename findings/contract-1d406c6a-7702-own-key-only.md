---
id: contract-1d406c6a-7702-own-key-only
format: 2
title: Account's own-key signatures stop if it takes this unverified logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1d406c6a2b46a44beb7764652f904cf6cb6a2cd9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1d406c6a2b46a44beb7764652f904cf6cb6a2cd9#code
  proxy_of:
  copies: 20
  family: '0x53e57e3077d7d09f9ed193efccf7735b59e5bc5c7212f7c55f88e0d637577e82'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x1d406c6a2b46a44beb7764652f904cf6cb6a2cd9'
  is: delegation
  target: '0x3993dacd0ca1237820c3cccb9c112a86426c6430'
  says: the account's code is an EIP-7702 delegation to 0x3993dacd
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x1d406c6a2b46a44beb7764652f904cf6cb6a2cd9'
  is: 724
  says: the account's nonce is 724
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1d406c6a2b46a44beb7764652f904cf6cb6a2cd9'
  is: '8972227812834'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3

- id: sel
  bytecode: '0x3993dacd0ca1237820c3cccb9c112a86426c6430'
  has: '143ca9b0'
  says: the delegate dispatches the signed path 0x143ca9b0
  for:
  - evidence-2
- id: no1271
  selector: '0x3993dacd0ca1237820c3cccb9c112a86426c6430'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate has no ERC-1271 function
  for:
  - notes

- id: signed
  tx: '0x8dde246e3fdbb3705720a2d0588b48ef576c3b959d5ab6afffd015b70fa359c2'
  to: '0x1d406c6a2b46a44beb7764652f904cf6cb6a2cd9'
  ok: true
  says: a relayer's call of the signed path (0x143ca9b0) on the account succeeded
  for:
  - what
  - evidence-1
  - justification
- id: sigerr
  bytecode: '0x3993dacd0ca1237820c3cccb9c112a86426c6430'
  has: '8baa579f'
  says: the delegate reverts with InvalidSignature on the signed path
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
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; the bytecode checks back the signed path and its relayer the card describes; the open question on executors keeps it a candidate"
  claims: "533a78225fdf7f88aa19e9b11771a07937b4678f47c97f623226e034ff8c8cf5"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: replay of the cited relayed call shows ecrecover returning the account and the result compared with ADDRESS before the batch runs; no ERC-1271 selector"
  claims: "20c91dbcd916c2f2b58a40ccc4bcdbbcbac136f0da5fa9e0fb6dd70390b2c3d9"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (7 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "d54e254b4f3569b6b7cf7e97aff6b1d599b75ec9dc50ca51712c0e4e526c8610"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. A relayer may run its calls only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- A relayer's [call](https://etherscan.io/tx/0x8dde246e3fdbb3705720a2d0588b48ef576c3b959d5ab6afffd015b70fa359c2) of the account's signed path succeeded; the delegate checks that signature against the account itself.
- Its [delegate](https://etherscan.io/address/0x3993dacd0ca1237820c3cccb9c112a86426c6430#code) is unverified bytecode with no other key, fixed caller or ERC-1271 path.
- The [account](https://etherscan.io/address/0x1d406c6a2b46a44beb7764652f904cf6cb6a2cd9) delegates to this code, has nonce 724 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x3993dacd0ca1237820c3cccb9c112a86426c6430. From the decompiled code: one call path, 0x143ca9b0, open to any caller, takes a batch of calls, a deadline and a 65-byte signature; it reverts with InvalidSignature unless the signature, over an EIP-712 digest that also covers a nonce the delegate keeps per account, recovers to the account's own address, then emits Executed and runs the batch. nonce, a view helper (0x1f3219a0) and eip712Domain complete it. No stored key, fixed caller or ERC-1271 path exists. As a delegation the account keeps recovering under EIP-8151; as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x3993dacd0ca1237820c3cccb9c112a86426c6430)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x1d406c6a2b46a44beb7764652f904cf6cb6a2cd9: not verified
- Sourcify/Blockscout for 0x3993dacd0ca1237820c3cccb9c112a86426c6430: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Delegated accounts: 20 accounts delegate to 0x3993dacd at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.
- The signed-path call 0x8dde246e3fdbb3705720a2d0588b48ef576c3b959d5ab6afffd015b70fa359c2 was sent by 0x6b57ccc14f04833baabb7fc0ea2d86f9d2e81a05, not by the account, and succeeded; what it carried as a signature was not decoded here.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies stay 20, every account on the delegate at block 26,590,000 (#3670).
