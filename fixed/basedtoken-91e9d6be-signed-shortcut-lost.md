---
id: basedtoken-91e9d6be-signed-shortcut-lost
format: 2
title: 'Unstarted BasedToken: permit would stop for holders with real code'
status: confirmed
severity: INFORMATIONAL
justification: Not started and no tokens exist; once started, only permits of holders with real code stop, approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  name: BasedToken
  code: verified
  code_url: https://etherscan.io/address/0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Once the token is started, tell holders to approve spenders directly, not by permit, after their accounts
  take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  file: src/utils/BasedERC20.sol
  lines:
  - 94
  - 95
  has: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature, which recover turns into a revert
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  has: 631626ba7e
  absent: true
  says: the runtime code never pushes the ERC-1271 isValidSignature selector
  for:
  - notes
- id: initialized
  call: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  fn: initialized()(bool)
  is: 'false'
  says: initialize has never run
  for:
  - justification
  - what
- id: name
  call: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  fn: name()(string)
  is: ''
  says: the token has no name yet
  for:
  - what
- id: supply
  call: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - justification
  - what
- id: owner
  call: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  fn: owner()(address)
  is: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  says: the owner is still the address that deployed the token
  for:
  - notes
- id: owner-code
  code: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  is: contract
  bytes: 69
  says: that owner is a 69-byte contract
  for:
  - notes
- id: ctor-owner
  source: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  file: src/RewardTokens/LBP/DividendTokenForLBPWithCooldown.sol
  line: 223
  has: constructor() Ownable(msg.sender) {}
  says: the constructor makes the deployer the owner
  for:
  - notes
- id: init-guard
  source: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  file: src/RewardTokens/LBP/DividendTokenForLBPWithCooldown.sol
  lines:
  - 241
  - 247
  has: _transferOwnership(msg.sender);
  says: initialize is guarded only by the one-shot initializer flag and makes its caller the owner
  for:
  - what
- id: init-once
  source: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  file: src/utils/InitOnce.sol
  lines:
  - 17
  - 19
  has: if (_initialized) revert AlreadyInitialized();
  says: the initializer flag lets initialize run once, while initialized() is false
  for:
  - notes
- id: init-mint
  source: '0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc'
  file: src/RewardTokens/LBP/DividendTokenForLBPWithCooldown.sol
  line: 270
  has: _mint(msg.sender, _totalSupply);
  says: initialize mints the supply to its caller
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-91e9d6be, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BasedToken 0x91e9 (based.bid launchpad): permit is ECDSA only; approve stays open. Dormant: never
    initialized, no name, zero supply, owner the CREATE2 deployer; an initialize call still succeeds (lane ruling
    1, as the other BasedToken cards). whose empty. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No
    corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned checks confirm the uninitialized, zero-supply state; source shows initialization remains open and ECDSA permit fails for migrated holders while approve survives, matching PQ-19; no duplicates."
  claims: "d2635e4114fbc9d6863cc231c466562647651ca5f9bc6f029fdf8f4adb33b268"
related: []
---

## What happens

This BasedToken was deployed but never initialized: it has no name and no supply, and initialize can still start it. Once started, a holder whose account takes real code loses ECDSA permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://eth.blockscout.com/address/0x91e9d6be2dfb6a324a18c95e6381c04e210e31cc?tab=contract) accepts only the named holder's ECDSA signature; approve sets the same allowance by direct call.

## Reviewer notes

### Mechanism

permit (BasedERC20, lines 78-98) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with OpenZeppelin ECDSA.recover(v, r, s) and reverts unless the recovered address equals owner; then it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover reports InvalidSignature (ECDSA lines 143-144) and recover reverts with ECDSAInvalidSignature (line 167), so that owner's permits fail. approve (ERC20 lines 132-134) sets the same allowance for the caller with no signature. The runtime code never pushes the ERC-1271 selector, so there is no ERC-1271 path. At the block initialized() is false, name() is empty and totalSupply() is 0. owner() is 0x4e59b448...956c, a 69-byte contract, set by the constructor (line 223) to the deployer. initialize (lines 231-270) is guarded only by the one-shot InitOnce flag; it sets name and symbol, the permit name hash, makes the caller owner and mints the supply to the caller. permit already accepts signatures, but no tokens exist, so the signed path is dormant; initialize can still start the token, so it is not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (BasedERC20 lines 78-98) and the runtime code holds no PUSH4 of 0x1626ba7e.
- Ruled out: unused implementation code: the token takes its state in its own storage through initialize (InitOnce, written for no proxy), its constructor sets the owner and the permit name hash, and the scaffold read no proxy slots and no DELEGATECALL; it is a standalone token that was never started, not a template.
- Ruled out: a rated issue: ECDSA.recover uses the ecrecover builtin with all gas, and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: initialized() is false, so initialize can still start the token and mint a supply that permit can then approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
