---
id: contract-eb6e15f5-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this unverified logic as real code"
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-27
block: 26721494
contract:
  address: "0xeb6e15f5f4d62e19f0058956212fbc8909614011"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xeb6e15f5f4d62e19f0058956212fbc8909614011#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: executed
checks:
- id: deleg
  code: '0xeb6e15f5f4d62e19f0058956212fbc8909614011'
  is: delegation
  target: '0x13fa8d202d06b46ac8d2f40c2f7a99572d1e3250'
  says: 'the account''s code is an EIP-7702 delegation to the logic at 0x13fa8d20'
  for: [evidence-2, justification, what]
- id: nonce
  nonce: '0xeb6e15f5f4d62e19f0058956212fbc8909614011'
  is: 47
  says: 'the account''s transaction nonce is 47: a key holder has signed for it'
  for: [evidence-2]
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xeb6e15f5f4d62e19f0058956212fbc8909614011']
  is: 439680140034521
  says: 'the account holds 0.00044 ETH'
  for: [evidence-2, whose]
- id: own-sig
  call: '0x53f02c4b3251cec03fff6ef8b7006fc71834d172'
  data: '0x1626ba7e88d98b8e5003bbcba8eba97298423136ef344da490a37686102a5cff572228ab0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004140767e6d510b08ab4f019c5d9fb7bcd03bdeb00a63d1cd660efd04908c3896233178a82005d4500c25ab0737e2df11d1065ee8c89ce5fc8e0bb9ffe02f1130121c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x53f02c4b3251cec03fff6ef8b7006fc71834d172':
      code: '0xef010013fa8d202d06b46ac8d2f40c2f7a99572d1e3250'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: 'with this logic delegated at a stand-in account, a signature by that account''s own key gets the ERC-1271 magic value'
  for: [evidence-1, what, action, justification]
- id: other-sig
  call: '0x53f02c4b3251cec03fff6ef8b7006fc71834d172'
  data: '0x1626ba7e88d98b8e5003bbcba8eba97298423136ef344da490a37686102a5cff572228ab000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414fc79d27a7ce37e1657ca7d5492739186029356e04580118d56e3cdaf26c7687456c854134f71afd7aa16ebf541ae8847842c3662eaae43347126deb05dabd701c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x53f02c4b3251cec03fff6ef8b7006fc71834d172':
      code: '0xef010013fa8d202d06b46ac8d2f40c2f7a99572d1e3250'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: 'the same digest signed by another key is refused'
  for: [evidence-1, what, action, justification]
- id: standin
  code: '0x53f02c4b3251cec03fff6ef8b7006fc71834d172'
  is: empty
  says: 'the stand-in account of these runs has no code at the block; its key is a throwaway'
  for: [notes]
- id: self-exec
  call: '0xeb6e15f5f4d62e19f0058956212fbc8909614011'
  data: '0xcb10bedc0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xeb6e15f5f4d62e19f0058956212fbc8909614011'
  is: '0x'
  says: 'execute runs when the account calls itself'
  for: [evidence-1, what]
- id: other-exec
  call: '0xeb6e15f5f4d62e19f0058956212fbc8909614011'
  data: '0xcb10bedc0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xec7cdc0a'
  says: 'execute reverts for another caller (NotSelfCall)'
  for: [evidence-1, what, notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [action, justification, what]
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for: [what]
sources:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Its logic runs calls only for the account itself and accepts only its own signature; nothing else can move its ETH if it takes this code for real"
  claims: "7ab9f1fecf880c1d7a893ebe666bc7c338555d5f4ac302d63f3e32f46ea98dd7"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. Its actions run only when the account calls itself, and its ERC-1271 check accepts only the account's own key. As real code its key would recover nothing and it could not send, so what it holds would be locked.

## Evidence

- [The logic](https://etherscan.io/address/0x13fa8d202d06b46ac8d2f40c2f7a99572d1e3250#code) answers isValidSignature only for a signature that recovers the account itself, and runs execute only on the account's own call.
- [The account](https://etherscan.io/address/0xeb6e15f5f4d62e19f0058956212fbc8909614011) delegates to this logic, has nonce 47 and holds 0.00044 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x13fa8d202d06b46ac8d2f40c2f7a99572d1e3250 (2,270 bytes). isValidSignature (0x1626ba7e) takes a 65-byte signature, calls the ecrecover precompile and returns 0x1626ba7e only when the recovered address equals ADDRESS, else 0xffffffff. execute((address,uint256,bytes)[],bool) (0xcb10bedc) runs its calls only when CALLER equals ADDRESS, else NotSelfCall (0xec7cdc0a). The other entries are the ERC-721 and ERC-1155 receive hooks and supportsInterface. The disassembly has no SLOAD, DELEGATECALL or PUSH20 instruction, so no other key, module or owner stands beside the account's. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so its ETH could not leave.

### Checks

- Read from the bytecode (disassembly and decompilation) and executed: a stand-in account with this delegation accepts its own key's signature and refuses another's; execute runs for the account's own call and reverts for another caller.
- Copies: 1 account delegates to 0x13fa8d202d06b46ac8d2f40c2f7a99572d1e3250 at block 26,721,494: its authorization in block 26,712,521 is the only one to this delegate in blocks 26,650,000 to 26,721,152 (Xatu's transaction export to 26,717,999, then each block's authorization list read on the node).
- The ecrecover call is written in the 81039080840390855afa form.
- Sourcify and Routescan have no source for the delegate.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26721494.
- 2026-12-27: #5774: filed as a candidate from the delegates that are new since block 26,700,000.
- 2026-12-27: #5828: confirmed by a reader outside the finder's sessions, who disassembled the delegate again: six entry points, one CALL behind CALLER equal to ADDRESS, one precompile STATICCALL, no storage access. The account itself deployed the delegate, in block 26,712,519. The title now says what goes wrong.
