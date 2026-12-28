---
id: delegator-71518580-rotate-signer-before-migrating
format: 2
title: "Verus bridge users' money locks if six of 13 active notaries take real code"
status: confirmed
severity: HIGH
justification: "Users' transfers would lock with no notarization; only the notaries' own vote can upgrade the bridge first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  name: Delegator
  project: verus
  code: verified
  code_url: https://etherscan.io/address/0x71518580f36feceffe0721f06ba4703218cd7f63#code
  copies: 1
value:
  usd: 7968
  whose: mixed
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Have the notaries replace their main keys one at a time, or vote in an upgrade, before six of them move to real code."
evidence_level: source
checks:
- id: upgrade-logic
  call: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  fn: "contracts(uint256)(address)"
  args: ["10"]
  is: "0xfc98c062c682c6681cb1d954552fd6291e477f3c"
  says: "the UpgradeManager logic this contract runs"
  for: [what, justification, notes]
- id: upgrade-votes
  source: "0xfc98c062c682c6681cb1d954552fd6291e477f3c"
  file: "contracts/VerusBridge/UpgradeManager.sol"
  line: 65
  has: 'if (getVoteCount(contractsHash) > WINNINGAMOUNT'
  says: "an upgrade needs more than 25 votes for the same proposal"
  for: [what, justification, notes]
- id: upgrade-sets
  source: "0xfc98c062c682c6681cb1d954552fd6291e477f3c"
  file: "contracts/VerusBridge/UpgradeManager.sol"
  line: 76
  has: 'contracts[j] = _newContractPackage.contracts[j];'
  says: "a passed vote replaces the bridge's logic contracts"
  for: [justification, action, notes]
- id: vote-logic
  call: "0x71518580f36feceffe0721f06ba4703218cd7f63"
  fn: "contracts(uint256)(address)"
  args: ["9"]
  is: "0x95b8005c4d9fe80f0aee5b7adce53766080600fb"
  says: "the logic that reads each signed notarization"
  for: [notes]
- id: vote-stored
  source: "0x95b8005c4d9fe80f0aee5b7adce53766080600fb"
  file: "contracts/VerusNotarizer/NotarizationSerializer.sol"
  line: 382
  has: 'rollingUpgradeVotes[rollingVoteIndex] = votetxid;'
  says: "a vote is stored from the notarization that carries it"
  for: [what, justification, notes]
- id: revoked-refused
  source: "0x9ce91aa0f6d1d316a9535a36951143bc141318b8"
  file: "contracts/VerusNotarizer/VerusNotarizer.sol"
  lines: [100, 102]
  has: 'revert("Notary revoked");'
  says: "a revoked notary's signature is refused"
  for: [what, notes]
- id: deleg
  source: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  file: contracts/Main/Delegator.sol
  lines:
  - 90
  - 92
  has: setLatestData(bytes,bytes32,uint32,bytes)
  says: setLatestData delegatecalls the VerusNotarizer entry of contracts in this contract's storage
  for:
  - evidence-1
  - what
- id: impl4
  call: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  fn: contracts(uint256)(address)
  args:
  - 4
  is: '0x9ce91Aa0f6D1D316a9535A36951143bc141318B8'
  says: the VerusNotarizer logic this contract runs
  for:
  - evidence-1
  - what
- id: impl6
  call: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  fn: contracts(uint256)(address)
  args:
  - 6
  is: '0x133B35b7fC846F1a382C05899a52F48440f393cC'
  says: the NotaryTools logic this contract runs for revoke and recover
  for:
  - evidence-2
- id: rec
  source: '0x9ce91aa0f6d1d316a9535a36951143bc141318b8'
  file: contracts/VerusNotarizer/VerusNotarizer.sol
  line: 96
  has: if (ecrecover(hashedNotarizationByID, _vs[i]-4, _rs[i], _ss[i]) != notaryAddressMapping[notaryAddresses[i]].main)
  says: each notary signature is recovered with ecrecover and must equal that notary's stored main key
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x9ce91aa0f6d1d316a9535a36951143bc141318b8'
  file: contracts/VerusNotarizer/VerusNotarizer.sol
  line: 106
  has: if(i < ((notaries.length >> 1) + 1 ))
  says: a notarization needs more than half of the notaries' signatures
  for:
  - what
- id: count
  storage: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  slot: 119
  is: '0x000000000000000000000000000000000000000000000000000000000000000f'
  says: the notaries array holds 15 notaries
  for:
  - what
- id: key0
  call: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  fn: notaryAddressMapping(address)(address,address,uint8)
  args:
  - '0x8ee558664ed502070f397A20A03012D77795bCc6'
  is:
  - '0x6EdD140E9b6f0384253741908Cc238F3bD929B39'
  - '0xb485193Ec306C9B6621A30F53273E386f5656eBe'
  - 1
  says: notary 0 has a stored main key, a recovery key and is valid
  for:
  - what
- id: key0code
  code: '0x6edd140e9b6f0384253741908cc238f3bd929b39'
  is: empty
  says: notary 0's main key has no code at the block
  for:
  - notes
- id: revoked10
  call: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  fn: notaryAddressMapping(address)(address,address,uint8)
  args:
  - '0x5D39A0522cBcf03e015649C7A1832aF556CC833A'
  is:
  - '0x896E59eFCbEC700bC9f447af7018bDc5cA1fa5ab'
  - '0x9C0FFE4C1e5bDC926EE794c149DD3a83880b3976'
  - 2
  says: notary 10 is revoked at the block
  for:
  - action
- id: revoked13
  call: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  fn: notaryAddressMapping(address)(address,address,uint8)
  args:
  - '0xA2fCe65c634ED4705e08F541333659b1530B6b43'
  is:
  - '0xaBd854c22704E62926A58E0605357c8a27A13f54'
  - '0xCb06B949504647a7EdAc90fd598cFcE831427F65'
  - 2
  says: notary 13 is revoked at the block
  for:
  - action
- id: halt
  call: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  fn: claimableFees(bytes32)(uint256)
  args:
  - '0x000000000000000000000000b024b1e290c833d9c5703ef6184a7c84e7ddd335'
  is: 0
  says: no halt flag is set at the block
  for:
  - notes
- id: revoke
  source: '0x133b35b7fc846f1a382c05899a52f48440f393cc'
  file: contracts/VerusNotarizer/NotaryTools.sol
  lines:
  - 67
  - 70
  has: if(msg.sender == notaryAddressMapping[notaries[i]].main) {
  says: revokeWithMainAddress takes a direct call from a notary's main key without a signature; it only marks the notary revoked
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: revoke-set
  source: '0x133b35b7fc846f1a382c05899a52f48440f393cc'
  file: contracts/VerusNotarizer/NotaryTools.sol
  line: 72
  has: notaryAddressMapping[notaries[i]].state = VerusConstants.NOTARY_REVOKED;
  says: the call marks that notary revoked and does not replace the recovery key
  for:
  - action
  - evidence-2
  - notes
- id: recover
  source: '0x133b35b7fc846f1a382c05899a52f48440f393cc'
  file: contracts/VerusNotarizer/NotaryTools.sol
  lines:
  - 130
  - 136
  has: 'updateNotarizer(_newRecoveryInfo.notarizerID, _newRecoveryInfo.contracts[0], '
  says: recoverWithRecoveryAddress installs new main and recovery keys when the stored recovery key signs
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: recover-key
  source: '0x133b35b7fc846f1a382c05899a52f48440f393cc'
  file: contracts/VerusNotarizer/NotaryTools.sol
  lines:
  - 128
  - 133
  has: if (signer != notaryAddressMapping[_newRecoveryInfo.notarizerID].recovery)
  says: a main key is replaced only with the recovery key's ECDSA signature; no direct call replaces it
  for:
  - what
  - justification
  - notes
- id: submitter
  source: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  file: contracts/Main/Delegator.sol
  line: 88
  has: 'function setLatestData(bytes calldata serializedNotarization, bytes32 txid, uint32 n, bytes calldata data) external {'
  says: setLatestData is external in the Delegator; no sender restriction stands before a relayer
  for:
  - what
  - justification
  - notes
- id: submitter-logic
  source: '0x9ce91aa0f6d1d316a9535a36951143bc141318b8'
  file: contracts/VerusNotarizer/VerusNotarizer.sol
  lines:
  - 49
  - 50
  has: ') external {'
  says: the notarizer logic's setLatestData entry is external and checks no sender
  for:
  - what
  - justification
  - notes
- id: waits-proofs
  source: '0x9ce91aa0f6d1d316a9535a36951143bc141318b8'
  file: contracts/VerusNotarizer/VerusNotarizer.sol
  line: 265
  has: 'proofs[bytes32(uint256(uint32(uint256(proposer >> FORKS_DATA_OFFSET_FOR_HEIGHT))))] = abi.encodePacked(stateRoot,'
  says: a passing notarization stores the proof roots that bridge proofs return
  for:
  - evidence-3
  - what
  - justification
  - notes
- id: waits-getproof
  source: '0x9ce91aa0f6d1d316a9535a36951143bc141318b8'
  file: contracts/VerusNotarizer/VerusNotarizer.sol
  line: 337
  has: 'proofs[(bytes32(proposerAndHeight >> FORKS_DATA_OFFSET_FOR_HEIGHT))]'
  says: getProof returns the stored proof root for bridge users
  for:
  - evidence-3
  - what
  - notes
- id: waits-imports
  source: '0x9ce91aa0f6d1d316a9535a36951143bc141318b8'
  file: contracts/VerusBridge/SubmitImports.sol
  line: 401
  has: bytes memory proposerBytes = bestForks[0];
  says: imports read the confirmed notarization that setLatestData stores
  for:
  - evidence-3
  - what
  - notes
- id: submit-imports
  source: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  file: contracts/Main/Delegator.sol
  line: 60
  has: function submitImports(VerusObjects.CReserveTransferImport calldata data) external {
  says: bridge users submit imports that rely on the stored notarization
  for:
  - evidence-3
  - what
  - justification
  - notes
- id: autohalt
  source: '0x133b35b7fc846f1a382c05899a52f48440f393cc'
  file: contracts/VerusNotarizer/NotaryTools.sol
  lines:
  - 48
  - 50
  has: if (revokedCount > 3) {
  says: more than 3 revoked notaries halt imports
  for:
  - action
- id: proj
  source: '0x9ce91aa0f6d1d316a9535a36951143bc141318b8'
  file: contracts/VerusNotarizer/VerusNotarizer.sol
  line: 2
  has: // Bridge between ethereum and verus
  says: the verified source names the Verus bridge
  for:
  - project
- id: payable
  source: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  file: contracts/Main/Delegator.sol
  line: 41
  has: function sendTransfer(VerusObjects.CReserveTransfer calldata _transfer) external payable
  says: users send ETH into the bridge with their transfers
  for:
  - whose
- id: fees
  source: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  file: contracts/Storage/StorageMaster.sol
  line: 31
  has: mapping (bytes32 => uint256) public claimableFees;
  says: the contract also keeps fees accrued to exporters and notaries
  for:
  - whose
- id: claim
  source: '0x71518580f36feceffe0721f06ba4703218cd7f63'
  file: contracts/Main/Delegator.sol
  line: 122
  has: function claimfees() external {
  says: accrued fees are claimed out of this contract
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-71518580, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verus bridge Delegator: a notarization needs 8 of 15 notaries'' ECDSA signatures from stored main
    keys, checked in delegatecalled logic with no ERC-1271 path. Each notary revokes its main key by a direct call
    and installs new keys with its recovery key''s signature, so the holder can rotate first: PQ-17 INFORMATIONAL
    with no unfixed. Two notaries are already revoked; a fourth revocation halts imports, so notaries rotate one
    at a time. Refuter agreed; no correction by the reader.'
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setLatestData needs 8 of 15 notary keys, notaries 10 and 13 are revoked leaving 13 active, and the notaries' vote is the only upgrade path."
  claims: "21b08477afe75f3b45dadba19b6829099046f6f12726ffd09fa77edc1efacba2"
related: []
---

## What happens

This bridge pays users only after a notarization that eight notaries signed with ECDSA. Two of its 15 notaries are revoked, so 13 can sign. If six of them take real code, seven are left, no notarization passes and users' transfers lock. Only the notaries' own vote can upgrade the bridge first.

## Evidence

- [setLatestData](https://etherscan.io/address/0x9ce91aa0f6d1d316a9535a36951143bc141318b8#code), run in this contract's storage, recovers each notary signature and requires that notary's stored main key.
- A notary can [revoke its key](https://etherscan.io/address/0x133b35b7fc846f1a382c05899a52f48440f393cc#code) by a direct call, then set new keys only with a signature of its recovery key, which no direct call replaces.
- A passing call stores proof roots that [getProof](https://etherscan.io/address/0x9ce91aa0f6d1d316a9535a36951143bc141318b8#code) returns and [imports](https://etherscan.io/address/0x71518580f36feceffe0721f06ba4703218cd7f63#code) use.

## Reviewer notes

### Mechanism

The Delegator delegatecalls its logic. VerusNotarizer.setLatestData recovers each signature with ecrecover, requires that notary's stored main key (96) and needs eight signatures (106: notaries.length/2+1). It checks no sender: a relayer submits them. A passing call stores bestForks[0] and proofs[height], which SubmitImports reads and getProof returns, so bridge users wait on it. In NotaryTools, revokeWithMainAddress takes a direct call and only marks the notary revoked (67-78); recoverWithRecoveryAddress installs new keys on the recovery key's ECDSA signature (128-133), and recoverWithMultiSig needs eight recovery-key signatures (164-169). Users can't make a notary vouch: unfixed third-party (patterns.md, PQ-17). Two of the 15 notaries, 10 and 13, are revoked, and a revoked notary's signature is refused (VerusNotarizer.sol 100-102), so 13 can sign and six migrations leave seven. An upgrade exists: UpgradeManager.upgradeContracts swaps the bridge's logic contracts once a proposal has more than 25 of the last 50 votes (lines 65-76). Votes come only inside signed notarizations (NotarizationSerializer.sol 381-382), so the notaries must vote while eight can still sign: HIGH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or code-size path: setLatestData compares ecrecover only (VerusNotarizer.sol:96); NotaryTools recovers with ecrecover only (64).
- Ruled out: keys already with code: all 15 notaries' main and recovery keys hold none.
- Ruled out: bridge halted: halt flags are 0.
- What waits on it: setNotarizationProofRoot stores proofs[height] (VerusNotarizer.sol:265) that getProof returns (337); SubmitImports.sol:401 reads bestForks[0] and Delegator.sol:60 submitImports uses it.
- Ruled out: direct call replacing a key: recoverWithRecoveryAddress needs the recovery key's signature (128-133) and recoverWithMultiSig 8 (164-169); revoke only marks revoked (67-78).
- Ruled out: an upgrade by an owner: owner() is zero. The notaries' vote is the only upgrade.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed and rewritten from checks re-run.
- 2026-12-21: corrected after casparschwa's second reading on #4253
- 2026-12-23: #4942: unfixed third-party: recovery needs the recovery key's signature; no direct call replaces a main key.
- 2026-12-24: #4958 review: loser is bridge users when notarizations stop; the notary's recovery key is its own and could vouch; main-key replacement needs the recovery key's signature.
- 2026-12-28: INFORMATIONAL to HIGH: transfers wait on the notaries, and only the notaries' own recovery signatures free them (the census's rule on #6055, #6070).
- 2026-12-28: by the census's reading of #6097: 13 notaries can sign, not 15, so six migrations are enough; the notaries' own upgrade vote is shown, which keeps HIGH.
