---
id: contract-566e963b-signed-shortcut-lost
format: 2
title: Element Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses only the signed approval; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  code: bytecode
  code_url: https://etherscan.io/address/0x566e963bf394093523de658da06fa0f5202a9d5b#code
  copies: 4
  family: 261a2f8aa5a4ed8e3d1b64f12ef94309
  upgradeable: 'no'
  admin: '0xd796dfde20c40f7929ea13bcd3d7235716249381'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call once the holding account takes real code; permit stops working
  for it.
evidence_level: bytecode
checks:
- id: codehash
  code: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  is: contract
  bytes: 7628
  says: the code read is the 7,628-byte code of the dossier's hash
  for:
  - evidence-1
- id: typehash
  bytecode: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  has: 6020604051602081039080840390855afa
  says: the recovery is one STATICCALL that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  data: '0xd505accf000000000000000000000000995ae091d8887dcea4a1fb0c613195a888da0582000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bdaeac6cc2c7d19715e4b7dfc157ec65639e61b85d8c1067db31ce590643e889c37c2ed6e5f378788faa39901d013f1bb34da86cfa44d7f3731e12035ffe9c6e1'
  is: 0x
  says: a permit signed with ECDSA by a fresh key for itself is accepted at the block
  for:
  - justification
  - what
- id: permit-wrong
  call: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  data: '0xd505accf000000000000000000000000d796dfde20c40f7929ea13bcd3d7235716249381000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bdaeac6cc2c7d19715e4b7dfc157ec65639e61b85d8c1067db31ce590643e889c37c2ed6e5f378788faa39901d013f1bb34da86cfa44d7f3731e12035ffe9c6e1'
  reverts_with: '0x4b800e46'
  says: 'the same signature naming another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - what
- id: approve
  call: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xd796dfde20c40f7929ea13bcd3d7235716249381'
  is: true
  says: a holder can approve directly, without a signature
  for:
  - action
  - justification
  - what
- id: nopause
  selector: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: nopaused
  selector: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: owner
  call: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  fn: owner()(address)
  is: '0xd796dfde20c40f7929ea13bcd3d7235716249381'
  says: the token's owner at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the supply is 1,000,000 ELMT (18 decimals)
  for:
  - evidence-2
  - what
  - whose
- id: owner-bal
  call: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd796dfde20c40f7929ea13bcd3d7235716249381'
  is: '1000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - evidence-2
  - what
  - whose
- id: owner-nonce
  call: '0x566e963bf394093523de658da06fa0f5202a9d5b'
  fn: nonces(address)(uint256)
  args:
  - '0xd796dfde20c40f7929ea13bcd3d7235716249381'
  is: 0
  says: the owner has never used permit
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
- who: r-566e963b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call with no ERC-1271 path, direct approve
    or call open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "198b66dcdbb0eeedb50b3a5a1a35aac70505bea0a128c7fd33b312d6d42ed745"
related: []
---

## What happens

Element Token (ELMT) accepts permit, an approval signed with ECDSA, with no ERC-1271 path for holders with real code. Such a holder loses permit but can still approve directly; an EIP-7702 delegation keeps working. Permit is open, with no pause; the owner holds all tokens and never used it.

## Evidence

- The [bytecode](https://etherscan.io/address/0x566e963bf394093523de658da06fa0f5202a9d5b#code) holds the permit type hash and one ECDSA recovery, and no ERC-1271 function.
- The [owner](https://etherscan.io/address/0xd796dfde20c40f7929ea13bcd3d7235716249381) holds all 1,000,000 ELMT, and its permit nonce is 0.

## Reviewer notes

### Mechanism

Unverified code (7,628 bytes) with the OpenZeppelin ERC20Permit selectors (permit d505accf, nonces 7ecebe00, DOMAIN_SEPARATOR, eip712Domain), Ownable and mint. permit hashes the EIP-2612 struct, rejects high s, recovers with one STATICCALL to the precompile that forwards all gas, and reverts with ERC2612InvalidSigner when the recovered address is not the named owner. A permit signed by a fresh key for itself succeeds in an eth_call at the block; the same signature naming another owner reverts with ERC2612InvalidSigner. approve from the owner returns true. No pause function exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) is absent and the code makes no CALL; its only external call is the recovery STATICCALL.
- Ruled out: a fixed gas amount: the recovery STATICCALL takes GAS, so nothing breaks with nobody migrating.
- Ruled out: a proxy: the code is the token itself (no upgrade selectors); the tool reads it as not upgradeable.
- Ruled out: copies: the family has 3 more addresses with this code; their state was not read and they are not this card.

### Questions

- Has any account ever used permit on this token? Only Approval logs show it; the owner's permit nonce is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
