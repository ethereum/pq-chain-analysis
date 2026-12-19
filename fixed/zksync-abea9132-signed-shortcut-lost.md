---
id: zksync-abea9132-signed-shortcut-lost
format: 2
title: Council members moving to real code lose signed upgrade approval
status: confirmed
severity: INFORMATIONAL
justification: Only a member that moves its account to real code loses the signed approval; its direct call still
  counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabea9132b05a70803a4e85094fd0e1800777fbef'
  name: ZkSync
  code: verified
  code_url: https://etherscan.io/address/0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff#code
  proxy_of: '0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff'
  copies: 3
  family: 6d8cc566d5674cc89447a00e343b86d7
  upgradeable: 'yes'
  admin: '0x38a43f4330f24fe920f943409709fc9a6084c939'
value:
  usd: 23281
  whose: users
  basis: held
activity:
  txs_90d: 58
impact: liveness
action: Approve upgrade notice cuts with cutUpgradeNoticePeriod from the member's own account once it takes real
  code.
evidence_level: source
checks:
- id: bysig
  source: '0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff'
  file: cache/solpp-generated-contracts/AdditionalZkSync.sol
  lines:
  - 111
  - 128
  has: approveCutUpgradeNoticePeriod(recoveredAddress);
  says: each signature's recovered address is counted as an approval while an upgrade is in progress
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff'
  file: cache/solpp-generated-contracts/Utils.sol
  line: 47
  has: address recoveredAddress = ecrecover(_messageHash, signV, signR, signS);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff'
  file: cache/solpp-generated-contracts/AdditionalZkSync.sol
  lines:
  - 101
  - 106
  has: approveCutUpgradeNoticePeriod(msg.sender);
  says: a member can approve by calling the function itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff'
  file: cache/solpp-generated-contracts/AdditionalZkSync.sol
  lines:
  - 74
  - 93
  has: if (SECURITY_COUNCIL_MEMBERS[id] == addr) {
  says: an approval counts only for an address in the council list fixed in the code
  for:
  - action
  - evidence-1
  - what
- id: threshold
  source: '0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff'
  file: cache/solpp-generated-contracts/AdditionalZkSync.sol
  line: 69
  has: SECURITY_COUNCIL_THRESHOLD = 9;
  says: nine approvals cut the notice period
  for:
  - what
- id: exodus
  call: '0xabea9132b05a70803a4e85094fd0e1800777fbef'
  fn: exodusMode()(bool)
  is: true
  says: the rollup is in exodus mode at the block
  for:
  - what
- id: exodusold
  call: '0xabea9132b05a70803a4e85094fd0e1800777fbef'
  fn: exodusMode()(bool)
  is: false
  at: 24000000
  says: exodus mode was set after block 24,000,000
  for:
  - what
- id: idle
  call: '0x38a43f4330f24fe920f943409709fc9a6084c939'
  fn: upgradeStatus()(uint8)
  is: 0
  says: the upgrade gatekeeper has no upgrade in progress
  for:
  - what
- id: deposit
  source: '0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff'
  file: cache/solpp-generated-contracts/ZkSync.sol
  line: 252
  has: function depositERC20(
  says: users deposit their tokens into the rollup
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-abea9132-s, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: zkSync Lite (verified, upgradeable): a security council member, one of 15 fixed in the code (AdditionalZkSync.sol
    74-93), can approve cutting an upgrade''s notice period by signature (cutUpgradeNoticePeriodBySignature) or
    by calling cutUpgradeNoticePeriod itself. A member whose account takes real code loses only the signed approval:
    a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. At the block the rollup is in exodus
    mode and no upgrade is under way. The users'' ChangePubKey signatures (entry) and the council list as a fixed
    set are this address''s other rows, both removed: a direct path exists for each. The refuter agreed. Read by
    the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cutUpgradeNoticePeriodBySignature recovers via ecrecover (Utils.sol:47); cutUpgradeNoticePeriod takes msg.sender with no signature (AdditionalZkSync.sol:101-106)"
  claims: "5cb198688c74de460d0bf370452a74221c85cf9559f4a352ba5d0445b2e81d5d"
related: []
---

## What happens

9 of 15 council members fixed in the code can cut an upgrade notice period, by signature or by a direct call. A member whose account takes real code no longer counts by signature; an EIP-7702 delegation keeps working. The rollup is in exodus mode and no upgrade is under way.

## Evidence

- [cutUpgradeNoticePeriodBySignature](https://etherscan.io/address/0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff#code) recovers each signature with ecrecover and counts it if it is a listed member.
- [cutUpgradeNoticePeriod](https://etherscan.io/address/0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff#code) counts the caller in the same way, with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to ZkSync, which forwards cutUpgradeNoticePeriod and cutUpgradeNoticePeriodBySignature to the additional contract set in upgrade() (ZkSync.sol line 165). cutUpgradeNoticePeriodBySignature (AdditionalZkSync.sol lines 111-128) needs an upgrade in progress, recovers each signature over the targets hash with Utils.recoverAddressFromEthSignature (ecrecover, Utils.sol line 47) and passes the address to approveCutUpgradeNoticePeriod, which counts a member of the 15-address list fixed in the code once; 9 approvals set the notice period to zero. cutUpgradeNoticePeriod (lines 101-106) passes msg.sender instead. The ChangePubKey ECDSA checks in block execution have a direct twin (setAuthPubkeyHash) and both need the rollup active: exodusMode is true at the block, so commitBlocks and setAuthPubkeyHash revert.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 for members with code: the list check compares addresses only, no ERC-1271 call (AdditionalZkSync.sol lines 74-93).
- Ruled out: Users' ChangePubKey signatures: checked only when blocks are committed and executed, which exodus mode stops (requireActive in commitBlocks, ZkSync.sol line 445); the exodus is reversible only by an upgrade.
- Ruled out: Fixed gas: ecrecover is called by Solidity with all gas (Utils.sol line 47).
- Ruled out: The council list being fixed in the code is the subject of this address's signer-upgrade-only row; this card covers only the signature path beside the direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
