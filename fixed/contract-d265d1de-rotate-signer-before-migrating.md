---
id: contract-d265d1de-rotate-signer-before-migrating
format: 2
title: The Safe's policy signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the policy signer's account takes real code; the Safe can replace that key with setPolicySigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  code: bytecode
  code_url: https://etherscan.io/address/0xd265d1de457308bd21271ba0bf048e9e2aeaa119#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate the policy signer with setPolicySigner from the Safe before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  is: contract
  bytes: 3878
  says: the address runs 3,878 bytes of code at the block
  for:
  - notes
- id: entry
  selector: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: isValidSafeSignature(address,address,bytes32,bytes32,bytes32,bytes,bytes)
  says: the code has the Safe signature-verifier entry point
  for:
  - what
- id: setter
  selector: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: setPolicySigner(address)
  says: the code has a function that replaces the stored policy signer
  for:
  - action
  - what
- id: signer-slot
  storage: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  slot: '0x0'
  is: '0x00000000000000000000000083c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  says: slot 0 holds the policy signer at the block
  for:
  - evidence-1
  - justification
  - what
- id: signer-get
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: policySigner()(address)
  is: '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  says: policySigner() answers the address in slot 0
  for:
  - notes
- id: recover
  bytecode: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer check calls the recovery precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: caller-guard
  bytecode: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  has: 336001600160a01b037f000000000000000000000000fc4438193011d52d164aaec9fc0080391cc329531614
  says: the setter requires the caller to be the Safe
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: setPolicySigner(address)()
  args:
  - '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x9dc4246e'
  says: a call to the setter from any other account reverts
  for:
  - action
- id: setter-safe
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: setPolicySigner(address)()
  args:
  - '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  from: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  is: []
  says: a call to the setter from the Safe succeeds
  for:
  - action
  - justification
  - what
- id: verifier-refuse
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: isValidSafeSignature(address,address,bytes32,bytes32,bytes32,bytes,bytes)(bytes4)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  - '0xfcf02201113d956c28da2f3b81ee9d3c96717717a7e453ebe042c18a550024d8'
  - '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  - '0xfcf35f5ac6a2c28868dc44c302166470266239195f02b0ee408334829333b766'
  - '0x43e5cbf5f32c5424fa50b4aedc41f04f9051702acf11d153f927271512dcfcd4000000000000000000000000052216161d0a3c7a450b39fc69e5180fa76b73390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd1064'
  - '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000000416e74ee81ea91fc65298137020be308087781f38b5893001a88cd04bbc24428890927e77ef9af747e9f2479390d8c127adce0169bbeb60598ceaa1fbf72e00cca1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x32c15fc2'
  says: a permit signed by another key is refused, with that key's address in the error
  for:
  - evidence-1
  - what
- id: verifier-accept
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: isValidSafeSignature(address,address,bytes32,bytes32,bytes32,bytes,bytes)(bytes4)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  - '0xfcf02201113d956c28da2f3b81ee9d3c96717717a7e453ebe042c18a550024d8'
  - '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  - '0xfcf35f5ac6a2c28868dc44c302166470266239195f02b0ee408334829333b766'
  - '0x43e5cbf5f32c5424fa50b4aedc41f04f9051702acf11d153f927271512dcfcd4000000000000000000000000052216161d0a3c7a450b39fc69e5180fa76b73390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd1064'
  - '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000000416e74ee81ea91fc65298137020be308087781f38b5893001a88cd04bbc24428890927e77ef9af747e9f2479390d8c127adce0169bbeb60598ceaa1fbf72e00cca1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd265d1de457308bd21271ba0bf048e9e2aeaa119':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: '0x1626ba7e'
  says: with slot 0 set to that key's address the same permit returns the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: safe-refuse
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xfcf02201113d956c28da2f3b81ee9d3c96717717a7e453ebe042c18a550024d8'
  - '0x5fd7e97d866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28fcf35f5ac6a2c28868dc44c302166470266239195f02b0ee408334829333b76600000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000008043e5cbf5f32c5424fa50b4aedc41f04f9051702acf11d153f927271512dcfcd4000000000000000000000000052216161d0a3c7a450b39fc69e5180fa76b73390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd10640000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000000416e74ee81ea91fc65298137020be308087781f38b5893001a88cd04bbc24428890927e77ef9af747e9f2479390d8c127adce0169bbeb60598ceaa1fbf72e00cca1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  reverts_with: '0x32c15fc2'
  says: the Safe, asked by Permit2, reaches this verifier and refuses the same permit
  for:
  - evidence-2
  - what
- id: safe-accept
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xfcf02201113d956c28da2f3b81ee9d3c96717717a7e453ebe042c18a550024d8'
  - '0x5fd7e97d866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28fcf35f5ac6a2c28868dc44c302166470266239195f02b0ee408334829333b76600000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000008043e5cbf5f32c5424fa50b4aedc41f04f9051702acf11d153f927271512dcfcd4000000000000000000000000052216161d0a3c7a450b39fc69e5180fa76b73390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd10640000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000000416e74ee81ea91fc65298137020be308087781f38b5893001a88cd04bbc24428890927e77ef9af747e9f2479390d8c127adce0169bbeb60598ceaa1fbf72e00cca1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  override:
    '0xd265d1de457308bd21271ba0bf048e9e2aeaa119':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: '0x1626ba7e'
  says: the Safe accepts the permit once this verifier's slot 0 holds its signer
  for:
  - evidence-2
- id: handler-now
  call: '0x85a8ca358d388530ad0fb95d0cb89dd44fc242c3'
  fn: domainVerifiers(address,bytes32)(address)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  - '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  is: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  says: the Safe's handler maps the Permit2 domain to this verifier at the block
  for:
  - evidence-2
  - what
- id: handler-slot
  storage: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  slot: '0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5'
  is: '0x00000000000000000000000085a8ca358d388530ad0fb95d0cb89dd44fc242c3'
  says: the Safe's fallback handler is the contract with that mapping
  for:
  - evidence-2
  - what
- id: safe-version
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: VERSION()(string)
  is: 1.5.0
  says: the account is a Safe 1.5.0
  for:
  - notes
- id: safe-owners
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: getOwners()(address[])
  is:
  - '0xF82Bc3c96407582ed7b562a1490B5d5Fd77eE3E7'
  - '0xC6c04B1b0E8B43Ec6B67DE93Eb4f0274dCD52eF5'
  says: the Safe has two owner accounts, and neither is the policy signer
  for:
  - what
- id: safe-threshold
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner's signature executes a Safe transaction
  for:
  - action
  - what
- id: signer-code
  code: '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  is: empty
  says: the policy signer's account has no code at the block
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  is: 0
  says: the policy signer has never sent a transaction
  for:
  - evidence-3
- id: signer-not-owner
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: isOwner(address)(bool)
  args:
  - '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  is: false
  says: the policy signer is not an owner of the Safe
  for:
  - notes
- id: signer-not-module
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  is: false
  says: the policy signer is not a module of the Safe, so it cannot act on it directly
  for:
  - notes
- id: executor
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: EXECUTOR()(address)
  is: '0x052216161d0a3c7a450b39fc69e5180fa76b7339'
  says: the only spender it accepts is the executor
  for:
  - notes
- id: safe-const
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: SAFE()(address)
  is: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  says: it answers only for that Safe
  for:
  - notes
- id: permit2-const
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: PERMIT2()(address)
  is: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  says: the sender it requires is the canonical Permit2
  for:
  - notes
- id: domain
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: permit2DomainSeparator()(bytes32)
  is: '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  says: it requires Permit2's EIP-712 domain on this chain
  for:
  - notes
- id: typehash
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: PERMIT_BATCH_TYPEHASH()(bytes32)
  is: '0xfcf35f5ac6a2c28868dc44c302166470266239195f02b0ee408334829333b766'
  says: it requires Permit2's batch-transfer type hash
  for:
  - notes
- id: lifetime
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: MAX_PERMIT_LIFETIME()(uint256)
  is: 600
  says: a permit's deadline must fall within 600 seconds of the block
  for:
  - notes
- id: tokenconfig
  selector: '0x052216161d0a3c7a450b39fc69e5180fa76b7339'
  fn: tokenConfig(address)
  says: the executor answers the token-config read the verifier makes
  for:
  - notes
- id: prev-accept
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: isValidSafeSignature(address,address,bytes32,bytes32,bytes32,bytes,bytes)(bytes4)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  - '0x30355d6e3fd2cd1cf079d4dd4763953d5efd1add6e343c791a9a0b318c4e3f32'
  - '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  - '0xfcf35f5ac6a2c28868dc44c302166470266239195f02b0ee408334829333b766'
  - '0x43e5cbf5f32c5424fa50b4aedc41f04f9051702acf11d153f927271512dcfcd400000000000000000000000045151a8e9a1c4cd168ea4139434fb5baacec2ff60000000000000000000000000000000000000000000000000000006af4fcc351000000000000000000000000000000000000000000000000000000006afa4391'
  - '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000000411e6d5696d362987c145b06c1c4b933752012f08fd9999b9deb9e09ca361858507a1910d0eeba0ab7188e44e17455b192d11ed3d491662234a39c8998dd9db08e1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26423735
  is: '0x1626ba7e'
  says: the previous verifier accepted the same key's permit in the 2026-11-15 transaction
  for:
  - notes
- id: self-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  is: 0
  says: this address holds no ETH at the block
  for:
  - notes
- id: safe-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  is: 20957524603150467
  says: the Safe holds 0.020957 ETH at the block
  for:
  - notes
- id: safe-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  is: 50004809
  says: the Safe holds 50.004809 USDC at the block
  for:
  - notes
- id: safe-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  is: 15399999999999999
  says: the Safe holds 0.0154 WETH at the block
  for:
  - notes
- id: no-1271-legacy
  selector: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d265d1de, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-69, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0xd265d1de, unverified code read from its bytecode at the block: a Safe Permit2 batch verifier. It
    accepts a permit when the signature recovers to the one stored policy signer (slot 0), and the Safe''s handler
    0x85a842c3 maps the Permit2 domain to it at the block; a Safe call from Permit2 reaches it and reverts WrongSigner(address)
    for another key. The stored key 0x83c8b1a4 has no code and has never sent a transaction, and the previous verifier
    accepted its signature for a real permit, so the key is live and in use. A policy signer whose account takes
    real code is refused until setPolicySigner replaces it, INFORMATIONAL, PQ-17, impact liveness. The legacy ERC-1271
    selector is not in the code; the accept calls are state overrides of slot 0, so they prove the comparison, not
    a real redemption. Filed as a candidate because the code has no verified source. Correction after a model check
    rejected the first text: I dropped the ''only'' wording, added the legacy-selector check and fixed the revert
    name; a fresh model check accepted the corrected card. One refuter read the card and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the Safe's handler maps the Permit2 domain to this verifier, its slot 0 policy signer is the only accepted key, and the Safe can replace it with setPolicySigner."
  claims: "102fe4dc7de908673f31d1b37cc32401d59205b46c62d1840edfce2a280bbe45"
related: []
---

## What happens

The Safe asks this contract to check the signatures on its Permit2 batch permits. It accepts a permit when ECDSA recovery returns the stored policy signer. That key's signatures stop validating once its account takes real code; an EIP-7702 delegation still signs. The Safe can replace it first.

## Evidence

- [The code](https://etherscan.io/address/0xd265d1de457308bd21271ba0bf048e9e2aeaa119#code) recovers the signer with ECDSA, requires the stored policy signer and refuses a permit signed by another key.
- [The Safe's handler](https://etherscan.io/address/0x85a8ca358d388530ad0fb95d0cb89dd44fc242c3#code) sends the Safe's Permit2 signatures here, and [the Safe](https://etherscan.io/address/0xfc4438193011d52d164aaec9fc0080391cc32953) returns that refusal for a permit signed by another key.
- [The policy signer](https://etherscan.io/address/0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d) is an account with no code that has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly (no proxy). isValidSafeSignature (0x53f00b14) requires safe == 0xfc4438193011d52d164aaec9fc0080391cc32953, sender == Permit2 (0x000000000022d473030f116ddee9f6b43ac78ba3), domainSeparator == permit2DomainSeparator() (Permit2's EIP-712 domain with this chain's id) and typeHash == 0xfcf35f5ac6a2c28868dc44c302166470266239195f02b0ee408334829333b766 (Permit2's PermitBatchTransferFrom over TokenPermissions). It decodes the 128-byte encodeData as (permittedHash, spender, nonce, deadline), requires spender == EXECUTOR (0x052216161d0a3c7a450b39fc69e5180fa76b7339) and block.timestamp < deadline <= block.timestamp + 600, requires the payload's permitted[] to hash to permittedHash, and asks the executor's tokenConfig for each token. It recomputes the EIP-712 digest and requires it to equal the hash, then recovers the 65-byte signature with the precompile (all gas) and requires the recovered address to equal slot 0, reverting WrongSigner(address) otherwise; it returns 0x1626ba7e. setPolicySigner (0xd5ee2fbe) requires the caller to be the Safe and writes slot 0. The Safe's ExtensibleFallbackHandler 0x85a8ca358d388530ad0fb95d0cb89dd44fc242c3 maps (Safe, Permit2 domain) to this address at the block; the Safe is 1.5.0 with two owners and threshold 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the legacy isValidSignature(bytes,bytes) selector is not in the code (check no-1271-legacy), and the code's external calls are the recovery precompile and tokenConfig on the executor (checks recover, tokenconfig).
- Ruled out: a fixed gas amount on the way to the recovery: the precompile gets all remaining gas (check recover), so this contract fixes no gas amount for the change to break.
- Ruled out: a dead or unset key: slot 0 holds the policy signer at the block, an account with no code that has never sent a transaction (checks signer-slot, signer-code, signer-nonce); the same key's signature was accepted for a real permit by the previous verifier (check prev-accept), so it is live and in use.
- Ruled out: a direct path for the key holder: the policy signer is neither an owner nor a module of the Safe (checks signer-not-owner, signer-not-module), so its only way to authorise a transfer is a permit checked here.
- Ruled out: the path closed: the Safe's handler maps the Permit2 domain to this address at the block (check handler-now), and the Safe's owners can call setPolicySigner (checks safe-owners, safe-threshold, setter-safe).
- Ruled out: funds at this address: it holds no ETH at the block (check self-eth); the Safe holds 50.004809 USDC, 0.0154 WETH and 0.020957 ETH (checks safe-usdc, safe-weth, safe-eth), which stay under its owners' control if the key migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
