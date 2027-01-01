---
id: zkmptvalidatorv2-8a75eea8-proof-verifier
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
  address: "0x8a75eea8a994a6e9885e6354941f2e53adb1c998"
  name: "ZKMptValidatorV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a75eea8a994a6e9885e6354941f2e53adb1c998#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
  source: "0x8a75eea8a994a6e9885e6354941f2e53adb1c998"
  file: "contracts/mpt/ZKMptValidatorV2.sol"
  line: 27
  has: "require(verifyProof(proofData.a, proofData.b, proofData.c, compressInput), \"invalid zkProof\");"
  says: "validateMPT requires the Groth16 proof to verify"
  for: [what, evidence-1]
- id: receipt
  source: "0x8a75eea8a994a6e9885e6354941f2e53adb1c998"
  file: "contracts/mpt/ZKMptValidatorV2.sol"
  line: 29
  has: "receipt = Receipt(parsedInput.receiptHash, parsedInput.logHash);"
  says: "it returns the receipt and log hashes the proof covers"
  for: [what, evidence-1]
- id: pairing
  source: "0x8a75eea8a994a6e9885e6354941f2e53adb1c998"
  file: "contracts/mpt/MptVerifier.sol"
  line: 135
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: "the proof check ends in the BN254 pairing precompile 0x08"
  for: [what, evidence-1]
- id: configured
  call: "0x58ad3a43cd7a0b1adb70814f3602f049c48ac3f8"
  fn: "zkMptValidator()(address)"
  is: "0x8a75eea8a994a6e9885e6354941f2e53adb1c998"
  says: "the oracle uses this validator"
  for: [what, evidence-2]
- id: oracle-verify
  source: "0x789d52c12d56f4ff5aaa1ef6495b19049e2fd434"
  file: "contracts/oracle/ZkBridgeOracleV2.sol"
  lines: [117, 118]
  has: "IZKMptValidator.Receipt memory receipt = zkMptValidator.validateMPT(_zkMptProof); if (keccak256(_encodedPayload) != receipt.logsHash) revert InvalidZkMptProof();"
  says: "the oracle's verify accepts a payload whose hash the proof returns"
  for: [what, evidence-2]
- id: to-uln
  source: "0x789d52c12d56f4ff5aaa1ef6495b19049e2fd434"
  file: "contracts/oracle/ZkBridgeOracleV2.sol"
  line: 151
  has: "IReceiveUlnE2(receiverLib).verify(_packetHeader, _payloadHash, uint64(blockConfirmation));"
  says: "then verifies the packet in LayerZero's receive library"
  for: [what, evidence-2, justification]
- id: setter
  source: "0x789d52c12d56f4ff5aaa1ef6495b19049e2fd434"
  file: "contracts/oracle/ZkBridgeOracleV2.sol"
  line: 305
  has: "function setZKMptValidator(address _newZkMptValidator) external onlyOwner {"
  says: "the oracle's owner can set another validator"
  for: [justification, action]
- id: owner
  call: "0x58ad3a43cd7a0b1adb70814f3602f049c48ac3f8"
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
  tx: "0xeb73c8abfe4effd647fd626ca9817a44b146a28349d9553688fd84383fe3cacb"
  to: "0x58ad3a43cd7a0b1adb70814f3602f049c48ac3f8"
  ok: true
  says: "a transferOwnership sent to the oracle on 2024-03-13, the latest transaction Blockscout lists to it"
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
  note: "tools/verify_card.py, another model, from --prepare: validateMPT requires a BN254 Groth16 proof (ZKMptValidatorV2.sol 27, pairing at 135); oracle 0x58ad3a43 names it, matches the log hash and calls the receive library's verify (117-118, 151)"
  claims: "41dabf7d40ce0e42b33a544edc90346c785e2cc3378c1f4bcb7189446d505964"
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMPT (ZKMptValidatorV2 21-30) requires a Groth16 proof on 0x08 (MptVerifier 135); node: oracle 0x58ad3a43 names it, verify (115-118) passes to the ULN (151); 3-of-n Safe can reset (305)"
  claims: "710da4253171d9487fe86990f09b0bc792f2697283fc7118f6db1619b1b5dc70"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Oracle's setZKMptValidator (onlyOwner) is held by a 3-of-5 Safe (I read 5 owners); verify() is open to anyone, so a forged Groth16 proof delivers a false packet: a verifier-kind setting, MEDIUM."
  claims: "c9881d0bd1900c329158953aac7290d0cc5efdca3b351382fa6ce569637899ff"
- who: "skylenet:T-01a2d0ac-e35f-7212-a29c-975703bc4d71, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-ran at block 26,588,000: validateMPT needs a BN254 Groth16 proof, the oracle names it and verifies in the receive library, its Safe owner sets validators; balance 0, whose empty"
  claims: "bde83589aa2ed2e585fa7991ad19e56c12f95b7ca39aa204e50c61562623e725"
related: []
---

## What happens

This validator checks Groth16 proofs over BN254 that a receipt and log sit in a source-chain block. A zkBridge oracle uses it before passing packets to LayerZero's receive library. With the setup's trapdoor a quantum computer proves a receipt that never happened.

## Evidence

- In the [verified source](https://sourcify.dev/server/repo-ui/1/0x8a75eea8a994a6e9885e6354941f2e53adb1c998), validateMPT requires a Groth16 proof (pairing precompile 0x08) and returns the receipt and log hashes it proves.
- The [oracle](https://etherscan.io/address/0x58ad3a43cd7a0b1adb70814f3602f049c48ac3f8) names it as its validator; its verify checks the proof, then verifies the packet in LayerZero's receive library.

## Reviewer notes

### Mechanism

validateMPT (ZKMptValidatorV2.sol 21-30) decodes a Groth16 proof and four inputs, hashes the inputs into one and requires verifyProof (MptVerifier, pairing at 135). The zkBridge oracle 0x58ad3a43 (implementation 0x789d52c1) set it as its validator at block 19,095,135; verify (115-118) requires the proven log hash to equal the payload hash, then _verify checks the block with the updater and calls the receive library's verify (151). A forged proof delivers a false packet. The owner, a 3-of-5 Gnosis Safe, can set another validator with setZKMptValidator (305): MEDIUM, because a validator with post-quantum proofs has to be built first.

### Checks

- eth_getCode at block 26,588,000: 5,238 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x8a75eea8a994a6e9885e6354941f2e53adb1c998: verified, name ZKMptValidatorV2
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Oracle configuration and owner at block 26,588,000; source lines from the verified validator (Sourcify) and oracle implementation; the owner's getThreshold() at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; the latest transaction Blockscout lists to the oracle is a
  transferOwnership of 2024-03-13 (block 19,423,136), but applications reach an oracle through internal calls, which
  that list does not show, so which applications still name it stays open. MEDIUM unchanged.
- 2026-12-09: re-rated MEDIUM -> LOW by CPerezz:01a257f1 (step 3: one known operator, the oracle's owner Safe,
  changes a setting; the lead's ruling on #666).

### Questions

- Which applications still name this oracle, and what they hold: one validateMPT call was traced, at block 19,333,497.
- 2026-12-26: LOW to MEDIUM: a setting that can only name a contract nobody has built yet isn't a fix (the owner's census session, 2026-12-26, #209).
- 2026-12-31: `whose` emptied: the contract holds nothing (#209).
