---
id: dvn-c9ca319f-rotate-signer-before-migrating
format: 2
title: LayerZero DVN signers must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if any one of its 3 signers moves to real code; a quorum of signers can swap a key with
  setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  name: DVN
  code: verified
  code_url: https://etherscan.io/address/0xc9ca319f6da263910fd9b037ec3d817a814ef3d8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer key through execute with setSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: committee
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - what
- id: len
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - what
- id: exec
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: contracts/uln/dvn/DVN.sol
  lines:
  - 176
  - 193
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute runs a call only with a valid quorum of signatures, sent by an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is callable only by the DVN itself, through execute
  for:
  - action
  - evidence-1
  - justification
  - what
- id: qca
  source: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  file: contracts/uln/dvn/DVN.sol
  lines:
  - 137
  - 159
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: a quorum of signers can grant the admin role with no admin
  for:
  - action
  - justification
  - what
- id: quorum
  call: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  fn: quorum()(uint64)
  is: '3'
  says: quorum 3
  for:
  - justification
  - what
- id: size
  call: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  fn: signerSize()(uint256)
  is: '3'
  says: 3 signers
  for:
  - justification
  - what
- id: paused
  call: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  is: '0'
  says: the DVN holds no ETH
  for:
  - notes
- id: is0
  call: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  fn: isSigner(address)(bool)
  args:
  - '0x4326abf7dfcadfa9a574433b5581cd7c0e874594'
  is: 'true'
  says: 0x4326...4594 is a signer
  for:
  - justification
  - what
- id: code0
  code: '0x4326abf7dfcadfa9a574433b5581cd7c0e874594'
  is: empty
  says: signer 0x4326...4594 has no code
  for:
  - justification
  - what
- id: is1
  call: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  fn: isSigner(address)(bool)
  args:
  - '0x6c1a40bd7ecf7f221bdd9cf0061f8e04c8921c9a'
  is: 'true'
  says: 0x6c1a...1c9a is a signer
  for:
  - justification
  - what
- id: code1
  code: '0x6c1a40bd7ecf7f221bdd9cf0061f8e04c8921c9a'
  is: empty
  says: signer 0x6c1a...1c9a has no code
  for:
  - justification
  - what
- id: is2
  call: '0xc9ca319f6da263910fd9b037ec3d817a814ef3d8'
  fn: isSigner(address)(bool)
  args:
  - '0xb41688afd364ff0498fe974dcf949a12d3801c26'
  is: 'true'
  says: 0xb416...1c26 is a signer
  for:
  - justification
  - what
- id: code2
  code: '0xb41688afd364ff0498fe974dcf949a12d3801c26'
  is: empty
  says: signer 0xb416...1c26 has no code
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9ca319f, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LayerZero DVN signers must be rotated before their accounts take real code. This LayerZero DVN
    runs a call only when an admin sends it with 3 of its 3 signers'' signatures, recovered with ECDSA and matched
    to its signer set. It stops verifying once any one of its 3 signers moves to real code (an EIP-7702 delegation
    keeps working); a quorum can swap a signer first. Replace a signer key through execute with setSigner before
    that signer''s account takes real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry.
    Refuter agreed.'
related: []
---

## What happens

This LayerZero DVN runs a call only when an admin sends it with 3 of its 3 signers' signatures, recovered with ECDSA and matched to its signer set. It stops verifying once any one of its 3 signers moves to real code (an EIP-7702 delegation keeps working); a quorum can swap a signer first.

## Evidence

- [verifySignatures and execute](https://etherscan.io/address/0xc9ca319f6da263910fd9b037ec3d817a814ef3d8#code) recover each signature with ECDSA; setSigner runs only through execute.

## Reviewer notes

### Mechanism

execute (admin role) hashes each call and checks verifySignatures: exactly quorum (3) 65-byte signatures, each recovered with ECDSA.tryRecover, ascending, and in the signer set (3 signers at the block). setSigner and setQuorum are onlySelf, so a key change needs a signed execute. quorumChangeAdmin grants the admin role on quorum signatures alone, so the signers do not depend on a live admin. Once 1 signer(s) have real code no quorum can sign, rotation included, and only a new deployment helps. The DVN is not paused and holds no ETH; the money at stake sits in the OApps that require it. Signers at the block: 0x4326...4594, 0x6c1a...1c9a, 0xb416...1c26, none with code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: verifySignatures only recovers with ECDSA.
- Ruled out: Funds locked here: the DVN holds no ETH at the block.

### Questions

- Rating under the protocol-change table, after #6053: who loses if a signer migrates unprepared, and who can still change the signers.
- How many transactions called this DVN (execute) in the 90 days to block 26,438,999, and which addresses hold its ADMIN_ROLE (RoleGranted/RoleRevoked logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
