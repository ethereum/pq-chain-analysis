---
id: contract-786dec26-rotate-signer-before-migrating
format: 2
title: Order verifier key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier key's account moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x786dec265c380f2dea1298c30fa66bf21fc1b257'
  code: bytecode
  code_url: https://etherscan.io/address/0x786dec265c380f2dea1298c30fa66bf21fc1b257#code
  proxy_of: '0x53a306976303c19203d4c368d932614b607bd492'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9ee8876870a487636da3ac523af5dc64d77beaad'
value:
  usd: 4
  basis: held
activity: {}
impact: liveness
action: Replace the verifier with setVerifier before the verifier's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x53a306976303c19203d4c368d932614b607bd492'
  has: 600160805f6020935afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: empty-revert
  bytecode: '0x53a306976303c19203d4c368d932614b607bd492'
  has: 638baa579f5f526004601cfd
  says: the recover routine reverts with InvalidSignature when the precompile returns nothing
  for:
  - evidence-1
  - justification
  - what
- id: verifier-cmp
  bytecode: '0x53a306976303c19203d4c368d932614b607bd492'
  has: 5b6009546001600160a01b0390811691160361352a57
  says: the recovered address is compared with slot 9; a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: path-direct
  bytecode: '0x53a306976303c19203d4c368d932614b607bd492'
  has: 3361269b56
  says: the direct payable order function passes msg.sender into the routine that checks the verifier signature
  for:
  - what
- id: path-relay
  bytecode: '0x53a306976303c19203d4c368d932614b607bd492'
  has: 88919061269b56
  says: the processor's relay function also enters the routine that checks the verifier signature
  for:
  - what
- id: pull-caller
  bytecode: '0x53a306976303c19203d4c368d932614b607bd492'
  has: 3391166125e356
  says: the direct order function pulls tokens from msg.sender
  for:
  - notes
- id: transferfrom
  bytecode: '0x53a306976303c19203d4c368d932614b607bd492'
  has: 6323b872dd
  says: the token pull is a transferFrom
  for:
  - notes
- id: slot9
  storage: '0x786dec265c380f2dea1298c30fa66bf21fc1b257'
  slot: 9
  is: '0x000000000000000000000000b33e8ba4bc09b8ef96740adc71446279fcbb21f7'
  says: the proxy's slot 9 holds the verifier key
  for:
  - evidence-1
  - what
- id: verifier-call
  call: '0x786dec265c380f2dea1298c30fa66bf21fc1b257'
  fn: verifier()(address)
  is: '0xb33E8bA4bc09B8Ef96740adC71446279FCBb21F7'
  says: verifier() returns the key in slot 9
  for:
  - evidence-2
- id: verifier-code
  code: '0xb33e8ba4bc09b8ef96740adc71446279fcbb21f7'
  is: empty
  says: the verifier account has no code at the block
  for:
  - evidence-2
- id: verifier-nonce
  nonce: '0xb33e8ba4bc09b8ef96740adc71446279fcbb21f7'
  min: 107
  says: the verifier key has sent at least 107 transactions
  for:
  - evidence-2
- id: setverifier
  bytecode: '0x53a306976303c19203d4c368d932614b607bd492'
  has: 61100a6127ca565b60098054
  says: setVerifier runs the owner check at 0x27ca, then writes slot 9
  for:
  - action
  - evidence-3
  - justification
- id: setverifier-sel
  selector: '0x53a306976303c19203d4c368d932614b607bd492'
  fn: setVerifier(address)
  says: the implementation exposes setVerifier(address)
  for:
  - notes
- id: onlyowner
  bytecode: '0x53a306976303c19203d4c368d932614b607bd492'
  has: 5b5f805160206136b5833981519152546001600160a01b0316330361
  says: the check at 0x27ca compares the caller with the owner slot
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0x786dec265c380f2dea1298c30fa66bf21fc1b257'
  fn: owner()(address)
  is: '0x9EE8876870A487636DA3aC523Af5dC64d77beaad'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: owner-code
  code: '0x9ee8876870a487636da3ac523af5dc64d77beaad'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x9ee8876870a487636da3ac523af5dc64d77beaad'
  min: 132
  says: the owner key has sent at least 132 transactions
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-786dec26, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: users is unbacked; tokens pulled from users go to the slot-8 contract 0x7ded805b, and
    the $4 held is ETH of unshown origin; leave whose empty or back it with a check of the ETH path (the card was
    edited after this answer)'
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UUPS proxy (unverified implementation 0x53a30697): direct and processor-relayed type-1 orders
    need a signature from the verifier key in slot 9 (no code), no ERC-1271; the live owner replaces it with setVerifier.
    PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode. The users'' own signed path is separate. Refuter''s
    whose objection fixed (left empty).'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover compared with slot 9 (verifier, an EOA with nonce 107) on direct and relay order paths; owner-only setVerifier rewrites slot 9, owner is a live EOA"
  claims: "31506325a3998e8533536415e29a59ee30fe282c3695fa71ea6f101ba1834b0f"
related: []
---

## What happens

Orders users send directly, and one type of order the processor relays, need a signature from a verifier key held in storage. If the verifier's account takes real code, its signature stops recovering and those orders revert; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0x53a306976303c19203d4c368d932614b607bd492#code) recovers a signature with ecrecover and reverts unless it equals the verifier in storage slot 9.
- The [verifier](https://etherscan.io/address/0xb33e8ba4bc09b8ef96740adc71446279fcbb21f7) is an account with no code that has sent 107 transactions.
- [setVerifier](https://etherscan.io/address/0x53a306976303c19203d4c368d932614b607bd492#code) rewrites slot 9 for the owner, an account with no code that has sent 132 transactions.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation. Its one ecrecover call (Solady-style recover at 0x35ae) forwards all gas and reverts with InvalidSignature (0x8baa579f) when the precompile returns nothing. The routine at 0x269b first checks a user signature (0x3052, EIP-712 digest over the domain separator in slot 5, compared with the user address), then builds an EIP-712 digest over a typehash, chain id, the user and order fields, recovers it (0x3509) and reverts with 0x4f4057f9 unless the result equals slot 9 (verifier()). 0x269b is reached from the payable function 0x0a3e54e0 with user = msg.sender (after the fee check, a USDT transferFrom from the caller and a lock call on slot 7), and from 0x14dd462e (callable only by the order processor in slot 12) for order type 1. setVerifier (0x5437988d) runs the Ownable check at 0x27ca (caller equals the ERC-7201 owner slot) and stores its argument in slot 9. At block 26,438,999 verifier() and slot 9 are 0xb33e8ba4bc09b8ef96740adc71446279fcbb21f7 (no code, nonce 107); owner() and the order processor are 0x9ee8876870a487636da3ac523af5dc64d77beaad (no code, nonce 132).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the final ERC-1271 selector 0x1626ba7e is absent from the implementation, and the recover routine has no code-size branch.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a dead setter: setVerifier is owner-only and the owner is a live account with no code (nonce 132).
- Ruled out: the second, user-signed recovery (0x3052, compared with the user, here msg.sender on the direct path): users whose accounts take real code cannot place these orders. It is a separate notice on this contract, not folded in here.
- Ruled out: the implementation 0x53a306976303c19203d4c368d932614b607bd492 itself: its row was removed as not in use; this card is the proxy's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
