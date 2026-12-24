---
id: bridgecommittee-053b8117-signer-quorum
format: 2
title: "Bridge committee approves releases with ECDSA signatures"
status: candidate
severity: MEDIUM
justification: "Forged committee keys pass any release; only the committee can sign in an upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x053b8117e1c05d78741479a8a0f6ceeb9e975598"
  name: "BridgeCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x053b8117e1c05d78741479a8a0f6ceeb9e975598#code
  proxy_of: "0xb4b74b55943e6e42159e9cecc48a9b39457fe93e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "none"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Sign an upgrade that checks post-quantum signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0xb4b74b55943e6e42159e9cecc48a9b39457fe93e"
  file: "contracts/BridgeCommittee.sol"
  line: 92
  has: "(signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);"
  says: "each signature is recovered with ECDSA, with no other branch on that line"
  for:
  - evidence-1
  - what
- id: "stake"
  source: "0xb4b74b55943e6e42159e9cecc48a9b39457fe93e"
  file: "contracts/BridgeCommittee.sol"
  line: 95
  has: "require(committeeStake[signer] > 0, \"BridgeCommittee: Signer has no stake\");"
  says: "a recovered signer must have stake above zero"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "authz"
  source: "0xb4b74b55943e6e42159e9cecc48a9b39457fe93e"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  line: 81
  has: "require(_upgradeAuthorized, \"CommitteeUpgradeable: Unauthorized upgrade\");"
  says: "an upgrade is authorised only while the upgrade flag is set"
  for:
  - evidence-2
  - justification
  - action
- id: "flag"
  source: "0xb4b74b55943e6e42159e9cecc48a9b39457fe93e"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  line: 68
  has: "_upgradeAuthorized = true;"
  says: "the upgrade flag is set in the signed upgrade function"
  for:
  - evidence-2
- id: "signedup"
  source: "0xb4b74b55943e6e42159e9cecc48a9b39457fe93e"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  line: 58
  has: "verifyMessageAndSignatures(message, signatures, BridgeUtils.UPGRADE)"
  says: "that function runs only after the committee's signatures on an upgrade message are verified"
  for:
  - evidence-2
- id: "sum"
  source: "0xb4b74b55943e6e42159e9cecc48a9b39457fe93e"
  file: "contracts/BridgeCommittee.sol"
  line: 102
  has: "approvalStake += committeeStake[signer];"
  says: "the stake of each recovered signer is added up"
  for:
  - what
- id: "setup"
  source: "0xb4b74b55943e6e42159e9cecc48a9b39457fe93e"
  file: "contracts/BridgeCommittee.sol"
  line: 51
  has: "committeeStake[committee[i]] = stake[i];"
  says: "stake is written in the setup function, in the loop over the committee"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridgecommittee-053b8117-signer-upgrade-only
---

## What happens

This contract checks the committee signatures that a bridge needs to release tokens. It recovers each signer with ECDSA and adds up stake; one member has 10,000. A quantum attacker who derives enough members' keys can approve releases and upgrades.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xb4b74b55943e6e42159e9cecc48a9b39457fe93e#code) recovers each signer with ECDSA and needs stake above zero.
- [upgradeWithSignatures](https://etherscan.io/address/0xb4b74b55943e6e42159e9cecc48a9b39457fe93e#code) authorises an upgrade once the committee has signed it.

## Reviewer notes

### Mechanism

recover and ecrecover: each signature goes through ECDSA tryRecover. stake and sum: a recovered address needs stake above zero and its stake is added. setup and init: stake is written only in the initializer. blk: a blocklist update sets only a flag. authz, flag and signedup: an upgrade passes only after the committee's signed upgrade message, which needs the stake of need. Rated MEDIUM (exposure rubric, step 3): an upgrade that the committee signs.

### Checks

- eth_getCode at block 26,700,000: 163 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xb4b74b55943e6e42159e9cecc48a9b39457fe93e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xb4b74b55943e6e42159e9cecc48a9b39457fe93e can upgrade: _authorizeUpgrade in CommitteeUpgradeable does not always revert
- Sourcify for 0x053b8117e1c05d78741479a8a0f6ceeb9e975598: verified, name ERC1967Proxy
- Sourcify for 0xb4b74b55943e6e42159e9cecc48a9b39457fe93e: verified, name BridgeCommittee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
