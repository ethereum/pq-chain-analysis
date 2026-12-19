---
id: qxmpproofofreserve-3aab376f-fixed-signer
format: 2
title: Reserve proofs stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the one signer, fixed in code with no setter, moves its account to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2'
  name: QXMPProofOfReserve
  code: verified
  code_url: https://etherscan.io/address/0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a reserve contract whose signer can be replaced before moving the signer account, also the owner,
  to real code.
evidence_level: source
checks:
- id: const
  source: '0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2'
  file: contracts/QXMPProofOfReserve.sol
  line: 17
  has: address public constant QXMP_ORACLE_SIGNER = 0xaD00eb5dC02E56d628d68AbD144B8c223A6Cf1Ef;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: index
  source: '0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2'
  file: contracts/QXMPProofOfReserve.sol
  lines:
  - 68
  - 75
  has: if (signerAddress == QXMP_ORACLE_SIGNER) {
  says: only the constant signer is authorised; any other recovered address reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: the data package signer is recovered with plain ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: submit
  source: '0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2'
  file: contracts/QXMPProofOfReserve.sol
  lines:
  - 91
  - 93
  has: uint256 oracleValue = getOracleNumericValueFromTxMsg(dataFeedId);
  says: the owner-only submitProof reads the signed oracle value
  for:
  - evidence-2
  - what
- id: regupdate
  source: '0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2'
  file: contracts/QXMPProofOfReserve.sol
  line: 113
  has: registry.updateAssetValue(assetCode, oracleValue);
  says: the signed value is written to the registry
  for:
  - evidence-2
- id: owner
  call: '0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2'
  fn: owner()(address)
  is: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  says: the owner is the same account as the fixed signer
  for:
  - action
  - what
  - whose
- id: signercode
  code: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  is: empty
  says: the signer account has no code at the block, so it signs today
  for:
  - action
  - what
- id: nonce
  nonce: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  min: 649
  says: the signer and owner key has sent transactions, so it is live
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: assets
  call: '0x8950cdc51f9dd3faeaa60d8ce794c697f32beaf5'
  fn: getAssetCount()(uint256)
  is: 0
  says: the registry holds no asset yet, so no proof has been recorded
  for:
  - what
- id: regowner
  call: '0x8950cdc51f9dd3faeaa60d8ce794c697f32beaf5'
  fn: owner()(address)
  is: '0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2'
  says: the registry this contract writes to is owned by this contract
  for:
  - what
- id: registry
  call: '0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2'
  fn: registry()(address)
  is: '0x8950cdc51f9dd3faeaa60d8ce794c697f32beaf5'
  says: the registry this contract writes proofs to
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-3aab376f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QXMPProofOfReserve: submitProof accepts only RedStone data signed by the constant QXMP_ORACLE_SIGNER
    0xad00...f1ef (also the owner, no code, live), plain ecrecover, no ERC-1271, not upgradeable. The registry it
    owns holds no asset yet. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed (it noted
    registerAsset sets a first value unsigned, which changes nothing here); no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: QXMPProofOfReserve: submitProof accepts only RedStone data signed by the constant QXMP_ORACLE_SIGNER 0xad00...f1ef (also the owner, no code, live), plain ecrecover, no ERC-1271, not upgradeable. Th..."
  claims: "aa7301c5f2c8937f1bb8d29e3e9587ad207fd518b996a95440e017cc7ddc9229"
related: []
---

## What happens

The owner records asset reserve values here only with oracle data signed by one key fixed in the code, the owner's own. If that account takes real code, no proof is accepted again; a delegation keeps working. No asset is registered yet.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2#code) accepts only the constant QXMP_ORACLE_SIGNER and reverts for any other address.
- [submitProof](https://etherscan.io/address/0x3aab376f68b6a4ecbc40c52766a30b2f573ba7d2#code) reads the signed value, recovered with ecrecover, and writes it to the registry.

## Reviewer notes

### Mechanism

submitProof (onlyOwner, lines 91-116) calls getOracleNumericValueFromTxMsg, which in RedstoneConsumerBase (lines 235-239) recovers each data package signer with SignatureLib.recoverSignerAddress (plain ecrecover, line 25) and passes it to getAuthorisedSignerIndex. The override (lines 68-75) returns 0 only for the constant QXMP_ORACLE_SIGNER 0xad00...f1ef and reverts otherwise; the threshold is 1 (line 81-83). There is no setter for the signer and the contract is not upgradeable. The signer is also owner() at the block, an account with no code and nonce 649. The proof is then written to registry 0x8950cdc51f9dd3faeaa60d8ce794c697f32beaf5 through updateAssetValue; that registry's owner is this contract and it holds 0 assets (getAssetCount), so no proof has been recorded yet; the owner can still register assets and start using it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the verified sources contain no isValidSignature and no code-size check.
- Ruled out: a direct path to set a value without a signature: the registry's updateAssetValue is onlyOwner and its owner is this contract, which calls it only from submitProof (line 113).
- Ruled out: a fixed gas amount: recovery is a plain Solidity ecrecover call, which forwards all gas.
- Ruled out: copies: the dossier lists none; no proxies point here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
