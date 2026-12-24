---
id: delegator-71518580-rotate-signer-before-migrating
format: 2
title: Verus bridge notaries must replace their keys before moving them to real code
status: confirmed
severity: INFORMATIONAL
justification: If 8 of 15 notary main keys take real code, notarizations stop and bridge users lose; no direct call
  replaces a key.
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
impact: liveness
unfixed: third-party
action: Have each notary revoke and replace its main and recovery keys, one at a time, before moving either key to
  real code.
evidence_level: source
checks:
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
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setLatestData reverts unless each recovered signer equals the notary's stored main key, 8 of 15 needed (VerusNotarizer.sol:96,106); a main key is replaced by a direct revoke plus a recovery-key signature (NotaryTools.sol:67-72,130-136)."
  claims: "f3776c677634c5cf7da113e131fc9b7d25b04b51cb7e1e247035f9aeed73ee5a"
- who: "CPerezz:lead-01a252b1.Fix4253, Claude Opus 5.5"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec/quorum confirm the 8-of-15 ECDSA gate; revoke (no signature, open sender) and recover (recovery-key signature, also open sender) confirm the Mechanism's corrected wording that the main key never signs its own replacement."
  claims: "1abeb582bc54e7223f14f80561673cc75e4951cceaa71352d40221668ef44e9c"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NotaryTools.sol:128-133 needs the stored recovery key's ECDSA signature and VerusNotarizer.sol:96 the stored main key; revokeWithMainAddress only marks revoked, so no direct call replaces the key."
  claims: "e19fc015598bc6d3d1437703e38df647e4073d48fdc4d5b0ee899f08867fb00c"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VerusNotarizer.sol:96,106 needs 8 of 15 main keys; setLatestData (Delegator.sol:88) is relayer-submitted, stores proofs (265) getProof returns (337) and imports read (401); bridge users lose."
  claims: "9da8f628c7bf517cfe592a6af1eda963ac0a0de3a91235b0c2d4e4143ed06135"
related: []
---

## What happens

This bridge records a notarization only with 8 of 15 notaries' ECDSA main-key signatures. If 8 of 15 main keys take real code, notarizations stop and bridge users waiting on one lose; they cannot make a notary vouch, and replacing a main key needs the recovery key's signature, not a direct call.

## Evidence

- [setLatestData](https://etherscan.io/address/0x9ce91aa0f6d1d316a9535a36951143bc141318b8#code), run in this contract's storage, recovers each notary signature and requires that notary's stored main key.
- A notary can [revoke its key](https://etherscan.io/address/0x133b35b7fc846f1a382c05899a52f48440f393cc#code) by a direct call, then set new keys only with a signature of its recovery key, which no direct call replaces.
- A passing call stores proof roots that [getProof](https://etherscan.io/address/0x9ce91aa0f6d1d316a9535a36951143bc141318b8#code) returns and [imports](https://etherscan.io/address/0x71518580f36feceffe0721f06ba4703218cd7f63#code) use.

## Reviewer notes

### Mechanism

The Delegator delegatecalls its logic; setLatestData calls contracts(4). VerusNotarizer.setLatestData recovers each signature with ecrecover, requires notaryAddressMapping[notary].main, and needs 8 of 15 signatures (notaries.length/2+1). Its entry is external and checks no sender: a relayer submits the signatures. A passing call stores bestForks[0] and proofs[height] (setNotarizationProofRoot), which SubmitImports reads and getProof returns; bridge users waiting on them depend on it. With 8 of 15 main keys unable to sign, notarizations stop and those users lose; they cannot make a notary vouch. NotaryTools (contracts(6)): revokeWithMainAddress marks the caller's notary revoked by msg.sender without a signature; recoverWithRecoveryAddress installs new keys on the stored recovery key's ECDSA signature; recoverWithMultiSig needs 8 valid notaries' recovery-key signatures. _checkAutoHalt halts imports above 3 revoked notaries; 2 are revoked. Amended text: recovery needs the recovery key's own signature (NotaryTools.sol 128-133) or 8 recovery-key signatures (164-169); the recovery key is the notary's own, so the notary could vouch and is not the loser. Bridge users lose and cannot make a notary vouch; replacing a main key needs a signature, not a direct call (only revoke at 67-78 is direct): unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or code-size path: setLatestData compares ecrecover only (VerusNotarizer.sol:96); NotaryTools recovers with ecrecover only (64).
- Ruled out: fixed gas: Solidity ecrecover calls forward all gas.
- Ruled out: keys already with code: all 15 notaries' main and recovery keys hold none.
- Ruled out: bridge halted: halt flags are 0.
- Who submits setLatestData: Delegator.sol:88 is external and VerusNotarizer.sol:49-50 checks no sender; a relayer submits the signatures.
- What waits on it: setNotarizationProofRoot stores proofs[height] (VerusNotarizer.sol:265) that getProof returns (337); SubmitImports.sol:401 reads bestForks[0] and Delegator.sol:60 submitImports uses it.
- Ruled out: activity: no NewNotarization log in blocks 26,419,000 to 26,438,999.
- Ruled out: sender gas limits: no replay in the dossier.
- Ruled out: direct call replacing a key: recoverWithRecoveryAddress needs the recovery key's signature (128-133) and recoverWithMultiSig 8 (164-169); revoke only marks revoked (67-78).
- Ruled out: upgrade path: owner() is zero.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed and rewritten from checks re-run.
- 2026-12-21: corrected after casparschwa's second reading on #4253
- 2026-12-23: #4942: unfixed third-party: recovery needs the recovery key's signature; no direct call replaces a main key.
- 2026-12-24: #4958 review: loser is bridge users when notarizations stop; the notary's recovery key is its own and could vouch; main-key replacement needs the recovery key's signature.
