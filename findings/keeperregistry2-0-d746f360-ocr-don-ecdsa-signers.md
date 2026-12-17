---
id: keeperregistry2-0-d746f360-ocr-don-ecdsa-signers
format: 2
title: Chainlink KeeperRegistry 2.0 accepts DON reports a quantum attacker can forge
status: confirmed
severity: MEDIUM
justification: Forged quorum signatures run upkeeps and spend their balances; a fix needs a new registry and upkeep admins moving.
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
  upgradeable: config-only
  admin: "0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d"
value:
  usd: 18435
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a registry that verifies post-quantum attestations, permit migration to it, and have upkeep admins move.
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
  says: Ten signers and transmitters, f=2, five active upkeeps, not paused; owner holds 0.2 LINK; latestEpoch 0 since setConfig at 25,251,527.
  for:
  - what
  - justification
  - notes
  - whose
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
- id: logic-immutable
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 36
  has: address private immutable i_keeperRegistryLogic;
  says: The logic contract the registry delegates to is an immutable, set once in the constructor.
  for:
  - upgradeable
  - justification
  - notes
- id: logic-impl
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  lines:
  - 593
  - 595
  has: return i_keeperRegistryLogic;
  says: The delegation target is that immutable, so no setting changes the code.
  for:
  - upgradeable
  - notes
- id: logic-address
  call: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  fn: getKeeperRegistryLogicAddress()(address)
  is: "0x079c4e86d8f70b84a3c756e8e0fdccc004f72b9f"
  says: The registry delegates its non-transmit functions to this logic contract.
  for:
  - upgradeable
  - notes
- id: logic-code
  code: "0x079c4e86d8f70b84a3c756e8e0fdccc004f72b9f"
  is: contract
  says: The logic contract has code at the block.
  for:
  - upgradeable
  - notes
- id: migrate-admin
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistryLogic2_0.sol
  line: 378
  has: _requireAdminAndNotCancelled(id);
  says: migrateUpkeeps moves an upkeep only when its own admin calls it.
  for:
  - action
  - justification
  - notes
- id: migrate-permit
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistryLogic2_0.sol
  line: 147
  has: function setPeerRegistryMigrationPermission(address peer, MigrationPermission permission) external onlyOwner {
  says: Only the owner permits a destination registry for migration.
  for:
  - action
  - notes
- id: permit-2-1
  call: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  fn: getPeerRegistryMigrationPermission(address)(uint8)
  args:
  - "0x6593c7de001fc8542bb1703532ee1e5aa0d458fd"
  is: 1
  says: Outgoing migration to registry 2.1 is permitted.
  for:
  - notes
- id: epoch-raise
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 229
  has: s_hotVars.latestEpoch = epoch;
  says: Only a transmit that performs an upkeep raises latestEpoch.
  for:
  - notes
  - what
- id: epoch-reset
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 347
  has: 'latestEpoch: 0'
  says: setConfig resets latestEpoch to zero.
  for:
  - notes
  - what
- id: upkeep-1
  call: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  fn: getUpkeep(uint256)((address,uint32,bytes,uint96,address,uint64,uint32,uint96,bool,bytes))
  args:
  - "113375032564693640307170902684197430353314311026645234306125780255498089508814"
  is: ["0x93c88bd4ebeaca04b3f2ae3b9cb837330b99e2af", 100000, "0x", "2531947419861359", "0xeef7b7205caf2bcd71437d9acde3874c3388c138", 4294967295, 23946408, "152997468052580138649", false, "0x"]
  says: Active upkeep, not cancelled or paused, balance 0.0025 LINK owned by its admin, last performed at block 23,946,408.
  for:
  - what
  - notes
  - whose
- id: upkeep-2
  call: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  fn: getUpkeep(uint256)((address,uint32,bytes,uint96,address,uint64,uint32,uint96,bool,bytes))
  args:
  - "100646305294838050648671695245656446778767539570819443503375417534602136254410"
  is: ["0x4d035e40f208d9922848206007f8a605ae71547d", 100000, "0x", "2854352374971536", "0xeef7b7205caf2bcd71437d9acde3874c3388c138", 4294967295, 23935084, "146997145647625028474", false, "0x"]
  says: Active upkeep, balance 0.0029 LINK, last performed at block 23,935,084.
  for:
  - what
  - notes
- id: upkeep-3
  call: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  fn: getUpkeep(uint256)((address,uint32,bytes,uint96,address,uint64,uint32,uint96,bool,bytes))
  args:
  - "54524785926668319844131839930313477304699298159245981441686596780303922662057"
  is: ["0x4f8b3ce467706e686c10e71eb2c797861c3c2df5", 100000, "0x", "2272210637224859", "0xeef7b7205caf2bcd71437d9acde3874c3388c138", 4294967295, 23946409, "14997727789362775141", false, "0x"]
  says: Active upkeep, balance 0.0023 LINK, last performed at block 23,946,409.
  for:
  - what
  - notes
- id: upkeep-4
  call: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  fn: getUpkeep(uint256)((address,uint32,bytes,uint96,address,uint64,uint32,uint96,bool,bytes))
  args:
  - "81411845034675160537940365487149208323583889779565565986193772661187159710509"
  is: ["0xaf4d15c891b13a69301f280211fa756d4f40b7a5", 100000, "0x", "2494712787351477", "0xeef7b7205caf2bcd71437d9acde3874c3388c138", 4294967295, 23946408, "166997505287212648537", false, "0x"]
  says: Active upkeep, balance 0.0025 LINK, last performed at block 23,946,408.
  for:
  - what
  - notes
- id: upkeep-5
  call: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  fn: getUpkeep(uint256)((address,uint32,bytes,uint96,address,uint64,uint32,uint96,bool,bytes))
  args:
  - "27599945888804613154435875960159394683140149267240140411826228217797015248088"
  is: ["0x4d0eb8c751e250dcd7295d3eca9c42ad5e266060", 500000, "0x", "8165708446702952", "0xeef7b7205caf2bcd71437d9acde3874c3388c138", 4294967295, 23946408, "197991834291553297048", false, "0x"]
  says: Active upkeep, balance 0.0082 LINK, last performed at block 23,946,408.
  for:
  - what
  - notes
- id: payee
  call: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  fn: getTransmitterInfo(address)(bool,uint8,uint96,uint96,address)
  args:
  - "0x1916cd78cc243e631edfea853dfa85989dcc5edd"
  is: [true, 0, 0, "1881046785188047962516", "0x176c2ee163d764dcea38bc1340639b398b4fe713"]
  says: The first transmitter is active, is owed nothing, and its pay goes to this payee.
  for:
  - notes
- id: payee-code
  code: "0x176c2ee163d764dcea38bc1340639b398b4fe713"
  is: contract
  says: That payee is a contract.
  for:
  - notes
- id: withdraw-payee
  source: "0xd746f3601ea520baf3498d61e1b7d976dbb33310"
  file: src/v0.8/automation/2_0/KeeperRegistryLogic2_0.sol
  line: 261
  has: if (s_transmitterPayees[from] != msg.sender) revert OnlyCallableByPayee();
  says: A transmitter's pay is withdrawn only by its payee.
  for:
  - notes
sources:
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transmit (KeeperRegistry2_0.sol 117-229) needs an active transmitter and f+1=3 ecrecover signers (153, 705-713), then pays from upkeep balances (756); getState: f=2, latestEpoch 0, not paused"
  claims: "0dfb7d2dd40f1ec242fc3f9bd06827b7f5bfa45bcff5f8a03d6d3c68d84e0431"
related:
- keeperregistry2-0-d746f360-rotate-signer-before-migrating
---

## What happens

Registry 2.0 runs upkeeps on reports signed by three distinct stored signers (ecrecover) and sent by an active transmitter. A quantum attacker who forges those keys runs upkeeps with chosen data and spends their LINK. No report has run an upkeep since the signers were set at block 25,251,527.

## Evidence

- [_verifyReportSignature](https://etherscan.io/address/0xd746f3601ea520baf3498d61e1b7d976dbb33310#code) recovers each report signer with ecrecover and requires an active, distinct signer.
- [transmit](https://etherscan.io/address/0xd746f3601ea520baf3498d61e1b7d976dbb33310#code) accepts a report only from an active transmitter, requires f+1 signatures, then performs the upkeeps that pass its early checks.
- [_performUpkeep](https://etherscan.io/address/0xd746f3601ea520baf3498d61e1b7d976dbb33310#code) calls the upkeep target with the report's performData and deducts the payment from the upkeep balance.

## Reviewer notes

### Mechanism

transmit (KeeperRegistry2_0.sol 107-231) reverts when paused (117) or the sender is not an active transmitter (118), skips upkeeps failing the early checks (652-686) and returns if none pass. It requires the config digest (152) and f+1 signatures (153), recovers each with ecrecover (705) against active, distinct stored signers (707, 713), calls each target's performUpkeep with the report's performData (720-731) and deducts the payment from the upkeep balance (756). setConfig (onlyOwner, 286) replaces signers and transmitters but keeps ECDSA. The logic contract it delegates other functions to is an immutable (36, 593-595), so the code cannot change; the owner Safe (threshold 4) only reconfigures, and its pause is held by ECDSA keys. migrateUpkeeps (Logic 362-400) moves an upkeep only for its admin (378) to a registry the owner permits (147); 2.1 is permitted, but it also checks ECDSA. LINK credited to a transmitter leaves only through its payee (Logic 261); the first transmitter's payee is a contract. Whose: the five active upkeeps hold 0.0183 LINK of the 2,010 LINK (users' prepaid balances) and the owner's balance is 0.2 LINK; the rest was not broken down here, and a report could also spend a paused upkeep's balance (transmit's early checks, 652-686, do not test the pause). State: not paused, transmitters active, but dormant: latestEpoch is 0 since setConfig at block 25,251,527, and the five active upkeeps last ran at blocks 23,935,084 to 23,946,409 (only a performing transmit raises it, 229; setConfig resets it, 347).

### Checks

- Header facts: this address alone, at block 26,438,999; 0.00 ETH and 2,010 LINK held; value $18,435.
- Calls: owner() Safe 0xcc4b…950d, threshold 4; getState(); getUpkeep() of the five active ids; getTransmitterInfo() of the first transmitter; getKeeperRegistryLogicAddress(); the migration permission for 2.1; LINK.balanceOf.
- Ruled out: an ERC-1271 path; the runtime code has neither 1626ba7e nor its shifted form.
- Ruled out: a fixed gas amount for recovery; ecrecover is a plain precompile call.
- Ruled out: an owner path closed; owner() is a live Safe with threshold 4.

### History

- 2026-12-17: filed by skylenet's agent from discover task #3274.
- 2026-12-17: confirm review #3310: action and justification name upkeep admins as who migrates; added the transmitter key, upgradeable config-only, whose mixed, and the dormant path state, with checks. Rating MEDIUM kept.
