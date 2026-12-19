---
id: origamigovernancetoken-8a40d1d5-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses signed delegation; delegate still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a40d1d5fd9c781e2eca06c78181f038ee4f4aa0'
  name: OrigamiGovernanceToken
  code: verified
  code_url: https://etherscan.io/address/0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff#code
  proxy_of: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  copies: 4
  family: ae6c11acabae5bcc8ad54f462395f138
  upgradeable: 'yes'
  admin: '0x4f89214a1eec1171772c2fbb71019da9a24ff61a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Tell holders to call delegate from their own account: signed delegation stops once an account takes real
  code.'
evidence_level: source
checks:
- id: recover
  source: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  file: src/utils/Votes.sol
  line: 74
  has: address delegator = ECDSA.recover(
  says: delegateBySig recovers the delegator from the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: expiry
  source: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  file: src/utils/Votes.sol
  line: 71
  has: require(block.timestamp <= expiry, "Signature expired");
  says: the only time guard on the signed path is the signature's own expiry
  for:
  - what
- id: nonce
  source: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  file: src/utils/Votes.sol
  line: 83
  has: require(nonce == ds.nonces[delegator], "Invalid nonce");
  says: the signed nonce must match the recovered delegator's own nonce, so the signature acts for that delegator
  for:
  - what
- id: twin
  source: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  file: src/utils/Votes.sol
  line: 47
  has: handleDelegation(msg.sender, delegatee);
  says: delegate does the same delegation for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: handle
  source: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  file: src/utils/Votes.sol
  lines:
  - 124
  - 125
  has: 'require(delegatee != address(0), "Votes: delegatee cannot be zero address");'
  says: handleDelegation checks only a non-zero delegatee, no pause or switch
  for:
  - what
- id: already
  source: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  file: src/utils/Checkpoints.sol
  line: 285
  has: 'require(delegatee != currentDelegate, "Delegate: already delegated to this delegatee");'
  says: Checkpoints.delegate only refuses the current delegatee again
  for:
  - what
- id: ecrecover
  source: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: throw
  source: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 170
  - 171
  has: _throwError(error);
  says: ECDSA.recover reverts when ecrecover returns nothing
  for:
  - what
- id: no1271
  bytecode: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no ERC-1271 isValidSignature selector, plain or shifted
  for:
  - evidence-1
  - what
- id: impl-slot
  storage: '0x8a40d1d5fd9c781e2eca06c78181f038ee4f4aa0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa83e912e0f5a9465a10edaf40c6edea0a93f7fff'
  says: the proxy runs the implementation with delegateBySig at the block
  for:
  - action
  - justification
  - what
- id: init
  storage: '0x8a40d1d5fd9c781e2eca06c78181f038ee4f4aa0'
  slot: '0x0'
  is: '1'
  says: the proxy was initialized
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
- who: r-8a40d1d5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the Origami governance token proxy''s delegateBySig
    checks ECDSA only; delegate does the same directly. Live: no guard on delegation; the proxy runs this code and
    was initialized. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers only via ECDSA (Votes.sol:74, no 1271 selector), delegate (Votes.sol:47) is the direct twin, no pause on the path, and the proxy's slot points at this code"
  claims: "8deb9ef9033582871ca74bbd22ab5bd1186d20f0a320e9161024c6d6ed9841c6"
related: []
---

## What happens

This token lets a holder delegate its votes by an ECDSA signature or by calling delegate from its own account. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. The signed path has no pause or switch and is live at the block.

## Evidence

- [delegateBySig](https://repo.sourcify.dev/1/0xa83E912E0f5A9465A10EdaF40C6Edea0a93f7fFF) recovers the delegator with ECDSA only, no ERC-1271; delegate acts for the caller unsigned.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose implementation slot points at the token code. delegateBySig (Votes.sol 69-87) requires block.timestamp <= expiry, recovers the delegator with ECDSA.recover over the EIP-712 Delegation hash, requires the nonce to equal the delegator's stored nonce, increments it and calls handleDelegation. ECDSA.recover calls ecrecover and reverts on a zero result (ECDSA.sol 152-155, 170-171). handleDelegation (124-129) requires a non-zero delegatee and Checkpoints.delegate requires a new one (285); neither reads a pause or a switch. delegate (46-48) calls handleDelegation for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for a delegator whose account has real code, so delegateBySig reverts for it while delegate from that account still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for delegators with real code: the implementation's source has no isValidSignature, and its runtime code lacks the ERC-1271 selector.
- Ruled out: a permit: ERC20Base and the token have no permit; delegateBySig is the only signature recovery in the implementation.
- Ruled out: a pause on the signed path: pause gates token transfers through _beforeTokenTransfer only; handleDelegation and Checkpoints.delegate read no pause or switch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
