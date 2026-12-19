---
id: nestshareoft-579c5f22-rotate-signer-before-migrating
format: 2
title: 'Nest share token: its strategist signer, once set, must stay a plain account'
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no signer is set. Once the owner sets one, it breaks only if that signer moves to real
  code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  name: NestShareOFT
  code: verified
  code_url: https://etherscan.io/address/0xcbd5eb27176db6b261196ed3431a612e0b5a82f6#code
  proxy_of: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x77abef382b7ddc772f3ddfc6cbb6933feb9c954c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set only a plain account or EIP-7702 key with setStrategistSigner; it must not take real code.
evidence_level: source
checks:
- id: checker
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: contracts/NestShareOFT.sol
  line: 341
  has: if (!$.signatureChecker[msg.sender]) return 0xffffffff;
  says: only whitelisted callers get a positive answer
  for:
  - what
- id: recover
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: contracts/NestShareOFT.sol
  line: 350
  has: ECDSA.tryRecover(wrapped, _signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: contracts/NestShareOFT.sol
  line: 351
  has: recovered == signer
  says: the recovered address must equal the stored strategist signer, with no ERC-1271 fallback
  for:
  - evidence-1
  - what
- id: unset-refused
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: contracts/NestShareOFT.sol
  line: 344
  has: if (signer == address(0)) return 0xffffffff;
  says: an unset signer refuses every check
  for:
  - what
- id: setter
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: contracts/NestShareOFT.sol
  line: 303
  has: function setStrategistSigner(address _signer) external requiresAuth {
  says: the owner or its authority can replace the signer
  for:
  - action
- id: signer-unset
  call: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  fn: strategistSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no strategist signer is set at the block
  for:
  - justification
  - what
- id: owner
  call: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  fn: owner()(address)
  is: '0x8faacdc65de5d78975df4f9dc4b6548979ceb23a'
  says: the owner that can set the signer
  for:
  - action
- id: owner-code
  code: '0x8faacdc65de5d78975df4f9dc4b6548979ceb23a'
  is: contract
  says: the owner is a contract with code, not a zero or dead address
  for:
  - action
- id: signer-unset-earlier
  call: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  fn: strategistSigner()(address)
  at: 26400000
  is: '0x0000000000000000000000000000000000000000'
  says: no strategist signer was set at block 26,400,000 either
  for:
  - justification
  - what
- id: setter-auth
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: contracts/NestShareOFT.sol
  line: 303
  has: function setStrategistSigner(address _signer) external requiresAuth {
  says: only the owner or its authority can set the signer
  for:
  - action
  - justification
  - what
- id: owner-timelock
  call: '0x8faacdc65de5d78975df4f9dc4b6548979ceb23a'
  fn: getMinDelay()(uint256)
  is: '172800'
  says: the owner answers as a timelock with a two-day delay
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-579c5f22, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: no strategist signer exists (strategistSigner() is zero at 26438999 and at 26400000);
    it should say the share token trusts a strategist signer key once the owner sets one, which must not take real
    code; justification: should say the path is dormant (signer unset, owner timelock can set one) and INFORMATIONAL
    because only a signer moving to real code breaks it; action: there is no signer to replace; should tell the
    owner to set only a key that stays a plain account or delegation (the card was edited after this answer)'
- who: reader-27, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Nest share token: its strategist signer, once set, must stay a plain account. The share token answers
    ERC-1271 checks from whitelisted callers by matching an ECDSA recovery with a stored strategist signer. No signer
    is set, now or at block 26.4M, so every check is refused; the owner can set one. A signer with real code would
    stop validating; a 7702 delegation keeps working. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating),
    impact liveness, whose None. Refuter: disagree. Title, justification and action reworded: no signer is set today
    (dormant); the card now says what the owner must not set.'
- who: "reader-27"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NestShareOFT.sol:350-351 tryRecover equals stored strategistSigner, no ERC-1271 fallback; signer unset (stated as dormant); setter requiresAuth; no other card on this issue."
  claims: "d384083b9e8ac292f1f286989ae699f67cb84999e4315cb79f1019a6a962359b"
related: [nestshareoft-579c5f22-signed-shortcut-lost]
---

## What happens

The share token answers ERC-1271 checks from whitelisted callers by matching an ECDSA recovery with a stored strategist signer. No signer is set, now or at block 26.4M, so every check is refused; the owner can set one. A signer with real code would stop validating; a 7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xcbd5eb27176db6b261196ed3431a612e0b5a82f6#code) recovers the signature with ECDSA and accepts only the stored strategist signer.

## Reviewer notes

### Mechanism

isValidSignature (NestShareOFT.sol, lines 337-355) returns the ERC-1271 magic value only to a whitelisted caller, when ECDSA.tryRecover of the EIP-712-wrapped hash equals the stored strategistSigner. It never asks the signer through ERC-1271, so a signer that takes real code stops matching. setStrategistSigner (line 303) installs a new signer and is callable by the owner or the owner's authority contract. The signer is zero at the block, which makes the function refuse every call (line 344): the contract is dormant for this path until the owner sets a signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: lines 350-351 only compare the recovered address.
- Ruled out: a direct-call shortcut for the signer (PQ-19): the signer only signs for third-party protocols; the function has no direct-call equivalent.
- Ruled out: the address is a proxy in use (proxy slot names the implementation), not an unused implementation: the implementation 0xcbd5eb27 is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
