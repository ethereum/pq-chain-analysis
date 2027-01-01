---
id: contract-f4830e4f-rotate-signer-before-migrating
format: 2
title: "Allbridge transfers are stuck if seven Wormhole guardians take real code"
status: candidate
severity: HIGH
justification: "If seven guardians' accounts take real code, transfers on their way lock unless Allbridge sets another messenger."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  name:
  project:
  label:
  code: decompiled
  code_url: code/2ca0f37ceb7d68fb11bd071b45fbb10b2347d07b44a9c0a5b6f0604178d00a8b.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x01a494079dcb715f622340301463ce50cd69a4d0"
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Allbridge: set a Wormhole messenger that needs no guardian on this bridge before guardians' accounts take real code."
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
unfixed: third-party
checks:
- id: bridge-now
  call: "0xa314330482f325d38a83b492ef6b006224a3bea9"
  fn: "wormholeMessenger()(address)"
  is: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  says: "the bridge asks this messenger"
  for:
  - what
  - justification
  - notes
- id: bridge-asks
  source: "0xa314330482f325d38a83b492ef6b006224a3bea9"
  file: "Bridge.sol"
  line: 3300
  has: "require(this.hasReceivedMessage(messageWithSender, messenger), \"Bridge: no message\");"
  says: "the bridge pays a transfer only if its messenger reports the message"
  for:
  - what
  - notes
- id: set-messenger
  call: "0xa314330482f325d38a83b492ef6b006224a3bea9"
  data: "0x9bb557420000000000000000000000001111111111111111111111111111111111111111"
  from: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  is: "0x"
  says: "the bridge's owner can set another messenger by a direct call"
  for:
  - what
  - justification
  - action
  - notes
- id: set-messenger-other
  call: "0xa314330482f325d38a83b492ef6b006224a3bea9"
  data: "0x9bb557420000000000000000000000001111111111111111111111111111111111111111"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "nobody else can"
  for:
  - notes
- id: core
  call: '0xf4830e4f739c8eb04efdbf346bae5c82163da83f'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the messenger reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0xf4830e4f739c8eb04efdbf346bae5c82163da83f'
  fn: setWormhole(address)
  absent: true
  says: 'there is no external Wormhole setter'
  for:
  - justification
  - evidence-3
  - action
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: 'if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){'
  says: 'the core recovers each guardian signature with ecrecover'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: '19 guardians need 13 signatures'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes
- id: withdraw
  selector: '0xf4830e4f739c8eb04efdbf346bae5c82163da83f'
  fn: withdrawGasTokens(uint256)
  says: 'the runtime exposes withdrawGasTokens, which the decompiled code limits to the owner and pays to it'
  for:
  - whose
  - notes
- id: owner
  call: '0xf4830e4f739c8eb04efdbf346bae5c82163da83f'
  fn: owner()(address)
  is: '0x01a494079dcb715f622340301463ce50cd69a4d0'
  says: 'the owner is the operator account named as admin'
  for:
  - whose
  - admin
  - notes
- id: actor
  code: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  is: empty
  says: "the bridge's owner is a plain account without code"
  for: [justification, action, notes]
- id: not-a-proxy
  storage: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: no-upgrade-to
  selector: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0xf4830e4f739c8eb04efdbf346bae5c82163da83f"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: actor-live
  nonce: "0x01a494079dcb715f622340301463ce50cd69a4d0"
  min: 1670
  says: "that account is live: it has sent transactions"
  for: [justification, action, notes]
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawGasTokens (0x1268cee8) is owner-only and pays the owner 0x01a49407, so the ETH is the operator's and impact liveness; the Wormhole core is fixed in the messenger"
  claims: "7b01b0409f99e293989080c979fc73fdeb66c31c348d41b9c0da5f133d8e1715"
---

## What happens

This messenger tells an older Allbridge bridge which Wormhole messages arrived; it pays users only then. Nobody can make a guardian vouch, so once seven of the 19 guardians' accounts take real code, no message passes. Transfers on their way lock unless the bridge's owner sets another messenger.

## Evidence

- [Contract](code/2ca0f37ceb7d68fb11bd071b45fbb10b2347d07b44a9c0a5b6f0604178d00a8b.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/2ca0f37ceb7d68fb11bd071b45fbb10b2347d07b44a9c0a5b6f0604178d00a8b.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

withdrawGasTokens (0x1268cee8) is owner-only and sends the requested ETH to the caller, so the ETH the messenger holds is the operator's gas money and the owner can take it out without any message: whose operator. Users' transfers wait in the bridge: impact funds-locked.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): contract-4074ab30, the messenger of Allbridge's newer bridge, has the same code and the same rating.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.
- withdrawGasTokens and the live owner are checked on chain.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): read; corrected the face to the 13-of-19 quorum (seven migrated guardians stop it).
- 2026-12-21: #4222 (third reader): confirmed; withdrawGasTokens is owner-only and pays the owner, so whose operator and impact liveness.
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-29: the notes' impact follows the header; the owner's account is now read, and a line on the bridge's use no check showed is dropped (#6034).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
