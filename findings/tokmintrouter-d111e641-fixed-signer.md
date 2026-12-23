---
id: tokmintrouter-d111e641-fixed-signer
format: 2
title: Token launches stop if the router's fixed verifier moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Launches stop only if the verifier moves its account to real code; launchers cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  name: TokmintRouter
  code: verified
  code_url: https://etherscan.io/address/0xd111e6418f7f5fc51fd26658ac388d7f719ca722#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the verifier's account takes real code, deploy a new owner registry with a new verifier and a new
  router on it; owners bind again.
evidence_level: source
checks:
- id: recover
  source: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  file: contracts/src/TokmintRouter.sol
  line: 75
  has: if (ECDSA.recover(digest, signature) != verifier) revert InvalidAuthorization();
  says: launch reverts unless the recovered address is the verifier
  for:
  - evidence-1
  - justification
  - what
- id: signed
  source: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  file: contracts/src/TokmintRouter.sol
  line: 71
  has: LAUNCH_TYPEHASH, accountKey, msg.sender, keccak256(abi.encode(p)), devBuy, minOut, nonce, deadline
  says: the verifier signs a launch for the caller, who submits that signature
  for:
  - justification
  - what
- id: vault
  source: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  file: contracts/src/TokmintRouter.sol
  lines:
  - 77
  - 87
  has: 'TikTokAccountVault(vault).launch{value: msg.value}(p, devBuy, minOut, msg.sender);'
  says: after the check the router creates the account's vault if needed and launches the token through it
  for:
  - evidence-2
  - what
- id: immutable
  source: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  file: contracts/src/TokmintRouter.sol
  line: 18
  has: address public immutable verifier;
  says: the verifier is an immutable, fixed at deployment
  for:
  - evidence-1
  - what
- id: copied
  source: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  file: contracts/src/TokmintRouter.sol
  line: 42
  has: verifier = registry.verifier();
  says: the constructor copies the verifier from the registry
  for:
  - action
  - evidence-1
- id: ecrecover
  source: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover, with no ERC-1271 path
  for:
  - what
- id: verifier
  call: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  fn: verifier()(address)
  is: '0xaa56add868063bc2ea32d53113fcc981a951243b'
  says: the router's verifier at the block
  for:
  - evidence-1
- id: vcode
  code: '0xaa56add868063bc2ea32d53113fcc981a951243b'
  is: empty
  says: the verifier's account has no code at the block, so it signs today
  for:
  - evidence-2
- id: deployed
  nonce: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  is: 4
  says: the router has created three contracts, its account vaults, so launch has passed at least three times
  for:
  - evidence-2
- id: registry
  call: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  fn: registry()(address)
  is: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  says: the router's registry
  for:
  - action
- id: reg-verifier
  call: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  fn: verifier()(address)
  is: '0xaa56add868063bc2ea32d53113fcc981a951243b'
  says: the registry holds the same verifier, so a new router on it gets the same key
  for:
  - action
- id: reg-immutable
  source: '0xd111e6418f7f5fc51fd26658ac388d7f719ca722'
  file: contracts/src/TikTokOwnerRegistry.sol
  line: 13
  has: address public immutable verifier;
  says: the registry's verifier is immutable
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d111e641, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: a new router cannot take a new key; it copies the verifier from the registry, whose verifier
    is immutable. The card should say: deploy a new owner registry with a new verifier and a new router on it (owners
    must bind again) before the verifier''s account moves to real code (the card was edited after this answer)'
- who: reader-200, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TokmintRouter launch reverts unless ECDSA recovers its immutable verifier, which the constructor
    copies from the owner registry, whose verifier is itself immutable; the launcher sends launch and cannot make
    the verifier vouch. PQ-17 INFORMATIONAL liveness notice, unfixed third-party (users submit a fixed key''s signatures;
    PQ-17 rulings). Reader corrections per the refuter: the action now says to deploy a new owner registry with
    a new verifier and a new router on it, since a new router alone would copy the same key; confirmed changed to
    candidate with a question, as whose is empty.'
- who: "reader-200"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: immutable verifier copied from the immutable registry verifier, ECDSA-only launch, three vaults deployed."
  claims: "1d1c56392ccfda7e5ff2cc8b28817196db96305ae5e954a4b8a55d0739bae49a"
- who: "siriusthemaster:grok-20261223-4571, Grok"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,438,999: launch recovers the immutable verifier via plain ecrecover, the verifier has no code, three vaults are deployed, and the contract holds $0 so value.whose may remain empty and status is confirmed."
  claims: "d3818900e4047b22202fb58c39919aafd4c0a290633cab62e1f10550906ef1b6"
related: []
---

## What happens

The router launches a token through a TikTok account's vault only with an ECDSA signature from one verifier key fixed at deployment. If the verifier's account moves to real code, launches revert; an EIP-7702 delegation keeps working. Launchers send the signature and cannot make that account vouch.

## Evidence

- [launch](https://etherscan.io/address/0xd111e6418f7f5fc51fd26658ac388d7f719ca722#code) recovers the signature with ECDSA and reverts unless it is the immutable verifier, copied from the registry.
- The [verifier](https://etherscan.io/address/0xaa56add868063bc2ea32d53113fcc981a951243b) has no code; the router has deployed three account vaults.

## Reviewer notes

### Mechanism

launch (TokmintRouter.sol, lines 58-90) builds an EIP-712 digest of the account key, the caller (msg.sender) as launcher, the launch parameters, the dev buy, the minimum out, a nonce and a deadline, recovers it with OpenZeppelin ECDSA.recover (plain ecrecover with all gas, line 148 of ECDSA.sol) and reverts unless the result equals the immutable verifier (line 75). The constructor copies verifier from registry.verifier() at deployment (line 42); the router has no setter and is not a proxy, so only a new deployment changes the key. On success it creates the account's vault by CREATE2 when it has none and calls the vault's launch, which creates the token on the factory and forwards the dev buy to the launcher.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: launch calls ECDSA.recover only (line 75), and ECDSA.recover uses ecrecover alone.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 148), so nothing breaks with nobody migrating.
- Ruled out: an unused address: the router's nonce is 4 at the block, so it has created three contracts, and its only creation is the account vault in launch.
- Ruled out: a key already unset or with code: verifier() returns 0xaa56add868063bc2ea32d53113fcc981a951243b, an account without code and with nonce 0 at the block (it signs off chain; presumed live).
- Ruled out: fees: a vault's claim reads the owner from the registry and does not go through the router, so accrued fees do not depend on this signature; the registry's own bindOwner check of the same verifier is a separate contract (0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f) and not judged here.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: dropped the whose question (contract holds $0 per AGENTS.md), confirmed status, and re-verified (#4571).
