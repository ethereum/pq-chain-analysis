---
id: seizkmtvalidator-35db80b4-proof-verifier
format: 2
title: "zkBridge Sei validator accepts Groth16 proofs a quantum computer forges"
status: candidate
severity: MEDIUM
justification: 'The oracle''s Safe can switch validators, but only to one that checks post-quantum proofs, which must be built first.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x35db80b4331930c4a636b62d30cd14df71d49cea"
  name: "SeiZkMtValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x35db80b4331930c4a636b62d30cd14df71d49cea#code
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
action: "Build hash-based Sei receipt proofs and have the oracle's owner Safe set the new validator with setZkValidator."
evidence_level: source
checks:
- id: verify
  source: "0x35db80b4331930c4a636b62d30cd14df71d49cea"
  file: "contracts/validator/SeiZkMtValidator.sol"
  line: 25
  has: "this.verifyProof(proofData.proof, compressInput);"
  says: "verifyTx requires the Groth16 proof to verify"
  for: [what, evidence-1]
- id: receipt
  source: "0x35db80b4331930c4a636b62d30cd14df71d49cea"
  file: "contracts/validator/SeiZkMtValidator.sol"
  line: 26
  has: "receipt = Receipt(parsedInput.receiptHash, keccak256(_parseLog(proofData.log)));"
  says: "it returns the receipt hash and log the proof covers"
  for: [what, evidence-1]
- id: pairing
  source: "0x35db80b4331930c4a636b62d30cd14df71d49cea"
  file: "contracts/validator/verifier/SeiZkMtVerifier.sol"
  line: 512
  has: "success := staticcall(gas(), PRECOMPILE_VERIFY, f, 0x300, f, 0x20)"
  says: "the proof check is a pairing call"
  for: [what, evidence-1]
- id: precompile
  source: "0x35db80b4331930c4a636b62d30cd14df71d49cea"
  file: "contracts/validator/verifier/SeiZkMtVerifier.sol"
  line: 27
  has: "uint256 constant PRECOMPILE_VERIFY = 0x08;"
  says: "that call goes to the BN254 pairing precompile 0x08"
  for: [what, evidence-1]
- id: configured
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "getZkValidator(uint32)(address)"
  args: [30280]
  is: "0x35db80b4331930c4a636b62d30cd14df71d49cea"
  says: "the oracle uses this validator for LayerZero endpoint 30280 (Sei)"
  for: [what, evidence-2]
- id: oracle-verify
  source: "0xdff54e8d2b31a197dc5859739e7177aa31fc3390"
  file: "contracts/oracle/ZkBridgeOracleV2.sol"
  lines: [179, 180]
  has: "IZkValidator.Receipt memory receipt = validator.verifyTx(_zkProof); if (keccak256(_encodedPayload) != receipt.logsHash) revert InvalidZkProof();"
  says: "the oracle's verify accepts a payload whose hash the proof returns"
  for: [what, evidence-2]
- id: to-uln
  source: "0xdff54e8d2b31a197dc5859739e7177aa31fc3390"
  file: "contracts/oracle/ZkBridgeOracleV2.sol"
  line: 233
  has: "IReceiveUlnE2(receiverLib).verify(_packetHeader, _payloadHash, uint64(blockConfirmation));"
  says: "then verifies the packet in LayerZero's receive library"
  for: [what, evidence-2, justification]
- id: setter
  source: "0xdff54e8d2b31a197dc5859739e7177aa31fc3390"
  file: "contracts/oracle/ZkBridgeOracleV2.sol"
  line: 424
  has: "function setZkValidator(uint32 _eid, address _newZkValidator) external onlyOwner {"
  says: "the oracle's owner can set another validator"
  for: [justification, action]
- id: owner
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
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
- id: oracle-live
  tx: "0x3e39a32835f54b15756a07faa66f35c8427effc382897472b51834a334116a13"
  to: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  ok: true
  says: "the oracle took a verifyByTx call as recently as block 26,259,865"
  for: [notes]
- id: still-configured
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "getZkValidator(uint32)(address)"
  args: [30280]
  is: "0x35db80b4331930c4a636b62d30cd14df71d49cea"
  says: "the oracle's Sei mapping is unchanged at the block"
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
  note: "tools/verify_card.py, another model, from --prepare: verifyTx (SeiZkMtValidator 17-27) checks a Groth16 proof on 0x08 (verifier 27, 512); node: oracle maps eid 30280 here, verify (175-190) passes it to the ULN (233), owner Safe can reset"
  claims: "8ade729bce58b576598ded96f5ca05b9edd17171072e89012a8ba1294d56a3c7"
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyTx (SeiZkMtValidator.sol:17-27) needs a Groth16 proof on pairing 0x08; the oracle maps eid 30280 to it, verify (175-190) then calls the receive library (233)"
  claims: "d2061cbb7afca72bc6438ce06a41601eb3d3a6c3a60ff56b772b184ed2153224"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validator is the oracle's Sei verifier (configured, verifyTx pairing); oracle owner Safe sets setZkValidator and holds 3 of 5 (I read 5 owners): a setting naming a verifier kind, MEDIUM."
  claims: "2dc05d58be71b20d84478f529e65db6d5dddd0ae8438d3751e55af36d2b43408"
- who: "skylenet:T-01a2d0ac-e35f-7212-a29c-975703bc4d71, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-ran at block 26,588,000: verifyTx needs a BN254 Groth16 proof (pairing 0x08), the oracle maps Sei to it, a 3-of-n Safe sets validators; balance 0, whose empty"
  claims: "12a647e0c091a6c9020368a8dfe2799d5320d162828e8f693df499e94beea091"
related: []
---

## What happens

This validator checks Groth16 proofs over BN254 that a log sits in a Sei block's receipts. A zkBridge oracle uses it for Sei messages and then passes the packet to LayerZero's receive library. With the setup's trapdoor a quantum computer proves a log Sei never emitted.

## Evidence

- In the [verified source](https://etherscan.io/address/0x35db80b4331930c4a636b62d30cd14df71d49cea#code), verifyTx checks a Groth16 proof (pairing precompile 0x08) and returns the receipt and log hashes it proves.
- The [oracle](https://etherscan.io/address/0x8ddf05f9a5c488b4973897e278b58895bf87cb24) names this contract as its Sei validator; its verify then hands the packet to LayerZero's receive library.

## Reviewer notes

### Mechanism

verifyTx (SeiZkMtValidator.sol 17-27) decodes a gnark Groth16 proof, checks the log against the proof's log hash, compresses the four inputs into one and calls verifyProof (SeiZkMtVerifier 476-512, precompile 0x08 at 27). The zkBridge oracle 0x8ddf05f9 (implementation 0xdff54e8d) picks it for endpoint 30280 (getZkValidator); verify (175-190) needs the payload hash to equal the proven log hash, then _verify checks the block with the Sei block updater and calls the receive library's verify (233), which lets the packet be delivered. A forged proof of a log in a block the updater accepted delivers a false message; the Sei block verifier has its own card. The owner, a 3-of-5 Gnosis Safe, can swap the validator with setZkValidator (424): MEDIUM, because a validator with post-quantum proofs has to be built first.

### Checks

- eth_getCode at block 26,588,000: 6,698 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x35db80b4331930c4a636b62d30cd14df71d49cea: verified, name SeiZkMtValidator
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Oracle configuration and owner at block 26,588,000; source lines from the verified validator and oracle implementation; the owner's getThreshold() at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; the oracle's Sei mapping is unchanged and the oracle itself took
  a call 45 days before the block, so it is not abandoned; a narrow window did not turn up a Sei-specific call, so
  which applications still receive Sei messages, and what they hold, stays open.
- 2026-12-09: re-rated MEDIUM -> LOW by CPerezz:01a257f1 (step 3: one known operator, the oracle's owner Safe,
  changes a setting; the lead's ruling on #666).

### Questions

- Which applications still receive Sei messages through this oracle, and what they hold: not settleable without a
  wide log scan this task's rules forbid.
- 2026-12-26: LOW to MEDIUM: a setting that can only name a contract nobody has built yet isn't a fix (the owner's census session, 2026-12-26, #209).
- 2026-12-31: `whose` emptied: the contract holds nothing (#209).
