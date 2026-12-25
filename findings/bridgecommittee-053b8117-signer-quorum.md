---
id: bridgecommittee-053b8117-signer-quorum
format: 2
title: "Bridge committee approves releases with ECDSA signatures"
status: confirmed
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
- id: "mstake"
  call: "0x053b8117e1c05d78741479a8a0f6ceeb9e975598"
  fn: "committeeStake(address)(uint16)"
  args: ["0x3a2da75b23968b4eae2afe481e4b9e498e416b1e"]
  is: "10000"
  says: "one committee member holds a stake of 10000"
  for:
  - notes
  - justification
- id: "mblk"
  call: "0x053b8117e1c05d78741479a8a0f6ceeb9e975598"
  fn: "blocklist(address)(bool)"
  args: ["0x3a2da75b23968b4eae2afe481e4b9e498e416b1e"]
  is: false
  says: "that member is not blocklisted"
  for:
  - notes
  - justification
- id: "mcode"
  code: "0x3a2da75b23968b4eae2afe481e4b9e498e416b1e"
  is: "empty"
  says: "that member's account holds no code"
  for:
  - notes
  - justification
- id: "mnonce"
  nonce: "0x3a2da75b23968b4eae2afe481e4b9e498e416b1e"
  says: "that member's account has sent no transaction"
  for:
  - notes
  - justification
  min: 0
- id: "cfg"
  call: "0xb3ef723ddef98a543e9e1079d193820381f8cb17"
  fn: "committee()(address)"
  is: "0x053b8117e1c05d78741479a8a0f6ceeb9e975598"
  says: "a config contract names this contract as its committee"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures sums the stake of ECDSA-recovered members; one member with 10000, not blocklisted, codeless; a config names it as committee"
  claims: "31edf74cdb464fd623190cfba28d2ea8fb6f437cd12ad1707609f224a3b2b7da"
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

recover and ecrecover: each signature goes through ECDSA tryRecover. stake and sum: a recovered address needs stake above zero and its stake is added. setup and init: stake is written only in the initializer. blk: a blocklist update sets only a flag. authz, flag and signedup: an upgrade passes only after the committee's signed upgrade message, which needs the stake of need. Rated MEDIUM (exposure rubric, step 3): an upgrade that the committee signs. The check is live at the block: one member holds a stake of 10,000, is not blocklisted and has no code, and a config contract names this contract as its committee.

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

- 2026-12-24: confirmed by a second reader: the member, its stake and the config that uses it read at the block; MEDIUM kept (exposure rubric, step 3: an upgrade the committee signs).