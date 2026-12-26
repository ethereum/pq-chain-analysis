---
id: contract-8e5cdfb8-7702-own-key-only
format: 2
title: Account would lock its funds if it takes its signed-call logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account moves to real code; its own signature then stops counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e5cdfb89a8176f1314a66e419d5eba00f7848ff'
  code: decompiled
  code_url: code/0x446fe12cfe2db5ccbe5a5449fa9fc4703fba25d541a9bff71ade18f65d844f22.sol
  copies: 6
  family: '0x5f8ebb2bd0da0572a2f9bb1b71096518bf0ef5017b7aa8db825a77af16bad076'
  admin: '0x4f5adfbd24d69339fb797af2f07e0f810d2c16a8'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic that trusts another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x8e5cdfb89a8176f1314a66e419d5eba00f7848ff'
  is: delegation
  target: '0x20f16ec687e0971777e9ad4d11d0783b4187d7ea'
  says: the account holds an EIP-7702 delegation to the signed-call logic
  for:
  - action
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x8e5cdfb89a8176f1314a66e419d5eba00f7848ff'
  is: 13
  says: 'the account has sent 13 transactions: it is an EOA with a delegation'
  for:
  - whose
- id: ecrec
  bytecode: '0x20f16ec687e0971777e9ad4d11d0783b4187d7ea'
  has: 805260015afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x20f16ec687e0971777e9ad4d11d0783b4187d7ea'
  has: 5b306001600160a01b03909116036102bd57
  says: the recovered address is compared with the address the code runs at, and a mismatch jumps to the revert
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: badsig
  bytecode: '0x20f16ec687e0971777e9ad4d11d0783b4187d7ea'
  has: 638baa579f60e01b5f5260045ffd
  says: the mismatch reverts with InvalidSignature()
  for:
  - evidence-1
- id: no1271
  selector: '0x20f16ec687e0971777e9ad4d11d0783b4187d7ea'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 function
  for:
  - what
- id: ownergate
  bytecode: '0x20f16ec687e0971777e9ad4d11d0783b4187d7ea'
  has: 7f0000000000000000000000004f5adfbd24d69339fb797af2f07e0f810d2c16a86001600160a01b0316330361058457
  says: the allow-list setter requires the caller to be the owner fixed in the code
  for:
  - what
- id: owner
  call: '0x20f16ec687e0971777e9ad4d11d0783b4187d7ea'
  fn: owner()(address)
  is: '0x4f5adfbd24d69339fb797af2f07e0f810d2c16a8'
  says: the logic's owner is 0x4f5adfbd
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8e5cdfb89a8176f1314a66e419d5eba00f7848ff'
  is: '1098238266864992'
  says: the account holds 0.001098 ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e5cdfb89a8176f1314a66e419d5eba00f7848ff'
  is: '323427'
  says: the account holds 0.323427 USDT
  for:
  - what
- id: tx
  tx: '0x0bf5c73918a3b0e77dde1e6384473ef411ecc27c15fdcda884c0d352cc1fe8c0'
  to: '0x8e5cdfb89a8176f1314a66e419d5eba00f7848ff'
  ok: true
  says: another sender called the signed function of this account and it succeeded
  for:
  - evidence-2
  - what
- id: rp-ok
  replay: '0x2359f6392763d5321df681da892ea4bf6e0a501c9550ae0a99ee0ef974febcf5'
  run: eip8151
  ok: true
  says: a signed call through a copy of this logic still succeeds under EIP-8151 with the delegation
  for:
  - what
- id: rp-code
  replay: '0x2359f6392763d5321df681da892ea4bf6e0a501c9550ae0a99ee0ef974febcf5'
  run: eip8151_self_real_code
  ok: false
  says: the same call reverts once that account holds the logic as real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8e5cdfb8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to unverified logic 0x20f16ec6: signed calls run only when they recover
    to the account; live; real code locks its funds. PQ-20 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegated account (unverified logic 0x20f16ec6): signed calls run only if they recover to the account itself; live; with real code its funds lock. Bytecode and replay checks; stays candidate. PQ-20 INFORMATIONAL."
  claims: "bf21ea215272ce7eb5fdc5517b0ccfcb522317314f2c773e7a3ef75f50885a46"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegated code recovers the signer and reverts with InvalidSignature unless it is the account itself. All 13 checks re-ran ok on the node at block 26,438,999."
  claims: "6735413708dd26aa2334e751f7e7848858b3492b9960195f8644de9e62955466"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 6, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "245cc5fb3514ae2301525ddf108d088c799561c72fe4887b9651da1d64d51084"
related: []
---

## What happens

This account's delegated logic runs a signed call only if the signature recovers to the account itself; the path is live, and no other party can replace that key. If the account takes this logic as real code, its 0.0011 ETH and 0.32 USDT lock; the EIP-7702 delegation keeps working.

## Evidence

- The [delegated code](https://etherscan.io/address/0x20f16ec687e0971777e9ad4d11d0783b4187d7ea#code) recovers the signer and reverts with InvalidSignature unless it is the account itself.
- A relayer ran a signed call through this account in [a real transaction](https://etherscan.io/tx/0x0bf5c73918a3b0e77dde1e6384473ef411ecc27c15fdcda884c0d352cc1fe8c0).

## Reviewer notes

### Mechanism

The account (nonce 13, an EOA) holds an EIP-7702 delegation to unverified logic 0x20f16ec6. Selector 0xe146ddd1 has no caller check: it decodes a signed request, checks a hash, a deadline and a limit, and for most request types requires the target logic to be allowed by logics() on 0x20f16ec6 (selector 0x3d4a6d15). It asks 0x20f16ec6 for the digest (0xd1074ad6), recovers it with OpenZeppelin-style ECDSA through a STATICCALL to precompile 0x01 with all gas (60015afa), and compares the result with ADDRESS (bytes at 0x1a7); a mismatch reverts InvalidSignature (0x8baa579f). On a match it marks the nonce on 0x20f16ec6 (0x5d2e5bdf, which requires msg.sender to be the account), runs the call (a DELEGATECALL into the allowed logic) and emits an event. The only other writer, 0x5f43b6b3, sets the logics allow-list and requires msg.sender to be the owner fixed in the code, 0x4f5adfbd; it cannot act for the account or replace its key. No stored key and no ERC-1271 path stand beside the self-check. Under EIP-8151 a recovery of an address with real code returns nothing, so an account that took this logic as real code could not authorise a call, and EIP-3607 stops it sending transactions; a delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: the code has no isValidSignature selector and compares the recovered address only with ADDRESS.
- Ruled out: a party that can replace the key or act for the account: the owner 0x4f5adfbd only edits the allow-list of logic contracts; the nonce writer accepts only the account itself; the key holder can still send its own transactions while the account is a delegated EOA.
- Ruled out: a break with nobody migrating: the recovery forwards all gas; a replay of a real signed call through a copy of this code (account 0xe19aa6eb) succeeds under EIP-8151 and reverts only once that account holds the logic as real code.
- Ruled out: the six other addresses running this code are not this card's; the value counts only this address (0.001098 ETH and 0.323427 USDT).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 7 -> 6, every account on the delegate at block 26,438,999 (#3670).
