---
id: proxy-44f4791d-signed-shortcut-lost
format: 2
title: Portal admin loses its signed emergency calls once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the admin's signed shortcut stops; the admin can still make the same calls directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44f4791d61663ff4d05eaa88e2021723716de82b'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x93fca5dad20bd25a0572c87dd93fc202fc4bbe46#code
  proxy_of: '0x93fca5dad20bd25a0572c87dd93fc202fc4bbe46'
  copies: 1
  upgradeable: 'yes'
  admin: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use replayCall from the admin account instead of signed emergency calls once that account moves to real
  code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x44f4791d61663ff4d05eaa88e2021723716de82b'
  slot: '0x0'
  is: '0x00000000000000000000000093fca5dad20bd25a0572c87dd93fc202fc4bbe46'
  says: the proxy's implementation slot holds the MainlandPortal code
  for:
  - evidence-1
  - proxy_of
  - what
- id: impl-call
  call: '0x44f4791d61663ff4d05eaa88e2021723716de82b'
  fn: implementation()(address)
  args: []
  is: '0x93fca5dad20bd25a0572c87dd93fc202fc4bbe46'
  says: the proxy reports MainlandPortal as its implementation
  for:
  - proxy_of
- id: fallback
  source: '0x44f4791d61663ff4d05eaa88e2021723716de82b'
  file: Proxy.sol
  lines:
  - 79
  - 81
  has: _delegate(_implementation());
  says: the proxy delegates every unknown call to its implementation
  for:
  - proxy_of
- id: set-impl
  source: '0x44f4791d61663ff4d05eaa88e2021723716de82b'
  file: Proxy.sol
  lines:
  - 27
  - 30
  has: require(msg.sender == admin);
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: admin-slot
  storage: '0x44f4791d61663ff4d05eaa88e2021723716de82b'
  slot: '0x1'
  is: '0x00000000000000000000000077e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  says: the admin stored in slot 1
  for:
  - upgradeable
- id: admin-eoa
  code: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  is: empty
  says: the admin is an account with no code, so it can still sign and send
  for:
  - action
  - upgradeable
  - what
- id: emergency
  source: '0x93fca5dad20bd25a0572c87dd93fc202fc4bbe46'
  file: MainlandPortal.sol
  lines:
  - 1084
  - 1087
  has: require(signer == admin, "not allowed");
  says: the emergency function recovers the signer with ECDSA and requires the admin
  for:
  - evidence-1
  - justification
  - what
- id: emergency-calls
  source: '0x93fca5dad20bd25a0572c87dd93fc202fc4bbe46'
  file: MainlandPortal.sol
  lines:
  - 1085
  - 1091
  has: abi.encodePacked(data, reqSuccess, msg.sender)
  says: the signed hash names the sender, and the function then calls the target with each call of the batch
  for:
  - what
- id: replay-call
  source: '0x93fca5dad20bd25a0572c87dd93fc202fc4bbe46'
  file: MainlandPortal.sol
  lines:
  - 1067
  - 1071
  has: require(msg.sender == admin, "not allowed");
  says: replayCall lets the admin's own account make any call through the portal without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-44f4791d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A proxy running MainlandPortal 0x93fca5da: its emergency batch runs only when ECDSA recovers the
    stored admin, with no ERC-1271 path; the admin (a plain account, 340 transactions) can make each call directly
    with replayCall, and only an upgrade through setImplementation replaces it. Moved from signer-upgrade-only to
    signed-shortcut-lost, INFORMATIONAL (PQ-19). It holds nothing; activity not established. The refuter agrees;
    no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the implementation slot, the admin-only ECDSA check in _emergencyProcessMessageFromChild, the admin direct replayCall path and the admin having no code. PQ-19 at INFORMATIONAL fits: only the signed shortcut stops if the admin account takes real code."
  claims: "f6ac8cdde13beb741fab70bf03680a1bb131a322e07046a23570ee125824b0dd"
related: []
---

## What happens

This proxy runs a cross-chain portal whose admin can sign a batch of calls that the sender named in the signature then makes through the portal. Once the admin's account takes real code, that signature stops counting; an EIP-7702 delegation keeps working. The admin can still make each call directly.

## Evidence

- [_emergencyProcessMessageFromChild](https://etherscan.io/address/0x93fca5dad20bd25a0572c87dd93fc202fc4bbe46#code) accepts a batch only when the signature recovers to the admin.
- [replayCall](https://etherscan.io/address/0x93fca5dad20bd25a0572c87dd93fc202fc4bbe46#code) lets the admin's own account make any call through the portal without a signature.

## Reviewer notes

### Mechanism

The proxy keeps its implementation in storage slot 0 and its admin in slot 1, and delegates every unknown call (Proxy.sol lines 17-18, 79-81). The implementation, MainlandPortal, uses the same layout. _emergencyProcessMessageFromChild hashes the data, reqSuccess and msg.sender, recovers the signer with OpenZeppelin ECDSA and requires it to equal the stored admin, then calls the target with each call in the batch (lines 1084-1095). replayCall lets msg.sender == admin make any single call directly (lines 1067-1071). Neither contract has a function that writes the admin; only setImplementation (admin only, Proxy.sol lines 27-30) could install code that changes it. The admin at the block is an account with no code (nonce 340), so its signature counts today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: the emergency function only compares the recovered address with admin (lines 1086-1087).
- Ruled out: a rated issue: the recovery goes through the ecrecover precompile with all gas, and the signature is checked in the same call that uses it, so nothing breaks with nobody migrating.
- Ruled out: an unused address: slot 0 of this proxy holds the MainlandPortal implementation and slot 1 a live admin; the implementation's own row was settled as removed.
- Ruled out: the bridge path (receiveMessage) proves messages from Polygon checkpoints and recovers no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
