---
id: bridgecommittee-822779c4-signer-quorum
format: 2
title: "Bridge committee copy approves messages on ECDSA signatures"
status: candidate
severity: MEDIUM
justification: "Forged committee keys pass any message and an upgrade; only the committee can sign in new code."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x822779c4183ed69bdd38e0454ec1826d2ae186a5"
  name: "BridgeCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x822779c4183ed69bdd38e0454ec1826d2ae186a5#code
  proxy_of: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Sign an upgrade that checks post-quantum signatures before a bridge relies on this committee."
evidence_level: source
checks:
- id: "recover"
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: "contracts/BridgeCommittee.sol"
  line: 92
  has: "ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s)"
  says: "each signature is recovered with ECDSA"
  for:
  - what
  - evidence-1
- id: "stake"
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: "contracts/BridgeCommittee.sol"
  line: 102
  has: "approvalStake += committeeStake[signer]"
  says: "the signer's stake is added"
  for:
  - what
  - evidence-1
- id: "member"
  call: "0x822779c4183ed69bdd38e0454ec1826d2ae186a5"
  fn: "committeeStake(address)(uint16)"
  args: ["0x373ee3febe317168fe58c66faaa446e26e57c2f1"]
  is: 3334
  says: "one of the three members holds 3,334 stake"
  for:
  - what
  - evidence-1
  - notes
- id: "upgrade"
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  line: 50
  has: "verifyMessageAndSignatures(message, signatures, BridgeUtils.UPGRADE)"
  says: "an upgrade needs the committee's signatures"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: "auth"
  source: "0xde7abd5d94c926a4fce924cfecf9d28580adfb10"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  line: 73
  has: "require(_upgradeAuthorized"
  says: "no one else can upgrade"
  for:
  - evidence-2
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract checks a bridge committee's signatures. It recovers each signer with ECDSA and adds up stake; its three members hold about a third each. A quantum attacker who derives two members' keys can pass a message or an upgrade.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xde7abd5d94c926a4fce924cfecf9d28580adfb10#code) recovers each signer with ECDSA and adds its stake.
- [An upgrade](https://etherscan.io/address/0xde7abd5d94c926a4fce924cfecf9d28580adfb10#code) needs only the committee's signatures.

## Reviewer notes

### Mechanism

verifySignatures (BridgeCommittee.sol, lines 84 to 105) recovers each signature with ECDSA.tryRecover, refuses blocklisted, repeated or stakeless signers and sums their stake. upgradeWithSignatures (CommitteeUpgradeable.sol, line 47) uses the same check and unlocks one upgrade. The initializer set three members with stakes 3,334, 3,334 and 3,333. Rated MEDIUM (exposure rubric, step 3): an upgrade that the committee signs.

### Checks

- eth_getCode at block 26,700,000: 132 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xde7abd5d94c926a4fce924cfecf9d28580adfb10
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xde7abd5d94c926a4fce924cfecf9d28580adfb10 can upgrade: _authorizeUpgrade in CommitteeUpgradeable does not always revert
- Sourcify for 0x822779c4183ed69bdd38e0454ec1826d2ae186a5: verified, name ERC1967Proxy
- Sourcify for 0xde7abd5d94c926a4fce924cfecf9d28580adfb10: verified, name BridgeCommittee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
