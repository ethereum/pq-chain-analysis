---
id: contract-268bf959-rotate-signer-before-migrating
format: 2
title: Test NFT collection stops attested mints if its attestor moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the attestor key's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  code: bytecode
  code_url: https://etherscan.io/address/0x268bf959350a31321bc10f91d962f8523a4d8b9d#code
  proxy_of: '0x6f9ba74d0f6a4a7850bda218b6de35be7c105702'
  copies: 2
  family: 94c7f0769e88c5161e6bc594641833d1
  upgradeable: 'yes'
  admin: '0xb5ba20abe68182bacb7d6b392a4f64920ab0aea2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Replace the attestor with setAttestorConfiguration before the attestor key's account moves to real code.
evidence_level: bytecode
checks:
- id: version
  call: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  fn: VERSION()(string)
  is: 0.6.0-attested-test
  says: the code calls itself an attested test build
  for:
  - what
- id: signer
  call: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  fn: attestorSigner()(address)
  is: '0x31b8250d4e78a96c3aa8dce1aad39d85de3acc14'
  says: the stored attestor key
  for:
  - what
- id: slot
  storage: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  slot: '0x67454892d5b49b80d37153f66bbc242459e4530404b7a16dbd2f28568c490400'
  is: '0x31b8250d4e78a96c3aa8dce1aad39d85de3acc14'
  says: the attestor is kept in this storage slot
  for:
  - notes
- id: paused
  call: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  fn: attestedMintingPaused()(bool)
  is: false
  says: attested minting is not paused
  for:
  - what
- id: owner
  call: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  fn: owner()(address)
  is: '0xb5ba20abe68182bacb7d6b392a4f64920ab0aea2'
  says: the owner
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  nonce: '0xb5ba20abe68182bacb7d6b392a4f64920ab0aea2'
  min: 80
  says: the owner is a key that sends transactions
  for:
  - evidence-2
- id: signer-eoa
  nonce: '0x31b8250d4e78a96c3aa8dce1aad39d85de3acc14'
  is: 0
  says: the attestor key has never sent a transaction
  for:
  - justification
- id: mint-tx
  tx: '0x8c8554024706f7b510aca843f59a34f028b7f23f84a27560bae150670847c723'
  to: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  ok: true
  says: a real attested mint succeeded
  for:
  - evidence-1
- id: accept
  call: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  data: '0x31f5fc5b0000000000000000000000000000000000000000000000000000000000000012175f26572b153b55309756b77331b3e64c02f2d9d8913b928a59096712f41a714576a7b40de21c7794710fa71a37fb47a66aae7af6ef43be2b187dbe9028757d175f26572b153b55309756b77331b3e64c02f2d9d8913b928a59096712f41a714576a7b40de21c7794710fa71a37fb47a66aae7af6ef43be2b187dbe9028757d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c0175f26572b153b55309756b77331b3e64c02f2d9d8913b928a59096712f41a710000000000000000000000000000000000000000000000000000000000000012000000000000000000000000b5ba20abe68182bacb7d6b392a4f64920ab0aea20bdb6eca34f26226aad63cbe435a9d2e134472f2a6ea59aa1f882d31a3a7f2c400000000000000000000000000000000000000000000000000000000018ba2c943ef7e8d99c362128eb906f80433dd7aa96b64d1c230a4a16bd5e6d89a7902e50000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018be30a777a481173f88efee3bfcc8866d46cc973a2c7c10e607a23085e28b612a0945c00000000000000000000000000000000000000000000000000000000018be30a000000000000000000000000000000000000000000000000000000006aa3921f3bdc396a27924f94d1068d1fe0663de6cbc08c29c0449cce5bc75f84714f2385ee02bbe6ddf5f45de194b09c2f9c55235f2e5a3403c418a2c08feeffe6e7620b0000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000000565b498ec43aeaeefec42d985b639905cb85776de6337c9bb8b7177969b2b6920515255e1ea1d9fa19327de3561c02423dc54b8259629bdd56d6bdb4846ec53d6656fea7e21ea0f839f1699a38bea1c994213c4e002829f6808c46c9ab1b78697fb6bfdb7bc873cbf92028872be9a44f9deba86a59c7d4be10093b8a59269949040d52e8bc4dfd654d2d4edc48201b961917111714a4d239a785eaec74e2d23e20000000000000000000000000000000000000000000000000000000000000041c93dd3421e0767d7b8e29e7bc6b2f9dcac3a038556b67ec3130526dfadc051d3416bf1d7615b403b903d745ba31f478e0f8262b95940d52838658c436dd6bd891b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb5ba20abe68182bacb7d6b392a4f64920ab0aea2'
  at: 25944913
  is: ''
  says: that mint's calldata passes just before its block
  for:
  - evidence-1
  - what
- id: reject
  call: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  data: '0x31f5fc5b0000000000000000000000000000000000000000000000000000000000000012175f26572b153b55309756b77331b3e64c02f2d9d8913b928a59096712f41a714576a7b40de21c7794710fa71a37fb47a66aae7af6ef43be2b187dbe9028757d175f26572b153b55309756b77331b3e64c02f2d9d8913b928a59096712f41a714576a7b40de21c7794710fa71a37fb47a66aae7af6ef43be2b187dbe9028757d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c0175f26572b153b55309756b77331b3e64c02f2d9d8913b928a59096712f41a710000000000000000000000000000000000000000000000000000000000000012000000000000000000000000b5ba20abe68182bacb7d6b392a4f64920ab0aea20bdb6eca34f26226aad63cbe435a9d2e134472f2a6ea59aa1f882d31a3a7f2c400000000000000000000000000000000000000000000000000000000018ba2c943ef7e8d99c362128eb906f80433dd7aa96b64d1c230a4a16bd5e6d89a7902e50000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018be30a777a481173f88efee3bfcc8866d46cc973a2c7c10e607a23085e28b612a0945c00000000000000000000000000000000000000000000000000000000018be30a000000000000000000000000000000000000000000000000000000006aa3921f3bdc396a27924f94d1068d1fe0663de6cbc08c29c0449cce5bc75f84714f2385ee02bbe6ddf5f45de194b09c2f9c55235f2e5a3403c418a2c08feeffe6e7620b0000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000000565b498ec43aeaeefec42d985b639905cb85776de6337c9bb8b7177969b2b6920515255e1ea1d9fa19327de3561c02423dc54b8259629bdd56d6bdb4846ec53d6656fea7e21ea0f839f1699a38bea1c994213c4e002829f6808c46c9ab1b78697fb6bfdb7bc873cbf92028872be9a44f9deba86a59c7d4be10093b8a59269949040d52e8bc4dfd654d2d4edc48201b961917111714a4d239a785eaec74e2d23e20000000000000000000000000000000000000000000000000000000000000041c93dd3431e0767d7b8e29e7bc6b2f9dcac3a038556b67ec3130526dfadc051d3416bf1d7615b403b903d745ba31f478e0f8262b95940d52838658c436dd6bd891b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb5ba20abe68182bacb7d6b392a4f64920ab0aea2'
  at: 25944913
  reverts_with: '0xbe336d51000000000000000000000000b96c3e2f8ebe3bc227faf85baa1cf626ba50653200000000000000000000000031b8250d4e78a96c3aa8dce1aad39d85de3acc14'
  says: with one signature byte changed it reverts InvalidAttestationSigner(recovered, stored attestor)
  for:
  - evidence-1
  - what
- id: rotate-ok
  call: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  data: '0x38f29fee000000000000000000000000000000000000000000000000000000000000dead3bdc396a27924f94d1068d1fe0663de6cbc08c29c0449cce5bc75f84714f2385ee02bbe6ddf5f45de194b09c2f9c55235f2e5a3403c418a2c08feeffe6e7620b'
  from: '0xb5ba20abe68182bacb7d6b392a4f64920ab0aea2'
  is: ''
  says: the owner can call setAttestorConfiguration with a new attestor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-denied
  call: '0x268bf959350a31321bc10f91d962f8523a4d8b9d'
  data: '0x38f29fee000000000000000000000000000000000000000000000000000000000000dead3bdc396a27924f94d1068d1fe0663de6cbc08c29c0449cce5bc75f84714f2385ee02bbe6ddf5f45de194b09c2f9c55235f2e5a3403c418a2c08feeffe6e7620b'
  from: '0x31b8250d4e78a96c3aa8dce1aad39d85de3acc14'
  reverts_with: '0x118cdaa7'
  says: the attestor key itself cannot (OwnableUnauthorizedAccount)
  for:
  - evidence-2
- id: store
  bytecode: '0x6f9ba74d0f6a4a7850bda218b6de35be7c105702'
  has: 60206156c75f395f51905f5255
  says: the setter stores to the slot whose key sits at code offset 0x56c7, the attestor slot
  for:
  - action
  - evidence-2
  - justification
- id: topic
  bytecode: '0x6f9ba74d0f6a4a7850bda218b6de35be7c105702'
  has: 7f506fab649a5abab7cef01557def085042eae5dc58f5f9450878170f05ef6168b
  says: the code emits AttestorConfigurationUpdated
  for:
  - notes
- id: gasall
  bytecode: '0x6f9ba74d0f6a4a7850bda218b6de35be7c105702'
  has: 60015afa
  says: the precompile call forwards all remaining gas
  for:
  - notes
- id: no1271a
  bytecode: '0x6f9ba74d0f6a4a7850bda218b6de35be7c105702'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: no1271b
  bytecode: '0x6f9ba74d0f6a4a7850bda218b6de35be7c105702'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector
  for:
  - what
- id: no1271c
  bytecode: '0x6f9ba74d0f6a4a7850bda218b6de35be7c105702'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-268bf959, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-1967 proxy for the ERC-721 ''Wrapped Pixel Proof Test Collection'', whose unverified implementation
    (bytecode evidence, candidate) mints on attestations ECDSA-signed by a stored attestor key (no code), with no
    ERC-1271 selector in any form and all gas forwarded. A replayed real mint passes, and one changed signature
    byte reverts with InvalidAttestationSigner. The live owner can replace the key with setAttestorConfiguration.
    Migration notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). Another mint function uses a settlement
    verifier, and pending deposits return without a signature. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accept/reject eth_calls show mintWithAttestation reverts InvalidAttestationSigner unless ecrecover gives the stored attestor; not paused; owner EOA can call setAttestorConfiguration, attestor cannot"
  claims: "e9382de917fc7dce44200885354bc1594b5bb1e069ca141f8a896d49075aca3a"
related: []
---

## What happens

This test NFT collection mints through mintWithAttestation when a stored attestor key signs the attestation; minting is not paused. If that key's account takes real code, attested mints fail until the owner stores a new attestor; an EIP-7702 delegation keeps working.

## Evidence

- [A real mint](https://etherscan.io/tx/0x8c8554024706f7b510aca843f59a34f028b7f23f84a27560bae150670847c723) passes the attestor check; the same call with one signature byte changed reverts with InvalidAttestationSigner, naming the stored key.
- The [owner](https://etherscan.io/address/0xb5ba20abe68182bacb7d6b392a4f64920ab0aea2) can store a new attestor with setAttestorConfiguration; the attestor key itself cannot.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code (VERSION 0.6.0-attested-test). mintWithAttestation (0x31f5fc5b) builds an EIP-712 digest, recovers the signer through the ecrecover precompile with all remaining gas forwarded (PUSH1 1, GAS, STATICCALL), and reverts with InvalidAttestationSigner(recovered, expected) unless the recovered address equals attestorSigner, kept in the namespaced slot 0x67454892...0400 (0x31b8...acc14 at the block). setAttestorConfiguration (0x38f29fee) is owner-only (OwnableUnauthorizedAccount for anyone else). It rejects a zero or self address and zero hashes, then writes the new signer to that slot and emits AttestorConfigurationUpdated. The owner 0xb5ba...aea2 is an EOA with nonce 80 that sent the recent mints. It is also the UUPS upgrade authority.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: the implementation holds neither 0x1626ba7e, its OpenZeppelin 5.6 shifted form 0x0b135d3f, nor the legacy 0x20c13b0b.
- Ruled out: A fixed gas amount for the recovery: the one precompile call forwards GAS, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: A signature another party already holds and acted on: the attestation is checked in the same call that mints, so this is a notice and not a rated finding.
- Ruled out: Another function (0x59e21ca0) also mints, through a settlement verifier and a registry; this card does not claim attested minting is the only way to mint.
- Ruled out: The attestor key 0x31b8...acc14 has never sent a transaction and has no code at the block, so it is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
