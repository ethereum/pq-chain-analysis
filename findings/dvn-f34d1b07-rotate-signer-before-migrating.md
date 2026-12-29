---
id: dvn-f34d1b07-rotate-signer-before-migrating
format: 2
title: "Tokens on their way to Ethereum lock if this LayerZero verifier's keys take code"
status: confirmed
severity: HIGH
justification: "If its signer takes real code, messages to Ethereum lock until each application's owner switches verifier."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  name: DVN
  code: verified
  code_url: https://etherscan.io/address/0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb#code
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
  source: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: committee
  source: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  file: contracts/uln/dvn/MultiSig.sol
  line: 95
  has: if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - what
- id: len
  source: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  file: contracts/uln/dvn/MultiSig.sol
  line: 82
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - what
- id: exec
  source: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  file: contracts/uln/dvn/DVN.sol
  lines:
  - 171
  - 188
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute runs a call only with a valid quorum of signatures, sent by an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner is callable only by the DVN itself, through execute
  for:
  - action
  - evidence-1
  - justification
  - what
- id: qca
  source: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  file: contracts/uln/dvn/DVN.sol
  lines:
  - 132
  - 154
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: a quorum of signers can grant the admin role with no admin
  for:
  - action
  - justification
  - what
- id: quorum
  call: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  fn: quorum()(uint64)
  is: '1'
  says: quorum 1
  for:
  - justification
  - what
- id: size
  call: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  fn: signerSize()(uint64)
  is: '1'
  says: 1 signers
  for:
  - justification
  - what
- id: paused
  call: '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb'
  is: '0'
  says: the DVN holds no ETH
  for:
  - notes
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
  args: ["0x099c9a1f29822cfb01512db5ab4981cd0487c2c4", 30102]
  is: [70, 4, 0, 0, ["0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4", "0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb", "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c"], []]
  at: 26726400
  says: "application 0x099c…c2c4 requires this verifier for messages from chain 30102"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000099c9a1f29822cfb01512db5ab4981cd0487c2c4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x43997c583ed206770754aa63cc4ef0d326720862"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000099c9a1f29822cfb01512db5ab4981cd0487c2c4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-threshold
  call: "0x43997c583ed206770754aa63cc4ef0d326720862"
  fn: "getThreshold()(uint256)"
  is: 1
  at: 26726400
  says: "that multisig acts on this many signatures"
  for: [justification, evidence-3, notes]
- id: switch-owners
  call: "0x43997c583ed206770754aa63cc4ef0d326720862"
  fn: "getOwners()(address[])"
  is: ["0xc6f4f6e36889d348c4a7475e9fe1c33a1a85cb1e", "0x39358db7c99a9ad47701de4c9551024b76c69e70", "0x83034b193e57464e49fd86263bc044a18ddb3b13", "0x48d411d2a02f0c3e23a3a5ff1454adfc1eb7747f", "0x020679ff2bc53758bebad1bbe0ab0cf7c1bed241", "0x2b4e6cd8aecbc80ab684fceaf1bae696db924d97", "0x38fd5b267e45a5a946aef629c049095cbac4d2cd", "0x26621f75cecad3501202961e81f74b648f9dce80", "0x189d409b807ac1949fe82c143270992fe9457607", "0xdc73dbc1de44e6cc0f8c88e25cf94dc7a68f0b5f", "0x680fc6eb31a99704360a30418df6a4eed92506ff", "0xece6bc29f718085a30b7bc14162b0fad4737e5d0", "0x60f030d621a4ab27dff024a8e43eb36e2d95fb02", "0xaa1e4eef723ceadd137b3ad39ea540da4b092f8e", "0xdb63429afd672b774a1c99b9e8e78229c676c878"]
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f34d1b07, the row's refuter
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
    runs a call only when an admin sends it with the signature of its one signer, recovered with ECDSA and matched
    to its signer set. It stops verifying once its only signer moves to real code (an EIP-7702 delegation keeps
    working); a quorum can swap a signer first. Replace a signer key through execute with setSigner before that
    signer''s account takes real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry. Refuter
    agreed.'
- who: "skylenet:T-01a2bf16-6628-7608-8329-4e03ceb26090, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 /home/user/workspace/.amp/in/orb-backup/reader.py {prompt} {folder}: Claims match checks: quorum 1/1, app requires 4 DVNs, 1-of-15 delegate threshold+owners read."
  claims: "97144284c3c72f7441025b9743152a5066ecc7a44d1a40837b99d94a43d0c95f"
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from its one signer. If that signer takes real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures and execute](https://etherscan.io/address/0xf34d1b07c64c4f4d492ae3ddd0aab0658a2975eb#code) recover each signature with ECDSA; setSigner runs only through execute.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [T-USDY](https://etherscan.io/address/0x099c9a1f29822cfb01512db5ab4981cd0487c2c4) is one application that requires it; its delegate, a [1-of-15 multisig](https://etherscan.io/address/0x43997c583ed206770754aa63cc4ef0d326720862), can name another verifier.

## Reviewer notes

### Mechanism

execute (admin role) hashes each call and checks verifySignatures: exactly quorum (1) 65-byte signatures, each recovered with ECDSA.tryRecover, ascending, and in the signer set (1 signers at the block). setSigner and setQuorum are onlySelf, so a key change needs a signed execute. quorumChangeAdmin grants the admin role on quorum signatures alone, so the signers do not depend on a live admin. Once 1 signer(s) have real code no quorum can sign, rotation included, and only a new deployment helps. The DVN is not paused and holds no ETH; the money at stake sits in the OApps that require it.

### Checks

- Readers (check `readers`): at block 26,726,400, 2 applications need this verifier on an open route. 2 have an owner or delegate, not zero, who can name another. Rated by them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, a 1-of-15 Safe (0x43997c58). A call from it passes; a stranger's is refused.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: verifySignatures only recovers with ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: INFORMATIONAL to HIGH: rated by the applications that need it, which their owners can switch (#6053).
- 2026-12-28: names who can switch the example application.
- 2026-12-28: a line on tokens not read is dropped (#6034).
