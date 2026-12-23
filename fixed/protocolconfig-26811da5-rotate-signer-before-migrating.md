---
id: protocolconfig-26811da5-rotate-signer-before-migrating
format: 2
title: Zama KMS signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the KMS signer moves its own account to real code; the host owner can define a new
  context first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26811da5bb417abb9b52de90931955ef25fb28b0'
  name: ProtocolConfig
  project: zama
  code: verified
  code_url: https://etherscan.io/address/0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15#code
  proxy_of: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  copies: 2
  family: bc3f271abbae361048f9a239a88e586b
  upgradeable: 'yes'
  admin: '0xdac4bf3353f6298a1d27a64e5fe4ad66fbee61fa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the host owner define a new KMS context with the node's new signer key before its account takes real
  code.
evidence_level: source
checks:
- id: rec
  source: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  file: contracts/ProtocolConfig.sol
  line: 925
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: each epoch key and CRS attestation is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: match
  source: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  file: contracts/ProtocolConfig.sol
  lines:
  - 926
  - 928
  has: if (recoveredSigner != expectedSigner) {
  says: the recovered address must equal the expected signer or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  file: contracts/ProtocolConfig.sol
  line: 411
  has: address signer = $.kmsNodeByTxSenderForContext[contextId][msg.sender].signerAddress;
  says: the expected signer is the stored signer address of the node that sends the call
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  file: contracts/ProtocolConfig.sol
  line: 457
  has: if (digestCount == $.kmsSignerAddressesForContext[contextId].length) {
  says: the epoch activates only when every signer of the context has confirmed the same result
  for:
  - justification
  - what
- id: signers
  call: '0x26811da5bb417abb9b52de90931955ef25fb28b0'
  fn: getKmsSigners()(address[])
  is:
  - '0x9FE8958A2920985AC7ab8d320fDFaB310135a05B'
  says: the current context has one registered signer
  for:
  - evidence-3
  - what
- id: context
  call: '0x26811da5bb417abb9b52de90931955ef25fb28b0'
  fn: getCurrentKmsContextId()(uint256)
  is: 3166189940082864718613269121331309980362851143201109172953918312716374638593
  says: the active context id is the first KMS context
  for:
  - notes
- id: validctx
  call: '0x26811da5bb417abb9b52de90931955ef25fb28b0'
  fn: isValidKmsContext(uint256)(bool)
  args:
  - 3166189940082864718613269121331309980362851143201109172953918312716374638593
  is: true
  says: the current context is valid and active
  for:
  - what
- id: node
  call: '0x26811da5bb417abb9b52de90931955ef25fb28b0'
  fn: getKmsNodesForContext(uint256)((address,address,string,string)[])
  args:
  - 3166189940082864718613269121331309980362851143201109172953918312716374638593
  is:
  - - '0xa44366bAA26296c1409AD1e284264212029F02f1'
    - '0x9FE8958A2920985AC7ab8d320fDFaB310135a05B'
    - 127.0.0.1
    - s3://kms-bucket-0
  says: the node's stored signer is 0x9FE8958A2920985AC7ab8d320fDFaB310135a05B
  for:
  - evidence-1
  - evidence-3
- id: signercode
  code: '0x9fe8958a2920985ac7ab8d320fdfab310135a05b'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
- id: define
  source: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  file: contracts/ProtocolConfig.sol
  lines:
  - 289
  - 294
  has: ) external virtual onlyACLOwner {
  says: defineNewKmsContextAndEpoch opens a new context and is owner-only
  for:
  - action
  - evidence-2
  - justification
- id: storenode
  source: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  file: contracts/ProtocolConfig.sol
  lines:
  - 859
  - 863
  has: $.kmsSignerAddressesForContext[contextId].push(node.signerAddress);
  says: a new context stores each node's signer address
  for:
  - action
  - evidence-2
- id: acl
  source: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  file: contracts/shared/ACLOwnable.sol
  line: 26
  has: if (msg.sender != Ownable2StepUpgradeable(aclAdd).owner()) {
  says: the owner check reads the owner of the ACL contract
  for:
  - action
  - admin
  - evidence-2
- id: acladd
  source: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  file: addresses/FHEVMHostAddresses.sol
  line: 5
  has: address constant aclAdd = 0xD37e43595Cd6202BCc4e8C24ec30f6bE9B969AC3;
  says: the ACL contract is fixed at 0xD37e43595Cd6202BCc4e8C24ec30f6bE9B969AC3
  for:
  - evidence-2
- id: owner
  call: '0xd37e43595cd6202bcc4e8c24ec30f6be9b969ac3'
  fn: owner()(address)
  is: '0xDac4Bf3353f6298A1d27A64e5fE4ad66FbeE61FA'
  says: the ACL owner is 0xDac4Bf3353f6298A1d27A64e5fE4ad66FbeE61FA
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xdac4bf3353f6298a1d27a64e5fe4ad66fbee61fa'
  min: 1
  says: the ACL owner has sent transactions, so it is a live account
  for:
  - action
  - evidence-2
- id: owneraccount
  code: '0xdac4bf3353f6298a1d27a64e5fe4ad66fbee61fa'
  is: empty
  says: the ACL owner is an account with no code
  for:
  - notes
- id: notowner
  call: '0x26811da5bb417abb9b52de90931955ef25fb28b0'
  fn: defineNewKmsContextAndEpoch((address,address,string,string,int32,string,bytes,string)[],(uint256,uint256,uint256,uint256),string,(bytes,bytes,bytes)[])
  args:
  - []
  - - 1
    - 1
    - 1
    - 1
  - v
  - []
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x21bfda10000000000000000000000000000000000000000000000000000000000000dead'
  says: anyone but the host owner gets NotHostOwner
  for:
  - action
  - evidence-2
- id: project
  source: '0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15'
  file: contracts/ProtocolConfig.sol
  line: 23
  has: github.com/zama-ai/fhevm
  says: the source names the Zama FHEVM repository
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-26811da5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This ProtocolConfig proxy accepts epoch confirmations only on a signature that recovers to a
    stored KMS signer, and the host owner can store a new signer. The study filed the row LOW; a notice that breaks
    only when that key holder moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed
    on every part: one signer, an account with no code, replaceable only by the owner. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: epoch confirmations recover with ECDSA and require the stored signer, and the ACL owner can define a new context with a new signer key."
  claims: "7a4250ebc2d1823f4eff04668d79a838b83f77ab6155438408bfdd88143ef897"
related: []
---

## What happens

This contract records the KMS signer for each context and activates an epoch when every signer confirms the keys with ECDSA. The current context has one signer. A signer whose account takes real code stops recovering, so its epoch confirmation fails; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x9a4cfdacfbde1c60ffccc1b473e9a55b252f1a15#code) recovers each epoch confirmation with ECDSA and requires the node's stored signer.
- `defineNewKmsContextAndEpoch` is owner-only; the [ACL owner](https://etherscan.io/address/0xDac4Bf3353f6298A1d27A64e5fE4ad66FbeE61FA) can define a new context with a new signer key.
- The current context has one signer, [0x9FE8...05B](https://etherscan.io/address/0x9FE8958A2920985AC7ab8d320fDFaB310135a05B), an account with no code.

## Reviewer notes

### Mechanism

confirmEpochActivation (ProtocolConfig.sol lines 386-469) builds an EIP-712 digest for each key and CRS result (lines 419-435) and calls _requireExpectedSigner (lines 425, 437). That recovers with ECDSA.recover (line 925) and reverts unless the recovered address equals the expected signer (lines 926-928), the stored signerAddress of the node whose tx sender called (line 411). A signer confirms once (lines 448-452); the epoch activates only when confirmations for one dataHash equal the context's signer count (line 457). The active context has one signer, 0x9FE8958A2920985AC7ab8d320fDFaB310135a05B (getKmsSigners), with tx sender 0xa44366bAA26296c1409AD1e284264212029F02f1 (getKmsNodesForContext). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so ECDSA.recover reverts and that signer's confirmation fails; an EIP-7702 delegation keeps recovering. The host owner can replace the signer: defineNewKmsContextAndEpoch (lines 289-316, onlyACLOwner) stores new nodes and signer addresses (_storeKmsNode, lines 844-864); mirrorKmsContextAndEpoch (lines 566-586, onlyACLOwner) stores and activates a new context directly. onlyACLOwner checks the owner of the ACL at 0xD37e43595Cd6202BCc4e8C24ec30f6bE9B969AC3 (ACLOwnable.sol line 26); the owner is 0xDac4Bf3353f6298A1d27A64e5fE4ad66FbeE61FA, an EOA with nonce 195.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch: _requireExpectedSigner uses ECDSA.recover only (ProtocolConfig.sol lines 920-929); no ERC-1271 call exists in the source.
- Ruled out: A direct call that does the same: confirmEpochActivation checks the node's ECDSA signatures (lines 425, 437); confirmKmsContextCreation (lines 343-381) is keyed on msg.sender and only confirms a new context.
- Ruled out: A signature checked again later: the node submits its own attestations in the call that checks them (lines 386-439).
- Ruled out: The key unset or already a contract: the current context lists one signer, 0x9FE8...05B (getKmsSigners), the node record maps tx sender 0xa443...f1 to it (getKmsNodesForContext), and its account has no code.
- Ruled out: Setter unreachable: defineNewKmsContextAndEpoch reverts with NotHostOwner for a non-owner caller; the ACL owner 0xDac4...1FA is an EOA with nonce 195; the owner can also call mirrorKmsContextAndEpoch (lines 566-586).
- Ruled out: Path closed or dormant: the current context is valid and active (isValidKmsContext true) and the ACL owner is live.
- Ruled out: No replay: the dossier has no scan or replay leads, and the contract has no transactions in the last 90 days; the finding rests on the verified source and state reads.
- Ruled out: Other addresses running this code: two addresses run this code; this card covers this proxy's own state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
