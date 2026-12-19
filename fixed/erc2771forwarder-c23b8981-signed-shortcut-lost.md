---
id: erc2771forwarder-c23b8981-signed-shortcut-lost
format: 2
title: Forwarder senders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A sender loses only the relayed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc23b8981a33d2958251a2a2b3581c73bf405455c'
  name: ERC2771Forwarder
  code: verified
  code_url: https://etherscan.io/address/0xc23b8981a33d2958251a2a2b3581c73bf405455c#code
  copies: 2
  family: 876794906baf3622f27843030bd93c98
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Tell holders and burner key holders to call the token directly before moving their accounts to real code.
evidence_level: source
checks:
- id: rec
  source: '0xc23b8981a33d2958251a2a2b3581c73bf405455c'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 234
  has: ).tryRecover(request.signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xc23b8981a33d2958251a2a2b3581c73bf405455c'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 207
  has: isValid && recovered == request.from
  says: a request is valid only if the recovered signer equals its sender
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xc23b8981a33d2958251a2a2b3581c73bf405455c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xc23b8981a33d2958251a2a2b3581c73bf405455c'
  absent: true
  fn: isValidSignature(bytes32,bytes)
  says: the forwarder never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0xc23b8981a33d2958251a2a2b3581c73bf405455c'
  absent: true
  fn: isValidSignature(bytes,bytes)
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: trusted
  call: '0xf62dc56438f13e9cd8076b7d6cf3e616cf756cd0'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xc23b8981a33d2958251a2a2b3581c73bf405455c'
  is: 'true'
  says: the Euro eXchange Token trusts this forwarder
  for:
  - action
  - evidence-2
  - what
- id: impl
  storage: '0xf62dc56438f13e9cd8076b7d6cf3e616cf756cd0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000305bf189d18f53a3970283d863e7509ec661eae0'
  says: the token proxy runs the EURXT implementation
  for:
  - evidence-2
  - what
- id: ctx
  source: '0x305bf189d18f53a3970283d863e7509ec661eae0'
  file: '@openzeppelin/contracts-upgradeable/metatx/ERC2771ContextUpgradeable.sol'
  lines:
  - 29
  - 35
  has: return super._msgSender();
  says: the token takes the appended sender only from the trusted forwarder, else the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctxsender
  source: '0x305bf189d18f53a3970283d863e7509ec661eae0'
  file: '@openzeppelin/contracts-upgradeable/utils/ContextUpgradeable.sol'
  line: 24
  has: return msg.sender;
  says: a direct call acts as its caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x305bf189d18f53a3970283d863e7509ec661eae0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 118
  - 119
  has: address owner = _msgSender();
  says: transfer moves the sender's own tokens
  for:
  - action
  - whose
- id: burn
  source: '0x305bf189d18f53a3970283d863e7509ec661eae0'
  file: contracts/EURXT.sol
  line: 483
  has: function burn(address from, uint256 amount) external onlyRole(BURNER_ROLE) {
  says: burn is open to a BURNER_ROLE holder
  for:
  - action
  - whose
- id: burner
  call: '0xf62dc56438f13e9cd8076b7d6cf3e616cf756cd0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - '0x0897732060621a6ad2ae35994ed9140ca3f7ad24'
  is: 'true'
  says: a signer of a relayed burn holds the operator's BURNER_ROLE
  for:
  - whose
- id: unpaused
  call: '0xf62dc56438f13e9cd8076b7d6cf3e616cf756cd0'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: tx-transfer
  tx: '0x0546a347168a4a873686de59cc3f0962be5091ee96d6cd7cc0551b82f959ad6a'
  to: '0xc23b8981a33d2958251a2a2b3581c73bf405455c'
  ok: true
  says: a relayed token transfer signed by a holder succeeded through this forwarder
  for:
  - what
  - whose
- id: tx-burn
  tx: '0x7bd4b17934dc88c4169f815204a4fe9553b4f675d7c5fe29ef05b818c3658a11'
  to: '0xc23b8981a33d2958251a2a2b3581c73bf405455c'
  ok: true
  says: a relayed burn signed by a BURNER_ROLE holder succeeded through this forwarder
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c23b8981, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC2771Forwarder trusted by the Euro eXchange Token checks requests only with ECDSA, so a sender
    whose account takes real code loses relayed calls but can still call the token directly (transfer, or burn for
    the burner role). INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Forwarder accepts only ECDSA recovered == request.from (ERC2771Forwarder.sol:207,234), no ERC-1271; EURXT trusts it and _msgSender falls back to msg.sender, so direct transfer/burn remain"
  claims: "caafe5e6b9733204348ae1c84642a5e09096657af751a81f2dd9e4d9cde7f52b"
related: []
---

## What happens

This forwarder relays a request only when its sender signed it with ECDSA; the Euro eXchange Token trusts it for relayed transfers and burns. A sender whose account takes real code loses the relayed way but can still call the token directly; an EIP-7702 delegation keeps working.

## Evidence

- [The forwarder](https://etherscan.io/address/0xc23b8981a33d2958251a2a2b3581c73bf405455c#code) requires the ECDSA-recovered signer to equal the request's sender; it never asks the sender's account.
- [The token](https://etherscan.io/address/0x305bf189d18f53a3970283d863e7509ec661eae0#code) trusts this forwarder and takes the direct caller as sender when anyone else calls it.

## Reviewer notes

### Mechanism

execute and executeBatch call _execute, which calls _validate (ERC2771Forwarder.sol, lines 199-210). _recoverForwardRequestSigner hashes the request with EIP-712 and recovers the signer with ECDSA tryRecover (line 234; ecrecover at ECDSA.sol line 142). The request is valid only if the recovered address equals request.from (line 207) and the target trusts this forwarder; then the forwarder appends request.from to the call data (line 284) and calls the target. Neither ERC-1271 selector is in the runtime code, so a sender with real code cannot sign: under EIP-8151 its recovery returns no address. The relayed requests read go to the Euro eXchange Token proxy 0xf62dc564..., implementation 0x305bf189..., whose isTrustedForwarder(this forwarder) is true. Its _msgSender (ERC2771ContextUpgradeable.sol lines 29-35) uses the appended sender only when the caller is the trusted forwarder, else msg.sender (ContextUpgradeable.sol line 24). So transfer (ERC20Upgradeable.sol line 119) and burn (EURXT.sol line 483, BURNER_ROLE) stay open by a direct call from the holder's or burner's own account. The forwarder itself holds nothing and has no owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for senders with code: neither 0x1626ba7e nor 0x20c13b0b is in the forwarder's runtime code, and _validate has no such branch (lines 199-210).
- Ruled out: a fixed gas amount for the recovery: the ECDSA library calls ecrecover with all remaining gas; request.gas goes only to the target call (line 289).
- Ruled out: the family's replay 0xfd46a5e4...: it calls the other copy, 0x42db5a5a..., not this address, so it is not cited here.
- Ruled out: other targets: the three relayed requests read (blocks 26,427,225 to 26,435,154) all go to the Euro eXchange Token; other targets would show only in the forwarder's logs, and any ERC-2771 target falls back to the direct caller the same way.
- Ruled out: a live signed path: the latest relayed requests succeeded at blocks 26,435,024 and 26,435,154, and the token is not paused at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
