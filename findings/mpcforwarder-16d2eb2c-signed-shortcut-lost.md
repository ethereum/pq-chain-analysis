---
id: mpcforwarder-16d2eb2c-signed-shortcut-lost
format: 2
title: MpcForwarder refuses relayed calls signed by accounts with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a user who moves its account to real code, and only its calls relayed through this
  forwarder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16d2eb2c9a41d0bcca0317fd4f3b99cc651f2e98'
  name: MpcForwarder
  code: verified
  code_url: https://etherscan.io/address/0x686035a517b22386dadb478a81bdd9d32c5cd72c#code
  proxy_of: '0x686035a517b22386dadb478a81bdd9d32c5cd72c'
  copies: 2
  family: ecb88189d670b35f76c69b49772d00e1
  upgradeable: 'yes'
  admin: '0xfef8fed7f41d6cbeef05bb0ab1b23a7c50abe608'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Warn users that once their account takes real code, this forwarder refuses their signed requests.
evidence_level: source
checks:
- id: relayer
  source: '0x686035a517b22386dadb478a81bdd9d32c5cd72c'
  file: src/metatx/MpcForwarder.sol
  line: 109
  has: function forward(MetaTx calldata req, bytes calldata sig) external payable onlyRolesOrOwner(RELAYER_ROLE)
  says: only the owner or a holder of the relayer role can submit a request
  for:
  - what
- id: ecdsa
  source: '0x686035a517b22386dadb478a81bdd9d32c5cd72c'
  file: src/metatx/MpcForwarder.sol
  line: 115
  has: address result = ECDSA.recover(_digest, sig);
  says: the request's signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x686035a517b22386dadb478a81bdd9d32c5cd72c'
  file: src/metatx/MpcForwarder.sol
  line: 117
  has: if (result != req.from) revert BadSignature();
  says: the recovered address must be the user named in the request
  for:
  - action
  - evidence-1
  - justification
  - what
- id: call
  source: '0x686035a517b22386dadb478a81bdd9d32c5cd72c'
  file: src/metatx/MpcForwarder.sol
  lines:
  - 137
  - 152
  has: abi.encodePacked(req.data, req.from)
  says: the forwarder calls the target with the user's address appended, as an ERC-2771 relay
  for:
  - what
- id: owner
  call: '0x16d2eb2c9a41d0bcca0317fd4f3b99cc651f2e98'
  fn: owner()(address)
  is: '0xfef8fed7f41d6cbeef05bb0ab1b23a7c50abe608'
  says: the proxy is initialized and has an owner at the block
  for:
  - notes
- id: roles
  call: '0x16d2eb2c9a41d0bcca0317fd4f3b99cc651f2e98'
  fn: rolesOf(address)(uint256)
  args:
  - '0xfef8fed7f41d6cbeef05bb0ab1b23a7c50abe608'
  is: '3'
  says: the owner holds the manager and relayer roles
  for:
  - notes
- id: owner-eoa
  code: '0xfef8fed7f41d6cbeef05bb0ab1b23a7c50abe608'
  is: empty
  says: the owner is an account without code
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
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MpcForwarder, an ERC-2771 forwarder proxy: the owner or a relayer submits a request that the user
    named in it (req.from) signed with ECDSA, and no ERC-1271 path. Moved from PQ-17 to PQ-19: the recovered address
    is the requesting user, not a stored key; the roles only gate who submits. INFORMATIONAL migration notice. The
    refuter was unsure whether the targets accept the same call directly (PQ-19) or only through the forwarder (PQ-16
    or PQ-21), which the author had already left as the card''s open question: which contracts trust this forwarder
    is not known without its logs. Kept a candidate with that question; no corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: forward (src/metatx/MpcForwarder.sol:109-117) recovers with ECDSA and requires req.from; the owner holds the relayer role and minimumSessionId reads 2,000,000,000 at the block."
  claims: "746a611461251d15b8dfa615f274d79600e148dac2d02cce56fffd6a84f0eb7e"
related: []
---

## What happens

This forwarder relays a user's call to another contract when its owner or a relayer submits a request the user signed with ECDSA. Once the user's account takes real code, its signature no longer recovers and the request is refused; an EIP-7702 delegation keeps working.

## Evidence

- [forward](https://etherscan.io/address/0x686035a517b22386dadb478a81bdd9d32c5cd72c#code) recovers the signer with ECDSA and refuses the request unless it is the user named in it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to MpcForwarder. forward (lines 109-127) is callable only by the owner or an account with RELAYER_ROLE. It recovers the EIP-712 digest of the MetaTx with ECDSA.recover (line 115) and reverts unless the result equals req.from (line 117), then _execute (lines 129-165) calls req.to with req.from appended to the calldata (ERC-2771). The signer is the user named in the request, not a stored key: the roles (grantRoles, revokeRoles) gate only who may submit, by msg.sender. Under EIP-8151 a req.from with real code no longer recovers, so its requests revert with BadSignature. At the block the owner is 0xfef8fed7f41d6cbeef05bb0ab1b23a7c50abe608, an account without code, holding both roles (rolesOf = 3); minimumSessionId is 2,000,000,000.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the earlier claim of a stored signer set to rotate: the roles only gate msg.sender of forward (line 109); the recovered address is compared with req.from (line 117), the user named in the request.
- Ruled out: an ERC-1271 path for users with code: forward has none (lines 109-127).
- Ruled out: the address unused as an implementation: the proxy is initialized, owner() answers 0xfef8fed7f41d6cbeef05bb0ab1b23a7c50abe608 at the block.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover forwards the gas the call has; the gas field of the request limits only the inner call to req.to.
- Ruled out: Forwarded events in blocks 26,433,000 to 26,438,999: none, so recent use is not shown either way.

### Questions

- Which recipient contracts trust this forwarder (isTrustedForwarder), and does each accept the same call directly from the user? Needs Forwarded logs of 0x16d2eb2c9a41d0bcca0317fd4f3b99cc651f2e98 over its life to list the req.to addresses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
