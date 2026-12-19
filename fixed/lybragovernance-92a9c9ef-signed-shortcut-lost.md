---
id: lybragovernance-92a9c9ef-signed-shortcut-lost
format: 2
title: Lybra Governance voters whose accounts take real code lose the signed vote
status: confirmed
severity: INFORMATIONAL
justification: The signed vote stops once a voter's account takes real code; calling castVote directly still casts
  the same vote.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  name: LybraGovernance
  code: verified
  code_url: https://etherscan.io/address/0x92a9c9efabb7d36ca10743db0fb89cc18c329b87#code
  copies: 4
  family: baf4e7075feaed416b68b4b982b5aff8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell esLBR holders whose accounts take real code to call castVote directly; the signed vote path stops for
  them.
evidence_level: source
checks:
- id: code
  code: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  is: contract
  bytes: 16500
  says: the address has 16,500 bytes of contract code at the block
  for:
  - notes
- id: impl-slot
  storage: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: admin-slot
  storage: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  is: '0'
  says: the governor holds 0 wei of ETH at the block
  for:
  - notes
- id: name
  call: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  fn: name()(string)
  is: Lybra Governance
  says: name() returns Lybra Governance
  for:
  - what
- id: eslbr
  call: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  fn: esLBR()(address)
  is: '0x73b1988a3336208e55275C52faC7F5d3A7DFb89f'
  says: the esLBR token the governor reads votes from is 0x73b1...b89f
  for:
  - what
- id: timelock
  call: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  fn: GovernanceTimelock()(address)
  is: '0xff199C94507c5090c003179BfDf9Bf81416647db'
  says: the timelock stored in the governor is 0xff19...47db
  for:
  - notes
- id: dao-role
  call: '0xff199c94507c5090c003179bfdf9bf81416647db'
  fn: checkOnlyRole(bytes32,address)(bool)
  args:
  - '0xd0a4ad96d49edb1c33461cebc6fb2609190f32c904e3c3f5877edb4488dee91e'
  - '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  is: true
  says: the timelock answers checkOnlyRole for its DAO role true for this governor
  for:
  - notes
- id: sig1
  source: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 496
  - 509
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter from an ECDSA signature and counts that voter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig2
  source: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 515
  - 541
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig recovers the voter the same way
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin, with no gas limit set in code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: invalid
  source: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 140
  - 142
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is rejected as an invalid signature
  for:
  - evidence-3
  - what
- id: throw
  source: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature when recovery returns no address'
  for:
  - evidence-3
  - what
- id: recover-throws
  source: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 151
  - 155
  has: _throwError(error);
  says: recover throws the InvalidSignature error instead of returning an address
  for:
  - notes
- id: sig-call
  call: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  args:
  - 0
  - 0
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: 'castVoteBySig is reachable and rejects a bad signature with ECDSA: invalid signature'
  for:
  - what
- id: sig2-call
  call: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  fn: castVoteWithReasonAndParamsBySig(uint256,uint8,string,bytes,uint8,bytes32,bytes32)
  args:
  - 0
  - 0
  - ''
  - 0x
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: castVoteWithReasonAndParamsBySig is reachable and rejects a bad signature too
  for:
  - notes
- id: weight
  source: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  file: contracts/lybra/governance/LybraGovernance.sol
  lines:
  - 110
  - 113
  has: return esLBR.getPastVotes(account, timepoint);
  says: voting weight is the voter's esLBR past votes at the snapshot
  for:
  - evidence-1
  - what
- id: direct
  source: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 463
  - 465
  has: address voter = _msgSender();
  says: castVote takes the caller as the voter with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-cast
  source: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 565
  - 576
  has: uint256 weight = _getVotes(account, proposal.voteStart, params);
  says: castVote counts the voter's weight through the same _castVote path
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  call: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  fn: castVote(uint256,uint8)
  args:
  - 0
  - 0
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Governor: unknown proposal id'
  says: castVote is reachable and acts on the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-3
- id: no-1271-legacy
  selector: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 isValidSignature(bytes,bytes) selector
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x92a9c9efabb7d36ca10743db0fb89cc18c329b87'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-92a9c9ef, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lybra Governance BySig votes recover with ECDSA; direct castVote remains; re-rated PQ-19 INFORMATIONAL
    with a new card.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: Both BySig vote functions recover with ECDSA and direct castVote remains; checks and source support the card."
  claims: "93c242fc26859bc5fffbcdb6f3c3254987bd75d81d70e7907387be08c3f5f7e5"
related: []
---

## What happens

Lybra Governance lets esLBR holders vote. Its two BySig vote functions recover the voter with ECDSA; a voter whose account takes real code loses both signed paths (ecrecover returns nothing for real code; an EIP-7702 delegation still recovers). castVote from the account still casts the same vote.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x92a9c9efabb7d36ca10743db0fb89cc18c329b87#code) recovers the voter with ECDSA and counts that voter's esLBR votes; [castVoteWithReasonAndParamsBySig](https://etherscan.io/address/0x92a9c9efabb7d36ca10743db0fb89cc18c329b87#code) does the same.
- [castVote](https://etherscan.io/address/0x92a9c9efabb7d36ca10743db0fb89cc18c329b87#code) uses msg.sender as the voter and counts the same weight, so a holder whose account has real code can still vote by calling it.
- [The verified code](https://etherscan.io/address/0x92a9c9efabb7d36ca10743db0fb89cc18c329b87#code) recovers with the ecrecover builtin and reverts on a failed recovery; it has no ERC-1271 path.

## Reviewer notes

### Mechanism

LybraGovernance (contracts/lybra/governance/LybraGovernance.sol line 9) inherits GovernorTimelockControl (OpenZeppelin Governor 4.9). castVoteBySig (Governor.sol lines 496-510) and castVoteWithReasonAndParamsBySig (lines 515-542) hash the EIP-712 ballot, call ECDSA.recover(hash, v, r, s) and pass the recovered address to _castVote as the voter. ECDSA.tryRecover (ECDSA.sol lines 124-145) calls the ecrecover builtin at line 139; a zero result is InvalidSignature (lines 140-142) and recover reverts 'ECDSA: invalid signature' (line 27). Under EIP-8151 the precompile returns nothing when the recovered account has real code, so both signed vote functions revert for that voter; an EIP-7702 delegation still recovers. _castVote (Governor.sol lines 565-585) requires an Active proposal and reads weight = _getVotes(account, voteStart, params); LybraGovernance._getVotes (lines 110-113) returns esLBR.getPastVotes(account, timepoint). castVote, castVoteWithReason and castVoteWithReasonAndParams (Governor.sol lines 463-491) use _msgSender() as the voter and call the same _castVote, so the same vote stays open by direct call. At block 26,438,999 name() is 'Lybra Governance', esLBR() is 0x73b1...b89f, GovernanceTimelock() is 0xff19...47db, and the timelock answers checkOnlyRole for its DAO role true for this governor.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code; both BySig functions only call ECDSA.recover.
- Ruled out: Fixed gas: the only recovery is the Solidity ecrecover builtin at ECDSA.sol line 139; no low-level call to 0x01 and no gas cap (not PQ-14).
- Ruled out: Re-checked later: the signature is recovered and the vote counted in the same call (Governor.sol lines 503-509, 524-541); not PQ-15.
- Ruled out: Direct path: castVote (Governor.sol lines 463-465) uses _msgSender() and calls the same _castVote; a call from an arbitrary address reverts 'Governor: unknown proposal id'.
- Ruled out: Path live: castVoteBySig and castVoteWithReasonAndParamsBySig reach the signature check with a dummy signature, reverting 'ECDSA: invalid signature'; no pause or disable function exists.
- Ruled out: Not a proxy: no upgradeTo selector.
- Ruled out: State: name() 'Lybra Governance', esLBR() 0x73b1...b89f, GovernanceTimelock() 0xff19...47db, timelock checkOnlyRole(DAO) true.
- Ruled out: Copies: 4 addresses run this code; this card states this address's state only.
- Ruled out: EIP-8151 still recovers an EIP-7702 delegation; only accounts that take real code lose the signed paths.
- Ruled out: No replay or transaction exists in the dossier for this contract.
- Ruled out: The governor holds 0 wei of ETH; no funds are at stake through votes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
