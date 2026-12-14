---
id: multisigwalletv4-0af55121-rotate-signer-before-migrating
format: 2
title: 'MultiSigWalletV4: replace signers before their accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting and can no longer be replaced; rotate first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0af5512165975e76ee9425b0e3f3781bd17cad24'
  name: MultiSigWalletV4
  code: verified
  code_url: https://etherscan.io/address/0x85c0c08ec417d5f8476934eec7934a9f374da3b9#code
  proxy_of: '0x85c0c08ec417d5f8476934eec7934a9f374da3b9'
  copies: 14
  family: cac3f46693b8c61d40e0318d04b77c3c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Rotate each signer before its account takes any code; setSigner refuses a signer that already holds code.
evidence_level: source
checks:
- id: code-here
  code: '0x0af5512165975e76ee9425b0e3f3781bd17cad24'
  is: contract
  bytes: 45
  says: the address is a 45-byte EIP-1167 clone
  for:
  - notes
- id: target-in-code
  bytecode: '0x0af5512165975e76ee9425b0e3f3781bd17cad24'
  has: 85c0c08ec417d5f8476934eec7934a9f374da3b9
  says: the clone delegates to the wallet implementation read here
  for:
  - notes
- id: verify-body
  source: '0x85c0c08ec417d5f8476934eec7934a9f374da3b9'
  file: src/multisig/MultiSigWalletV4.sol
  lines:
  - 128
  - 129
  has: function verifySignatures(bytes32 transactionHash, uint8[] calldata v, bytes32[] calldata r, bytes32[] calldata
    s)
  says: verifySignatures is defined here
  for:
  - what
- id: recover
  source: '0x85c0c08ec417d5f8476934eec7934a9f374da3b9'
  file: src/multisig/MultiSigWalletV4.sol
  line: 133
  has: address signer = ecrecover(transactionHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: lookup
  source: '0x85c0c08ec417d5f8476934eec7934a9f374da3b9'
  file: src/multisig/MultiSigWalletV4.sol
  line: 134
  has: uint8 signaturesNeeded = signers[signer];
  says: the recovered address is looked up in the wallet's signer table
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x85c0c08ec417d5f8476934eec7934a9f374da3b9'
  file: src/multisig/MultiSigWalletV4.sol
  line: 153
  has: function setSigner(address signer, uint8 signaturesNeeded) external authorized {
  says: a signer can be replaced
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorized
  source: '0x85c0c08ec417d5f8476934eec7934a9f374da3b9'
  file: src/multisig/MultiSigWalletV4.sol
  lines:
  - 185
  - 187
  has: require(address(this) == msg.sender || signers[msg.sender] == 1, "not authorized");
  says: setSigner needs a caller with power 1
  for:
  - evidence-2
  - justification
- id: signers
  call: '0x0af5512165975e76ee9425b0e3f3781bd17cad24'
  fn: signerCount()(uint256)
  is: '4'
  says: four signers are set at this block
  for:
  - notes
- id: no-1271
  bytecode: '0x85c0c08ec417d5f8476934eec7934a9f374da3b9'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x85c0c08ec417d5f8476934eec7934a9f374da3b9'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: setter-guard
  source: '0x85c0c08ec417d5f8476934eec7934a9f374da3b9'
  file: src/multisig/MultiSigWalletV4.sol
  line: 173
  has: require(!Address.isContract(signer), "signer cannot be a contract");
  says: setSigner refuses any signer that holds code
  for:
  - action
  - what
- id: iscontract
  source: '0x85c0c08ec417d5f8476934eec7934a9f374da3b9'
  file: src/utils/Address.sol
  lines:
  - 25
  - 29
  has: function isContract(address account) internal view returns (bool) {
  says: a signer with any code, a delegation included, counts as a contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0af55121, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and action: the wallet refuses any signer address that holds code (_setSigner, line 173),
    so setSigner and both migrate calls revert ''signer cannot be a contract'' for a signer that has taken real
    code and for the two signers that already hold a 23-byte EIP-7702 delegation (0x4651e7..., 0x01dd57...); the
    card should say the replacement must happen before any code is set, that a signer with code can never be removed,
    and that those two must clear their delegations first.; justification: ''a  (the card was edited after this
    answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MultiSigWalletV4 (clone 0x0af55121 to 0x85c0c08e): verifySignatures (MultiSigWalletV4.sol line 128)
    recovers each signature with ecrecover (line 133) and reads the signer''s power (line 134); setSigner (line
    153) writes it and is gated by authorized (lines 185-187). PQ-17, INFORMATIONAL: a signer whose account takes
    real code stops counting, and setSigner refuses a signer that holds code (line 173), so the rotation must happen
    before any code is set. The refuter objected that the setter refuses code-holding signers (now stated with a
    source check), that a delegation still counts (the card says real code), and that the impact is liveness with
    one signer moving; fixed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "45122362ba46ab55c5e4262c1246810cbcb2cab12a1997423c146bf749c52c17"
related: []
---

## What happens

The wallet verifies signatures with ecrecover against its stored signers. A signer whose account takes real code stops counting, and setSigner refuses any signer that holds code. A signer that already holds code, a delegation included, can never be replaced.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x85c0c08ec417d5f8476934eec7934a9f374da3b9#code) recovers each signer with ecrecover and looks it up in the wallet's signer table.
- [setSigner](https://etherscan.io/address/0x85c0c08ec417d5f8476934eec7934a9f374da3b9#code) replaces a signer and needs only a caller with power 1.

## Reviewer notes

### Mechanism

verifySignatures (MultiSigWalletV4.sol line 128) recovers each signature with ecrecover (line 133) and reads the signer's stored power (line 134), reverting when it is zero or exceeds the number of signatures. setSigner (line 153) writes the signer's power and is gated by authorized (lines 185-187: the caller must be the wallet itself or a signer with power 1). The wallet has four signers at this block.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas; the scan records no constant gas.
- Ruled out: A stored signer compared with the recovered address: yes, and that is the signed path this card is about.
- Ruled out: A signature another party holds and the contract checks later: execute verifies the signatures in the same call.
- Ruled out: An ERC-1271 path: the implementation holds neither the current nor the legacy isValidSignature selector.
- Ruled out: A dead setter: setSigner is callable by any signer with power 1, and four signers are set at this block.
- Ruled out: A late replacement: setSigner refuses a signer that holds code (line 173), so a signer must rotate before any code is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
