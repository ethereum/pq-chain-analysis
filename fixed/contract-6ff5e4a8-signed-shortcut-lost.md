---
id: contract-6ff5e4a8-signed-shortcut-lost
format: 2
title: Standard Reserve holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: An account with real code loses the gasless permit; approving by its own transaction still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  code: bytecode
  code_url: https://etherscan.io/address/0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 84
impact: liveness
action: Tell holders whose accounts take real code to set allowances with approve instead of permit before they
  migrate.
evidence_level: bytecode
checks:
- id: permit-entry
  selector: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has an EIP-2612 permit entry point
  for:
  - action
  - evidence-1
  - what
- id: approve-entry
  selector: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve entry point
  for:
  - action
  - evidence-1
  - what
- id: no-1271
  selector: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check is in the runtime code
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  has: 82805260015afa1561168157
  says: the signature is recovered by a STATICCALL to precompile 1 with all gas forwarded
  for:
  - evidence-1
  - justification
  - what
- id: signer-match
  bytecode: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  has: 1684810361057f575061057d9350611495565b005b84907f4b800e46
  says: the recovered address must equal the owner, else permit reverts with ERC2612InvalidSigner; on a match it
    calls the approve routine
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  bytecode: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  has: 8442116105af5761056a61056173ffffffffffffffffffffffffffffffffffffffff9283851697885f52600760205260405f209081549160018301905560
  says: permit checks the deadline against the block time, then reads and bumps the owner's nonce in slot 7
  for:
  - what
- id: sig-accepted
  call: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cf296ebb911d0c2fdeaaff5ec4612d8cfe21673d207dca05c5d07052f38d828d22782579d25c79c7592477611fff65c6d6a0fb1d79b3c3011f9083b93e6589cef'
  is: 0x
  says: a permit signed by a fresh key for its current nonce 0 is accepted at the block
  for:
  - evidence-2
  - what
- id: nonce-moved
  call: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c394ca78a9687aba225ca356aa1d4bc0f2f14dd1a81228688269b3e49f0dccebe6da9bdf53f777eae1dbea54cd6b0374842774b71c270d5243fa27a93fc966e05'
  reverts_with: '0x4b800e4600000000000000000000000054793cd3413e4c6250337e6a17aaab6d25a3d64a000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  says: the same key's permit signed for nonce 1 recovers another address and is refused
  for:
  - evidence-2
- id: expired
  call: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cf296ebb911d0c2fdeaaff5ec4612d8cfe21673d207dca05c5d07052f38d828d22782579d25c79c7592477611fff65c6d6a0fb1d79b3c3011f9083b93e6589cef'
  reverts_with: '0x627913020000000000000000000000000000000000000000000000000000000000000000'
  says: a permit whose deadline has passed is refused with ERC2612ExpiredSignature
  for:
  - evidence-2
  - what
- id: direct-from-code
  call: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  from: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  data: '0x095ea7b3000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an account that has code can set an allowance with approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: has-code
  code: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  is: contract
  bytes: 6012
  says: the sender of that call is a contract with code
  for:
  - evidence-3
- id: not-proxy
  storage: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: supply
  call: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the token has a supply of 100,000,000 at the block
  for:
  - whose
- id: big-holder
  call: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xea4a265303e83cdcee8a886db78d2a5724831502'
  is: '60003999999999995652177086'
  says: one address holds about 60% of the supply
  for:
  - whose
- id: buyer
  call: '0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8767b3f390ca23a121938781f036e83276531d0a'
  is: '397086922425421124052260'
  says: other addresses hold the rest, such as this one
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6ff5e4a8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Standard Reserve (STANDARD), unverified: permit accepts only an ECDSA signature from the holder,
    with no ERC-1271 path, guarded only by deadline and nonce, and it is live; approve does the same directly. Candidate
    INFORMATIONAL PQ-19 from bytecode; whose is mixed (the 60% holder is a contract of the same system). The refuter
    agreed.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via precompile 1 and must match owner, no 1271 (bytecode checks); a nonce-0 permit passes at the block and approve works from a code account, so the path is live"
  claims: "adb1255095e24157f42c17f230b8cf36db66a86c22941343ea3a650437dd4318"
related: []
---

## What happens

Standard Reserve is a token whose permit sets an allowance from the holder's ECDSA signature. Permit is live: only the deadline and the holder's nonce guard it. Approve sets the same allowance directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- The runtime code has permit and approve; permit recovers the signer with the ecrecover precompile and reverts unless it is the owner, with no ERC-1271: [code](https://etherscan.io/address/0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7#code).
- A permit signed for the holder's current nonce is accepted at the block, and an expired one is refused: [the token](https://etherscan.io/token/0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7).
- Approve succeeds when called from an account that has code: [the token](https://etherscan.io/token/0x6ff5e4a85a4c361aecac22a2e4b4483252f5a8f7).

## Reviewer notes

### Mechanism

permit (entry 0xd505accf, body 0x42a) requires deadline >= block.timestamp (else ERC2612ExpiredSignature), reads and bumps nonces[owner] (slot 7), hashes the EIP-2612 Permit struct with the domain separator under 0x1901, and calls ECDSA tryRecover: an s-value bound check, then STATICCALL to precompile 1 with GAS (all gas forwarded). The recovered address must equal owner (else ERC2612InvalidSigner, 0x4b800e46); then _approve (0x1495) writes allowances (slot 1) and emits Approval. approve(address,uint256) sets the same allowance for msg.sender. No storage flag, pause or cap is read on the permit path; the only guards are the deadline and the nonce, and neither has a setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-aware path: the isValidSignature selector is absent and the runtime code has one STATICCALL, the ecrecover precompile, and no other CALL (disassembly).
- Ruled out: a fixed gas budget on the recovery: the precompile call forwards GAS, so the higher recovery cost does not break it.
- Ruled out: a pause or other guard on permit: the permit body reads only the timestamp and the nonce slot before recovering; a permit for nonce 0 is accepted at the block.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the scaffold reads no proxy; the code is unverified on Etherscan and Sourcify.
- Ruled out: another party holding the signature and acting on it later: the signature is checked in the same call that uses it, so this is a notice, not a rated re-check.
- Ruled out: a replay: the dossier lists none for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
