---
id: chimerapayment-0c1b1c4e-rotate-signer-before-migrating
format: 2
title: Operator key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from the stored operator stop counting if its account takes real code; the owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c1b1c4e03a62643d3a14ccc06c1821a277e5698'
  name: ChimeraPayment
  code: verified
  code_url: https://etherscan.io/address/0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f#code
  proxy_of: '0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f'
  copies: 2
  family: 5c6db23e2261266c380ca1dbbfb103c1
  upgradeable: 'yes'
  admin: '0xfd65727681b38a107a12bac707feb87c63e4b5cf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the operator with setOperator before moving the operator's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f'
  file: contracts/ChimeraPayment.sol
  line: 21
  has: contract ChimeraPayment is
  says: the implementation's contract declaration
  for:
  - name
- id: impl
  storage: '0x0c1b1c4e03a62643d3a14ccc06c1821a277e5698'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d7ac182a2368980ac1ce15d71eaccf4e7653c78f'
  says: the proxy's implementation slot holds the implementation
  for:
  - proxy_of
- id: admin
  storage: '0x0c1b1c4e03a62643d3a14ccc06c1821a277e5698'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000fd65727681b38a107a12bac707feb87c63e4b5cf'
  says: the proxy's admin slot
  for:
  - admin
  - upgradeable
- id: upgrade-fn
  source: '0x0c1b1c4e03a62643d3a14ccc06c1821a277e5698'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy has an upgrade function guarded by ifAdmin
  for:
  - upgradeable
- id: header
  source: '0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f'
  file: contracts/ChimeraPayment.sol
  line: 53
  has: function openPlan(
  says: the signed function's header
  for:
  - what
- id: ecdsa
  source: '0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f'
  file: contracts/ChimeraPayment.sol
  line: 66
  has: address signer = ECDSAUpgradeable.recover(hash, operatorSign);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f'
  file: contracts/ChimeraPayment.sol
  line: 67
  has: require(signer == operator,
  says: the recovered address is compared with the stored operator
  for:
  - evidence-1
  - justification
  - what
- id: noncereq
  source: '0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f'
  file: contracts/ChimeraPayment.sol
  line: 70
  has: require(!usedNonces[nonce_],
  says: the function requires the nonce not to be used
  for:
  - what
- id: setter
  source: '0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f'
  file: contracts/ChimeraPayment.sol
  line: 42
  has: function setOperator(address newOperator_) external onlyOwner {
  says: the owner can replace the operator
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x0c1b1c4e03a62643d3a14ccc06c1821a277e5698'
  fn: owner()(address)
  is: '0xcf83d1977249db9f4d82c2f89790f725f4e8a80d'
  says: the owner address
  for:
  - action
  - justification
- id: ownercode
  code: '0xcf83d1977249db9f4d82c2f89790f725f4e8a80d'
  is: empty
  says: the owner's account holds no code
  for:
  - action
  - justification
- id: operator
  call: '0x0c1b1c4e03a62643d3a14ccc06c1821a277e5698'
  fn: operator()(address)
  is: '0xdd4ab630b2aa9b7c0940d7e4cdb15349d81b7027'
  says: the stored operator
  for:
  - what
- id: opcode
  code: '0xdd4ab630b2aa9b7c0940d7e4cdb15349d81b7027'
  is: empty
  says: the operator's account holds no code
  for:
  - what
- id: opnonce
  nonce: '0xdd4ab630b2aa9b7c0940d7e4cdb15349d81b7027'
  is: 0
  says: the operator's account has sent no transaction
  for:
  - what
- id: noncemap
  source: '0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f'
  file: contracts/ChimeraPayment.sol
  line: 29
  has: mapping(uint256 => bool) public override usedNonces;
  says: usedNonces maps a nonce number to a flag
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
- who: r-0x0c1b1c4e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored operator stop counting if its account takes real
    code; the owner can replace it first. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecdsa (line 66) and compare (line 67) show openPlan recovers the signature and requires signer == operator; operator, opcode and opnonce read the stored operator (no code, nonce 0); noncereq/noncemap back the nonce sentence; setter (onlyOwner setOperator, line 42) with owner and ownercode back the replacement and action. Source confirms openPlan has no ERC-1271 path, no other signer path, and no msg.sender restriction. The candidate states plainly that the nonce input was not read (open question), which satisfies rule 6."
  claims: "300fceedcb3ff8153e503ed516d9dab1cacb2ce3e28b1b2c4c392494093a77d9"
related: []
---

## What happens

openPlan needs a signature that recovers to the stored operator. The operator reads an address that holds no code and has sent no transaction. A signature from an account that takes real code would stop counting. openPlan requires a nonce that is not marked in usedNonces.

## Evidence

- [openPlan](https://etherscan.io/address/0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f#code) recovers the signature and compares it with the operator.
- [setOperator](https://etherscan.io/address/0xd7ac182a2368980ac1ce15d71eaccf4e7653c78f#code) lets the owner replace the operator.

## Reviewer notes

### Mechanism

ecdsa and compare show the signature recovered and the recovered address compared with the operator; setter, owner and ownercode show the replacement by the owner and that the owner's account holds no code; operator, opcode and opnonce show the stored operator and its account state; noncereq and noncemap show the nonce requirement and the mapping.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: header and ecdsa show the function's recovery line; no ERC-1271 claim is made.

### Questions

- Whether a given nonce is marked in usedNonces is a caller input and was not read, so whether openPlan can run for a given call is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
