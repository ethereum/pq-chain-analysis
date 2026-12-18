---
id: contract-4819cc83-signed-shortcut-lost
format: 2
title: InfoSphere token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit checks only an ECDSA signature; a holder whose account takes real code keeps the direct approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f'
  code: bytecode
  code_url: https://etherscan.io/address/0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f#code
  copies: 4
  family: 60db2a0b405e475a21ae2a0efda27521
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly once their accounts take real code; permit keeps working for an
  EIP-7702 delegation.
evidence_level: bytecode
checks:
- id: code
  code: '0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f'
  is: contract
  bytes: 8946
  says: the address holds 8,946 bytes of contract code
  for:
  - what
- id: name
  call: '0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f'
  fn: name()(string)
  is: InfoSphere
  says: the token's name() is InfoSphere
  for:
  - what
- id: permit-ok
  call: '0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f'
  data: '0xd505accf000000000000000000000000239b7e504e412d499b0e245c74db59b0014236dd000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b3c64eeb42bb8982ce149b72cce45a6339f17ba8b58ac5c08a05873ad6b242f0e233473ca592b97147253aac462360b58e50d30f358c300bd797d8e445219bc8f'
  is: 0x
  says: a permit signed by the owner's own key succeeds
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b3c64eeb42bb8982ce149b72cce45a6339f17ba8b58ac5c08a05873ad6b242f0e233473ca592b97147253aac462360b58e50d30f358c300bd797d8e445219bc8f'
  reverts_with: '0x4b800e46'
  says: a permit whose recovered signer is not the owner reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f'
  has: 1626ba7e
  absent: true
  says: the code holds no isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: approve
  call: '0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve call returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noowner
  selector: '0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - what
- id: nopause
  selector: '0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4819cc83, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: InfoSphere (ISPH) permit is ECDSA-only (bytecode), direct approve
    open; candidate on unverified code. The refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "dbe01e2e4984207913f9033fe29b45786479031eb29cdf47b57fef0ab9e17615"
related: []
---

## What happens

The InfoSphere token lets a holder approve a spender with a signed permit, checked by ECDSA against the holder, or with a direct approve call. The token has no owner or pause, so permit is open. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it.

## Evidence

- The [token's code](https://etherscan.io/address/0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f#code) accepts a permit signed by the holder's key and refuses one whose recovered signer is not the holder.
- The [code](https://etherscan.io/address/0x4819cc83b1f1f68d711c5f3dc776b3b342f1809f#code) has no ERC-1271 call and keeps a direct approve.

## Reviewer notes

### Mechanism

Unverified code (8,946 bytes) whose selectors and errors match an OpenZeppelin v5 ERC20 with Permit, Burnable and FlashMint. permit recovers the signer of the EIP-712 Permit digest with the ecrecover precompile, forwarding all gas, and reverts with ERC2612InvalidSigner (0x4b800e46) when the recovered address is not the owner. A permit signed by a fresh key for that key's address succeeds in a call at the block; the same signature for owner 0x0000000000000000000000000000000000000001 reverts with that error. approve(address,uint256) called directly returns true. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it while approve stays open.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the isValidSignature selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery call passes GAS to STATICCALL, so no constant limit is given.
- Ruled out: a pause or owner that closes permit: owner() and paused() selectors are absent.
- Ruled out: flashLoan uses the borrower's onFlashLoan callback, not a signature.
- Ruled out: three other addresses run the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
