---
id: consortium-dad58dfa-rotate-signer-before-migrating
format: 2
title: Lombard notary validators must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only validators moving to real code stop their signatures counting, and the current set can install
  new keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  name: Consortium
  label: 'deployed by Lombard: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code
  proxy_of: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  copies: 2
  family: 72ce8e73c6a831bc95d3f21d179fe2b8
  upgradeable: 'yes'
  admin: '0x1629ae77cc70daac95ec479caaea23ece77c67c5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1729
impact: liveness
action: Install a new validator set with setNextValidatorSet before any validator's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 207
  - 208
  has: .tryRecover(_payloadHash, 27, r, s);
  says: each validator's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 227
  - 229
  has: if (signer != validators[i]) {
  says: a signature whose recovered address is not the stored validator is skipped
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 239
  - 240
  has: revert NotEnoughSignatures();
  says: the proof reverts when the signed weight is below the set's threshold
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 91
  - 118
  has: checkProof(payloadHash, proof);
  says: setNextValidatorSet installs the next epoch's set only with a proof signed by the current set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initonce
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 66
  - 68
  has: revert ValSetAlreadySet();
  says: the owner's setInitialValidatorSet reverts once an epoch is set
  for:
  - what
- id: epoch
  call: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  fn: curEpoch()(uint256)
  is: 22
  says: the current epoch is 22
  for:
  - what
- id: valset
  call: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  fn: getValidatorSet(uint256)((address[],uint256[],uint256))
  args:
  - 22
  is:
  - - '0xf44925c34508ecd28605a41970f992907e12bce6'
    - '0x68f830fb84b7d10f130561d7decf22d00d0edb1a'
    - '0x4076832c496fbc4f2576f497ff9b697d114174d9'
    - '0xc7b87516f0d029f70b2027e3845a55eb8fdf0058'
    - '0x299ecf4b514e78313aa362794559e8ab1ae24f9d'
    - '0x725c9e107bc3696dd65e43fd8247ebc590dd8dea'
    - '0xe6dbf636a3233f065ba9fa0fe153a5ad4ce3b3b3'
    - '0x8770bedc9faeff7f08681f66108d2ed5f1f19fe0'
    - '0xf75896276f13fd92e3f824bf49d3cf90034e777b'
    - '0x3163dae4376e93d9caf227e4e2a56494ab16e8cd'
    - '0x484f56e434c91a5fae0273ba697564bb038a2478'
    - '0x35cb24c2d047763876d1e9c985041e5fb606b1f9'
    - '0x3b0f3c1f61171428cba9210b31b4f169ebce649f'
    - '0xfd2de0eb5801d343335ad89cd777b3ae1a1b96f5'
  - - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
  - 10
  says: epoch 22 has 14 validators of weight 1 and a threshold of 10
  for:
  - action
  - what
- id: admin
  storage: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001629ae77cc70daac95ec479caaea23ece77c67c5'
  says: the proxy's admin is the ProxyAdmin 0x1629ae77cc70daac95ec479caaea23ece77c67c5
  for:
  - what
- id: adminowner
  call: '0x1629ae77cc70daac95ec479caaea23ece77c67c5'
  fn: owner()(address)
  is: '0x055e84e7fe8955e2781010b866f10ef6e1e77e59'
  says: the ProxyAdmin's owner, which can upgrade the proxy
  for:
  - what
- id: ownercode
  code: '0x055e84e7fe8955e2781010b866f10ef6e1e77e59'
  is: contract
  says: the ProxyAdmin's owner is a contract, not a zero or dead address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-dad58dfa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification / breaks-by-itself: a real mint through this code (tx 0x14f852a8…) reverts under
    EIP-8151 alone with no validator migrating; the card must not say ''nothing breaks'', and a rated gas finding
    (PQ-18 sender limit, or PQ-14 if a fixed budget, undecided without a more-gas replay) is missing (the card was
    edited after this answer)'
- who: reader-57, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lombard Consortium: proofs need ECDSA signatures from 10 of 14 validators (epoch 22), no ERC-1271
    path; the current set can install new keys with setNextValidatorSet, otherwise the ProxyAdmin owner upgrades.
    Re-rated LOW to INFORMATIONAL, PQ-17. Refuter''s objection: LBTC mint 0x14f852a8 reverts under EIP-8151 with
    nobody migrating; that transaction is sent to LBTC 0x8236a870 at its sender''s gas limit, so it belongs to a
    gas row for LBTC (added from this address''s gas row), and the justification no longer says nothing breaks.
    Corrected by reader-57 and resubmitted; whose empty.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Consortium _checkProof tryRecover, skips mismatches, weight threshold (lines 165-242); setNextValidatorSet needs current set's proof"
  claims: "1d230e1c49955b95ad8719eac16c88bdf84e765fd928e5c44c8647b262ea40d3"
related: []
---

## What happens

A proof here needs valid ECDSA signatures from 10 of its 14 current validators. A validator whose account takes real code no longer counts; an EIP-7702 delegation keeps working. If five move unprepared, proofs and set changes fail until the proxy is upgraded.

## Evidence

- [checkProof](https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code) recovers each validator's signature with ECDSA, skips a mismatch and requires the set's weight threshold.
- [setNextValidatorSet](https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code) installs the next set only with a proof signed by the current one.

## Reviewer notes

### Mechanism

The proxy runs Consortium. _checkProof (lines 165-242) reads the current epoch's validator set, decodes one 64-byte signature per validator, recovers it with ECDSA.tryRecover with v=27 then v=28, skips it when the recovered address is not the stored validator (lines 216-229), adds that validator's weight otherwise, and reverts with NotEnoughSignatures below weightThreshold (line 239). At block 26,438,999 the epoch is 22 with 14 validators of weight 1 and a threshold of 10, so five validators that stop counting halt every proof. setNextValidatorSet (lines 91-118) installs epoch+1 only through checkProof, so it fails too once the quorum is lost. setInitialValidatorSet, the owner's path, reverts once an epoch is set (lines 66-68). What remains is an upgrade of the proxy by its ProxyAdmin 0x1629ae77cc70daac95ec479caaea23ece77c67c5, whose owner is the contract 0x055e84e7fe8955e2781010b866f10ef6e1e77e59.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for validators with code: _checkProof has none (lines 165-242), only ECDSA.tryRecover.
- Ruled out: an owner path that replaces the set directly: setInitialValidatorSet reverts once the epoch is not zero (lines 66-68), and the epoch is 22.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover, and the scanner found no constant gas.
- Ruled out: breaks by itself: replay 0x14f852a842ea010319cb0e734934fa1966e8efff989a1143f25ae7440f607200 fails under EIP-8151 alone, but it is a mint sent to the LBTC token 0x8236a87084f8b84306f72007f36f2618a5634494 at its sender's gas limit; that belongs to the token's card, not this notice. Replay 0x80bc6f9b… (batchMintWithFee on 0x9ece5fb1ab62d9075c4ec814b321e24d8ea021ac) passes under EIP-8151 and reverts with code at validator 0xf449…bce6; not cited, because the code at 0x9ece… was not read.
- Ruled out: a second copy of this code exists in the study's family; this card is this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
