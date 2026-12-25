---
id: bridge-fe8dd8c0-signer-quorum
format: 2
title: "Broxus bridge accepts events on forgeable signatures of its relays"
status: confirmed
severity: MEDIUM
justification: "Forged relay keys fake any event; the proxy admin's owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b"
  name: "Bridge"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b#code
  proxy_of: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6509d3a139f9c556d15289b9455860a7ad261944"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum relay signatures."
evidence_level: source
checks:
- id: "map"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  has: "mapping (uint32 => mapping(address => bool)) public relays;"
  says: "relays are stored per round"
  line: 34
  for: [what]
- id: "recover"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  has: "tryRecover(signature);"
  says: "the signature is recovered with ECDSA"
  lines: [248, 255]
  for: [what, justification, action]
- id: "count"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  has: "if (isRelay(round, signer) && !isBanned(signer)) {"
  says: "a recovered signer counts when it is a relay"
  line: 415
  for: [evidence-1, what, justification, action]
- id: "minsig"
  call: "0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b"
  fn: "minimumRequiredSignatures()(uint32)"
  is: 3
  says: "minimumRequiredSignatures reads 3"
  for: [what]
- id: "forcefn"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  lines: [267, 276]
  has: "require(msg.sender == roundSubmitter"
  says: "forceRoundRelays requires the round submitter then calls _setRound"
  for: [what]
- id: "setfn"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  lines: [296, 323]
  has: "verifySignedTvmEvent("
  says: "setRoundRelays verifies signatures then calls _setRound"
  for: [what]
- id: "setround"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  lines: [376, 399]
  has: "relays[round][relay] = true;"
  says: "_setRound sets the relays"
  for: [what]
- id: "forcecall"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  line: 273
  has: "_setRound(lastRound + 1, _relays, roundEnd);"
  says: "forceRoundRelays calls _setRound"
  for: [what]
- id: "setcall"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  line: 320
  has: "_setRound(round, _relays, roundEnd);"
  says: "setRoundRelays calls _setRound"
  for: [what]
- id: "proxy-admin"
  storage: "0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000006509d3a139f9c556d15289b9455860a7ad261944"
  says: "the proxy's admin contract is 0x6509…1944"
  for: [evidence-2, justification, action, notes]
- id: "upgrader"
  call: "0x6509d3a139f9c556d15289b9455860a7ad261944"
  fn: "owner()(address)"
  is: "0x94f83bd9b51541afc6c9bd4f969d3d14f26d191b"
  says: "the admin contract's owner is 0x94f8…191b"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade"
  call: "0x6509d3a139f9c556d15289b9455860a7ad261944"
  data: "0x99a88ec4000000000000000000000000fe8dd8c05c5a0ae3afa81deaa920a0b7378d950b0000000000000000000000000331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  from: "0x94f83bd9b51541afc6c9bd4f969d3d14f26d191b"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x94f8…191b calls the admin contract"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade-other"
  call: "0x6509d3a139f9c556d15289b9455860a7ad261944"
  data: "0x99a88ec4000000000000000000000000fe8dd8c05c5a0ae3afa81deaa920a0b7378d950b0000000000000000000000000331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-2, justification, action, notes]
- id: "name"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  has: "contract Bridge is"
  says: "the contract declaration"
  line: 29
  for: [name]
- id: "bridge-owner"
  call: "0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b"
  fn: "owner()(address)"
  is: "0x94f83bd9b51541afc6c9bd4f969d3d14f26d191b"
  says: "the bridge owner is 0x94f8…191b"
  for: [evidence-2, justification, notes]
- id: "min-src"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  lines: [145, 151]
  has: "function updateMinimumRequiredSignatures("
  says: "the owner can change the minimum number of signatures"
  for: [notes]
- id: "submit-src"
  source: "0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  file: "contracts/bridge/Bridge.sol"
  lines: [283, 287]
  has: "function setRoundSubmitter("
  says: "the owner names the round submitter, who can install relays"
  for: [notes]
- id: "impl"
  storage: "0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000331a90572a9b4c2d52dd38a44071e6d33ef77fb"
  says: "the implementation slot holds the source's address"
  for: [proxy_of]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relays count by ecrecover; the proxy admin's owner can upgrade the bridge; the owner's other settings leave ECDSA in place; MEDIUM by the fix."
  claims: "3a422136c3dc4d44cb7d72b24356b75ea989f202d6dd41806bd5aa8efd2e412a"
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relays count by ecrecover; the proxy admin's owner can upgrade the bridge; the owner's other settings leave ECDSA in place; MEDIUM by the fix."
  claims: "56997ee3ab86c7d7c7ad06bb6a3e02104f4331a4a11ab21e55fe8b6ee47c52e8"
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relays count by ecrecover; the proxy admin's owner can upgrade the bridge; the owner's other settings leave ECDSA in place; MEDIUM by the fix."
  claims: "02ebe23701ee1cc67dd2f20e5afa82965cfa4899f86c015f36ae48a3cf88d2a5"
related:
- bridge-fe8dd8c0-rotate-signer-before-migrating
---

## What happens

This bridge verifies Everscale events for contracts that pay on them. An event counts when enough of a round's relays sign it with ECDSA. A quantum attacker who derives those keys can fake events, and vote in relays of its own.

## Evidence

- [_countRelaySignatures](https://routescan.io/address/0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb#code) recovers each signature with ECDSA and counts only the round's relays.
- The [proxy admin's owner](https://etherscan.io/address/0x94f83bd9b51541afc6c9bd4f969d3d14f26d191b) can upgrade the bridge.

## Reviewer notes

### Mechanism

verifySignedEverscaleEvent decodes the event's round, _countRelaySignatures recovers each signature with ECDSA and counts a relay of the round that isn't banned (Bridge 415), and the round's required number must be met before its time runs out. setRoundRelays installs the next relays on such an event; the round submitter can force them without signatures. The owner is the round submitter and can also change the required number, ban relays and pause; each leaves the ECDSA check in place, and replacing relays keeps ECDSA too. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb
- EIP-1967 admin slot at block 26,700,000: 0x6509d3a139f9c556d15289b9455860a7ad261944
- Routescan for 0xfe8dd8c05c5a0ae3afa81deaa920a0b7378d950b: verified, name TransparentUpgradeableProxy; Etherscan shows only a Similar Match of 0x944f0e0d2279febe8e806ae0a34a6126818c0a74, a lead
- Routescan for 0x0331a90572a9b4c2d52dd38a44071e6d33ef77fb: verified, name Bridge; Etherscan shows only a Similar Match of 0x80713f5102c19eac6c5cbad512074a422ff0b7aa, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: minimumRequiredSignatures reads 3.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; the owner's settings leave the ECDSA check in place, so the fix is the upgrade.
- 2026-12-25: name and source notes checked against the Routescan source; code stays bytecode.
