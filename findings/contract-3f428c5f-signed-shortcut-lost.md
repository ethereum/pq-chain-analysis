---
id: contract-3f428c5f-signed-shortcut-lost
format: 2
title: PLAA1 holders whose accounts take real code lose their signed approvals
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  code: bytecode
  code_url: https://etherscan.io/address/0x3f428c5f645b812c441d2935dd44a20a06ab9d9f#code
  copies: 2
  family: 188871f5a8a01e82fdbf30d3818bfad7
  upgradeable: 'no'
  admin: '0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Ask holders whose accounts take real code to approve directly, then burn with burnFrom instead of burnWithPermit.
evidence_level: bytecode
checks:
- id: name
  call: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  fn: name()(string)
  is: PLAA1 Trust
  says: the token is named PLAA1 Trust
  for:
  - what
- id: permit-fn
  selector: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: bwp-fn
  selector: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  fn: burnWithPermit(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has burnWithPermit
  for:
  - what
- id: permit-badsig
  call: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x31f36ada726c7c4c8e6b090411de4d4a6ce4e01c'
  - '0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x833d96ba014589b9ddf6753966e04572b9fa9089bce1f905a60260449e3ec7c9'
  - '0x59ebd322b3391a9245f7bec17ee16b833da0d7bad70309b968f76be80cb20b3b'
  from: '0x31f36ada726c7c4c8e6b090411de4d4a6ce4e01c'
  reverts_with: '0x4b800e4600000000000000000000000098cd44d68e70a7de7345c24df4052bc4ae6d8e8e00000000000000000000000031f36ada726c7c4c8e6b090411de4d4a6ce4e01c'
  says: permit recovers a signer and reverts with ERC2612InvalidSigner when it is not the holder
  for:
  - evidence-1
  - justification
  - what
- id: bwp-badsig
  call: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  fn: burnWithPermit(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x31f36ada726c7c4c8e6b090411de4d4a6ce4e01c'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x833d96ba014589b9ddf6753966e04572b9fa9089bce1f905a60260449e3ec7c9'
  - '0x59ebd322b3391a9245f7bec17ee16b833da0d7bad70309b968f76be80cb20b3b'
  from: '0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f'
  reverts_with: '0x4b800e4600000000000000000000000098cd44d68e70a7de7345c24df4052bc4ae6d8e8e00000000000000000000000031f36ada726c7c4c8e6b090411de4d4a6ce4e01c'
  says: burnWithPermit called by the owner recovers a signer and reverts with ERC2612InvalidSigner when it is not
    the holder
  for:
  - evidence-1
  - justification
  - what
- id: bwp-owner-only
  call: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  fn: burnWithPermit(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x31f36ada726c7c4c8e6b090411de4d4a6ce4e01c'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x833d96ba014589b9ddf6753966e04572b9fa9089bce1f905a60260449e3ec7c9'
  - '0x59ebd322b3391a9245f7bec17ee16b833da0d7bad70309b968f76be80cb20b3b'
  from: '0x31f36ada726c7c4c8e6b090411de4d4a6ce4e01c'
  reverts_with: '0x118cdaa7'
  says: burnWithPermit reverts with OwnableUnauthorizedAccount for a caller that is not the owner
  for:
  - action
  - what
- id: owner
  call: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  fn: owner()(address)
  is: '0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f'
  is: empty
  says: the owner is an account without code
  for:
  - whose
- id: owner-nonce
  nonce: '0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f'
  min: 146
  says: the owner has sent 146 transactions
  for:
  - notes
- id: no-1271
  bytecode: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-oz
  bytecode: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f'
  - '1'
  from: '0xee557768cb0f4c8fba25a3361560794c487a3aac'
  is: true
  says: a holder can approve the owner by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: burnfrom-allowance
  call: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  fn: burnFrom(address,uint256)()
  args:
  - '0xee557768cb0f4c8fba25a3361560794c487a3aac'
  - '1'
  from: '0x563cd6d2aee8dec38aa4a61ab483c1a29b13bd6f'
  reverts_with: '0xfb8f41b2'
  says: 'burnFrom spends an allowance: without one it reverts with ERC20InsufficientAllowance'
  for:
  - action
  - justification
  - what
- id: holder-balance
  call: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee557768cb0f4c8fba25a3361560794c487a3aac'
  is: 2265
  says: holders keep their own balances in the token
  for:
  - whose
- id: bwp-tx
  tx: '0xfad29f9b6cba84e527792d7c10d6de748822c3d96f81356016863e97d2a5f81d'
  to: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  ok: true
  says: the owner's burnWithPermit transaction succeeded
  for:
  - evidence-2
  - what
- id: bwp-burn-log
  logs: '0x3f428c5f645b812c441d2935dd44a20a06ab9d9f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24019404
  to: 24019404
  topics:
  - '0x00000000000000000000000031f36ada726c7c4c8e6b090411de4d4a6ce4e01c'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000156'
  says: that block's transfer of 342 (0x156) tokens from the holder to the zero address, a burn
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f428c5f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PLAA1 Trust (unverified, read from bytecode, stays a candidate): permit and the owner-only burnWithPermit
    accept only the holder''s ECDSA signature (no ERC-1271 selector in any form, all gas forwarded); approve and
    burnFrom stay direct. A holder can already undo a signed burn by moving its tokens, so this is a notice. Migration
    notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part. Its copy
    0x0803adecda232646ad96a071a61496ecae6e1e06 (TestTrust, same owner) has no row.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calls at the block reach ERC2612InvalidSigner for permit and owner's burnWithPermit; no 1271 selectors; direct approve works and burnFrom spends allowance; tx 0xfad2 burned 342 by signature."
  claims: "aff64759a1f9fb62b39c682a80632b7563578f096e01d3fe876e1f9b9173a0b8"
related: []
---

## What happens

The PLAA1 Trust token lets a holder approve by an ECDSA-signed permit, and its owner burns holders' tokens with burnWithPermit on the holder's signature. A holder whose account takes real code can no longer sign either; an EIP-7702 delegation keeps working, as does a direct approve with burnFrom.

## Evidence

- [The code](https://etherscan.io/address/0x3f428c5f645b812c441d2935dd44a20a06ab9d9f#code) is unverified; permit and burnWithPermit revert unless the recovered signer is the holder, and never ask the holder's account.
- [The owner burned 342 tokens](https://etherscan.io/tx/0xfad29f9b6cba84e527792d7c10d6de748822c3d96f81356016863e97d2a5f81d) of a holder with burnWithPermit on that holder's signature.

## Reviewer notes

### Mechanism

The code is unverified; it is an OpenZeppelin-style ERC-20 with ERC20Permit, Ownable and a custom burnWithPermit(address,uint256,uint256,uint8,bytes32,bytes32). Both permit and burnWithPermit build an EIP-712 digest, recover the signer with ecrecover, and revert with ERC2612InvalidSigner(recovered, holder) when the recovered address is not the holder (shown by calls with a wrong signature at the block). burnWithPermit is owner-only (OwnableUnauthorizedAccount for any other caller); on a valid signature it sets the holder's allowance to the owner and burns the amount, as the Approval and Transfer-to-zero logs of the cited transaction show. Under EIP-8151 the recovery returns no address for an account with real code, so such a holder's signatures are refused; an EIP-7702 delegation still recovers. The holder can still call approve itself, after which the owner's burnFrom spends that allowance (burnFrom without allowance reverts with ERC20InsufficientAllowance).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 1626ba7e, its OpenZeppelin 5.6 shifted form 0b135d3f, nor the legacy 20c13b0b is in the code.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (the scanner saw none), and no replay of this code is listed; burnWithPermit uses a signature the owner submits at once, which the holder can refuse to give, so nothing another party already holds is checked later.
- Ruled out: a holder with real code today: the five holders recovered in December 2025 burnWithPermit calls all have empty code at the block.
- Ruled out: the second address that runs this code is a copy with its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
