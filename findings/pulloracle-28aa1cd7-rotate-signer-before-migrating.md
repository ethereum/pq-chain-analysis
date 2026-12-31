---
id: pulloracle-28aa1cd7-rotate-signer-before-migrating
format: 2
title: Oracle refuses a transmitter's signatures once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only once a transmitter account takes real code; replacing the key needs the governing transmitter
  set.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28aa1cd7114395e7a055419497135199228b8d76'
  name: PullOracle
  project: entangle-protocol
  code: verified
  code_url: https://etherscan.io/address/0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1#code
  proxy_of: '0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8212c7e2b3d82adb50f0232c3ad3f31fecff9e9a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before a transmitter account takes real code, replace it through the EndPoint's governance update so a fresh
  key signs in its place.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: rec1
  source: '0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1'
  file: contracts/PullOracle.sol
  line: 126
  has: address signer = ecrecover(
  says: the pull entry recovers each signature with ecrecover
  for:
  - evidence-1
  - what
- id: gate1
  source: '0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1'
  file: contracts/PullOracle.sol
  line: 137
  has: bool isAllowed = endPoint.allowedTransmitters(protocolId, signer);
  says: the pull entry counts a signature only when the EndPoint allows the recovered transmitter
  for:
  - evidence-1
  - what
- id: rec2
  source: '0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1'
  file: contracts/PullOracle.sol
  line: 292
  has: address signer = ecrecover(
  says: the push entry recovers each signature the same way
  for:
  - evidence-1
- id: gate2
  source: '0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1'
  file: contracts/PullOracle.sol
  line: 303
  has: bool isAllowed = endPoint.allowedTransmitters(protocolId, signer);
  says: the push entry applies the same EndPoint check
  for:
  - evidence-1
- id: quorum
  source: '0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1'
  file: contracts/PullOracle.sol
  lines:
  - 159
  - 160
  has: uint256 consensusRate = (nUniqueSigners * rateDecimals) / protocolNumberOfAllowedTransmitters;
  says: the share of allowed transmitters that signed must reach the target
  for:
  - what
- id: need
  source: '0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1'
  file: contracts/PullOracle.sol
  line: 178
  has: revert PullOracle__InsufficientSignatures(nUniqueSigners, neededSignatures);
  says: an update with fewer unique signers than the target needs reverts
  for:
  - what
- id: govadd
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  lines:
  - 324
  - 327
  has: ) external payable onlyRole(GOV) {
  says: addTransmitters is behind the EndPoint's GOV role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: govrem
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  lines:
  - 346
  - 349
  has: ) external payable onlyRole(GOV) {
  says: removeTransmitters is behind the same GOV role
  for:
  - evidence-2
- id: govrate
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  lines:
  - 365
  - 368
  has: function setConsensusTargetRate(bytes32 _protocolId, uint256 rate) external onlyRole(GOV) {
  says: the consensus target is settable behind the same role
  for:
  - notes
- id: govgrant
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 202
  has: _grantRole(GOV, govAddress);
  says: the verified source grants the GOV role once, to the governance contract's address
  for:
  - notes
- id: execsig
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 441
  has: address signer = ecrecover(
  says: a governance operation is approved by recovered transmitter signatures
  for:
  - notes
- id: execcmp
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 447
  has: if (signer != address(0) && allowedTransmitters[protocolId][signer]) {
  says: a governance signature counts when the recovered address is in that protocol's transmitter set
  for:
  - notes
- id: execcall
  source: '0x72c60041657e3815f670990760c8936897a53dbe'
  file: contracts/EndPoint.sol
  line: 482
  has: 'protocolAddress.call{value: msg.value}('
  says: the EndPoint hands an approved operation to its target contract here
  for:
  - notes
- id: allowed3
  call: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  fn: numberOfAllowedTransmitters(bytes32)(uint256)
  args:
  - '0x756e6976657273616c2d646174612d6665656473000000000000000000000000'
  is: 3
  says: the oracle's protocol reads 3 allowed transmitters at the block
  for:
  - justification
  - what
- id: rate7500
  call: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  fn: allowedProtocolInfo(bytes32)(bool,uint256)
  args:
  - '0x756e6976657273616c2d646174612d6665656473000000000000000000000000'
  is:
  - true
  - 7500
  says: its consensus target reads 7,500 of 10,000
  for:
  - justification
  - what
- id: gov5
  call: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  fn: numberOfAllowedTransmitters(bytes32)(uint256)
  args:
  - '0x70686f746f6e2d676f7600000000000000000000000000000000000000000000'
  is: 5
  says: the governance protocol reads 5 allowed transmitters
  for:
  - notes
- id: govrate6000
  call: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  fn: allowedProtocolInfo(bytes32)(bool,uint256)
  args:
  - '0x70686f746f6e2d676f7600000000000000000000000000000000000000000000'
  is:
  - true
  - 6000
  says: the governance protocol's target reads 6,000 of 10,000
  for:
  - notes
- id: govrole
  call: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8eeeb5290718f324aa0965d35cf24b6163c00698ab277824ce00bdf229264ecf'
  - '0x3f97f08ddb1664fd0a3dbb8b965c9bd36d422f9b'
  is: true
  says: the governance contract holds the EndPoint's GOV role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: govwired
  call: '0x3f97f08ddb1664fd0a3dbb8b965c9bd36d422f9b'
  fn: endPoint()(address)
  is: '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  says: the governance contract's endPoint reads this EndPoint
  for:
  - notes
- id: govendpointrole
  call: '0x3f97f08ddb1664fd0a3dbb8b965c9bd36d422f9b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8cf4bbabbddbe2095d8e63c48407619a24a9d727f6ab2b7bf18d239cd1e40c44'
  - '0x60322d4e60fde2901ddbb4a78fc9310866ba4be2'
  is: true
  says: the EndPoint holds the ENDPOINT role on the governance contract
  for:
  - notes
- id: priceeth
  call: '0x28aa1cd7114395e7a055419497135199228b8d76'
  fn: latestUpdate(bytes32)(uint256,uint256)
  args:
  - '0x4554482f55534400000000000000000000000000000000000000000000000000'
  is:
  - 2754623213780478955289
  - 1724633858
  says: the stored ETH/USD update carries an August 2024 timestamp
  for:
  - what
- id: pricebtc
  call: '0x28aa1cd7114395e7a055419497135199228b8d76'
  fn: latestUpdate(bytes32)(uint256,uint256)
  args:
  - '0x4254432f55534400000000000000000000000000000000000000000000000000'
  is:
  - 64119885223248285280683
  - 1724633858
  says: the stored BTC/USD update carries the same August 2024 timestamp
  for:
  - what
- id: pricengl
  call: '0x28aa1cd7114395e7a055419497135199228b8d76'
  fn: latestUpdate(bytes32)(uint256,uint256)
  args:
  - '0x4e474c2f55534400000000000000000000000000000000000000000000000000'
  is:
  - 133684745488823054
  - 1724633858
  says: the stored NGL/USD update carries the same August 2024 timestamp
  for:
  - what
- id: priceern
  call: '0x28aa1cd7114395e7a055419497135199228b8d76'
  fn: latestUpdate(bytes32)(uint256,uint256)
  args:
  - '0x45524e2f55534400000000000000000000000000000000000000000000000000'
  is:
  - 2424883947060412352
  - 1724633861
  says: the stored ERN/USD update carries an August 2024 timestamp
  for:
  - what
- id: feeperupdate
  call: '0x28aa1cd7114395e7a055419497135199228b8d76'
  fn: feePerUpdate()(uint256)
  is: 0
  says: the pull entry's fee reads 0 at the block
  for:
  - notes
- id: ownercall
  call: '0x28aa1cd7114395e7a055419497135199228b8d76'
  fn: owner()(address)
  is: '0x8212c7e2b3d82adb50f0232c3ad3f31fecff9e9a'
  says: the proxy's owner reads the owner the scaffold named
  for:
  - notes
- id: govimpl
  code: '0x2c36e392d6cd4a7c24cd1c73d5681d0863d8b025'
  is: contract
  says: the governance contract's implementation holds code
  for:
  - notes
- id: govsel1
  selector: '0x2c36e392d6cd4a7c24cd1c73d5681d0863d8b025'
  fn: updateTransmitters(bytes)
  says: the deployed governance code contains the transmitter-update selector
  for:
  - notes
- id: govsel2
  selector: '0x2c36e392d6cd4a7c24cd1c73d5681d0863d8b025'
  fn: addTransmitters(bytes)
  says: the deployed governance code contains the add-transmitters selector
  for:
  - notes
- id: govsel3
  selector: '0x2c36e392d6cd4a7c24cd1c73d5681d0863d8b025'
  fn: setSpotter(address)
  says: the deployed governance code contains the setter that wires in the EndPoint
  for:
  - notes
- id: noerc1271
  bytecode: '0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1'
  has: 1626ba7e
  absent: true
  says: the oracle implementation's code does not contain the ERC-1271 selector
  for:
  - notes
- id: govrepo
  ref: https://github.com/Entangle-Protocol/Photon-evm-contracts/blob/94045537c17ea2d7b92364a9e9b6d9ce2480f2a4/contracts/EndPointGov.sol#L167
  says: the team's repository shows the governance contract's transmitter updates behind the ENDPOINT role
  for:
  - notes
- id: sdkimport
  source: '0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1'
  file: contracts/PullOracle.sol
  line: 10
  has: import "@entangle_protocol/oracle-sdk/contracts/interfaces/IEndPoint.sol";
  says: the verified source imports the team's oracle-sdk package
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28aa1cd7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An Entangle PullOracle (verified implementation behind a proxy) takes a price update only when the
    signatures recovered over its merkle root are all addresses the EndPoint allows; the EndPoint allows 3 transmitters
    at a 7,500 target, so all 3 must sign, and its stored updates date from August 2024. PQ-17, INFORMATIONAL, with
    unfixed: third-party — the transmitter list is rewritten only through the EndPoint''s governance chain (EndPoint
    executeOperation behind role gates held by a governance contract), i.e. by signatures of the keys the system
    already trusts, and the readers who lose can neither warm nor vouch the transmitters; the card stays in findings/.
    The author''s draft was accepted; the refuter agreed after probing the oracle''s own stored endPoint and protocolId
    and the unchanged 3-address transmitter set (all code-less EOAs). The model check accepted. The card stays a
    candidate: which addresses hold the transmitter keys is not established from mappings alone.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: both oracle entries recover transmitter signatures with ecrecover against the EndPoint's allowed list (3 allowed at a 7,500 target, all three code-less EOAs unchanged since creation), the replacement chain is signature-gated end to end through the EndPoint and its governance roles, and the consumers who lose can neither warm nor vouch the transmitters, so the unfixed third-party reason stands"
  claims: "de3e68e7be41589f15e6bba46e4b351aafaaa5d7680c8e114c5aa4fa9b4d6d20"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The reader search up to block 26,730,000 found no contract that reads this oracle, so the INFORMATIONAL rating stays."
  claims: "78ae9b0017b5b7ee1f0b8d6a88ef502f7581f8120d923b13b2e5282fcd27d7d1"
related: []
---

## What happens

A price update needs signatures from enough allowed transmitters; the EndPoint allows 3 at a 7,500 target, so all 3 must sign. Its stored updates are from 26 August 2024. A transmitter whose account takes real code stops counting; updates fail until it is replaced through the EndPoint's governance.

## Evidence

- [getLastPrice and updateMultipleAssets](https://etherscan.io/address/0x23298a30a3adfb9fc002a1fd013e59ac9c2124c1#code) recover each signature with ecrecover and count it only when the EndPoint's transmitter list contains the recovered address.
- [addTransmitters and removeTransmitters](https://etherscan.io/address/0x72c60041657e3815f670990760c8936897a53dbe#code) rewrite that list behind the EndPoint's GOV role, which the governance contract holds at the block.

## Reviewer notes

### Mechanism

Both entries (getLastPrice, updateMultipleAssets) recover each signature with ecrecover (126, 292) over the signed merkle root. A recovered address counts only when the EndPoint allows that transmitter (137, 303); fewer unique signers than the target reverts the entry. At the block: 3 allowed transmitters, a 7,500 target - all 3 signatures. The list lives in the EndPoint's allowedTransmitters mapping (81); addGov (at setup) and addTransmitters/removeTransmitters (324-349) write it behind onlyRole(GOV), and setConsensusTargetRate resets the target behind the same role. hasRole shows GOV held by the governance contract (0x3F97f08dDB1664FD0a3Dbb8b965C9bd36d422f9B), granted once in addGov (202). Its implementation carries the governance selectors, its endPoint() reads the EndPoint, and the team's repository gates its transmitter updates to the ENDPOINT role the EndPoint holds (setSpotter grants it once). The EndPoint reaches it only through executeOperation (392), its sole external call (482), after transmitter consensus (441, 447) and an allowed executor (395); the governance protocol reads 5 transmitters at a 6,000 target. A reader submitting the signatures cannot make a transmitter vouch, and replacing a key is not a direct operator call: the amended EIP-8151 vouches only from the transmitter's own code inside the transaction that uses the signature, which the reader's transaction never runs; the migrating transmitter loses nothing here - the governance update replaces it.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a transmitter with code: neither entry asks the signer's account, and the implementation's code does not contain the ERC-1271 selector (noerc1271).
- Ruled out: A way to store a price without the signatures: the stored mapping is written only inside the two entries; setFeePerUpdate and withdrawFees touch only the fee.
- Ruled out: A rated signature finding (a signature another party holds and the contract re-checks later): both entries check the signatures in the same call that stores the update.
- Ruled out: A closed path: both entries accept calls and the EndPoint still registers the protocol (3 allowed, 7,500 target), so the feed can take updates again.

### Questions

- Which addresses are the 3 allowed transmitters of the oracle's protocol (mappings, no list; only the AddTransmitter events of the EndPoint would show them), and who holds their keys.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: its readers named from a search; the rating stays (#6070).
