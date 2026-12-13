---
id: breviseigen-0328635b-operator-bls-bn254
format: 2
title: "Brevis service manager trusts BN254 operator signatures quantum can forge"
status: confirmed
severity: MEDIUM
justification: "Forged keys let anyone mark a request verified, which Brevis's request contract then attests; an upgrade fixes it."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0328635ba5ff28476118595234b5b7236b906c0b"
  name: "BrevisEigen"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0328635ba5ff28476118595234b5b7236b906c0b#code
  proxy_of: "0x86a7de47f1d44627d3b91baa76c52c61cab9a455"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2c11c33fe5122ed698bb443e769df367fcb54cbd"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the check to a post-quantum aggregate signature and have operators register post-quantum keys."
evidence_level: source
checks:
- id: call
  source: '0x86a7de47f1d44627d3b91baa76c52c61cab9a455'
  file: src/BrevisEigen.sol
  line: 47
  has: checkSignatures(
  says: verifyRequest checks the operators' aggregate BLS signature with checkSignatures
  for:
  - what
  - evidence-1
  - notes
- id: gate
  source: '0x86a7de47f1d44627d3b91baa76c52c61cab9a455'
  file: src/BrevisEigen.sol
  line: 41
  has: ') external {'
  says: "the function has no modifier, so anyone may submit a signed result"
  for:
  - notes
- id: record
  source: '0x86a7de47f1d44627d3b91baa76c52c61cab9a455'
  file: src/BrevisEigen.sol
  line: 57
  has: records[reqid] = true;
  says: after the check, it records the result
  for:
  - what
  - evidence-1
  - notes
- id: pairing
  source: '0x86a7de47f1d44627d3b91baa76c52c61cab9a455'
  file: src/libraries/BN254.sol
  line: 218
  has: staticcall(sub(gas(), 2000), 8
  says: the check ends in the BN254 pairing precompile (address 8)
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0x0328635ba5ff28476118595234b5b7236b906c0b'
  fn: owner()(address)
  is: '0x9ad3a3ca7d6b14e830de247c8ca3fad9d4c9d88c'
  says: the contract owner
  for:
  - notes
- id: rc
  call: '0x0328635ba5ff28476118595234b5b7236b906c0b'
  fn: registryCoordinator()(address)
  is: '0x8b83b9808de79d5eee97417bb14f82c41bccd6f0'
  says: the operators' BLS keys and stakes come from this RegistryCoordinator
  for:
  - notes
- id: proxy-admin-owner
  call: '0x2c11c33fe5122ed698bb443e769df367fcb54cbd'
  fn: owner()(address)
  is: '0x9ad3a3ca7d6b14e830de247c8ca3fad9d4c9d88c'
  says: the proxy admin's owner, who can upgrade the implementation and with it the signature check
  for:
  - notes
  - action
- id: admin-owner-key
  code: '0x9ad3a3ca7d6b14e830de247c8ca3fad9d4c9d88c'
  is: empty
  says: the proxy admin's owner is a plain key at the block
  for:
  - notes
- id: consumer
  call: '0x63a825add2129410628a8561ddd059646fb49ab0'
  fn: brevisEigen()(address)
  is: '0x0328635ba5ff28476118595234b5b7236b906c0b'
  says: Brevis's request contract reads its verification records from this service manager
  for:
  - what
  - evidence-3
  - justification
- id: consumer-impl
  storage: '0x63a825add2129410628a8561ddd059646fb49ab0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036d4b89b679d4b5dd79666002f54cfa3a5b3e571'
  says: the request contract's implementation at the block
  for:
  - notes
- id: consumer-check
  source: '0x36d4b89b679d4b5dd79666002f54cfa3a5b3e571'
  file: contracts/core/BrevisRequest.sol
  line: 220
  has: brevisEigen.mustVerified(_requestIds);
  says: fulfillOpRequests, open to anyone, accepts a request once this service manager has recorded it as verified
  for:
  - what
  - evidence-3
  - notes
- id: consumer-submit
  source: '0x36d4b89b679d4b5dd79666002f54cfa3a5b3e571'
  file: contracts/core/BrevisRequest.sol
  line: 228
  has: brevisProof.submitOpResult(reqId);
  says: it then stores the request's result in the proof contract that Brevis apps read
  for:
  - notes
- id: no-challenge
  source: '0x36d4b89b679d4b5dd79666002f54cfa3a5b3e571'
  file: contracts/core/BrevisRequest.sol
  line: 243
  has: revert("not implemented");
  says: the functions that would dispute an attested result revert
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyRequest stores records after checkSignatures (BN254 pairing); BrevisRequest's brevisEigen() is this address and fulfillOpRequests (line 220) acts on mustVerified"
  claims: "b827f7ec83d7c29814c62f8b19d45b440136ac7c3a64349740ff090979aaea8c"
related: []
---

## What happens

This Brevis service manager marks a coprocessor request as verified by its operators after checking their aggregate BLS signature on BN254 with a pairing. Operator BLS public keys are on chain, so a quantum attacker derives the secret keys and marks any request verified.

## Evidence

- [verifyRequest](https://etherscan.io/address/0x86a7de47f1d44627d3b91baa76c52c61cab9a455#code) calls checkSignatures and then stores the result.
- [BN254.pairing](https://etherscan.io/address/0x86a7de47f1d44627d3b91baa76c52c61cab9a455#code) ends the check in the pairing precompile (address 8).
- Brevis's [request contract](https://etherscan.io/address/0x36d4b89b679d4b5dd79666002f54cfa3a5b3e571#code) reads these records in fulfillOpRequests and attests the result to apps.

## Reviewer notes

### Mechanism

verifyRequest (src/BrevisEigen.sol line 37) checks the aggregate signature with checkSignatures (line 47), requires each quorum's signed stake to meet its threshold, then stores the result (line 57). The operator keys and stakes come from the RegistryCoordinator and BLSApkRegistry of this AVS. Anyone may call verifyRequest (no modifier), so the BLS quorum is the only gate. Brevis's request contract 0x63a825ad (implementation 0x36d4b89b) reads this manager: fulfillOpRequests, open to anyone, calls mustVerified (line 220), then stores the result in the proof contract (line 228) for apps; its dispute functions revert (lines 243 to 260). Its owner can also point it at another verifier (setBrevisEigen, line 73).

### Checks

- Upgrade path: the proxy admin 0x2c11c33f is owned by 0x9ad3a3ca, a plain key, at the block.
- Path state: No pause flag answers; its last use was not read.
- Owner: an account 0x9ad3a3ca; the implementation sits behind a proxy whose admin (header) can upgrade it.
- Reader on Ethereum: Brevis's request contract (brevisEigen() reads this address). Which apps act on its results, and with what value, is per app and not read here.
- eth_getCode at block 26,590,000: 2,151 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x86a7de47f1d44627d3b91baa76c52c61cab9a455
- EIP-1967 admin slot at block 26,590,000: 0x2c11c33fe5122ed698bb443e769df367fcb54cbd
- Sourcify/Blockscout for 0x0328635ba5ff28476118595234b5b7236b906c0b: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x86a7de47f1d44627d3b91baa76c52c61cab9a455: verified, name BrevisEigen
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1639: confirmed MEDIUM; the reader on Ethereum established (Brevis's request contract attests what this manager records, with no dispute path); proxy admin owner read.
