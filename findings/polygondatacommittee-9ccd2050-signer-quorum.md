---
id: polygondatacommittee-9ccd2050-signer-quorum
format: 2
title: "Astar zkEVM's data committee attests on forgeable ECDSA signatures"
status: confirmed
severity: LOW
justification: "A forged attestation only vouches for batch data nobody has; the owner can upgrade the committee."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0"
  name: "PolygonDataCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0#code
  proxy_of: "0xf4e87685e323818e0ae35dcdfc3b65106002e456"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1963d7b78e75a5edff9e5376e7a07a935fb3d50d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the committee to check post-quantum signatures, or publish batch data on chain."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xf4e87685e323818e0ae35dcdfc3b65106002e456"
  file: "contracts/v2/consensus/validium/PolygonDataCommittee.sol"
  line: 153
  has: "address currentSigner = ECDSA.recover("
  says: "each signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "member"
  source: "0xf4e87685e323818e0ae35dcdfc3b65106002e456"
  file: "contracts/v2/consensus/validium/PolygonDataCommittee.sol"
  lines: [169, 179]
  has: "revert CommitteeAddressDoesNotExist();"
  says: "a recovered address not on the committee list reverts"
  for: [evidence-1, what, justification, action, notes]
- id: "setup"
  source: "0xf4e87685e323818e0ae35dcdfc3b65106002e456"
  file: "contracts/v2/consensus/validium/PolygonDataCommittee.sol"
  lines: [73, 77]
  has: ") external onlyOwner {"
  says: "setupCommittee, owner only, installs a new member list"
  for: [evidence-2, notes]
- id: "req"
  call: "0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0"
  fn: "requiredAmountOfSignatures()(uint256)"
  is: 3
  says: "signatures required"
  for: [what, notes]
- id: "amt"
  call: "0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0"
  fn: "getAmountOfMembers()(uint256)"
  is: 5
  says: "committee size"
  for: [what, notes]
- id: "dap"
  call: "0x1e163594e13030244dcaf4cdfc2cd0ba3206da80"
  fn: "dataAvailabilityProtocol()(address)"
  is: "0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0"
  says: "the Astar zkEVM validium lists this committee as its data availability protocol"
  for: [what, notes]
- id: "seq"
  call: "0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2"
  fn: "rollupIDToRollupData(uint32)((address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint64,uint64,uint8))"
  args: [2]
  is: ["0x1e163594e13030244dcaf4cdfc2cd0ba3206da80", 3776, "0x0775e11309d75aA6b0967917fB0213C5673eDf81", 9, "0x5e5d1aa128d94a3c164b3f76cb54b02fec1387d247b4f500fc562272c717424d", 111408, 111408, 0, 0, 17883, 4, 0]
  says: "the rollup manager's last sequenced and last verified batch for this validium is 111408, unchanged at the block"
  for: [what]
- id: "proxy-admin"
  storage: "0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000001963d7b78e75a5edff9e5376e7a07a935fb3d50d"
  says: "the proxy's admin contract is 0x1963…d50d"
  for: [justification, action]
- id: "upgrader"
  call: "0x1963d7b78e75a5edff9e5376e7a07a935fb3d50d"
  fn: "owner()(address)"
  is: "0xf98ee8c46baea2b11e4f0450ad9d01861265f76e"
  says: "the admin contract's owner is 0xf98e…f76e"
  for: [justification, action]
- id: "do-upgrade"
  call: "0x1963d7b78e75a5edff9e5376e7a07a935fb3d50d"
  data: "0x99a88ec40000000000000000000000009ccd205052c732ac1df2cf7bf8aacc0e371ee0b0000000000000000000000000f4e87685e323818e0ae35dcdfc3b65106002e456"
  from: "0xf98ee8c46baea2b11e4f0450ad9d01861265f76e"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xf98e…f76e calls the admin contract"
  for: [justification, action]
- id: "do-upgrade-other"
  call: "0x1963d7b78e75a5edff9e5376e7a07a935fb3d50d"
  data: "0x99a88ec40000000000000000000000009ccd205052c732ac1df2cf7bf8aacc0e371ee0b0000000000000000000000000f4e87685e323818e0ae35dcdfc3b65106002e456"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyMessage recovers 3 of 5 members with ECDSA.recover; the Astar zkEVM validium names it (dap); the admin contract's owner upgrades it (do-upgrade passes)"
  claims: "dc7e57bde122d56f33ea1ee34669976c1b1290ed68d57d60c493471a76226968"
related:
- polygondatacommittee-9ccd2050-rotate-signer-before-migrating
---

## What happens

This committee tells Astar zkEVM's rollup contract that a batch's data is available when three of its five members sign with ECDSA. A quantum attacker who derives those keys can attest to data nobody has. No funds move on that attestation alone.

## Evidence

- [verifyMessage](https://etherscan.io/address/0xf4e87685e323818e0ae35dcdfc3b65106002e456#code) recovers each signer with ECDSA.recover and checks it against the committee hash.
- [setupCommittee](https://etherscan.io/address/0xf4e87685e323818e0ae35dcdfc3b65106002e456#code), owner only, installs a new member list and hash.

## Reviewer notes

### Mechanism

verifyMessage recovers each signature with OpenZeppelin ECDSA.recover and reverts unless the address is in the member list whose hash is stored. setupCommittee, the owner's, installs a new list. Rated LOW (exposure rubric): an auxiliary check through which nothing can be taken.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xf4e87685e323818e0ae35dcdfc3b65106002e456
- EIP-1967 admin slot at block 26,700,000: 0x1963d7b78e75a5edff9e5376e7a07a935fb3d50d
- Sourcify for 0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0: verified, name TransparentUpgradeableProxy
- Sourcify for 0xf4e87685e323818e0ae35dcdfc3b65106002e456: verified, name PolygonDataCommittee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a withdrawal on a committee signature: the committee holds and pays nothing.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): kept to what the checks show; the owner's upgrade is backed; LOW stands.
