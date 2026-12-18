---
id: ethereumdidregistry-2d39d29a-signed-shortcut-lost
format: 2
title: DID registry's signed updates stop for owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; the owner can still make every change by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88'
  name: EthereumDIDRegistry
  code: verified
  code_url: https://etherscan.io/address/0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88#code
  copies: 3
  family: 581938d24d9ef2d983d3a0e19da67ca9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before an identity owner's account takes real code, move its relayed updates to direct calls such as changeOwner
  and addDelegate.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88'
  file: EthereumDIDRegistry.sol
  line: 48
  has: address signer = ecrecover(hash, sigV, sigR, sigS);
  says: the signed functions recover the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88'
  file: EthereumDIDRegistry.sol
  line: 49
  has: require(signer == identityOwner(identity), "bad_signature");
  says: the recovered address must be the identity's owner
  for:
  - evidence-1
  - justification
  - what
- id: direct-owner
  source: '0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88'
  file: EthereumDIDRegistry.sol
  lines:
  - 65
  - 67
  has: changeOwner(identity, msg.sender, newOwner);
  says: changeOwner lets the owner act as msg.sender with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-delegate
  source: '0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88'
  file: EthereumDIDRegistry.sol
  lines:
  - 80
  - 82
  has: addDelegate(identity, msg.sender, delegateType, delegate, validity);
  says: addDelegate lets the owner act as msg.sender with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-attr
  source: '0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88'
  file: EthereumDIDRegistry.sol
  lines:
  - 109
  - 111
  has: setAttribute(identity, msg.sender, name, value, validity);
  says: setAttribute lets the owner act as msg.sender with no signature
  for:
  - evidence-2
  - justification
  - what
- id: default-owner
  call: '0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88'
  fn: identityOwner(address)(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000001'
  says: an identity with no stored owner is its own owner
  for:
  - notes
- id: no-proxy
  storage: '0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2d39d29a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 INFORMATIONAL: EthereumDIDRegistry signed changes check identityOwner via ecrecover
    only; each has a direct-call twin (changeOwner, addDelegate, setAttribute). Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "55e966505273fb4fb47778f310711fc4f5aa9edb0c4015313e51fa93ab029d48"
related: []
---

## What happens

This registry lets an identity's owner change its owner, delegates and attributes by a direct call or by an ECDSA signature someone else submits. An owner whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [checkSignature](https://etherscan.io/address/0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88#code) recovers the signer with ecrecover and requires it to be the identity's owner.
- The [same contract](https://etherscan.io/address/0x2d39d29a63a10a01cd7186f026fc8c2be26b1f88#code) offers changeOwner, addDelegate and setAttribute to the owner as direct calls with no signature.

## Reviewer notes

### Mechanism

changeOwnerSigned, addDelegateSigned, revokeDelegateSigned, setAttributeSigned and revokeAttributeSigned (lines 69-130) hash the request with the owner's nonce and call checkSignature (lines 47-52), which runs ecrecover and requires the result to equal identityOwner(identity): the stored owner, or the identity itself when none is stored (lines 39-45). The internal functions then apply the onlyOwner modifier with that address (lines 12-15). The public changeOwner, addDelegate, revokeDelegate, setAttribute and revokeAttribute (lines 65-125) pass msg.sender as the actor through the same onlyOwner check, so an owner with real code keeps every act by calling directly. No pause, deadline, role or admin stands on either path.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a stored signer key to rotate (the row's old root issue): the recovered address is compared with the identity's own owner, and each act has a direct twin, so this is a lost signed shortcut, not a trusted key.
- Ruled out: an ERC-1271 path for owners with code: checkSignature has none (lines 47-52).
- Ruled out: an admin or upgrade: the contract has no owner or admin function and no upgrade selector; the EIP-1967 slot is empty.
- Ruled out: a fixed gas amount on the recovery: the source calls Solidity's ecrecover, which forwards the available gas; no replay was available for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
