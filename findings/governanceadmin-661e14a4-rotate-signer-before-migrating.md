---
id: governanceadmin-661e14a4-rotate-signer-before-migrating
format: 2
title: Ronin's governance admin drops governors whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once a governor's account takes real code; a proposal can replace its key before then.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  name: GovernanceAdmin
  project: ronin
  code: verified
  code_url: https://etherscan.io/address/0x661e14a43173191d65951fbf7285749f416cbc8c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pass a proposal calling functionDelegateCall(updateValidators) on the validator contract before a governor's
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  file: contracts/v0.8/extensions/governance/Governance.sol
  line: 274
  has: _signer = ECDSA.recover(_forDigest, _sig.v, _sig.r, _sig.s);
  says: each vote is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: recover2
  source: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  file: contracts/v0.8/extensions/governance/Governance.sol
  lines:
  - 328
  - 331
  has: _signer = ECDSA.recover(_forDigest, _sig.v, _sig.r, _sig.s);
  says: relayed votes are recovered with ECDSA the same way
  for:
  - evidence-1
- id: govweight
  source: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  file: contracts/v0.8/common/GovernanceAdmin.sol
  lines:
  - 361
  - 371
  has: IWeightedValidator.getGovernorWeight.selector, _governor
  says: the recovered signer's weight is read from the validator contract's governor weight
  for:
  - evidence-1
  - what
- id: minvote-src
  source: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  file: contracts/v0.8/common/GovernanceAdmin.sol
  lines:
  - 331
  - 341
  has: IQuorum.minimumVoteWeight.selector
  says: the minimum vote weight is read from the validator contract
  for:
  - notes
- id: quorum
  source: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  file: contracts/v0.8/extensions/governance/Governance.sol
  lines:
  - 232
  - 241
  has: if (_forVoteWeight >= _minimumForVoteWeight) {
  says: a proposal executes once the for weight reaches the minimum
  for:
  - what
- id: exec
  source: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  file: contracts/v0.8/library/Proposal.sol
  line: 75
  has: '_proposal.targets[i].call{ value: _proposal.values[i] }('
  says: an approved proposal calls each target with its calldata
  for:
  - what
- id: ecdsa-zero
  source: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: if (signer == address(0)) {
  says: an empty ecrecover result is rejected
  for:
  - evidence-3
  - justification
  - what
- id: ecdsa-revert
  source: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: a rejected recovery reverts the call
  for:
  - evidence-3
  - justification
  - what
- id: team
  source: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  file: contracts/v0.8/common/GovernanceAdmin.sol
  line: 62
  has: RONIN_GOVERNANCE_ADMIN
  says: the verified source names Ronin in its EIP-712 domain
  for:
  - project
  - what
- id: minvote
  call: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  fn: minimumVoteWeight()(uint256)
  is: '1260'
  says: a proposal needs governor vote weight 1,260
  for:
  - action
  - evidence-2
  - justification
  - what
- id: totalw
  call: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  fn: totalWeights()(uint256)
  is: '1800'
  says: the governors' total weight is 1,800
  for:
  - evidence-2
- id: nvals
  call: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  fn: totalValidators()(uint256)
  is: '18'
  says: the validator contract lists 18 validators
  for:
  - notes
- id: validators
  call: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  fn: getValidatorInfo()((address,address,uint256)[])
  is:
  - - '0x87ef0bc2ab6951792c01f615d9ce99a166c8489c'
    - '0xe880802580a1fbdef67ace39d1b21c5b2c74f059'
    - 100
  - - '0xd3b5a9a14effcda494fbb87d91c2f9b88987a12a'
    - '0xb251044819e95a6deb9502761721d0040291d7c1'
    - 100
  - - '0xd67ed84e06a970ce228073659b255c664cb0b12c'
    - '0x4d84e41b94f65ee15772fe124b930bb3ed4cf2a8'
    - 100
  - - '0x25333cd2741e48a692ea0dcc0655513e989691c9'
    - '0x6d623b138fcca660be0ee1cb36f17a9d107310bd'
    - 100
  - - '0x9d5d175c7d7dfdc7038420eb2725d4601a41b751'
    - '0x6ba0f914f3c9af612f3d645a42d3551409a3abdf'
    - 100
  - - '0x6e46924371d0e910769aabe0d867590deac20684'
    - '0xea172676e4105e92cc52dbf45fd93b274ec96676'
    - 100
  - - '0xe70cbf18114822c0e32c6b35d2478f02a8ac78a9'
    - '0xac4085f9696ae8365cd7aa1580764ea00ed1d196'
    - 100
  - - '0xee11d2016e9f2fae606b2f12986811f4abbe6215'
    - '0x77ab649caa7b4b673c9f2cf069900df48114d79d'
    - 100
  - - '0x210744c64eea863cf0f972e5aebc683b98fb1984'
    - '0x4620fb95eabdab4bf681d987e116e0aaef1adef2'
    - 100
  - - '0xd11d9842babd5209b9b1155e46f5878c989125b7'
    - '0x5832c3219c1da998e828e1a2406b73dbfc02a70c'
    - 100
  - - '0x52349003240770727900b06a3b3a90f5c0219ade'
    - '0x02201f9bfd2face1b9f9d30d776e77382213da1a'
    - 100
  - - '0x7ea6743aa1ded0e9322054e3d91654dbffeed2dc'
    - '0x3f29065b40353c7d823b5834e8ccff5cf1e539b2'
    - 100
  - - '0x81e6f09fb0a52182fc4f71f34a0920341b86792a'
    - '0x0edb20dd5fe4f2e6ac3f58f304ac071273893888'
    - 100
  - - '0xe07d7e56588a6fd860c5073c70a099658c060f3d'
    - '0xd5877c63744903a459ccba94c909cdaae90575f8'
    - 100
  - - '0x9b959d27840a31988410ee69991bcf0110d61f02'
    - '0xbacb04ea617b3e5eee0e3f6e8fcb5ba886b83958'
    - 100
  - - '0xfc3e31519b551bd594235dd0ef014375a87c4e21'
    - '0x60c4b72fc62b3e3a74e283aa9ba20d61dd4d8f1b'
    - 100
  - - '0x989625b23a4cc30cc3baa45127b58948fcba5036'
    - '0xa68166badfc75a15ee2f8a30a8230f8e1b8b4f82'
    - 100
  - - '0x32d619dc6188409cebbc52f921ab306f07db085b'
    - '0x58abcbcab52dee942491700cd0db67826bbaa8c6'
    - 100
  says: 18 governors, each weight 100, are registered
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sumgov
  call: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  fn: sumGovernorWeights(address[])(uint256)
  args:
  - - '0xe880802580a1fbdef67ace39d1b21c5b2c74f059'
    - '0xb251044819e95a6deb9502761721d0040291d7c1'
    - '0x4d84e41b94f65ee15772fe124b930bb3ed4cf2a8'
    - '0x6d623b138fcca660be0ee1cb36f17a9d107310bd'
    - '0x6ba0f914f3c9af612f3d645a42d3551409a3abdf'
    - '0xea172676e4105e92cc52dbf45fd93b274ec96676'
    - '0xac4085f9696ae8365cd7aa1580764ea00ed1d196'
    - '0x77ab649caa7b4b673c9f2cf069900df48114d79d'
    - '0x4620fb95eabdab4bf681d987e116e0aaef1adef2'
    - '0x5832c3219c1da998e828e1a2406b73dbfc02a70c'
    - '0x02201f9bfd2face1b9f9d30d776e77382213da1a'
    - '0x3f29065b40353c7d823b5834e8ccff5cf1e539b2'
    - '0x0edb20dd5fe4f2e6ac3f58f304ac071273893888'
    - '0xd5877c63744903a459ccba94c909cdaae90575f8'
    - '0xbacb04ea617b3e5eee0e3f6e8fcb5ba886b83958'
    - '0x60c4b72fc62b3e3a74e283aa9ba20d61dd4d8f1b'
    - '0xa68166badfc75a15ee2f8a30a8230f8e1b8b4f82'
    - '0x58abcbcab52dee942491700cd0db67826bbaa8c6'
  is: '1800'
  says: the 18 governors' weights sum to 1,800
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  fn: getThreshold()(uint256,uint256)
  is:
  - '70'
  - '100'
  says: the vote threshold is 70% of total weight
  for:
  - notes
- id: chk1200
  call: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  fn: checkThreshold(uint256)(bool)
  args:
  - '1200'
  is: false
  says: weight 1,200 does not pass the threshold
  for:
  - what
- id: chk1300
  call: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  fn: checkThreshold(uint256)(bool)
  args:
  - '1300'
  is: true
  says: weight 1,300 passes the threshold
  for:
  - notes
- id: admin
  storage: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000661e14a43173191d65951fbf7285749f416cbc8c'
  says: this contract is the validator contract's proxy admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl
  storage: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d5c2fb313f9536558c2f3bd6cf698e6295b3c3b1'
  says: the validator contract runs the code at 0xd5c2fb31
  for:
  - evidence-2
- id: upd-sel
  selector: '0xd5c2fb313f9536558c2f3bd6cf698e6295b3c3b1'
  fn: updateValidators((address,address,uint256)[])
  says: the validator code has updateValidators
  for:
  - action
  - evidence-2
  - justification
- id: add-sel
  selector: '0xd5c2fb313f9536558c2f3bd6cf698e6295b3c3b1'
  fn: addValidators((address,address,uint256)[])
  says: the validator code has addValidators
  for:
  - notes
- id: rm-sel
  selector: '0xd5c2fb313f9536558c2f3bd6cf698e6295b3c3b1'
  fn: removeValidators(address[])
  says: the validator code has removeValidators
  for:
  - notes
- id: rot-call
  call: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  data: '0x4bb5274a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a4e2e67d680000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000087ef0bc2ab6951792c01f615d9ce99a166c8489c0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000'
  from: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  is: 0x
  says: the admin replaces a governor through updateValidators at the block
  for:
  - action
  - evidence-2
  - justification
- id: rm-call
  call: '0x9ecbb8dbff5d32643fe308b399cef26d384875ba'
  data: '0x4bb5274a000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000641d40f0d80000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000087ef0bc2ab6951792c01f615d9ce99a166c8489c00000000000000000000000000000000000000000000000000000000'
  from: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  is: 0x
  says: the admin removes a validator through removeValidators at the block
  for:
  - notes
- id: round0
  call: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  fn: round(uint256)(uint256)
  args:
  - '0'
  is: '7'
  says: the contract has created 7 global proposal rounds
  for:
  - notes
- id: vote07
  call: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  fn: vote(uint256,uint256)(uint8,bytes32,uint256,uint256)
  args:
  - '0'
  - '7'
  is:
  - '2'
  - '0xcf1be5c40a8c5f9cee1984e11e8cd434c8c380229159a8176022f98279540f05'
  - '0'
  - '0'
  says: global proposal round 7 is executed
  for:
  - notes
- id: no1271
  bytecode: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the code
  for:
  - notes
- id: no1271old
  bytecode: '0x661e14a43173191d65951fbf7285749f416cbc8c'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for real code but keeps a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
- id: g01
  code: '0xe880802580a1fbdef67ace39d1b21c5b2c74f059'
  is: empty
  says: governor 0xe8808025 has no code at the block
  for:
  - notes
- id: g02
  code: '0xb251044819e95a6deb9502761721d0040291d7c1'
  is: empty
  says: governor 0xb2510448 has no code at the block
  for:
  - notes
- id: g03
  code: '0x4d84e41b94f65ee15772fe124b930bb3ed4cf2a8'
  is: empty
  says: governor 0x4d84e41b has no code at the block
  for:
  - notes
- id: g04
  code: '0x6d623b138fcca660be0ee1cb36f17a9d107310bd'
  is: empty
  says: governor 0x6d623b13 has no code at the block
  for:
  - notes
- id: g05
  code: '0x6ba0f914f3c9af612f3d645a42d3551409a3abdf'
  is: empty
  says: governor 0x6ba0f914 has no code at the block
  for:
  - notes
- id: g06
  code: '0xea172676e4105e92cc52dbf45fd93b274ec96676'
  is: empty
  says: governor 0xea172676 has no code at the block
  for:
  - notes
- id: g07
  code: '0xac4085f9696ae8365cd7aa1580764ea00ed1d196'
  is: empty
  says: governor 0xac4085f9 has no code at the block
  for:
  - notes
- id: g08
  code: '0x77ab649caa7b4b673c9f2cf069900df48114d79d'
  is: empty
  says: governor 0x77ab649c has no code at the block
  for:
  - notes
- id: g09
  code: '0x4620fb95eabdab4bf681d987e116e0aaef1adef2'
  is: empty
  says: governor 0x4620fb95 has no code at the block
  for:
  - notes
- id: g10
  code: '0x5832c3219c1da998e828e1a2406b73dbfc02a70c'
  is: empty
  says: governor 0x5832c321 has no code at the block
  for:
  - notes
- id: g11
  code: '0x02201f9bfd2face1b9f9d30d776e77382213da1a'
  is: empty
  says: governor 0x02201f9b has no code at the block
  for:
  - notes
- id: g12
  code: '0x3f29065b40353c7d823b5834e8ccff5cf1e539b2'
  is: empty
  says: governor 0x3f29065b has no code at the block
  for:
  - notes
- id: g13
  code: '0x0edb20dd5fe4f2e6ac3f58f304ac071273893888'
  is: empty
  says: governor 0x0edb20dd has no code at the block
  for:
  - notes
- id: g14
  code: '0xd5877c63744903a459ccba94c909cdaae90575f8'
  is: empty
  says: governor 0xd5877c63 has no code at the block
  for:
  - notes
- id: g15
  code: '0xbacb04ea617b3e5eee0e3f6e8fcb5ba886b83958'
  is: empty
  says: governor 0xbacb04ea has no code at the block
  for:
  - notes
- id: g16
  code: '0x60c4b72fc62b3e3a74e283aa9ba20d61dd4d8f1b'
  is: empty
  says: governor 0x60c4b72f has no code at the block
  for:
  - notes
- id: g17
  code: '0xa68166badfc75a15ee2f8a30a8230f8e1b8b4f82'
  is: empty
  says: governor 0xa68166ba has no code at the block
  for:
  - notes
- id: g18
  code: '0x58abcbcab52dee942491700cd0db67826bbaa8c6'
  is: empty
  says: governor 0x58abcbca has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-661e14a4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GovernanceAdmin 0x661e14a4 (Ronin): proposals are approved by ECDSA votes of 18 governors (100 each)
    stored in the validator contract it administers, 1,260 needed; a governor whose account takes real code cannot
    vote and six such leave 1,200, below quorum. All 18 governors are EOAs with no code at the block; a proposal
    can call functionDelegateCall(updateValidators) on the validator contract to replace them. INFORMATIONAL PQ-17
    migration notice. Refuter agreed; no corrections.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: ECDSA.recover at Governance.sol:274/328/331, weight from validator getGovernorWeight (GovernanceAdmin.sol:361), 18 governors \u00d7 100, min 1,260, six leaving 1,200 fails quorum, admin slot and updateValidators confirmed on node."
  claims: "768fac1b05023d74e3b14581136d639bb90fa2905ba1ce12d9eb9a57434efd2f"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: ECDSA.recover at Governance.sol:274/328/331, weight from validator getGovernorWeight (GovernanceAdmin.sol:361), 18 governors \u00d7 100, min 1,260, six leaving 1,200 fails quorum, admin slot and updateValidators confirmed on node."
  claims: "768fac1b05023d74e3b14581136d639bb90fa2905ba1ce12d9eb9a57434efd2f"
related: []
---

## What happens

Ronin's governance admin executes proposals approved by ECDSA votes of 18 governors (100 each) in the validator contract it administers; 1,260 needed. A governor whose account takes real code cannot vote; six such leave 1,200, below quorum, so no proposal passes. An EIP-7702 delegation still works.

## Evidence

- [castProposalBySignatures and relayProposal](https://etherscan.io/address/0x661e14a43173191d65951fbf7285749f416cbc8c#code) recover each governor vote with ECDSA and weight the signer by its governor weight in the validator contract.
- [The validator contract](https://etherscan.io/address/0x9ecbb8dbff5d32643fe308b399cef26d384875ba) has 18 governors at 100 weight, needs 1,260, and lets its admin, this contract, call functionDelegateCall(updateValidators) to replace one.
- [The ECDSA library](https://etherscan.io/address/0x661e14a43173191d65951fbf7285749f416cbc8c#code) reverts when ecrecover returns nothing, which EIP-8151 does for an account with real code.

## Reviewer notes

### Mechanism

castProposalBySignatures (GovernanceAdmin.sol 109-115), relayProposal (124-130) and their global variants pass votes to Governance._castVotesBySignatures (Governance.sol 255-296) or _relayVotesBySignatures (304-373). Each vote is recovered with ECDSA.recover (274, 276, 328, 331), signers must be ascending, and _getWeight(signer) (284) reads validatorContract.getGovernorWeight through GovernanceAdmin._getWeight (361-371) and the proxy's functionDelegateCall. _castVote (198-247) adds weight and executes at _minimumForVoteWeight (232-241), from validatorContract.minimumVoteWeight (331-341). At block 26,438,999 the validator contract 0x9ecb...875ba (implementation 0xd5c2fb...c3b1) has 18 governors of 100 weight, total 1,800, minimum 1,260 (70%); its EIP-1967 admin is this contract, and functionDelegateCall(updateValidators(...)) from it succeeds. ECDSA.tryRecover rejects an empty ecrecover result (ECDSA.sol 169-172) and reverts 'ECDSA: invalid signature' (27). Under EIP-8151 a governor with real code recovers to zero, so a vote list with it reverts and must omit it; six such leave 1,200, below 1,260. A 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither selector is in the code; the only signature checks are the four ECDSA.recover calls in Governance.sol (274, 276, 328, 331).
- Ruled out: a fixed gas amount: recovery uses ecrecover with all gas.
- Ruled out: a vote without signatures: propose only creates a round; votes come only from recovered signatures (Governance.sol 255-296, 304-373); the rest are views and onlySelfCall setters (GovernanceAdmin.sol 276-304).
- Ruled out: a fixed or upgrade-only signer set: the weights sit in the validator contract 0x9ecb...875ba (implementation 0xd5c2fb...c3b1), which has updateValidators, addValidators and removeValidators; its EIP-1967 admin is this contract, and functionDelegateCall(updateValidators(...)) succeeds.
- Ruled out: the old row's mechanism: grantRole, revokeRole and setValidatorContract do not replace the recovered signers; roles only gate relaying, and setValidatorContract is onlySelfCall; the signers are the validator contract's governors.
- Ruled out: a governor already affected: all 18 governor accounts have no code at the block; many have nonce 0.
- Ruled out: a dormant contract: round(0) is 7 and vote(0,7) is executed; the row records 0 calls in the 90 days to the block.
- Ruled out: a replay: none in the dossier; evidence is source and state reads.
- Ruled out: funds held: value.usd is 0 (0 ETH, no priced tokens); the service at stake is the validator contract with 18 registered governors.
- Ruled out: a different root issue: the signer is weighted by a stored governor weight replaceable with updateValidators, so this is a rotation notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
