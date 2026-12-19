---
id: kmsgeneration-f102cc9a-rotate-signer-before-migrating
format: 2
title: Zama KMS signer keys must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if KMS signers move their own accounts to real code; the host owner can define a new
  context first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf102cc9a9d2174630c394f5b7b7d63104e348daa'
  name: KMSGeneration
  code: verified
  code_url: https://etherscan.io/address/0x5dd95e97287672b5d86dd3a427e855099e5ac940#code
  proxy_of: '0x5dd95e97287672b5d86dd3a427e855099e5ac940'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the host owner define a new KMS context with each node's new signer key before a signer's account moves
  to real code.
evidence_level: source
checks:
- id: rec
  source: '0x5dd95e97287672b5d86dd3a427e855099e5ac940'
  file: contracts/KMSGeneration.sol
  has: address signer = ECDSA.recover(digest, signature);
  says: responses are recovered with ECDSA
  line: 700
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5dd95e97287672b5d86dd3a427e855099e5ac940'
  file: contracts/KMSGeneration.sol
  has: if (node.signerAddress != signerAddress) {
  says: the signer must be the one registered for the sending node
  lines:
  - 833
  - 838
  for:
  - evidence-1
  - justification
  - what
- id: ctx
  source: '0x5dd95e97287672b5d86dd3a427e855099e5ac940'
  file: contracts/KMSGeneration.sol
  has: rotation cannot invalidate in-flight responses
  says: signers are read per KMS context, so a new context brings new keys
  lines:
  - 702
  - 704
  for:
  - action
- id: ctxid
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: getCurrentKmsContextId()(uint256)
  is: '3166189940082864718613269121331309980362851143201109172953918312716374638593'
  says: the current KMS context
  for:
  - action
- id: signers
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: getKmsSignersForContext(uint256)(address[])
  is:
  - '0xe9f7ecff21a2e0ca58ea26ae869fef38ab49ed6f'
  - '0xdc472efa1642d5afb684aaaa546e22fb24aab965'
  - '0xbf05c17beb0bf2f2c78cd491a53a148e035279c3'
  - '0x915055c5f05c0d88bcdf1e3dfba18abd2a18350f'
  - '0x41b19eb4585450db79ac03ba9503106ec7895905'
  - '0x6e5f02cd4b33f0cf4ed5326ac9ee25e5aa8c4921'
  - '0x966188a1f697f6a1b5cfa51495dd8a8a7b5cdb8d'
  - '0x5d0e7033774dd43ee546d49b72bd0b561e52f7c8'
  - '0xdfc9dcb3d206aa164770874f36a4b5ad2ee5194f'
  - '0x7c5eeb4d8ced0101799b8cc212ee874097364f58'
  - '0x7c17be232e5968bda9516478b798b9e90d013fcc'
  - '0x6016dca5e91e62826e3fea1fb0a763602dc1e385'
  - '0xb7978e602d2af68258da614af949e014bf0de0eb'
  says: 13 signers in the current context
  args:
  - '3166189940082864718613269121331309980362851143201109172953918312716374638593'
  for:
  - justification
  - what
- id: thr
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: getKmsGenThresholdForContext(uint256)(uint256)
  is: 7
  says: 7 responses are needed
  args:
  - '3166189940082864718613269121331309980362851143201109172953918312716374638593'
  for:
  - what
- id: ctxown
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: defineNewKmsContext((address,address,string,string)[],(uint256,uint256,uint256,uint256))()
  args:
  - []
  - - 1
    - 1
    - 1
    - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x21bfda10000000000000000000000000000000000000000000000000000000000000dead'
  says: 'anyone but the host owner gets NotHostOwner: only the host owner defines a new KMS context'
  for:
  - action
  - justification
- id: ctxsel
  source: '0x5dd95e97287672b5d86dd3a427e855099e5ac940'
  file: contracts/interfaces/IProtocolConfig.sol
  line: 133
  has: function defineNewKmsContext(KmsNode[] calldata kmsNodes, KmsThresholds calldata thresholds) external;
  says: a new KMS context lists the nodes and their signers
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f102cc9a-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Zama KMS signer keys must be replaced before moving to real code. Zama''s KMSGeneration accepts a
    node''s key-generation response only when signed with ECDSA by the signer the protocol config lists for that
    node; 7 of 13 are needed. A signer whose account takes real code no longer counts; if more than 6 do, key generation
    stops. An EIP-7702 delegation keeps working. Have the host owner define a new KMS context with each node''s
    new signer key before a signer''s account moves INFORMATIONAL PQ-17 (confirmed), kept from the old INFORMATIONAL
    entry. Refuter agreed.'
related: []
---

## What happens

Zama's KMSGeneration accepts a node's key-generation response only when signed with ECDSA by the signer the protocol config lists for that node; 7 of 13 are needed. A signer whose account takes real code no longer counts; if more than 6 do, key generation stops. An EIP-7702 delegation keeps working.

## Evidence

- [_validateEIP712Signature](https://etherscan.io/address/0x5dd95e97287672b5d86dd3a427e855099e5ac940#code) recovers with ECDSA and requires the signer the protocol config registers for the sending node.

## Reviewer notes

### Mechanism

prepKeygenResponse, keygenResponse and crsgenResponse (KMSGeneration.sol lines 290-458) call _validateEIP712Signature (lines 694-707), which recovers with ECDSA.recover and calls _checkKmsContextSignerMatchesTxSender (lines 828-840): the signer must be a KMS signer of the request's context and the signer registered for msg.sender. The ProtocolConfig at 0xd823...a7c4 lists 13 signers for the current context and a generation threshold of 7. A new context with new signer keys is defined in ProtocolConfig by defineNewKmsContext, which reverts with NotHostOwner for anyone but the host owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateEIP712Signature uses ECDSA.recover only (line 700).
- Ruled out: a signature others already relied on: each node submits its own response in the call that checks it, so nothing signed earlier is rechecked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
