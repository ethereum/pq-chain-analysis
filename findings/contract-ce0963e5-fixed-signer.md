---
id: contract-ce0963e5-fixed-signer
format: 2
title: Hyperlane ISM delivery stops if enough fixed validators take real code
status: candidate
severity: INFORMATIONAL
justification: Three validators are fixed in the clone with threshold 2; two migrations stop message delivery.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  name: StaticMerkleRootMultisigIsm
  code: verified
  code_url: https://etherscan.io/address/0xce0963e5759b37750e6b0af5dfce6384b73e1d01#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new ISM and repoint whatever uses this one before enough validators take real code.
evidence_level: source
checks:
- id: src-metadata
  source: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 22
  has: return abi.decode(MetaProxy.metadata(), (address[], uint8));
  says: validatorsAndThreshold decodes the validators and threshold from the clone's own code tail
  for:
  - evidence-1
  - what
  - justification
- id: src-contract
  source: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 34
  has: contract StaticMerkleRootMultisigIsm is
  says: the verified contract at this address is StaticMerkleRootMultisigIsm
  for:
  - name
  - evidence-1
- id: src-recover
  source: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  line: 82
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: verify recovers each signature's signer with ECDSA
  for:
  - evidence-2
  - what
  - justification
- id: src-threshold
  source: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  line: 91
  has: require(_validatorIndex < _validatorCount, "!threshold");
  says: verify fails unless threshold signers match the stored validators in order
  for:
  - evidence-2
  - what
  - justification
- id: code-stub
  code: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  is: contract
  bytes: 278
  says: this address holds the clone code
  for:
  - evidence-1
  - justification
  - what
- id: code-impl
  code: '0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02'
  is: contract
  bytes: 4002
  says: the implementation is a contract
  for:
  - evidence-2
- id: stub-impl
  bytecode: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  has: 733904bcf13fcba7c8d0849cf344d453fc0f53cb02
  says: the clone code pushes the implementation address
  for:
  - evidence-1
  - what
- id: tail
  bytecode: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  has: 000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000da74df375633e752175e9b84d2745fd507090ac700000000000000000000000099c1e5f0a1cf9561491f74773fab484d1ffe9bc3000000000000000000000000c32b401467d030cb9fd37f16b1a1a111fc28e7d300000000000000000000000000000000000000000000000000000000000000c0
  says: the clone tail encodes the validators and threshold
  for:
  - evidence-1
  - what
- id: vt
  call: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0xda74df375633e752175e9b84d2745fd507090ac7'
    - '0x99c1e5f0a1cf9561491f74773fab484d1ffe9bc3'
    - '0xc32b401467d030cb9fd37f16b1a1a111fc28e7d3'
  - 2
  says: validatorsAndThreshold returns the fixed validators and threshold
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod
  call: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  fn: moduleType()(uint8)
  is: 4
  says: the ISM reports its module type
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02'
  has: 6020604051602081039080840390855afa15
  says: the implementation calls ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  bytecode: '0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02'
  has: 217468726573686f6c64
  says: the implementation holds the !threshold revert string
  for:
  - evidence-2
  - justification
  - what
- id: noowner
  selector: '0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02'
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - evidence-2
- id: noset
  selector: '0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02'
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - action
  - evidence-2
- id: noupgrade
  selector: '0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - evidence-2
  - upgradeable
- id: no1271
  selector: '0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: owner-call
  call: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - upgradeable
- id: verify-revert
  call: '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  fn: verify(bytes,bytes)(bool)
  args:
  - 0x
  - 0x
  reverts: true
  says: verify rejects empty metadata and message
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce0963e5759b37750e6b0af5dfce6384b73e1d01'
  is: '0'
  says: the ISM holds no ETH at the block
  for:
  - notes
- id: v1
  code: '0xda74df375633e752175e9b84d2745fd507090ac7'
  is: empty
  says: validator 1 has no code at the block
  for:
  - notes
- id: v2
  code: '0x99c1e5f0a1cf9561491f74773fab484d1ffe9bc3'
  is: empty
  says: validator 2 has no code at the block
  for:
  - notes
- id: v3
  code: '0xc32b401467d030cb9fd37f16b1a1a111fc28e7d3'
  is: empty
  says: validator 3 has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce0963e5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Hyperlane merkle-root multisig ISM clone 0xce0963e5759b37750e6b0af5dfce6384b73e1d01: three
    validators with threshold 2 are fixed in the clone''s code tail and returned by validatorsAndThreshold; moduleType
    is 4. The implementation calls ecrecover and checks !threshold; it has no owner, setValidators, upgradeTo or
    ERC-1271 selector, and the clone answers no owner call. All validators have no code at the block; the ISM holds
    0 ETH. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: relayers submit messages and cannot make
    validators whose accounts take real code vouch. Impact liveness: with 2 validators unable to sign, delivery
    stops. Refuter r-ce0963e5 agreed with no objection; no correction. Draft written by the reader session (subagent
    quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm three validators with threshold 2 fixed in the clone, ECDSA-only verify, no setter/owner/upgrade/ERC-1271, and empty validator code; PQ-17 unfixed third-party fits."
  claims: "4e4fc0f40b0b9783902e87f307447373684a5269032079ba4619bd9437acd5b7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (AbstractMultisigIsm.sol:82-91) needs ECDSA.recover to match 2 of 3 validators fixed in the clone tail (vt call); no setter, owner, upgrade or 1271; relayers cannot make them vouch"
  claims: "873f3f869efb092004fbe71368120bfa5aacef6785e08f9ec39b6bbaad0e482d"
related: []
---

## What happens

This Hyperlane merkle-root ISM passes a message only when ECDSA signatures recover to 2 of its 3 fixed validators. Validators that take real code stop counting; with 2 gone delivery stops, and relayers cannot make them vouch.

## Evidence

- [validatorsAndThreshold](https://etherscan.io/address/0xce0963e5759b37750e6b0af5dfce6384b73e1d01#code) decodes the clone's code tail, which holds 3 validators with threshold 2; the clone runs implementation 0x3904bcf1.
- [verify](https://etherscan.io/address/0xce0963e5759b37750e6b0af5dfce6384b73e1d01#code) recovers each signer with ECDSA.recover and reverts "!threshold" without a match; the code has no owner, setter, upgrade or ERC-1271 function.

## Reviewer notes

### Mechanism

The 278-byte code at 0xce0963e5759b37750e6b0af5dfce6384b73e1d01 is a Hyperlane MetaProxy: a 54-byte prefix pushes implementation 0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02 and delegatecalls it with the call's calldata and the code tail appended. The tail is abi.encode(address[] validators, uint8 threshold) plus its own length; validatorsAndThreshold returns 3 validators and threshold 2, and moduleType() is 4. The implementation (4002 bytes) carries verify(bytes,bytes) 0xf7e83aee, the ecrecover pattern, and the !threshold revert string; it has no owner, setValidators, upgradeTo or ERC-1271 selector. The validators have no code at the block; the clone holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector and verify recovers with ecrecover.
- Ruled out: A validator setter or upgrade: no owner, setValidators or upgradeTo selector exists in the implementation, and the clone has no owner call.
- Ruled out: A set not fixed: validatorsAndThreshold decodes the clone tail, which is part of the code at this address.
- Ruled out: Locked funds: the ISM holds no ETH or priced tokens and only verifies messages.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #4301: after casparschwa's second reading (#4218) found Etherscan verifies the code, the header gives the verified name and code, and the Evidence cites the verified lines.
