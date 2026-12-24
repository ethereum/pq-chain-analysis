---
id: multibridge-3cd98bae-signer-key
format: 2
title: "Bridge pays withdrawals on one validator's ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged key withdraws any tokens the bridge holds; its admin account can upgrade it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3cd98baef599923813f72169d3b0f24567b13639"
  name: "MultiBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3cd98baef599923813f72169d3b0f24567b13639#code
  proxy_of: "0x7cdd652ea5a4c332e831746757e0aa150792e8a8"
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
action: "Upgrade the bridge to check a post-quantum signature on each withdrawal."
evidence_level: source
checks:
- id: "recover"
  source: "0x7cdd652ea5a4c332e831746757e0aa150792e8a8"
  file: "contracts/MultiBridge.sol"
  line: 483
  has: "ECDSA.recover(ethSignedHash, signatures[i])"
  says: "each signature is recovered with ECDSA"
  for:
  - what
  - evidence-1
- id: "active"
  source: "0x7cdd652ea5a4c332e831746757e0aa150792e8a8"
  file: "contracts/MultiBridge.sol"
  line: 489
  has: ".validators[signer].isActive"
  says: "the recovered address must be an active validator"
  for:
  - what
  - evidence-1
- id: "pay"
  source: "0x7cdd652ea5a4c332e831746757e0aa150792e8a8"
  file: "contracts/MultiBridge.sol"
  line: 510
  has: "IERC20(token).safeTransfer(to, amount)"
  says: "the bridge then pays the token to the receiver"
  for:
  - what
  - evidence-1
- id: "need"
  call: "0x3cd98baef599923813f72169d3b0f24567b13639"
  fn: "getRequiredSignatures()(uint256)"
  is: 1
  says: "one signature is enough at the block"
  for:
  - what
  - evidence-2
- id: "count"
  call: "0x3cd98baef599923813f72169d3b0f24567b13639"
  fn: "getValidatorCount()(uint256)"
  is: 1
  says: "one validator is set"
  for:
  - what
  - evidence-2
- id: "upgrade"
  source: "0x7cdd652ea5a4c332e831746757e0aa150792e8a8"
  file: "contracts/MultiBridge.sol"
  line: 128
  has: "onlyRole(UPGRADER_ROLE)"
  says: "an upgrade needs the upgrader role"
  for:
  - justification
  - action
- id: "upgrader"
  call: "0x3cd98baef599923813f72169d3b0f24567b13639"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3", "0x6c27ee5cf052b3b2cafe6b5c3562ba1cebba01ed"]
  is: true
  says: "one account holds the upgrader role"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This bridge takes deposits for another network and pays withdrawals that enough validators have signed with ECDSA. It has one validator, whose signature is enough. A quantum attacker who derives that key can withdraw what users deposit.

## Evidence

- [bridgeWithdrawal](https://etherscan.io/address/0x7cdd652ea5a4c332e831746757e0aa150792e8a8#code) recovers each signature with ECDSA, requires an active validator, then pays the token out.
- The bridge has [one validator](https://etherscan.io/address/0x3cd98baef599923813f72169d3b0f24567b13639) and needs one signature.

## Reviewer notes

### Mechanism

bridgeWithdrawal (MultiBridge.sol) hashes token, amount, receiver, account, withdrawal id, block height and chain id, recovers each signature (line 483), requires an active validator (line 489) and enough signers, marks the withdrawal done and pays (line 510). _authorizeUpgrade needs UPGRADER_ROLE (line 128). Rated MEDIUM (exposure rubric, step 3): a contract upgrade by its admin.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x7cdd652ea5a4c332e831746757e0aa150792e8a8
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x7cdd652ea5a4c332e831746757e0aa150792e8a8 can upgrade: _authorizeUpgrade in MultiBridge does not always revert
- Sourcify for 0x3cd98baef599923813f72169d3b0f24567b13639: verified, name ERC1155CollectionProxy
- Sourcify for 0x7cdd652ea5a4c332e831746757e0aa150792e8a8: verified, name MultiBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
