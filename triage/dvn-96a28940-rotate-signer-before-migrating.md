---
id: dvn-96a28940-rotate-signer-before-migrating
format: 2
title: "Tokens on their way to Ethereum lock if this LayerZero verifier's keys take code"
status: candidate
severity: HIGH
justification: "If one of its signers takes real code, messages to Ethereum lock until each application's owner switches verifier."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  name: DVN
  code: bytecode
  code_url: https://etherscan.io/address/0x96a2894042dfec802a23b1ad02f0314ac24b6010#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Swap each signer key through execute with setSigner before that signer's account takes real code."
evidence_level: source
checks:
- id: ecdsa
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: committee
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - what
- id: len
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - what
- id: exec
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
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
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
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
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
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
  call: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  fn: quorum()(uint64)
  is: '2'
  says: quorum 2
  for:
  - justification
  - what
- id: size
  call: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  fn: signerSize()(uint256)
  is: '2'
  says: 2 signers
  for:
  - justification
  - what
- id: paused
  call: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  is: '0'
  says: the DVN holds no ETH
  for:
  - notes
- id: is0
  call: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  fn: isSigner(address)(bool)
  args:
  - '0x0b1021eb35c14e3341b3927a18eb9a8abd819b2a'
  is: 'true'
  says: 0x0b10...9b2a is a signer
  for:
  - justification
  - what
- id: code0
  code: '0x0b1021eb35c14e3341b3927a18eb9a8abd819b2a'
  is: empty
  says: signer 0x0b10...9b2a has no code
  for:
  - justification
  - what
- id: is1
  call: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  fn: isSigner(address)(bool)
  args:
  - '0x8366d633bdaee01596e7ef06f9d07e670bf800a9'
  is: 'true'
  says: 0x8366...00a9 is a signer
  for:
  - justification
  - what
- id: code1
  code: '0x8366d633bdaee01596e7ef06f9d07e670bf800a9'
  is: empty
  says: signer 0x8366...00a9 has no code
  for:
  - justification
  - what
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0386225466d49a06df836a839c42765f79e6575a/dvn-readers/README.md"
  says: "the search for the applications that name this verifier, and what it found"
  for: [notes, justification]
- id: reader-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0386225466d49a06df836a839c42765f79e6575a/dvn-readers/applications.tsv"
  says: "each application, with its owner and delegate"
  for: [notes]
- id: app-config
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: "getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))"
  args: ["0x60af2681bcc4886935f428a1386a4a68973f7c4f", 30168]
  is: [15, 3, 0, 0, ["0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0x96a2894042dfec802a23b1ad02f0314ac24b6010", "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"], []]
  at: 26726400
  says: "application 0x60af…7c4f requires this verifier for messages from chain 30168"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000060af2681bcc4886935f428a1386a4a68973f7c4f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000060af2681bcc4886935f428a1386a4a68973f7c4f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-threshold
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  fn: "getThreshold()(uint256)"
  is: 6
  at: 26726400
  says: "that multisig acts on this many signatures"
  for: [justification, evidence-3, notes]
- id: switch-owners
  call: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  fn: "getOwners()(address[])"
  is: ["0xc77e153e3c7ab09e9216a21bd3fa2e1f4c24118d", "0xf73546da2f971bd0ed1b3c5f9c01092180db5089", "0xa081e53597173e4e405ef907c630585c22ef089b", "0x50dcf0b40e593301aa75dcb54f36f379607595ce", "0xa3c8f55be8af7402d5192b343e8bfe4bb9795c2f", "0xdc3644e172813adbf6d130262e2416975ac48af3", "0x4a42577bf6e51127c490f3639f5c8b90ec53f5b1", "0x4b6cfeca60f8bdf8abcee10f033f17cb2a928498", "0xe6a04e34d329f912aca478df7fdbe378e30eb0e5", "0xf5b16239f88b54894e03e0293d3d7fddeb9f9070", "0xe75d7324d6bc4e70a200c5e268160332f43b2d2b", "0x3000be80ad204d327990eb403654acd1eaa8eceb", "0xc4143711aa5bd6d37f1b0a690120aa5859e32a93", "0x63a7e8abd9a3771af5ac0bfdef04769c2f9e2916"]
  at: 26726400
  says: "the owners of that multisig"
  for: [justification, evidence-3, notes]
- id: all-required
  source: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  file: "ReceiveUlnBase.sol"
  lines: [97, 101]
  has: "if (!_verified(_config.requiredDVNs[i], _headerHash, _payloadHash, _config.confirmations)) {"
  says: "a message counts as verified only when every required verifier has attested"
  for: [what, justification, evidence-2, notes]
- id: declared-name
  source: '0x96a2894042dfec802a23b1ad02f0314ac24b6010'
  file: contracts/uln/dvn/DVN.sol
  line: 22
  has: contract DVN is
  says: the source Etherscan matches to this bytecode declares DVN
  for:
  - name
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-96a28940, the row's refuter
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
    runs a call only when an admin sends it with 2 of its 2 signers'' signatures, recovered with ECDSA and matched
    to its signer set. It stops verifying once any one of its 2 signers moves to real code (an EIP-7702 delegation
    keeps working); a quorum can swap a signer first. Replace a signer key through execute with setSigner before
    that signer''s account takes real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry.
    Refuter agreed.'
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from both signers. If one of them takes real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures and execute](https://etherscan.io/address/0x96a2894042dfec802a23b1ad02f0314ac24b6010#code) recover each signature with ECDSA; setSigner runs only through execute.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [MNT](https://etherscan.io/address/0x60af2681bcc4886935f428a1386a4a68973f7c4f) is one application that requires it; its delegate, a [6-of-14 multisig](https://etherscan.io/address/0x4e59e778a0fb77fbb305637435c62faed9aed40f), can name another verifier.

## Reviewer notes

### Mechanism

execute (admin role) hashes each call and checks verifySignatures: exactly quorum (2) 65-byte signatures, each recovered with ECDSA.tryRecover, ascending, and in the signer set (2 signers at the block). setSigner and setQuorum are onlySelf, so a key change needs a signed execute. quorumChangeAdmin grants the admin role on quorum signatures alone, so the signers do not depend on a live admin. Once 1 signer(s) have real code no quorum can sign, rotation included, and only a new deployment helps. The DVN is not paused and holds no ETH; the money at stake sits in the OApps that require it. Signers at the block: 0x0b10...9b2a, 0x8366...00a9, none with code.

### Checks

- Readers (check `readers`): at block 26,726,400, 2 applications need this verifier on an open route. 2 have an owner or delegate, not zero, who can name another. Rated by them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, a 6-of-14 Safe (0x4e59e778). A call from it passes; a stranger's is refused.
- Header facts: this address alone, at block 26,438,999. Etherscan shows the source only as a Similar Match, so `code` is bytecode.
- Ruled out: An ERC-1271 path for a signer with code: verifySignatures only recovers with ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: INFORMATIONAL to HIGH: rated by the applications that need it, which their owners can switch (#6053).
- 2026-12-28: names who can switch the example application.
- 2026-12-28: a line on tokens not read is dropped (#6034).
