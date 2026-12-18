---
id: staking-8a4b4c2a-rotate-signer-before-migrating
format: 2
title: Celer staking validators must replace signers before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code makes the check revert; each validator can replace its signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  name: Staking
  project: celer-network
  label: 'deployed by Celer Network: Deployer 2'
  code: verified
  code_url: https://etherscan.io/address/0x8a4b4c2acadeaa7206df96f00052e41d74a015ce#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf380166f8490f24af32bf47d1aa217fba62b6575'
value:
  usd: 74
  whose: users
  basis: held
activity:
  txs_90d: 353
impact: liveness
action: Have each validator replace its signer with updateValidatorSigner before that signer's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  line: 451
  has: address signer = hash.recover(_sigs[i]);
  says: each signature is recovered with ECDSA, with no ERC-1271 step
  for:
  - evidence-1
  - justification
  - what
- id: map
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  line: 454
  has: dt.Validator storage validator = validators[signerVals[signer]];
  says: the recovered address is looked up in signerVals, which maps a signer to its validator
  for:
  - evidence-1
  - what
- id: bonded-only
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  lines:
  - 455
  - 456
  has: if (validator.status != dt.ValidatorStatus.Bonded) {
  says: only a bonded validator's tokens count toward the quorum
  for:
  - evidence-1
- id: quorum-sum
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  lines:
  - 458
  - 461
  has: if (signedTokens >= quorum) {
  says: the signatures that check must add up to the quorum before the call returns true
  for:
  - evidence-1
  - what
- id: quorum-calc
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  lines:
  - 484
  - 486
  has: return (bondedTokens * 2) / 3 + 1;
  says: the quorum is two thirds of the bonded tokens plus one
  for:
  - evidence-1
  - what
- id: quorum-revert
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  line: 463
  has: revert("Quorum not reached");
  says: a set of signatures that does not reach the quorum reverts
  for:
  - what
- id: slash
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  lines:
  - 327
  - 329
  has: verifySignatures(abi.encodePacked(domain, _slashRequest), _sigs);
  says: every slash checks the validator signatures over the request before it changes anything
  for:
  - what
- id: verifysigs
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  lines:
  - 471
  - 478
  has: require(verifySignatures(_msg, _sigs), "Failed to verify sigs");
  says: the public verifySigs that other contracts call runs the same check and reverts without it
  for:
  - notes
- id: ecdsa-zero
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 107
  - 108
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns no address is rejected, so the call reverts
  for:
  - justification
  - what
- id: init-signer
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  line: 113
  has: validator.signer = _signer;
  says: a validator's signer is stored when the validator is initialized
  for:
  - notes
- id: update
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  lines:
  - 128
  - 142
  has: function updateValidatorSigner(address _signer) external {
  says: a validator replaces its signer with an external call that no owner, timelock or pause gates
  for:
  - action
  - evidence-2
  - justification
- id: update-self
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  line: 129
  has: address valAddr = msg.sender;
  says: the caller is the validator itself, so its own key makes the change
  for:
  - action
  - evidence-2
  - justification
- id: update-old
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  line: 137
  has: delete signerVals[validator.signer];
  says: the old signer is removed from the mapping, so its signatures stop counting
  for:
  - evidence-2
- id: update-new
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  line: 139
  has: signerVals[_signer] = valAddr;
  says: the new signer is mapped to the validator
  for:
  - evidence-2
- id: celr
  call: '0x4f9254c83eb525f9fcf346490bbb3ed28a81c667'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  is: 1815477098573034780670139869
  says: the contract holds the staked CELR of its delegators
  for:
  - what
  - whose
- id: delegate
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  line: 225
  has: CELER_TOKEN.safeTransferFrom(delAddr, address(this), _tokens);
  says: a delegation transfers the delegator's own tokens into the contract
  for:
  - what
  - whose
- id: undelegate-pay
  source: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  file: contracts/Staking.sol
  line: 288
  has: CELER_TOKEN.safeTransfer(delAddr, tokens);
  says: an undelegation pays the tokens back to the delegator
  for:
  - whose
- id: paused
  call: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: bonded-tokens
  call: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  fn: bondedTokens()(uint256)
  is: 1521818142504638666400122309
  says: the bonded stake at the block
  for:
  - what
- id: bonded-num
  call: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  fn: getBondedValidatorNum()(uint256)
  is: 12
  says: twelve validators are bonded
  for:
  - what
- id: quorum
  call: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  fn: getQuorumTokens()(uint256)
  is: 1014545428336425777600081540
  says: the quorum the signatures must reach at the block
  for:
  - what
- id: validator
  call: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  fn: isBondedValidator(address)(bool)
  args:
  - '0xdb7c849CFcE1463C0D5a10aDD73052EB618093A3'
  is: true
  says: the validator of one of the signers is bonded, so it can call the setter
  for:
  - action
- id: signer-55f4
  call: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  fn: signerVals(address)(address)
  args:
  - '0x55f4a1bfc655cf55ed325f2338a1dee84f754df2'
  is: '0xdb7c849CFcE1463C0D5a10aDD73052EB618093A3'
  says: a signer maps to its bonded validator at the block
  for:
  - notes
- id: signer-9a66
  call: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  fn: signerVals(address)(address)
  args:
  - '0x9a66644084108a1bc23a9ccd50d6d63e53098db6'
  is: '0x07365cABA325f01389ED5A868276755b28839691'
  says: a second signer maps to its bonded validator at the block
  for:
  - notes
- id: signer-bfa2
  call: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  fn: signerVals(address)(address)
  args:
  - '0xbfa2f68bf9ad60dc3cfb1cef04730eb7fa251424'
  is: '0x002C487d5Cf82bCF1D8182092B9aD27c9278de43'
  says: a third signer maps to its bonded validator at the block
  for:
  - notes
- id: signer-eoa
  code: '0x55f4a1bfc655cf55ed325f2338a1dee84f754df2'
  is: empty
  bytes: 0
  says: the signer is an account with no code, so it signs with a plain ECDSA key
  for:
  - action
- id: signer-eoa-2
  code: '0x9a66644084108a1bc23a9ccd50d6d63e53098db6'
  is: empty
  bytes: 0
  says: the second signer is an account with no code
  for:
  - notes
- id: signer-eoa-3
  code: '0xbfa2f68bf9ad60dc3cfb1cef04730eb7fa251424'
  is: empty
  bytes: 0
  says: the third signer is an account with no code
  for:
  - notes
- id: livecall
  call: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  data: '0x8a74d5fe000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000413e0adb077be2714d3d78c6b62cedd6653dc77bbc6b4a4bdb7cb8dd47c607df570a14a7c2123fec61664cf998627514a1187a207ddbb412092e7aa62be06c643ff9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000003a0000000000000000000000000000000000000000000000000000000000000042000000000000000000000000000000000000000000000000000000000000004a00000000000000000000000000000000000000000000000000000000000000520000000000000000000000000000000000000000000000000000000000000004182204afab97d74bfd92a99ecafe79a8a9f340138ca928408450a7643f0475ea062051d873e0213d83f0727bd3bb466d44746227d07582c08285ac863e3c438171c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004110124b525aef28c4eab5e4ff30193678325dda4f6d207017a416c7b39b7e991e28a2386a97a4a7faf0824b8750748dfd2635ef4bbdd7dcd597337af63e2c2fe81c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a45992762cff3acf4b6bb7bfcb22feb3deac10ffa116ff6a427143e3190e317d5f12d4cb58fd77ffc62fe0c89e82a725b689aff251e13b625bad082f6cc066c11b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412a29f4a445f5ff0307cd6bfe2967149add72a1f282ad470df75535262c774f752c7994e5a07a454327a81f1d358a8b40d39d1065e147ed88c03b7d9b2b20c2621c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ba90828bba75072523bd006016554e09223af4b96bbf2f88f76d43c59df08f754b64cee19c85309da699958f1b89784e799e43355f4fe645a88d3b9089bd5ac51b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418e319e4bfa9be8f2e45b952b1146713d590d12fb963de7fa50d38f8a4b1f49510a98cc2f88fa4faa80c8d16b64b50c48aa901f07b11f3e812b5579a6509ee3cb1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004185bf3fb277cc4beb44dfa5fae06ef4d8e91719861cebc665c0fe13291f63e66151fffb73cb9dc994c85ea31572e44cbce199cad5a98d4b97fc9b0dc8e22a76321c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041300887c69ce19e3ce25a041d271bc0254a0818dab0aaedb6f1147b75ec10e930770a5a36283c5f2ee1f55fe51bb0f88137f8de7afe06e3f9baf03c4f2943766f1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414f0022c9e81f33ff72603bf02c591afc30c31a04f16644d084b353ee93fafc2c3034664c08efd616a0546ddd7f08d2de499fe0ca9adfda859074e9613ca084041c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the message and nine signatures of a real reward claim pass the check at the block
  for:
  - evidence-3
- id: tx
  tx: '0xb498b602aa1802631ab68d4ae53337e9692600fa503abfa6d0863159e8e94d76'
  to: '0xb01fd7bc0b3c433e313bf92dac09ff3942212b42'
  ok: true
  says: the claim that carried those signatures succeeded
  for:
  - evidence-3
- id: reward
  source: '0xb01fd7bc0b3c433e313bf92dac09ff3942212b42'
  file: contracts/StakingReward.sol
  lines:
  - 33
  - 34
  has: staking.verifySignatures(abi.encodePacked(domain, _rewardRequest), _sigs);
  says: the reward contract gates every claim on this contract's signature check
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 check (0x1626ba7e) is absent from the runtime code
  for:
  - notes
- id: no-1271-legacy
  selector: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 check (0x20c13b0b) is absent too
  for:
  - notes
- id: no-1271-56
  bytecode: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  has: 0b135d3f
  absent: true
  says: the 0x0b135d3f form of the contract-signature check is absent as well
  for:
  - notes
- id: gas-forwarded
  bytecode: '0x8a4b4c2acadeaa7206df96f00052e41d74a015ce'
  has: 5afa
  says: the single call to the recovery precompile forwards all gas; the code fixes no amount
  for:
  - notes
- id: team
  ref: https://github.com/celer-network/sgn-v2-networks/blob/c6f3797ee38a6995757ef62a4c76cd4a1b856116/sgn-3/sgn.toml#L18
  says: Celer's own network config names this address its staking contract
  for:
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: validator-eoa
  code: '0xdb7c849cfce1463c0d5a10add73052eb618093a3'
  is: empty
  bytes: 0
  says: the validator that calls the setter is an account with no code, so its key can send the call
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a4b4c2a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Staking (Celer), verified, not a proxy, holds 0.041 ETH and the delegators'' 1.815e27 CELR. verifySignatures
    (Staking.sol 445-464) recovers each signature with ECDSA.recover, maps it through signerVals to a bonded validator,
    and needs two thirds of the bonded tokens plus one; updateValidatorSigner (128-142) lets the validator replace
    its own signer, and the old signer then maps to zero and is skipped. A signer whose account takes real code
    recovers nothing and the whole check reverts, so a validator must rotate its signer before that account takes
    real code. PQ-17, INFORMATIONAL, liveness: the signature is checked in the same call that uses it (slash, and
    StakingReward''s claimReward), and a validator can void an outstanding signature by rotating without migrating,
    so PQ-15 does not apply. Live: not paused, 12 bonded validators, quorum 1.0145e27 against 1.5218e27 bonded,
    and the nine signatures of a real claim still return true at the block. project celer-network from Celer''s
    own sgn-v2-networks config. The dossier''s only replay 0x8826c8f4 is StakingReward''s 230,539 gas limit running
    out, a separate PQ-18 row, and is not in the published replay record, so the card does not cite it. Refuter
    re-read the quorum, the setter, the replay''s gas limit, the PQ-15 alternative and every absence, and agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures recovers each signer with ECDSA.recover and maps it to a bonded validator whose tokens must reach two thirds plus one (Staking.sol 451-463), while updateValidatorSigner lets the validator replace its own signer (137-139), so a signer whose account takes real code stops counting until it rotates."
  claims: "75bbdb526425b075e31fd63de3b2aa4512cf3752615a1b1c2f63b1c26ed429f8"
related: []
---

## What happens

Staking holds the bonded CELR stake and checks the signatures that gate slashes and rewards. A signer whose account takes real code recovers nothing, so a request carrying it reverts. With a third of the bonded stake unable to sign, no request passes; an EIP-7702 delegation still works.

## Evidence

- [Staking](https://etherscan.io/address/0x8a4b4c2acadeaa7206df96f00052e41d74a015ce#code) recovers every signature with ECDSA, maps the signer to its validator and needs two thirds of the bonded tokens plus one.
- [updateValidatorSigner](https://etherscan.io/address/0x8a4b4c2acadeaa7206df96f00052e41d74a015ce#code) lets a validator replace its own signer and drops the old signer from the mapping.
- [A reward claim](https://etherscan.io/tx/0xb498b602aa1802631ab68d4ae53337e9692600fa503abfa6d0863159e8e94d76) carried nine signatures that still pass this check at the block, so the signed path is in use.

## Reviewer notes

### Mechanism

verifySignatures (Staking.sol 445-464) hashes the message and recovers each signer with ECDSA.recover (451). signerVals[signer] gives the validator (454); only a Bonded validator's tokens count (455-458), and the sum must reach getQuorumTokens() = bondedTokens * 2 / 3 + 1 (459, 484-486), else the call reverts with Quorum not reached (463). slash (327-329), the public verifySignatures that StakingReward's claimReward calls, and verifySigs (471-478) all run it. ECDSA.recover rejects a zero address (ECDSA.sol 107-108); under EIP-8151 an account with real code recovers nothing, so one such signature reverts the whole check. The signer is stored at initializeValidator (113) and replaced by updateValidatorSigner (128-142), called by the validator itself (129): it deletes signerVals of the old signer (137) and maps the new one (139). No owner or governance function writes a validator's signer. At the block the contract is not paused, 12 validators are bonded with 1.52e27 CELR against a quorum of 1.01e27, and a real reward claim's nine signatures still return true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verifySignatures only recovers with ECDSA (451), and the 0x1626ba7e, 0x20c13b0b and 0x0b135d3f contract-signature selectors are absent from the runtime code.
- Ruled out: a fixed gas amount on the way to the recovery: the runtime code has one GAS STATICCALL site, for the precompile, and fixes no amount, so this is not a fixed-gas finding.
- Ruled out: the sender-gas-limits issue: the study's only failing replay (0x8826c8f4785a9989cc438a9131e44f84fac1c0f17ce9829e5adfd26dc8d53571) is a claimReward sent to StakingReward 0xb01fd7bc, whose own gas limit runs out under EIP-8151; that row is StakingReward's, not this contract's.
- Ruled out: a signature another party already relied on: a validator can already void its signature on any pending request by replacing its signer (137), so migrating adds nothing and this is a notice.
- Ruled out: a direct path that slashes without signatures: slash is the only state-changing function that calls verifySignatures (327-329), and no owner or governance function writes a validator's signer.
- Ruled out: the path being closed or dormant: paused is false, 12 validators are bonded with 1.52e27 CELR against a quorum of 1.01e27, and a real reward claim's nine signatures still return true at the block.
- Ruled out: signers already refused today: the three signers the study saw in the window are accounts with no code, and their signatures pass at the block.
- Ruled out: another address running this code: the study's family holds this one address.
- Ruled out: the quantum exposure of the same signer set: that is a different root issue, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
