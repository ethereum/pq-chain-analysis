---
id: contract-a7e0da1f-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, any two of the three owners
  can sign the funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  code: bytecode
  code_url: https://etherscan.io/address/0xa7e0da1fd27a14adb887cf805d27770e03581514#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign a transfer of the USDT to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  has: 806301173672146100de5780630940a279146102145780631398a5f6146102aa57806385b2566a146102d55780639d2180aa146103eb578063a0e67e2b1461052e578063c6a2a9f11461059a578063d74f8edd146105c557
  says: the dispatcher lists eight functions; none sets owners
  for:
  - what
- id: reqc
  bytecode: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  has: 5b600180549050875111151515610ede57600080fd5b600254875110151515610ef057600080fd
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  has: 60206040516020810390808403906000865af115
  says: each signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  has: 16815260200190815260200160002060009054906101000a900460ff1615156111e357600080fd
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  has: 16141561125757600080fd
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  has: 5b600160035401600381905550
  says: a signed call increments the nonce in slot 3
  for:
  - what
- id: owners
  call: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  fn: getOwners()(address[])
  is:
  - '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  - '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  - '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  is: 1000000
  says: the wallet holds 1 USDT
  for:
  - action
  - what
- id: no1271a
  bytecode: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  has: 1626ba7e
  says: the code never asks an owner through ERC-1271
  absent: true
  for:
  - what
- id: no1271b
  bytecode: '0xa7e0da1fd27a14adb887cf805d27770e03581514'
  has: 20c13b0b
  says: nor through the legacy ERC-1271 selector
  absent: true
  for:
  - what
- id: c0
  code: '0x68c14b6839a9487d656d4af8a19b2c11c743ce62'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: c2
  code: '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-a7e0da1f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet (1 USDT): no CALLER opcode in the runtime; a direct owner call without
    signatures reverts; 3 owners, required 2 in storage. Locks once two owners take real code. Re-rated HIGH to
    INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This wallet moves funds only on ECDSA signatures of two of its three owners, which no function can change; the caller never counts. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 1 USDT is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xa7e0da1fd27a14adb887cf805d27770e03581514#code) recovers each signature with ecrecover and requires two distinct stored owners.

## Reviewer notes

### Mechanism

Unverified older Ownbit code (Compound variant), read from the disassembly. The dispatcher lists eight functions; three of them (0x01173672, 0x85b2566a, 0x9d2180aa) call the shared signature routine at 0xea2, and 0x0940a279 only builds the message to sign. The routine requires the v, r and s arrays to match, the signature count to be at most the owner count (slot 1, 3) and at least the required count (slot 2, 2), recovers each signature by a CALL to precompile 1 forwarding all remaining gas, and the validator at 0x114f requires every recovered address to be flagged in the owner mapping (slot 0) and all to differ. The three SSTOREs all increment the spend nonce (slot 3); there is no DELEGATECALL and no CALLER opcode in the code. getOwners returns three owners, all empty accounts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the code has no CALLER opcode, so the sender never counts.
- Ruled out: a way to replace owners or the required count: the three SSTOREs only increment the nonce in slot 3; no delegatecall.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
