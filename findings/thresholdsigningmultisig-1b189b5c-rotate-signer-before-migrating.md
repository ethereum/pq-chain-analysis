---
id: thresholdsigningmultisig-1b189b5c-rotate-signer-before-migrating
format: 2
title: Multisig signers must replace keys before moving their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the contract has an owner-only function to replace a signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  name: ThresholdSigningMultisig
  code: verified
  code_url: https://etherscan.io/address/0x1319a7ead12735ed55dc7ddaf163190976ef7794#code
  proxy_of: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  copies: 1
  upgradeable: 'no'
  admin: '0x8543a95262afab66eba77d6c23d9db9e53ea6e1a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate any signer key before that signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 12
  has: contract ThresholdSigningMultisig is
  says: the implementation's contract is named ThresholdSigningMultisig
  for:
  - name
- id: clone
  code: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  is: contract
  bytes: 45
  says: this address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - notes
- id: clone-target
  bytecode: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  has: 1319a7ead12735ed55dc7ddaf163190976ef7794
  says: the clone's code embeds the implementation's address
  for:
  - name
- id: ecdsa
  source: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  lines:
  - 124
  - 151
  has: address recovered = ecrecover(hash, v, r, s);
  says: isValidSignature recovers each signature with ecrecover and requires the recovered address to be a stored
    signer
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  lines:
  - 105
  - 117
  has: require(isValidSignature(_hash, signature) == MAGICVALUE, "Invalid Signature");
  says: execute runs its call only if isValidSignature returns the magic value
  for:
  - what
- id: setter
  source: '0x1319a7ead12735ed55dc7ddaf163190976ef7794'
  file: contracts/contracts/coordination/ThresholdSigningMultisig.sol
  line: 221
  has: function replaceSigner(address oldSigner, address newSigner) public onlyOwner {
  says: the owner can replace a stored signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: owner()(address)
  is: '0x8543a95262afab66eba77d6c23d9db9e53ea6e1a'
  says: the owner address read through this address
  for:
  - evidence-2
- id: ownercode
  code: '0x8543a95262afab66eba77d6c23d9db9e53ea6e1a'
  is: contract
  says: the owner's account holds code
  for:
  - evidence-2
- id: threshold
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: threshold()(uint16)
  is: 4
  says: the threshold reads 4
  for:
  - what
- id: nonce
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: nonce()(uint256)
  is: 1
  says: the execute nonce reads 1
  for:
  - notes
- id: is0
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: isSigner(address)(bool)
  args:
  - '0x0d8e749825d33a8aa74e3ee3418c51131f657061'
  is: true
  says: signer 1 of the ten read is a stored signer
  for:
  - what
- id: c0
  code: '0x0d8e749825d33a8aa74e3ee3418c51131f657061'
  is: empty
  says: signer 1 holds no code
  for:
  - what
- id: n0
  nonce: '0x0d8e749825d33a8aa74e3ee3418c51131f657061'
  is: 0
  says: signer 1 has sent no transaction
  for:
  - what
- id: is1
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: isSigner(address)(bool)
  args:
  - '0x934a48675a3059e58b136ed0d68b9bda7b9ead2d'
  is: true
  says: signer 2 of the ten read is a stored signer
  for:
  - what
- id: c1
  code: '0x934a48675a3059e58b136ed0d68b9bda7b9ead2d'
  is: empty
  says: signer 2 holds no code
  for:
  - what
- id: n1
  nonce: '0x934a48675a3059e58b136ed0d68b9bda7b9ead2d'
  is: 0
  says: signer 2 has sent no transaction
  for:
  - what
- id: is2
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: isSigner(address)(bool)
  args:
  - '0x38285705f9803dec1b5a12dca3c71e1376e6b43f'
  is: true
  says: signer 3 of the ten read is a stored signer
  for:
  - what
- id: c2
  code: '0x38285705f9803dec1b5a12dca3c71e1376e6b43f'
  is: empty
  says: signer 3 holds no code
  for:
  - what
- id: n2
  nonce: '0x38285705f9803dec1b5a12dca3c71e1376e6b43f'
  is: 0
  says: signer 3 has sent no transaction
  for:
  - what
- id: is3
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: isSigner(address)(bool)
  args:
  - '0x0faf7fbce8190dad202d5d0814991c95dda05799'
  is: true
  says: signer 4 of the ten read is a stored signer
  for:
  - what
- id: c3
  code: '0x0faf7fbce8190dad202d5d0814991c95dda05799'
  is: empty
  says: signer 4 holds no code
  for:
  - what
- id: n3
  nonce: '0x0faf7fbce8190dad202d5d0814991c95dda05799'
  is: 0
  says: signer 4 has sent no transaction
  for:
  - what
- id: is4
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: isSigner(address)(bool)
  args:
  - '0xbe4c436d6a529083f11617e5c9047d3a4c011c96'
  is: true
  says: signer 5 of the ten read is a stored signer
  for:
  - what
- id: c4
  code: '0xbe4c436d6a529083f11617e5c9047d3a4c011c96'
  is: empty
  says: signer 5 holds no code
  for:
  - what
- id: n4
  nonce: '0xbe4c436d6a529083f11617e5c9047d3a4c011c96'
  is: 0
  says: signer 5 has sent no transaction
  for:
  - what
- id: is5
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: isSigner(address)(bool)
  args:
  - '0x1521306737097f808581c0d9e92fbd1c5c56cd24'
  is: true
  says: signer 6 of the ten read is a stored signer
  for:
  - what
- id: c5
  code: '0x1521306737097f808581c0d9e92fbd1c5c56cd24'
  is: empty
  says: signer 6 holds no code
  for:
  - what
- id: n5
  nonce: '0x1521306737097f808581c0d9e92fbd1c5c56cd24'
  is: 0
  says: signer 6 has sent no transaction
  for:
  - what
- id: is6
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: isSigner(address)(bool)
  args:
  - '0x641ccbc3b83caa6b6353bdf64a5939ebccbc39e8'
  is: true
  says: signer 7 of the ten read is a stored signer
  for:
  - what
- id: c6
  code: '0x641ccbc3b83caa6b6353bdf64a5939ebccbc39e8'
  is: empty
  says: signer 7 holds no code
  for:
  - what
- id: n6
  nonce: '0x641ccbc3b83caa6b6353bdf64a5939ebccbc39e8'
  is: 0
  says: signer 7 has sent no transaction
  for:
  - what
- id: is7
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: isSigner(address)(bool)
  args:
  - '0xbb926b38da2651e982bd5306c1ba912e5a96010e'
  is: true
  says: signer 8 of the ten read is a stored signer
  for:
  - what
- id: c7
  code: '0xbb926b38da2651e982bd5306c1ba912e5a96010e'
  is: empty
  says: signer 8 holds no code
  for:
  - what
- id: n7
  nonce: '0xbb926b38da2651e982bd5306c1ba912e5a96010e'
  is: 0
  says: signer 8 has sent no transaction
  for:
  - what
- id: is8
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: isSigner(address)(bool)
  args:
  - '0x03e988dbd71de8a8dbf565788bb566c5d4046a07'
  is: true
  says: signer 9 of the ten read is a stored signer
  for:
  - what
- id: c8
  code: '0x03e988dbd71de8a8dbf565788bb566c5d4046a07'
  is: empty
  says: signer 9 holds no code
  for:
  - what
- id: n8
  nonce: '0x03e988dbd71de8a8dbf565788bb566c5d4046a07'
  is: 0
  says: signer 9 has sent no transaction
  for:
  - what
- id: is9
  call: '0x1b189b5c7b6316839f3cad2576197424ca580743'
  fn: isSigner(address)(bool)
  args:
  - '0x39648630fbdc1b211c2359f2b57f1e81f1d42b1a'
  is: true
  says: signer 10 of the ten read is a stored signer
  for:
  - what
- id: c9
  code: '0x39648630fbdc1b211c2359f2b57f1e81f1d42b1a'
  is: empty
  says: signer 10 holds no code
  for:
  - what
- id: n9
  nonce: '0x39648630fbdc1b211c2359f2b57f1e81f1d42b1a'
  is: 0
  says: signer 10 has sent no transaction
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
- who: r-0x1b189b5c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/justification: the owner (a proxy to a coordinator) has no replaceSigner selector or generic
    call, so ''owner can replace signer with replaceSigner'' is not shown; it can only forward updateMultiSigParameters
    (the card was edited after this answer)'
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate: the clone''s signed path recovers with ecrecover against threshold
    signers; the first refuter disagreed that the owner can call replaceSigner (the owner is a proxy whose reach
    is not read); the author removed that claim and put how the owner contract reaches replaceSigner in Questions
    after that answer, so no new refuter was run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (ThresholdSigningMultisig.sol:124-151) ecrecovers threshold signers; replaceSigner onlyOwner (:221); owner is a contract; every sentence matches a check or the open Question."
  claims: "44615f18ac62c56a4260606f8c4721a2e79f811fe600111524832bc623ea66db"
related: []
---

## What happens

execute runs a call once the threshold of signatures, which reads 4, recovers to stored signers. A signer account that takes real code stops being recovered. The ten signers read hold no code and have sent no transaction.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1319a7ead12735ed55dc7ddaf163190976ef7794#code) recovers each signature with ecrecover and requires a stored signer.
- [replaceSigner](https://etherscan.io/address/0x1319a7ead12735ed55dc7ddaf163190976ef7794#code) is restricted to the owner, an account that holds code.

## Reviewer notes

### Mechanism

ecdsa shows isValidSignature recovering each signature and requiring a stored signer; exec shows execute depending on it; setter shows replaceSigner restricted to the owner, owner and ownercode read the owner through this address; clone and clone-target show this address runs the implementation read in the source checks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner, threshold and nonce are read through this address (owner, threshold, nonce); each of the ten signers read is a stored signer (is0 to is9).

### Questions

- How the owner contract reaches replaceSigner is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
