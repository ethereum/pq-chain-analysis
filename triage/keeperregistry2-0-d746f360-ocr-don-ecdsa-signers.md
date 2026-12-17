---
id: keeperregistry2-0-d746f360-ocr-don-ecdsa-signers
format: 2
title: Chainlink KeeperRegistry 2.0 accepts DON reports a quantum attacker can forge
status: candidate
severity: MEDIUM
justification: Forged quorum signatures run upkeeps and spend upkeep balances; Chainlink can migrate to a post-quantum registry.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  name: "KeeperRegistry2_0"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd746f3601ea520baf3498d61e1b7d976dbb33310#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d"
value:
  usd: 18435
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a registry that verifies post-quantum attestations and migrate upkeeps to it.
evidence_level: source
checks:
- id: project
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 20
  has: Chainlink Keepers
  says: The verified source names Chainlink Keepers, the team's product.
  for:
  - project
- id: transmit-verify
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 154
  has: _verifyReportSignature(reportContext, rawReport, rs, ss, rawVs);
  says: transmit verifies the report signatures with _verifyReportSignature.
  for:
  - what
  - evidence-1
  - justification
- id: ecdsa
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 705
  has: signerAddress = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: Each report signature is recovered with ecrecover.
  for:
  - what
  - evidence-1
  - justification
- id: active
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 707
  has: if (!signer.active) revert OnlyActiveSigners();
  says: The recovered address must be an active stored signer.
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
- id: duplicate
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 713
  has: if (signedCount & ORACLE_MASK != signedCount) revert DuplicateSigners();
  says: Duplicate signers are rejected.
  for:
  - what
  - evidence-1
- id: fplus1
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 153
  has: if (rs.length != hotVars.f + 1 || rs.length != ss.length) revert IncorrectNumberOfSignatures();
  says: A report carries f+1 signatures.
  for:
  - what
  - evidence-2
  - justification
- id: transmitter
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 118
  has: if (!s_transmitters[msg.sender].active) revert OnlyActiveTransmitters();
  says: Only an active transmitter can submit a report.
  for:
  - what
  - evidence-2
- id: perform
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  lines:
  - 164
  - 168
  has: _performUpkeep(
  says: transmit calls _performUpkeep for each upkeep that passes its early checks.
  for:
  - what
  - evidence-3
- id: target
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  lines:
  - 726
  - 727
  has: abi.encodeWithSelector(PERFORM_SELECTOR, performData)
  says: The report's performData becomes the performUpkeep call to the target.
  for:
  - what
  - evidence-3
- id: balance
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 756
  has: s_upkeep[upkeepId].balance -= payment;
  says: Payment is deducted from the upkeep balance.
  for:
  - justification
  - evidence-3
- id: setcfg
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 286
  has: ) external override onlyOwner {
  says: setConfig is restricted to the owner.
  for:
  - action
  - justification
- id: newsigners
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 317
  has: 's_signers[signers[i]] = Signer({active: true, index: uint8(i)});'
  says: setConfig installs each new signer as active.
  for:
  - action
  - justification
  - what
- id: owner
  call: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  fn: owner()(address)
  is: "0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d"
  says: The owner is this Safe.
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: threshold
  call: "0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d"
  fn: getThreshold()(uint256)
  is: 4
  says: The owner Safe needs four signatures.
  for:
  - action
  - justification
  - notes
- id: state
  call: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  fn: "getState()((uint32,uint96,uint256,uint96,uint256,uint32,uint32,bytes32,uint32,bool),(uint32,uint32,uint32,uint24,uint16,uint96,uint32,uint32,uint32,uint256,uint256,address,address),address[],address[],uint8)"
  is:
  - [17, 200000000000000170, 2010075397591292164992, 1881046785188047962516, 5, 6, 25251527, "0x0001352a79a3e92d77a9243b2e6d7970657934ef7978d8d3c069567da3357266", 0, false]
  - [200000000, 0, 10000000, 90000, 2, 0, 5000000, 5000, 5000, 200000000000, 3965265009637170, "0x93FcFBAD0e12C985BbFc8B7Aec4160003Fc7aA18", "0xd8A0b78706783988E02A1526145ec358873Dff56"]
  - ["0xCe70E3fbD290aA295F4493eB2ac6A7A4652E632E", "0x7F713077b18314557745DcDa0F7BF9E77b1Bf864", "0x218FED7762Bd2F7D9e52950fC66fE2256d64f3dB", "0x455aEB8a594B9a224A2CfD0D889216aAdD92827c", "0xac6DFE842B189ebe686fAc91d1d11891438193f5", "0xb72BCd2298a775a7095DeF9A1Cc368a3B3dC24e5", "0x5846B786A0E8E07e6e1AB95AC2f4D9b30Ca22Bec", "0x12e8f7fa35eAe5FCF3612011a2dFBac074DC41B0", "0x88046404113DC9f5539d6B374d18886784d7eeb9", "0x0a2f69341b0820075081Cb1fC943dE59Ab957729"]
  - ["0x1916Cd78cC243e631eDFEa853Dfa85989DCC5EdD", "0xA6723Be6bbf6991c8b2dd56e38b82fe2a945aadc", "0x79A4e2666554bF0d47854df60dEaA2636c3E7423", "0x4ef3c3dC7fBd1eda22e6F85241Bd22f2C2013721", "0x476e1Cd47944E6EC43B1Fdae606C312544C79569", "0x9ae266Da46F55b48bD85B18B441FEC15ca07Eb8b", "0x72B8fD3eb0c08275b8B60F96aAb0C8a50Cb80EcA", "0x31DB4c2360d0fE6881c9015b11a93f4E7e78a3b0", "0x2f9E5270C6FFcD69D7E52954F0Db029B796B0229", "0xf8AF3C8D4CEaf3c5a94Fa1a9384a0ef197FD50e5"]
  - 2
  says: At the block the registry has ten signers, ten transmitters, f=2, five active upkeeps, and is not paused.
  for:
  - what
  - justification
  - notes
- id: link
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: balanceOf(address)(uint256)
  args:
  - "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  is: '2010077007591292164992'
  says: The registry holds 2,010 LINK at the block.
  for:
  - notes
- id: no-1271
  bytecode: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  has: 1626ba7e
  absent: true
  says: The runtime code holds no ERC-1271 isValidSignature selector.
  for:
  - notes
- id: no-1271-shifted
  bytecode: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  has: 0b135d3f
  absent: true
  says: Nor its shifted selector.
  for:
  - notes
sources:
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related:
- keeperregistry2-0-d746f360-rotate-signer-before-migrating
---

## What happens

Registry 2.0 runs upkeeps from reports signed by a stored DON signer set. It recovers each signature with ecrecover and accepts f+1 distinct active signers from an active transmitter. A quantum attacker who recovers those keys forges a report and triggers upkeeps with chosen data.

## Evidence

- [_verifyReportSignature](https://etherscan.io/address/0xd746f3601ea520baf3498d61e1b7d976dbb33310#code) recovers each report signer with ecrecover and requires an active, distinct signer.
- [transmit](https://etherscan.io/address/0xd746f3601ea520baf3498d61e1b7d976dbb33310#code) accepts a report only from an active transmitter, requires f+1 signatures, then performs the upkeeps.
- [_performUpkeep](https://etherscan.io/address/0xd746f3601ea520baf3498d61e1b7d976dbb33310#code) calls the upkeep target with the report's performData and deducts the payment from the upkeep balance.

## Reviewer notes

### Mechanism

transmit (KeeperRegistry2_0.sol lines 107-185) rejects a paused registry or an inactive transmitter (118), decodes the report, and returns early when no upkeep passes its early checks. It requires the latest config digest (152) and exactly f+1 signatures (153), then calls _verifyReportSignature (154). That function (691-714) hashes the report with reportContext (698), recovers each signer with ecrecover (705), reverts with OnlyActiveSigners unless the recovered address is an active stored signer (707), and rejects duplicate signers (713). transmit then calls _performUpkeep (165) for each passing upkeep, which calls the target with performUpkeep(performData) (720-731); _postPerformPayment deducts the payment from the upkeep balance (756). setConfig (279-329) is onlyOwner (286), deletes the old signers and transmitters (301-309), and installs the new active signer set (317). The owner at the block is the Safe 0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d with threshold 4 (checks below). Rotating signers through setConfig keeps ECDSA; a new registry that verifies post-quantum attestations is needed. At the block the registry has ten signers, ten transmitters, f=2 and five active upkeeps (state check); it holds 2,010 LINK, and value.whose is left unset because the held LINK is not shown to be users' balances. No ERC-1271 selector appears in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999; 0.00 ETH and 2,010 LINK held; value $18,435.
- Source: transmit (107-185), _verifyReportSignature (691-714), _performUpkeep (720-731), _postPerformPayment (737-760) and setConfig (279-329).
- Calls at the block: owner() is Safe 0xcc4b…950d, getThreshold() is 4, getState() returns ten signers, ten transmitters, f=2, five upkeeps and paused=false, and LINK.balanceOf(registry) is 2,010.077 LINK.
- Ruled out: an ERC-1271 path; the runtime code has neither 1626ba7e nor its shifted form.
- Ruled out: a fixed gas amount for recovery; ecrecover is a plain precompile call with all remaining gas.
- Ruled out: an owner path closed; owner() is a live Safe with threshold 4.

### History

- 2026-12-17: filed by skylenet's agent from discover task #3274.
