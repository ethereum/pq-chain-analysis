---
id: securesgxverifier-4bfab16b-rotate-signer-before-migrating
format: 2
title: Verifier instance keys must be rotated before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless an instance moves its account to real code, and no instance is registered at
  the block.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  name: SecureSgxVerifier
  code: verified
  code_url: https://etherscan.io/address/0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa#code
  copies: 5
  family: 6d121679050f7dd60c3bbbd3629c67ed
  upgradeable: 'no'
  admin: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SecureSgxVerifier.sol
  line: 16
  has: contract SecureSgxVerifier is SgxVerifier {
  says: the contract's name
  for:
  - name
- id: vp-head
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 459
  has: function verifyProof(
  says: the signed function's header
  for:
  - what
- id: vp-body
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines:
  - 459
  - 480
  has: address instance = address(bytes20(_proof[4:24]));
  says: 'the whole verifyProof body: the instance address comes from the proof, is checked, and its signature is
    recovered'
  for:
  - evidence-1
- id: recover
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 479
  has: require(instance == ECDSA.recover(signatureHash, signature), SGX_INVALID_PROOF());
  says: the recovered address must equal the instance address
  for:
  - evidence-1
  - justification
  - what
- id: inst-valid
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 595
  has: require(instance == inst.addr, SGX_INVALID_INSTANCE());
  says: the instance address must equal the address stored under its id
  for:
  - notes
- id: counter
  call: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  fn: nextInstanceId()(uint256)
  is: 0
  says: the instance counter reads 0
  for:
  - evidence-2
  - justification
  - what
- id: inst0
  call: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  fn: instances(uint256)(address,uint64,uint32,bytes32,bytes32)
  args:
  - 0
  is:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: instance 0 reads the zero address
  for:
  - what
- id: inst-write
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 112
  has: mapping(uint256 instanceId => Instance instance) public instances;
  says: the instance records are stored by id
  for:
  - notes
- id: add-head
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 224
  has: function addInstances(address[] calldata _instances)
  says: addInstances header
  for:
  - what
- id: add-guard
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 226
  has: onlyOwner
  says: addInstances is guarded by onlyOwner
  for:
  - what
- id: del
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 236
  has: function deleteInstances(uint256[] calldata _ids) external onlyOwner {
  says: deleteInstances is guarded by onlyOwner
  for:
  - what
- id: no-1271
  selector: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: owner
  call: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  fn: owner()(address)
  is: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  says: owner() reads this address
  for:
  - notes
- id: owner-code
  code: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  is: contract
  says: the owner address holds contract code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  is: 0
  says: the contract's ETH balance reads 0
  for:
  - notes
- id: reg-head
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 316
  has: function registerInstance(bytes calldata _rawQuote) external nonReentrant returns (uint256) {
  says: registerInstance header
  for:
  - what
- id: reg-guard
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 319
  has: require(registrar == address(0) || msg.sender == registrar, SGX_NOT_REGISTRAR());
  says: registerInstance requires the sender to be the registrar or the registrar to be the zero address
  for:
  - what
- id: reg-decl
  source: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 103
  has: address public immutable registrar;
  says: the registrar declaration
  for:
  - notes
- id: registrar
  call: '0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa'
  fn: registrar()(address)
  is: '0x9cbee534b5d8a6280e01a14844ee8af350399c7f'
  says: registrar() reads this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x4bfab16b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless an instance moves its account to real code, and no
    instance is registered at the block. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: recover/vp-body/inst-valid for the comparison against a registered instance, counter and inst0 for zero instances, add-guard/del/reg-guard/reg-decl/registrar for who can write instances; the card states what it reads and leaves the owner's route as an open question of a candidate."
  claims: "b0d8a5b1d226a804ad5b7b2250156d341314e79b475f5e175bfc804be238d8ef"
related: []
---

## What happens

verifyProof checks that the recovered address equals a registered instance's address. The instance counter reads 0. addInstances and deleteInstances carry onlyOwner; registerInstance accepts the registrar 0x9CBeE534B5D8a6280e01a14844Ee8aF350399C7F.

## Evidence

- [verifyProof](https://etherscan.io/address/0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa#code) requires the recovered address to equal the instance address.
- [nextInstanceId](https://etherscan.io/address/0x4bfab16bd9da86bf6498a640b4d076ef4ef5dfaa#readContract) reads 0 at the block.

## Reviewer notes

### Mechanism

vp-body is the whole verifyProof body; recover is its comparison of the recovered address with the instance address; the instance record is read by id and must hold the same address (inst-valid). counter and inst0 read no registered instance; add-head, add-guard and del show the owner-guarded functions that write the instance records (inst-write). reg-head, reg-guard, reg-decl and registrar show the registrar address that calls registerInstance without onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: An ERC-1271 branch: vp-body is the whole signed function and holds the ECDSA.recover comparison; the selector check no-1271 shows the ERC-1271 selector absent from the runtime code.
- Ruled out: A funds exposure: eth reads the contract's ETH balance.

### Questions

- The owner is an account with contract code (owner-code); how it reaches addInstances and deleteInstances is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
