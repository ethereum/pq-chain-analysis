---
id: zkmptvalidator-9c8bc864-proof-verifier
format: 2
title: "zkBridge receipt validator accepts Groth16 proofs a quantum computer forges"
status: candidate
severity: MEDIUM
justification: 'The oracle''s Safe can switch validators, but only to one that checks post-quantum proofs, which must be built first.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9c8bc8647ce2d885307c4e7588cff622a542febe"
  name: "ZKMptValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9c8bc8647ce2d885307c4e7588cff622a542febe#code
  proxy_of: "0x5f4923281c74c5f37aa67a75e03f839eab5b0445"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe16d201ca134345601631d327a971a3741646b0d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Build hash-based receipt proofs and have the oracle's owner Safe set the new validator with setZKMptValidator."
evidence_level: source
checks:
- id: verify
  source: "0x5f4923281c74c5f37aa67a75e03f839eab5b0445"
  file: "contracts/mpt/ZKMptValidator.sol"
  line: 32
  has: "require(verifyProof(proofData.a, proofData.b, proofData.c, compressInput), \"invalid zkProof\");"
  says: "validateMPT requires the Groth16 proof to verify"
  for: [what, evidence-1]
- id: receipt
  source: "0x5f4923281c74c5f37aa67a75e03f839eab5b0445"
  file: "contracts/mpt/ZKMptValidator.sol"
  line: 34
  has: "receipt = Receipt(parsedInput.receiptHash, parsedInput.logHash);"
  says: "it returns the receipt and log hashes the proof covers"
  for: [what, evidence-1]
- id: pairing
  source: "0x5f4923281c74c5f37aa67a75e03f839eab5b0445"
  file: "contracts/mpt/ZKMptVerifier.sol"
  line: 135
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: "the proof check ends in the BN254 pairing precompile 0x08"
  for: [what, evidence-1]
- id: configured
  call: "0xe014fe8c4d5c23edb7ac4011f226e869ac7ef5cc"
  fn: "zkMptValidator()(address)"
  is: "0x9c8bc8647ce2d885307c4e7588cff622a542febe"
  says: "the oracle uses this validator"
  for: [what, evidence-2]
- id: oracle-use
  source: "0x161d3815a175a566ac12c7b4ba4d53c3a3181af4"
  file: "contracts/oracle/ZkBridgeOracle.sol"
  lines: [70, 71]
  has: "IZKMptValidator.Receipt memory receipt = zkMptValidator.validateMPT(zkMptProof); _updateHash("
  says: "updateFpHash records the hashes the proof returns"
  for: [what, evidence-2]
- id: to-uln
  source: "0x161d3815a175a566ac12c7b4ba4d53c3a3181af4"
  file: "contracts/oracle/ZkBridgeOracle.sol"
  line: 129
  has: "ILayerZeroUltraLightNodeV2(uln).updateHash(_sourceChainId, _lookupHash, blockConfirmation, _blockData);"
  says: "and hands them to LayerZero's ultra-light node"
  for: [what, evidence-2, justification]
- id: setter
  source: "0x161d3815a175a566ac12c7b4ba4d53c3a3181af4"
  file: "contracts/oracle/ZkBridgeOracle.sol"
  line: 209
  has: "function setZKMptValidator(address _zkMptValidator) external onlyOwner {"
  says: "the oracle's owner can set another validator"
  for: [justification, action]
- id: owner
  call: "0xe014fe8c4d5c23edb7ac4011f226e869ac7ef5cc"
  fn: "owner()(address)"
  is: "0xa926f089e07a9fd7a1a9438b1bb801963807a6d7"
  says: "the oracle's owner"
  for: [justification, action]
- id: owner-code
  code: "0xa926f089e07a9fd7a1a9438b1bb801963807a6d7"
  is: "contract"
  says: "the owner is a contract, not a single key"
  for: [justification, action]
- id: owner-threshold
  call: "0xa926f089e07a9fd7a1a9438b1bb801963807a6d7"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Gnosis Safe requiring 3 of its signers"
  for: [justification, action]
- id: oracle-last-tx
  tx: "0x6c105455f5b0e7da1c119281cc091bb6273ceeaeec30aeadaae4962a9b6eef2d"
  to: "0xe014fe8c4d5c23edb7ac4011f226e869ac7ef5cc"
  ok: true
  says: "a fee setting sent to the oracle on 2024-05-12, the latest transaction Blockscout lists to it"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMPT requires a BN254 Groth16 proof (ZKMptValidator.sol 32, pairing at 135); oracle 0xe014fe8c names it and passes the proven hashes to the ULN (ZkBridgeOracle.sol 70-71, 129)"
  claims: "a8f7bdf7f457008602df95ef7763cf0f3a69fb16b5abbe79403893f364328739"
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMPT (ZKMptValidator 26-35) requires a Groth16 proof on 0x08 (verifier 135); node: oracle 0xe014fe8c uses it in updateFpHash (68-71) to the ULN (129); owner 3-of-n Safe can reset (209)"
  claims: "7df04c9e76eae302b4a0d214d93d8e31781e31301f0b330293c346c5cf585d78"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Oracle's setZKMptValidator (onlyOwner) is held by a 3-of-5 Safe (I read 5 owners); updateFpHash is open to anyone, so a forged Groth16 proof records a false receipt: a verifier-kind setting, MEDIUM."
  claims: "ee33e81eb99ed1302ecd3e32426044d84ea7e2023f749a6e97a7e6b7a4554309"
- who: "skylenet:T-01a2d0ac-e35f-7212-a29c-975703bc4d71, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-ran at block 26,588,000: validateMPT needs a BN254 Groth16 proof, the oracle records its hashes for the ULN, its Safe owner sets validators; balance 0, whose empty"
  claims: "2912227de2b2de56d7ff15c7058fc0f2e2405daf6e31f7c63e08e4a763c45125"
related: []
---

## What happens

This validator checks Groth16 proofs over BN254 that a receipt and log sit in a source-chain block. A zkBridge oracle records the proven hashes for LayerZero's ultra-light node. With the setup's trapdoor a quantum computer proves a receipt that never happened.

## Evidence

- In the [verified source](https://etherscan.io/address/0x5f4923281c74c5f37aa67a75e03f839eab5b0445#code), validateMPT requires a Groth16 proof (pairing precompile 0x08) and returns the receipt and log hashes it proves.
- The [oracle](https://etherscan.io/address/0xe014fe8c4d5c23edb7ac4011f226e869ac7ef5cc) uses this validator in updateFpHash and passes the proven hashes to LayerZero's ultra-light node.

## Reviewer notes

### Mechanism

validateMPT (ZKMptValidator.sol 26-35) decodes a Groth16 proof and four inputs, hashes the inputs into one and requires verifyProof (ZKMptVerifier, pairing at 135). The zkBridge oracle 0xe014fe8c (implementation 0x161d3815) calls it in updateFpHash and batchUpdateFpHash (68-84) and calls the ultra-light node's updateHash (129) with the proven receipt and log hashes, which LayerZero applications then accept. A forged proof records a false receipt. The oracle's owner, a 3-of-5 Gnosis Safe, can swap the validator with setZKMptValidator (209): MEDIUM, because a validator with post-quantum proofs has to be built first.

### Checks

- eth_getCode at block 26,588,000: 2,214 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x5f4923281c74c5f37aa67a75e03f839eab5b0445
- EIP-1967 admin slot at block 26,588,000: 0xe16d201ca134345601631d327a971a3741646b0d
- Sourcify/Blockscout for 0x9c8bc8647ce2d885307c4e7588cff622a542febe: verified, name OptimizedTransparentUpgradeableProxy
- Sourcify/Blockscout for 0x5f4923281c74c5f37aa67a75e03f839eab5b0445: verified, name ZKMptValidator
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Oracle configuration and owner at block 26,588,000; source lines from the verified implementations; the owner's getThreshold() at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; the latest transaction Blockscout lists to the oracle is a fee
  setting of 2024-05-12 (block 19,852,458), but applications reach an oracle through the endpoint's internal calls,
  which that list does not show, so which applications still name it stays open. MEDIUM unchanged.
- 2026-12-09: re-rated MEDIUM -> LOW by CPerezz:01a257f1 (step 3: one known operator, the oracle's owner Safe,
  changes a setting; the lead's ruling on #666).

### Questions

- Which LayerZero applications still name this oracle, and what they hold: its last proof traced is from February 2024.
- 2026-12-26: LOW to MEDIUM: a setting that can only name a contract nobody has built yet isn't a fix (the owner's census session, 2026-12-26, #209).
- 2026-12-31: `whose` emptied: the contract holds nothing (#209).
