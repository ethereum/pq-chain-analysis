---
id: mayancircle-87f74e14-rotate-signer-before-migrating
format: 2
title: "Users' USDC on its way here stays locked if seven Wormhole guardians take code"
status: candidate
severity: CRITICAL
justification: "If seven guardians' accounts take real code, USDC on its way here locks; only guardians can change keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x87f74e140e835e2807467dda72a4ac5a2c74f67a"
  name: "MayanCircle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x87f74e140e835e2807467dda72a4ac5a2c74f67a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Have Wormhole's guardians install a new set, signed by 13 of them, before seven guardians' accounts take real code."
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: third-party
checks:
- id: "fulfil-verify"
  source: "0x87f74e140e835e2807467dda72a4ac5a2c74f67a"
  file: "src/MayanCircle.sol"
  line: 586
  has: "wormhole.parseAndVerifyVM(encodedVm);"
  says: "filling an order needs a Wormhole message"
  for: [what, justification, notes]
- id: "refund-verify"
  source: "0x87f74e140e835e2807467dda72a4ac5a2c74f67a"
  file: "src/MayanCircle.sol"
  line: 659
  has: "wormhole.parseAndVerifyVM(encodedVm);"
  says: "a refund needs a Wormhole message too"
  for: [what, justification, notes]
- id: "no-upgrade"
  selector: "0x87f74e140e835e2807467dda72a4ac5a2c74f67a"
  fn: "upgradeTo(address)"
  absent: true
  says: "the contract has no upgradeTo"
  for: [upgradeable, justification, notes]
- id: "no-upgrade2"
  selector: "0x87f74e140e835e2807467dda72a4ac5a2c74f67a"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgradeToAndCall"
  for: [upgradeable, justification, notes]
- id: core
  call: '0x87f74e140e835e2807467dda72a4ac5a2c74f67a'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0x87f74e140e835e2807467dda72a4ac5a2c74f67a'
  file: src/MayanCircle.sol
  line: 389
  has: '(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVm);'
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: immutable
  source: '0x87f74e140e835e2807467dda72a4ac5a2c74f67a'
  file: src/MayanCircle.sol
  line: 19
  has: 'IWormhole public immutable wormhole;'
  says: 'the Wormhole verifier is fixed at construction'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0x87f74e140e835e2807467dda72a4ac5a2c74f67a'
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
- id: rescue-token
  source: '0x87f74e140e835e2807467dda72a4ac5a2c74f67a'
  file: src/MayanCircle.sol
  lines:
  - 1055
  - 1056
  has: 'function rescueToken(address token, uint256 amount, address to) public { if (msg.sender != guardian) {'
  says: 'the contract guardian moves any token out by a direct call'
  for:
  - notes
---

## What happens

Users' USDC sent from other chains is paid out here only when a Wormhole message says so. Once seven of the 19 guardians' accounts take real code, no message passes, and nothing here replaces Wormhole. Mayan's guardian can take the money out, but users can't make it pay them.

## Evidence

- [Contract](https://etherscan.io/address/0x87f74e140e835e2807467dda72a4ac5a2c74f67a#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0x87f74e140e835e2807467dda72a4ac5a2c74f67a#code) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The owner cannot replace the Wormhole verifier. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum. redeemWithFee, fulfillOrder and refund all need a message. The guardian's rescue is its own choice. An owner's own choice to pay is no way out for users (the census on #6055). No update path: CRITICAL.

### Checks

- Ruled out: rescueToken as users' way out: Mayan's guardian sends the money where it chooses, and can't reach USDC still on its way.
- The three copies of this contract run the same bytes. Their source is only on Blockscout; the lines cited here are also on the confirmed card about forged messages for the same address.
- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The owner cannot replace the Wormhole verifier.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed; quorum wording corrected, and impact liveness, since the guardian rescues tokens directly.
- 2026-12-30: INFORMATIONAL to CRITICAL, as mayancircle-f18f9234: payouts and refunds need the guardians' signatures, and the rescue pays whom Mayan's guardian chooses (the census's rule on #6055, #6070).
