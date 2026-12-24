---
id: contract-bab2ffe4-fixed-gas-recovery
format: 2
title: Token authority rejects every signed approval once EIP-8151 is live
status: candidate
severity: LOW
justification: Signed approvals fail at activation, but its live admin can point both trusting contracts to a new
  authority.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  code: bytecode
  code_url: https://etherscan.io/address/0xbab2ffe40c73e2983030e5e23fb32cc0f3091659#code
  copies: 2
  family: fe3c33795d17df3bd44e20ca5a7de21a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point the token and its companion contract to a new authority with setFsTKAuthority before EIP-8151 activates.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  has: 6001610bb8fa
  says: the code calls precompile 0x01 with a constant 3,000 gas (PUSH1 0x01 PUSH2 0x0bb8 STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: fails-false
  bytecode: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  has: '8015610696'
  says: after the recovery the check jumps to its false result when the call's success flag is zero
  for:
  - evidence-1
  - justification
  - what
- id: signer-flag
  bytecode: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  has: 62010000900460ff16
  says: the check reads the third flag of the recovered signer's authorityInfo entry
  for:
  - what
- id: hash-path
  bytecode: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  has: 8061063b575060008481526002602052
  says: when the signature check fails, isApproved falls back to the on-chain approved-hash mapping at slot 2
  for:
  - what
- id: isapproved
  selector: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  fn: isApproved(bytes32,uint256,bytes)
  says: the contract has isApproved
  for:
  - what
- id: no-proxy
  storage: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: token-auth
  storage: '0x5187eaf2df6c9e3b28b26260f7a5faccec8e7cb6'
  slot: 0
  is: '0x000000000000000000000000bab2ffe40c73e2983030e5e23fb32cc0f3091659'
  says: the token stores this address in slot 0
  for:
  - action
  - evidence-2
  - what
- id: token-calls
  bytecode: '0x5187eaf2df6c9e3b28b26260f7a5faccec8e7cb6'
  has: 6000547fc3662528
  says: the token loads slot 0 and calls isApproved on it
  for:
  - evidence-2
  - what
- id: token-name
  call: '0x5187eaf2df6c9e3b28b26260f7a5faccec8e7cb6'
  fn: name()(string)
  is: FST Tutorial Token
  says: the token's name on chain
  for:
  - evidence-2
- id: token-setter
  bytecode: '0x5187eaf2df6c9e3b28b26260f7a5faccec8e7cb6'
  has: 5b600080546040517f0a85bb25
  says: setFsTKAuthority on the token first asks the current authority's isAuthorized for the caller
  for:
  - action
- id: companion-auth
  storage: '0xe814b0c5a60b8d592c0e1cdaaf401a53b65cf276'
  slot: 2
  is: '0x000000000000000000000000bab2ffe40c73e2983030e5e23fb32cc0f3091659'
  says: the second contract stores this address in slot 2
  for:
  - action
  - what
- id: companion-calls
  bytecode: '0xe814b0c5a60b8d592c0e1cdaaf401a53b65cf276'
  has: 6002547fc3662528
  says: the second contract loads slot 2 and calls isApproved on it
  for:
  - what
- id: companion-setter
  selector: '0xe814b0c5a60b8d592c0e1cdaaf401a53b65cf276'
  fn: setFsTKAuthority(address)
  says: the second contract also has setFsTKAuthority
  for:
  - action
- id: creator-admin
  call: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  fn: authorityInfo(address)(bool,bool,bool)
  args:
  - '0x948766668270cf680bb71e38db0ead6a1db5630c'
  is:
  - true
  - true
  - true
  says: 'the creator has all three flags: admin, authorized and signer'
  for:
  - justification
- id: creator-eoa
  code: '0x948766668270cf680bb71e38db0ead6a1db5630c'
  is: empty
  says: the admin is an account without code
  for:
  - justification
- id: creator-nonce
  nonce: '0x948766668270cf680bb71e38db0ead6a1db5630c'
  min: 67
  says: the admin has sent at least 67 transactions
  for:
  - justification
- id: token-setter-auth
  call: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  fn: isAuthorized(address,address,bytes)(bool)
  args:
  - '0x948766668270cf680bb71e38db0ead6a1db5630c'
  - '0x5187eaf2df6c9e3b28b26260f7a5faccec8e7cb6'
  - '0x643f0e2a0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: the admin is authorized to call setFsTKAuthority on the token
  for:
  - action
  - justification
- id: companion-setter-auth
  call: '0xbab2ffe40c73e2983030e5e23fb32cc0f3091659'
  fn: isAuthorized(address,address,bytes)(bool)
  args:
  - '0x948766668270cf680bb71e38db0ead6a1db5630c'
  - '0xe814b0c5a60b8d592c0e1cdaaf401a53b65cf276'
  - '0x643f0e2a0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: the admin is authorized to call setFsTKAuthority on the companion
  for:
  - action
  - justification
- id: token-validate
  bytecode: '0x5187eaf2df6c9e3b28b26260f7a5faccec8e7cb6'
  has: 7f6901f668
  says: the token's setter calls validate() on the new authority
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-bab2ffe4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity: should be LOW, not CRITICAL: a live admin (0x94876666, no code, 67 txs) can repoint
    the token and its companion with setFsTKAuthority, an update path by setting; justification: should say the
    authority is fixed but the contracts that trust it can switch to a new one, which the admin is authorized to
    do (the card was edited after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified token authority (from removed factory 0xc82e3aa2): isApproved recovers a registered
    signer''s signature with a fixed 3,000 gas to precompile 0x01 and returns false when the call fails, so after
    EIP-8151 only admin-approved hashes pass. Kept as PQ-14, re-rated from the author''s CRITICAL to LOW on the
    refuter''s objection, which I accept: the authority''s code cannot change, but its creator 0x94876666 (admin
    and signer flags, no code, 67 transactions) is authorized to call setFsTKAuthority on both contracts that call
    isApproved (the FST Tutorial Token 0x5187eaf2 and 0xe814b0c5), an update path by setting. Corrections: severity
    LOW; justification rewritten; the refuter''s admin, account and setter-permission checks imported; the author''s
    three questions dropped (the first two answered by those checks, the third about use does not change a rating);
    mechanism notes the update path. Stays a candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas and fails-false confirm the constant 3,000-gas ecrecover call returning false; token/companion and admin checks settle use and the update path"
  claims: "2df959a0fcf2d7c8a37bcbe37d518d6549307de7e4519f1c017a6badaabea9ed"
- who: "skylenet:T-01a28ea4-43d4-7439-9b45-e278ee67d594, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 3,000-gas recovery and its false return (bytecode checks), the two trusting contracts' authority slots and the flag-gated setFsTKAuthority path are what the card says; its 20 checks re-ran ok at the block."
  claims: "ac7d7a9c69233e9c88d81e245e15ae48e81af5c3f11d492b3581ecde74dd33cc"
related: []
---

## What happens

Its isApproved accepts a signature from a registered signer within a time window. The recovery gets a fixed 3,000 gas, so once EIP-8151 raises its cost, every signature fails; only hashes an admin approved on chain still pass. A token and a second contract call it.

## Evidence

- The [contract's code](https://etherscan.io/address/0xbab2ffe40c73e2983030e5e23fb32cc0f3091659#code) calls the recovery with a constant 3,000 gas and returns false when that call fails.
- The [FST Tutorial Token](https://etherscan.io/address/0x5187eaf2df6c9e3b28b26260f7a5faccec8e7cb6#code) stores this address as its authority and calls its isApproved.

## Reviewer notes

### Mechanism

isApproved(bytes32,uint256,bytes) (0x0615) returns the internal check (0x064a) or the on-chain approved-hash flag (mapping at slot 2). The internal check calls the routine at 0x06bd, which requires a 65-byte signature and v of 27 or 28, then STATICCALLs address 0x01 with a constant 3,000 gas (0x077f: PUSH1 0x01 PUSH2 0x0bb8 STATICCALL) and returns the call's success flag with the output. At 0x065f the check returns false when the flag is false; else it requires the third flag of the signer's entry in authorityInfo (slot 1 mapping) and that the until argument minus now is below slot 0 (86,400 at the block). Under EIP-8151 a recovery costs 3,200 or 6,100 gas, so the call runs out of gas and every signature is refused. The flags in authorityInfo, the approved hashes, the window and the permission table are set only by accounts whose first authorityInfo flag is set. The token 0x5187eaf2 (slot 0) and 0xe814b0c5 (slot 2) hold this address and call isApproved on it; both have setFsTKAuthority, which the token gates by this authority's isAuthorized (a permission lookup, no recovery) and then calls validate() on the new authority. Update path (reader, from the refuter's reads): the creator 0x94876666 holds all three authorityInfo flags, has no code and has sent 67 transactions, and isAuthorized returns true for it calling setFsTKAuthority on the token and on 0xe814b0c5; that setter checks isAuthorized from stored flags (no signature) and calls validate() on the new authority.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path at this address: the EIP-1967 slot is empty, and the code has no upgradeTo and no DELEGATECALL.
- Ruled out: the factory 0xc82e3aa2 and its child 0xf9ad4b7e: their code never calls isApproved (selector 0xc3662528 absent); they only use isAuthorized here, which does not recover.
- Ruled out: the factory, 0xb9088f18, 0x8602138d, 0xe814b0c5 and the token as flag holders: authorityInfo is false, false, false for each at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
