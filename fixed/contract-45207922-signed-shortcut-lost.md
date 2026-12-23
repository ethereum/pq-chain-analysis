---
id: contract-45207922-signed-shortcut-lost
format: 2
title: MASK token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approving by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x452079225a54b147216c0acea130872678b3a66d'
  code: bytecode
  code_url: https://etherscan.io/address/0x452079225a54b147216c0acea130872678b3a66d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xea4195ffacc81ef4868f0b4f3e735672bff8b4c9'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: name()(string)
  is: MASK
  says: the token's name is MASK
  for:
  - what
- id: permit
  selector: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has a permit function
  for:
  - what
- id: ecdsa
  bytecode: '0x452079225a54b147216c0acea130872678b3a66d'
  has: 60805f60015afa93853d510361
  says: permit calls precompile 0x01 with all gas and jumps to the InvalidPermit revert unless the returned address
    equals the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - evidence-1
  - what
- id: approve
  selector: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: approve(address,uint256)
  says: holders can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: live
  call: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5e4811c6e57a8859e7921912227fbacb60156980'
  - '0x9689992f5b5c09447f15906d8d11214944488341'
  - '1'
  - '1099511627776'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: a permit with a bad signature reaches the signature check and reverts with InvalidPermit
  for:
  - what
- id: halted
  call: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: tradingHalted()(bool)
  is: true
  says: trading is halted at the block
  for:
  - what
- id: lasttx
  tx: '0x158ca1d9256d45fdd529b44a02e21803437ddfd433df1afd2b326acefb832d18'
  to: '0x452079225a54b147216c0acea130872678b3a66d'
  ok: true
  says: a holder's call to the token on 2026-09-27 succeeded
  for:
  - evidence-2
- id: lastlog
  logs: '0x452079225a54b147216c0acea130872678b3a66d'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x0000000000000000000000005e4811c6e57a8859e7921912227fbacb60156980'
  - '0x0000000000000000000000009689992f5b5c09447f15906d8d11214944488341'
  from: 26071000
  to: 26071999
  count: 1
  says: that call set an allowance for spender 0x9689992f5b5c09447f15906d8d11214944488341
  for:
  - evidence-2
- id: nonce0
  call: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: nonces(address)(uint256)
  args:
  - '0x5e4811c6e57a8859e7921912227fbacb60156980'
  is: 0
  says: holder 0x5e4811c6e57a8859e7921912227fbacb60156980 has never used permit
  for:
  - evidence-2
- id: owner
  call: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: owner()(address)
  is: '0xea4195ffacc81ef4868f0b4f3e735672bff8b4c9'
  says: the owner is 0xea4195ffacc81ef4868f0b4f3e735672bff8b4c9
  for:
  - whose
- id: ownerbal
  call: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xea4195ffacc81ef4868f0b4f3e735672bff8b4c9'
  is: '6150713161840021352470'
  says: the owner holds 6,150.71 MASK
  for:
  - whose
- id: supply
  call: '0x452079225a54b147216c0acea130872678b3a66d'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the supply is 10,000 MASK
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45207922, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: MASK permit is ECDSA-only (bytecode), direct approve open even with
    trading halted; candidate (unverified code). The refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "54736dc433e943097e8b08817992a5114a166028514128b3b6982a73b54cb9a7"
related: []
---

## What happens

The MASK token's permit approves a spender when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is live at the block, while trading is halted.

## Evidence

- The [bytecode](https://etherscan.io/address/0x452079225a54b147216c0acea130872678b3a66d#code) of permit calls the ecrecover precompile and reverts unless it returns the holder; it has no ERC-1271 call.
- A holder that never used permit [approved a spender directly](https://etherscan.io/tx/0x158ca1d9256d45fdd529b44a02e21803437ddfd433df1afd2b326acefb832d18) on 2026-09-27.

## Reviewer notes

### Mechanism

Unverified code (hash 0x62a739626a3b0b5267e2a2a4923f416ea595c64f88da9208d9ed22c9009d8992, read from the disassembly). permit (selector 0xd505accf, entry 0x047d) checks the deadline, builds the EIP-712 digest with the holder's nonce, calls precompile 0x01 with all remaining gas (offset 0x05ac) and reverts with InvalidPermit (0xddafbaef) unless the returned word equals the holder; it then bumps the nonce, writes the allowance and emits Approval. This is the Solady ERC20 permit. approve (0x095ea7b3) sets the same allowance for msg.sender with no signature. Neither ERC-1271 selector is in the code. The owner (0xea4195ffacc81ef4868f0b4f3e735672bff8b4c9, an account with no code and nonce 61) has halted trading and has not renounced its emergency controls; permit's path reads only the nonce slot before the recovery, and a call at the block with a bad signature reaches the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the call to precompile 0x01 forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a closed path: trading is halted, but a permit call at the block reverts with InvalidPermit (the signature check), not with a halt error.
- Ruled out: Permit2 (0x000000000022d473030f116ddee9f6b43ac78ba3) has a built-in infinite allowance here; its own signatures are another contract's matter.
- Ruled out: the other external calls (renderer 0xe143f1d1ff5115a73b54879df3c71d330810d053, hook 0x9171240a902363e7a14193ba05388940d86e0444) are not recoveries.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
