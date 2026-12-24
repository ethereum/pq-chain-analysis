---
id: contract-cb4f19e6-7702-own-key-only
format: 2
title: Account's funds lock if it takes its GasSponsor logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb4f19e685922d6f0a7d53d3f975e019566231d9'
  code: verified
  code_url: https://etherscan.io/address/0x92dfbe8cbefadd7fdd2222c61834456dd9887453#code
  copies: 50
  family: '0x4c4ce1a53779a78fc44bcd0e6b35beefba73892d3a814799dc2f0c48d9e4cc29'
value:
  usd: 80
  whose: users
  basis: held
activity:
  txs_90d: 234
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its funds out by a signed call, before it takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xcb4f19e685922d6f0a7d53d3f975e019566231d9'
  is: delegation
  target: '0x92dfbe8cbefadd7fdd2222c61834456dd9887453'
  says: the account holds an EIP-7702 delegation to GasSponsor 0x92df...7453
  for:
  - action
  - justification
  - what
  - whose
- id: deleg2
  code: '0xcb4f19e685922d6f0a7d53d3f975e019566231d9'
  is: delegation
  target: '0x92dfbe8cbefadd7fdd2222c61834456dd9887453'
  at: 26538999
  says: the delegation is still in place at block 26,538,999
  for:
  - what
- id: nonce
  nonce: '0xcb4f19e685922d6f0a7d53d3f975e019566231d9'
  is: 1
  says: the account has nonce 1
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcb4f19e685922d6f0a7d53d3f975e019566231d9'
  is: '43500002200000000'
  says: the account holds 0.0435 ETH
  for:
  - evidence-2
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb4f19e685922d6f0a7d53d3f975e019566231d9'
  is: '1142811'
  says: the account holds 1.14 USDC
  for:
  - evidence-2
  - what
- id: name
  source: '0x92dfbe8cbefadd7fdd2222c61834456dd9887453'
  file: src/GasSponsor/GasSponsor.sol
  line: 12
  has: contract GasSponsor is IGasSponsor {
  says: the verified logic is GasSponsor
  for:
  - what
- id: entry1
  source: '0x92dfbe8cbefadd7fdd2222c61834456dd9887453'
  file: src/GasSponsor/GasSponsor.sol
  lines:
  - 91
  - 97
  has: _validateParams(params, signature);
  says: execute validates the signature before its call
  for:
  - action
  - evidence-1
  - what
- id: entry2
  source: '0x92dfbe8cbefadd7fdd2222c61834456dd9887453'
  file: src/GasSponsor/GasSponsor.sol
  lines:
  - 117
  - 123
  has: _validateParams(params, signature);
  says: tryExecute validates the signature before its call
  for:
  - action
  - what
- id: entry3
  source: '0x92dfbe8cbefadd7fdd2222c61834456dd9887453'
  file: src/GasSponsor/GasSponsor.sol
  lines:
  - 138
  - 142
  has: EoaStorage storage $ = _validateBatchParams(params,signature);
  says: executeBatch validates the signature before its calls
  for:
  - evidence-1
  - what
- id: entry4
  source: '0x92dfbe8cbefadd7fdd2222c61834456dd9887453'
  file: src/GasSponsor/GasSponsor.sol
  lines:
  - 175
  - 179
  has: EoaStorage storage $ = _validateBatchParams(params,signature);
  says: tryExecuteBatch validates the signature before its calls
  for:
  - what
- id: exec
  source: '0x92dfbe8cbefadd7fdd2222c61834456dd9887453'
  file: src/GasSponsor/GasSponsor.sol
  lines:
  - 250
  - 254
  has: if (signer != address(this)) {
  says: a single call runs only when the signature recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: batch
  source: '0x92dfbe8cbefadd7fdd2222c61834456dd9887453'
  file: src/GasSponsor/GasSponsor.sol
  lines:
  - 281
  - 284
  has: if (signer != address(this)) {
  says: a batch runs only when the signature recovers to the account itself
  for:
  - evidence-1
  - justification
  - what
- id: own
  source: '0x92dfbe8cbefadd7fdd2222c61834456dd9887453'
  file: src/GasSponsor/GasSponsor.sol
  line: 209
  has: if (err == ECDSA.RecoverError.NoError && recovered == address(this)) {
  says: isValidSignature accepts only a signature recovering to the account
  for:
  - evidence-1
  - what
- id: erc1271-no
  call: '0xcb4f19e685922d6f0a7d53d3f975e019566231d9'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179822222222222222222222222222222222222222222222222222222222222222221b'
  is: '0xffffffff'
  says: isValidSignature rejects a signature by another key
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x0159a3e4e3c41bdc92177197240a3f54a6f8fc859b9166c1fc176007505dc5c3'
  to: '0xcb4f19e685922d6f0a7d53d3f975e019566231d9'
  ok: true
  says: a signed execute a sponsor sent to the account succeeded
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cb4f19e6, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account on verified GasSponsor (51 addresses): execute variants and isValidSignature
    accept only a signature recovering to the account itself, no caller check, no other exit; if the account adopts
    the logic as real code (EIP-8298 SETCODEFROM) its 0.0435 ETH and 1.14 USDC lock. LOW -> INFORMATIONAL PQ-20,
    funds-locked. Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four call entries require recover == address(this) (GasSponsor.sol:250-254, 281-284), isValidSignature too (line 209); 0.0435 ETH and 1.14 USDC read at the block"
  claims: "f749453d556593c3ceefef43a68ae986341f8db8cbff04732e77d887605fb9a3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 27 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "430771a32a60f3a861c71dbd810c0cb741740bc11550440643b7620f2f53d663"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 50, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "736bbfdd09be26b8520dd6204ece69d5e65f3c6cdd02fa09c3dbb6b7bb600d4c"
related: []
---

## What happens

This account runs GasSponsor by an EIP-7702 delegation, which keeps working. Its calls run only on a signature recovering to the account itself, and so does its ERC-1271 check. As real code its signatures stop recovering and it cannot send transactions, so its 0.0435 ETH and 1.14 USDC lock.

## Evidence

- [GasSponsor](https://etherscan.io/address/0x92dfbe8cbefadd7fdd2222c61834456dd9887453#code) runs single and batch calls only when the signature recovers to the account; isValidSignature does the same.
- The [account](https://etherscan.io/address/0xcb4f19e685922d6f0a7d53d3f975e019566231d9) holds 0.0435 ETH and 1.14 USDC; a signature by another key gets 0xffffffff.
- [A signed call a sponsor sent to the account](https://etherscan.io/tx/0x0159a3e4e3c41bdc92177197240a3f54a6f8fc859b9166c1fc176007505dc5c3) succeeded on 2026-11-16.

## Reviewer notes

### Mechanism

An EOA (nonce 1, 0.0435 ETH and 1.14 USDC) whose code is the EIP-7702 indicator to GasSponsor 0x92dfbe8cbefadd7fdd2222c61834456dd9887453 (verified, no proxy). Its storage holds only a nonce in an ERC-7201 slot. execute and tryExecute (lines 91-130) call _validateParams, which checks deadline and nonce and then requires digest.recover(signature) == address(this) (lines 250-254); executeBatch and tryExecuteBatch (lines 138-199) call _validateBatchParams, which requires the same (lines 281-284). These four are the only functions that make calls or move ETH; none has a caller check, so a sponsor relays them and the account's own key signs. isValidSignature (lines 207-213) returns 0x1626ba7e only when tryRecover returns address(this). The other functions are token-receiver hooks, getNonce and receive. OpenZeppelin ECDSA calls ecrecover with no fixed gas amount. As an EIP-7702 delegation the account still recovers under EIP-8151; with this logic as real code every recovery returns nothing, every signed call reverts, and EIP-3607 stops the account sending transactions, so nothing moves what it holds.

### Checks

- Header facts: this address alone, at block 26,438,999; 50 accounts delegate to this code.
- Ruled out: a stored key, owner or ERC-1271 route for another key: storage holds only the nonce (line 48), and every recovery is compared with address(this) (lines 209, 252, 282); a signature by another key gets 0xffffffff at the block.
- Ruled out: a direct path: no function runs a call without the signature, and no self-call branch exists; as real code the account cannot send transactions.
- Ruled out: breaks-by-itself: ECDSA calls ecrecover with no fixed gas amount; the family's replay 0xaca26e83... (account 0x46e3c190..., another copy) succeeds under EIP-8151 and reverts only with the logic as real code at the account. It is another account's transaction, so it is not cited. The cited call had a 72,942 gas limit.
- Ruled out: unused address: the study counts 234 calls to this account in the 90 days to the block; the cited signed call landed at block 26,429,398 (2026-11-16), and the delegation is unchanged at block 26,538,999.
- Ruled out: copies: the study counts 51 accounts on this logic ($998 in all, richest 0x2223280efbbefd990eef09e3769f1be45f450b7c at $168); EIP-7702 accounts get no copy rows.
- Ruled out: old card: filed LOW with impact liveness; an own-key notice is INFORMATIONAL and, with no exit but the account's own signature, funds-locked.
- Copies (#3670): 50 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 51 -> 27, in use (#3670).
- 2026-12-23: family keyed by the delegate (#4933, #3670).
- 2026-12-24: copies 27 -> 50, every account on the delegate at the block (#4188).
