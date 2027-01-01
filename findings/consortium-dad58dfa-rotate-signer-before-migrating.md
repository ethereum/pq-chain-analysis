---
id: consortium-dad58dfa-rotate-signer-before-migrating
format: 2
title: "Lombard users' transfers lock if five of 14 notary validators take real code"
status: confirmed
severity: HIGH
justification: "If five validators take real code, Lombard's transfers in flight lock, unless a live timelock upgrades this check first."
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
impact: funds-locked
unfixed: third-party
action: "Install a new validator set with setNextValidatorSet before any validator's account takes real code."
evidence_level: source
checks:
- id: reader
  call: "0x964677f337d6528d659b1892d0045b8b27183fc0"
  fn: "consortium()(address)"
  is: "0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4"
  says: "Lombard's mailbox asks this contract"
  for:
  - what
  - justification
  - notes
- id: reader-tx
  tx: "0xfea6458a3da83f48fdacf2be8ed57347679c6714fae4715abc60870bfcac78fe"
  ok: true
  says: "a real delivery in block 26,438,878 asked this contract through the mailbox"
  for:
  - what
  - notes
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
- id: setter
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 91
  - 107
  has: 'checkProof(payloadHash, proof);'
  says: 'setNextValidatorSet installs the next set only after checkProof passes on the current set''s signatures'
  for:
  - notes
- id: open-submit
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 84
  - 87
  has: ') public view override {'
  says: 'checkProof has no caller check: anyone may submit a proof'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
related: []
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
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkProof and setNextValidatorSet take any caller (Consortium.sol:84-118); epoch 22 has 14 validators, threshold 10; setInitialValidatorSet is closed (66-68)"
  claims: "16f8df59d487419d4fc205d626adfa8e9b1733be51a2fe0c583e504e4f45a5bd"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkProof needs 10 of 14 validators' weight; five with code leave 9, setNextValidatorSet needs the same proof, setInitialValidatorSet is closed at epoch 22, and only the ProxyAdmin upgrade remains."
  claims: "6ad9c26dbe9ca24df9a97d9329da6e0a2375f11809612fc75d5055386ddcd012"
---

## What happens

Lombard's mailbox delivers users' cross-chain transfers only when this contract accepts signatures from 10 of its 14 validators. If five take real code, no proof passes, not even one for a new set: transfers in flight are stuck, and users can't make a validator vouch. Only an upgrade helps.

## Evidence

- [checkProof](https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code) recovers each validator's signature with ECDSA, skips a mismatch and requires the set's weight threshold.
- [setNextValidatorSet](https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code) installs the next set only with a proof signed by the current one.

## Reviewer notes

### Mechanism

The proxy runs Consortium. _checkProof (lines 165-242) reads the current epoch's validator set, decodes one 64-byte signature per validator, recovers it with ECDSA.tryRecover with v=27 then v=28, skips it when the recovered address is not the stored validator (lines 216-229), adds that validator's weight otherwise, and reverts with NotEnoughSignatures below weightThreshold (line 239). At block 26,438,999 the epoch is 22 with 14 validators of weight 1 and a threshold of 10, so five validators that stop counting halt every proof. setNextValidatorSet (lines 91-118) installs epoch+1 only through checkProof, so it fails too once the quorum is lost. setInitialValidatorSet, the owner's path, reverts once an epoch is set (lines 66-68). What remains is an upgrade of the proxy by its ProxyAdmin 0x1629ae77cc70daac95ec479caaea23ece77c67c5, whose owner is the contract 0x055e84e7fe8955e2781010b866f10ef6e1e77e59. Amended text: checkProof takes any caller (open-submit); the validator's code never runs there to vouch, and only setNextValidatorSet (setter) or a ProxyAdmin upgrade (admin) replaces the set.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): the readers were found in the internal calls of blocks 26,420,000 to 26,438,999: Lombard's mailbox 0x964677f3 (59 calls) and the token adapters 0xb0f70c0b (9) and 0x1de9fcfe (2), which mint or deliver only after checkProof. The mailbox and this contract can be upgraded by the owner 0x055e84e7; the adapters' owner can name another consortium.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for validators with code: _checkProof has none (lines 165-242), only ECDSA.tryRecover.
- Ruled out: an owner path that replaces the set directly: setInitialValidatorSet reverts once the epoch is not zero (lines 66-68), and the epoch is 22.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
