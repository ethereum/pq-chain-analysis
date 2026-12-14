---
id: crosschainbridge-r2-c437df90-consensus-key
format: 2
title: CrossChainBridge R2 pays withdrawals on its consensus key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the consensus key drains deposits once unpaused; the fix is an upgrade by the proxy admin.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xc437df90b37c1db6657339e31bfe54627f0e7181"
  name: "CrossChainBridge_R2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc437df90b37c1db6657339e31bfe54627f0e7181#code
  proxy_of: "0x85ea08796eb66820379039cab034722e69e4e16c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6a4ae724394147117832879f5f5c88608f448ad9"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge through the proxy to check post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0x85ea08796eb66820379039cab034722e69e4e16c'
  file: project:/contracts/upgrades/CrossChainBridge_R2.sol
  line: 357
  has: require(ECDSAUpgradeable.recover(hash, proofSignature) == _consensusAddress, "bad signature");
  says: withdraw recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0x85ea08796eb66820379039cab034722e69e4e16c'
  file: project:/contracts/upgrades/CrossChainBridge_R2.sol
  line: 528
  has: function changeConsensus
  says: changeConsensus changes the signer
  for:
  - justification
  - notes
- id: shut-condition
  source: '0x85ea08796eb66820379039cab034722e69e4e16c'
  file: CrossChainBridge_R2.sol
  line: 337
  has: external nonReentrant whenNotPaused override {
  says: withdraw reverts unless this condition holds
  for:
  - what
- id: shut-flag
  call: '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  fn: paused()(bool)
  is: true
  says: 'paused at the block: withdraw is shut'
  for:
  - what
  - notes
- id: shut-setter
  source: '0x85ea08796eb66820379039cab034722e69e4e16c'
  file: CrossChainBridge_R2.sol
  lines:
  - 524
  - 525
  has: function unpause() public onlyOwner { _unpause();
  says: the owner can unpause it with unpause
  for:
  - what
  - notes
- id: pay
  source: '0x85ea08796eb66820379039cab034722e69e4e16c'
  file: project:/contracts/upgrades/CrossChainBridge_R2.sol
  line: 379
  has: state.toAddress.transfer(state.totalAmount);
  says: a signed withdrawal pays ETH out to the named recipient
  for:
  - what
  - evidence-2
- id: impl-slot
  storage: '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000085ea08796eb66820379039cab034722e69e4e16c'
  says: the proxy's implementation slot holds the code, so the proxy admin can upgrade it
  for:
  - action
  - justification
  - evidence-3
- id: held-1
  call: '0xe95a203b1a91a908f9b9ce46459d101078c2c3cb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  is: 0
  says: 'The bridge holds none of the ankrETH token it once received'
  for:
  - what
  - notes
- id: held-2
  call: '0xd01ef7c0a5d8c432fc2d1a85c66cf2327362e5c6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  is: 0
  says: 'The bridge holds none of the aETHb token it once received'
  for:
  - what
  - notes
- id: held-3
  call: '0x8290333cef9e6d528dd5618fb97a76f268f3edd4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  is: 0
  says: 'The bridge holds none of the ANKR token it once received'
  for:
  - what
  - notes
- id: held-4
  call: '0x99534ef705df1fff4e4bd7bbaaf9b0dff038ebfe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  is: 0
  says: 'The bridge holds none of the aPOLb token it once received'
  for:
  - what
  - notes
- id: held-5
  call: '0x26dcfbfa8bc267b250432c01c982eaf81cc5480c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  is: 0
  says: 'The bridge holds none of the ankrPOL token it once received'
  for:
  - what
  - notes
- id: admin-code
  code: '0x6a4ae724394147117832879f5f5c88608f448ad9'
  is: contract
  says: 'The proxy admin is a contract'
  for:
  - notes
- id: admin-owner
  call: '0x6a4ae724394147117832879f5f5c88608f448ad9'
  fn: owner()(address)
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: 'The proxy admin is owned by 0xa3464e1b'
  for:
  - notes
- id: admin-owner-code
  code: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  is: contract
  says: 'The proxy admin owner is a contract'
  for:
  - notes
- id: spam-1
  call: '0x5807dac5cc59f02dfa88154de7f9f2174c263814'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  is: 98127
  says: 'The bridge holds 98127 base units of an unsolicited token it received'
  for:
  - what
  - notes
- id: spam-2
  call: '0x635701cc5fe41fe8abd02aa74beb02e3540e9bb2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  is: 9283
  says: 'The bridge holds 9283 base units of an unsolicited token it received'
  for:
  - what
  - notes
- id: spam-3
  call: '0x98d1c76831c0abea30e3dac8628bd72d6b0e3dd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  is: 100
  says: 'The bridge holds 100 base units of an unsolicited token it received'
  for:
  - what
  - notes
- id: spam-4
  call: '0x5e0717ece6654c012c7bace8625b680152883676'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  is: 0
  says: 'The bridge holds 0 base units of an unsolicited token it received'
  for:
  - what
  - notes
- id: spam-5
  call: '0xe094b50cdd6f85cbd331dafb6e40735ae547d7f1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc437df90b37c1db6657339e31bfe54627f0e7181'
  is: 0
  says: 'The bridge holds 0 base units of an unsolicited token it received'
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card matches source and state: paused upgradeable bridge on one ECDSA consensus key; balances of all ten tokens it received read; no owner withdrawal; MEDIUM by step 3"
  claims: "80d1d01f5d7ab77a29ac3e9651335fa8b79864f69e5b7308784d3d8d4333acb5"
related: []
---

## What happens

The bridge is paused and holds about nothing. Once unpaused, deposit takes users' funds in and withdraw pays them out on the stored consensus key's ECDSA signature. Forging the consensus key drains whatever is deposited.

## Evidence

- [withdraw](https://etherscan.io/address/0x85ea08796eb66820379039cab034722e69e4e16c#code) recovers the signature with ECDSA and requires the stored consensus key.
- A valid withdrawal [pays](https://etherscan.io/address/0x85ea08796eb66820379039cab034722e69e4e16c#code) ETH, mints, or transfers tokens to the named recipient.
- The bridge sits behind a [proxy](https://etherscan.io/address/0xc437df90b37c1db6657339e31bfe54627f0e7181#code) whose implementation slot holds the code.

## Reviewer notes

### Mechanism

deposit pulls users' ETH or tokens into the bridge. withdraw (project:/contracts/upgrades/CrossChainBridge_R2.sol 333-420) recovers the withdrawal signature with ECDSA (357) and requires the stored consensus key, then pays ETH, mints, or transfers tokens to the signed recipient. The bridge is paused at block 26,600,000 (shut-condition); unPause is the owner's. changeConsensus (528) installs another ECDSA key. The code sits behind a proxy whose implementation slot holds 0x85ea0879 (EIP-1967), so the proxy admin can upgrade it. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the proxy admin.

### Checks

- eth_getCode at block 26,600,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x85ea08796eb66820379039cab034722e69e4e16c
- EIP-1967 admin slot at block 26,600,000: 0x6a4ae724394147117832879f5f5c88608f448ad9
- Sourcify/Blockscout for 0xc437df90b37c1db6657339e31bfe54627f0e7181: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x85ea08796eb66820379039cab034722e69e4e16c: verified, name CrossChainBridge_R2
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- balanceOf(bridge) at block 26,600,000 is 0 for the five Ankr tokens XATU transfer logs show it received (ankrETH, aETHb, ANKR, aPOLb, ankrPOL); of the five unsolicited tokens it received, it keeps 98,127, 9,283 and 100 base units of three advertising tokens and none of the other two. No owner function moves tokens out; the proxy admin, 0x6a4ae724, is a contract owned by the contract 0xa3464e1b.
- paused() and value $0 at block 26,600,000; funds deposited after an unpause are exposed the same way.
- changeConsensus installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; "holds about nothing" re-checked with balanceOf on every token it received.
