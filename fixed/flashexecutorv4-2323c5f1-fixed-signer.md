---
id: flashexecutorv4-2323c5f1-fixed-signer
format: 2
title: Flash executor stops if its only signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the only signer takes real code; no function adds a signer, so only a new deployment
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2323c5f1707ce385b9a6fba4610984d284d231b1'
  name: FlashExecutorV4
  code: verified
  code_url: https://etherscan.io/address/0x2323c5f1707ce385b9a6fba4610984d284d231b1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Deploy a new executor with a new signer before moving the signer's account to real code; revoking cannot
  add one.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2323c5f1707ce385b9a6fba4610984d284d231b1'
  file: src/FlashExecutorV4.sol
  line: 1105
  has: address signer = ecrecover(digest, v, r, s);
  says: the signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2323c5f1707ce385b9a6fba4610984d284d231b1'
  file: src/FlashExecutorV4.sol
  line: 1108
  has: return signer != address(0) && isSigner[signer] && !signerRevoked[signer];
  says: the recovered address must be a stored signer that is not revoked
  for:
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0x2323c5f1707ce385b9a6fba4610984d284d231b1'
  file: src/FlashExecutorV4.sol
  line: 432
  has: isSigner[sgn] = true;
  says: the constructor is where signers are admitted
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x2323c5f1707ce385b9a6fba4610984d284d231b1'
  file: src/FlashExecutorV4.sol
  lines:
  - 465
  - 474
  has: There is no un-revoke and no add-signer
  says: revokeSigner only removes signers and only the revoker may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth
  source: '0x2323c5f1707ce385b9a6fba4610984d284d231b1'
  file: src/FlashExecutorV4.sol
  lines:
  - 79
  - 81
  has: Execution requires an EIP-712
  says: the operator's platform signs the authorisations that let a trade run
  for:
  - notes
- id: revoker
  call: '0x2323c5f1707ce385b9a6fba4610984d284d231b1'
  fn: revoker()(address)
  is: '0x3af14F8b7A6F93D333b3F09068683F21541BbA06'
  says: the only address that can revoke a signer
  for:
  - what
- id: active
  call: '0x2323c5f1707ce385b9a6fba4610984d284d231b1'
  fn: activeSigners()(uint256)
  is: '1'
  says: one signer is not revoked
  for:
  - what
- id: signer-on
  call: '0x2323c5f1707ce385b9a6fba4610984d284d231b1'
  fn: isSigner(address)(bool)
  args:
  - '0x1880429a13abb47dccd877456610d56d5a81b11d'
  is: 'true'
  says: the address recovered in the latest call is a stored signer
  for:
  - what
- id: signer-not-revoked
  call: '0x2323c5f1707ce385b9a6fba4610984d284d231b1'
  fn: signerRevoked(address)(bool)
  args:
  - '0x1880429a13abb47dccd877456610d56d5a81b11d'
  is: 'false'
  says: that signer is not revoked, so it is the one active signer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2323c5f1, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Flash executor stops if its only signer moves to real code. FlashExecutorV4 runs a trade only with
    an ECDSA authorisation from a signer fixed at deployment; one signer is active. If that account takes real code,
    no signature counts. The revoker can only remove signers, so the fix is a new deployment. An EIP-7702 delegation
    keeps working. Deploy a new executor with a new signer before moving the signer''s account to real code; revoking
    cannot INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree. Reader (overnight rule): whose
    set to null (no check shows whose money it is).'
related: []
---

## What happens

FlashExecutorV4 runs a trade only with an ECDSA authorisation from a signer fixed at deployment; one signer is active. If that account takes real code, no signature counts. The revoker can only remove signers, so the fix is a new deployment. An EIP-7702 delegation keeps working.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x2323c5f1707ce385b9a6fba4610984d284d231b1#code) recovers the signer with ECDSA and accepts only a stored signer that is not revoked.
- [revokeSigner](https://etherscan.io/address/0x2323c5f1707ce385b9a6fba4610984d284d231b1#code) only removes a signer; the constructor is the only place that adds one.

## Reviewer notes

### Mechanism

execute requires an EIP-712 authorisation. _isValidSignature (lines 1092-1109) recovers the signer with ecrecover and accepts it only if isSigner[signer] and not signerRevoked[signer]. isSigner is written once, in the constructor (line 432); revokeSigner (lines 473-480), callable only by the immutable revoker, can set signerRevoked but nothing sets isSigner afterwards. At the block activeSigners is 1 and that one signer is an account with no code that has never sent a transaction. If its account takes real code under EIP-8151 the recovery returns nothing, no authorisation verifies, and execute reverts with BadAuthorization. The contract holds no ETH or tokens between drawings.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _isValidSignature has only ecrecover (lines 1092-1109).
- Ruled out: a setter that replaces or adds a signer: isSigner is written only in the constructor (line 432); revokeSigner only removes.
- Ruled out: a direct call that does the same without a signature: execute always checks the signature (line 530).
- Ruled out: the one call in the last 90 days reverted; that is not an EIP-8151 effect and no transaction of this address is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
