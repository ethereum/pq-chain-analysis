---
id: contract-9fa7f070-7702-own-key-only
format: 2
title: Account's own key stops counting if it takes this wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the delegation avoids it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  code: decompiled
  code_url: code/0xc95ea2f7ba242f7a57225dcf65b068fa35c2278d0ff05867c69735132ea04a9d.sol
  copies: 1
value:
  usd: 13382
  whose: users
  basis: held
activity:
  txs_90d: 1012
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its funds out, before it takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  is: delegation
  target: '0x252fe07aff7bf7f39704a615b1b347827e90db7f'
  says: the account holds an EIP-7702 delegation to the unverified logic 0x252f...db7f
  for:
  - action
  - justification
  - what
  - whose
- id: deleg2
  code: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  is: delegation
  target: '0x252fe07aff7bf7f39704a615b1b347827e90db7f'
  at: 26538999
  says: the delegation is still in place at block 26,538,999
  for:
  - what
- id: nonce
  nonce: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  is: 9058
  says: 'the account has nonce 9058: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  is: '7414839554740338893'
  says: the account holds 7.41 ETH
  for:
  - evidence-2
  - what
  - whose
- id: own
  bytecode: '0x252fe07aff7bf7f39704a615b1b347827e90db7f'
  has: 306103fd84846105df565b6001600160a01b031614
  says: a signature is valid only if it recovers to the account's own address (ADDRESS)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ec
  bytecode: '0x252fe07aff7bf7f39704a615b1b347827e90db7f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - evidence-1
- id: vuo
  bytecode: '0x252fe07aff7bf7f39704a615b1b347827e90db7f'
  has: 6104ca57600161027d565b505f
  says: validateUserOp returns 1 (failed) unless the signature recovers to the account
  for:
  - evidence-1
  - what
- id: r1271code
  bytecode: '0x252fe07aff7bf7f39704a615b1b347827e90db7f'
  has: 610274576001600160e01b031961027d565b630b135d3f60e11b
  says: isValidSignature returns 0x1626ba7e only if the signature recovers to the account
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0x252fe07aff7bf7f39704a615b1b347827e90db7f'
  has: 3330148061053b575033734337084d9e255ff0702461cf8895ce9e3b5ff108145b
  says: execute and executeBatch need the caller to be the account or EntryPoint 0x4337...f108
  for:
  - evidence-2
  - what
- id: sel-exec
  selector: '0x252fe07aff7bf7f39704a615b1b347827e90db7f'
  fn: execute(address,uint256,bytes)
  says: the logic has execute(address,uint256,bytes)
  for:
  - evidence-2
- id: sel-batch
  selector: '0x252fe07aff7bf7f39704a615b1b347827e90db7f'
  fn: executeBatch((address,uint256,bytes)[])
  says: the logic has executeBatch((address,uint256,bytes)[])
  for:
  - evidence-2
- id: sel-vuo
  selector: '0x252fe07aff7bf7f39704a615b1b347827e90db7f'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the logic has ERC-4337 validateUserOp for EntryPoint v0.8
  for:
  - notes
- id: plain
  call: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: not from self or EntryPoint
  says: execute from another address reverts
  for:
  - evidence-2
  - what
- id: self
  call: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  is: 0x
  says: execute sent by the account itself succeeds
  for:
  - action
  - evidence-2
  - what
- id: epbad
  call: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000009fa7f0702246b8e510869cebfe5b8d3ecb1249180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414cb0a4b6652f970fc2521634ef9170c1eca627d63ae0f549d5a03e685381c5f1075bfb27496443c2a77af4b6330223d5f0548da86ed213203b354ff96d5980611b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation signed by another key fails validation (returns 1)
  for:
  - evidence-1
  - what
- id: epplain
  call: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000009fa7f0702246b8e510869cebfe5b8d3ecb1249180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414cb0a4b6652f970fc2521634ef9170c1eca627d63ae0f549d5a03e685381c5f1075bfb27496443c2a77af4b6330223d5f0548da86ed213203b354ff96d5980611b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'account: not from EntryPoint'
  says: validateUserOp from any caller but EntryPoint reverts
  for:
  - what
- id: r1271
  call: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x4cb0a4b6652f970fc2521634ef9170c1eca627d63ae0f549d5a03e685381c5f1075bfb27496443c2a77af4b6330223d5f0548da86ed213203b354ff96d5980611b'
  is: '0xffffffff'
  says: an ERC-1271 query signed by another key is refused
  for:
  - evidence-1
  - what
- id: tx
  tx: '0xb3081a2361de30703a57c6a4011dc870e3387d5114ec71fb4eac65f11bf8a0e1'
  to: '0x9fa7f0702246b8e510869cebfe5b8d3ecb124918'
  ok: true
  says: the account sent itself an executeBatch transaction that succeeded
  for:
  - evidence-3
- id: rs-today
  replay: '0xb3081a2361de30703a57c6a4011dc870e3387d5114ec71fb4eac65f11bf8a0e1'
  run: today
  ok: true
  says: that transaction passes as sent on the fork engine
  for:
  - evidence-3
- id: rs-8151
  replay: '0xb3081a2361de30703a57c6a4011dc870e3387d5114ec71fb4eac65f11bf8a0e1'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 with the delegation in place
  for:
  - evidence-3
  - justification
  - what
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
- who: r-9fa7f070, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (bydharma.eth) on unverified Simple7702Account-like logic 0x252f...db7f (2 addresses):
    execute only from self or EntryPoint; validateUserOp and isValidSignature accept only ADDRESS == recover; no
    stored key. As real code its 7.41 ETH locks. LOW -> INFORMATIONAL PQ-20, funds-locked, users, candidate (unverified).
    Refuter agreed with no objection.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic accepts a user operation or an ERC-1271 signature only if it recovers to the account itself. All 22 checks re-ran ok on the node at block 26,438,999."
  claims: "599806192e9da3b041623a1fcbbad12263496abe6e75fcb849d82577f04aa3c2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "93eb82124128c4072778c7768d698730dd718f569fcc7f380c433ab3c5ef286f"
related: []
---

## What happens

This account runs unverified wallet logic by an EIP-7702 delegation, which keeps working. It moves funds only on its own call or on a user operation its own key signed. As real code its key's signatures would recover nothing and it could not send transactions, so its 7.41 ETH would lock.

## Evidence

- The [logic](https://etherscan.io/address/0x252fe07aff7bf7f39704a615b1b347827e90db7f#code) accepts a user operation or an ERC-1271 signature only if it recovers to the account itself.
- Its execute and executeBatch run only for the [account](https://etherscan.io/address/0x9fa7f0702246b8e510869cebfe5b8d3ecb124918) itself or the EntryPoint; the account holds 7.41 ETH.
- [A real batch](https://etherscan.io/tx/0xb3081a2361de30703a57c6a4011dc870e3387d5114ec71fb4eac65f11bf8a0e1) the account sent itself passes under EIP-8151 with the delegation in place.

## Reviewer notes

### Mechanism

An EOA (nonce 9058) whose code is the EIP-7702 indicator to unverified logic 0x252fe07aff7bf7f39704a615b1b347827e90db7f (not verified on Etherscan or Sourcify). Its functions: execute and executeBatch, gated to caller == ADDRESS or EntryPoint v0.8 0x4337084d9e255ff0702461cf8895ce9e3b5ff108 (pc 0x51a); validateUserOp, EntryPoint only, which returns 1 unless ECDSA recovery of the userOpHash equals ADDRESS (pc 0x3f1, 0x473) and pays the missing prefund; isValidSignature, which returns 0x1626ba7e under the same test; supportsInterface and token-receiver hooks; an empty fallback that accepts ETH. The recovery is a STATICCALL to address 1 with no fixed gas amount. With the delegation, EIP-8151 still recovers the account, so nothing changes. With this logic as real code, EIP-8151 makes the recovery return nothing, so every user operation fails validation, and EIP-3607 stops the account sending its own call: no path moves its 7.41 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: a stored key or ERC-1271 path: the recovered address is compared with ADDRESS only; no signer's code is asked.
- Ruled out: a signature-free exit: execute and executeBatch need the account itself or EntryPoint (a plain caller reverts); EntryPoint runs them only after validateUserOp passes; the other functions are views, hooks and an empty fallback.
- Ruled out: fixed-gas-recovery: the recovery forwards all but 1/64 of the remaining gas; the account's batch replays under EIP-8151 succeed with the delegation in place, so no gas row.
- Ruled out: copies: the study counts 2 accounts on this logic; EIP-7702 accounts get no copy rows.
- Ruled out: consistency: no other filed card covers this logic or this address.
- Ruled out: old card: filed LOW with impact liveness; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
