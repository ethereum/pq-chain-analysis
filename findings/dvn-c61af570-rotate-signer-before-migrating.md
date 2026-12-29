---
id: dvn-c61af570-rotate-signer-before-migrating
format: 2
title: "Tokens on their way to Ethereum lock if this LayerZero verifier's keys take code"
status: confirmed
severity: HIGH
justification: "If two of its signers take real code, messages to Ethereum lock until each application's owner switches verifier."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  name: DVN
  code: verified
  code_url: https://etherscan.io/address/0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4#code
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
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: committee
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - what
- id: len
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - what
- id: exec
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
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
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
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
  source: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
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
  call: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  fn: quorum()(uint64)
  is: '1'
  says: quorum 1
  for:
  - justification
  - what
- id: size
  call: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  fn: signerSize()(uint256)
  is: '2'
  says: 2 signers
  for:
  - justification
  - what
- id: paused
  call: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  is: '0'
  says: the DVN holds no ETH
  for:
  - notes
- id: is0
  call: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  fn: isSigner(address)(bool)
  args:
  - '0xd2bc7e94598a2001d6dbfc6f46913d80304ecaf9'
  is: 'true'
  says: 0xd2bc...caf9 is a signer
  for:
  - justification
  - what
- id: code0
  code: '0xd2bc7e94598a2001d6dbfc6f46913d80304ecaf9'
  is: empty
  says: signer 0xd2bc...caf9 has no code
  for:
  - justification
  - what
- id: is1
  call: '0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4'
  fn: isSigner(address)(bool)
  args:
  - '0x2a8400994e4b75a3c5fcaa62e6480a932add92d0'
  is: 'true'
  says: 0x2a84...92d0 is a signer
  for:
  - justification
  - what
- id: code1
  code: '0x2a8400994e4b75a3c5fcaa62e6480a932add92d0'
  is: empty
  says: signer 0x2a84...92d0 has no code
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
  args: ["0xa6275720b3fb1efe3e6ef2b5bf2293148852307d", 30102]
  is: [70, 4, 0, 0, ["0x241c66a979125f230c239e79d103e0c2128c6618", "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4", "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c"], []]
  at: 26726400
  says: "application 0xa627…307d requires this verifier for messages from chain 30102"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a6275720b3fb1efe3e6ef2b5bf2293148852307d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000241c66a979125f230c239e79d103e0c2128c6618000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a694a09494e214a3be3652e4b343b7b81a73ad7"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a6275720b3fb1efe3e6ef2b5bf2293148852307d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000241c66a979125f230c239e79d103e0c2128c6618000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-threshold
  call: "0x1a694a09494e214a3be3652e4b343b7b81a73ad7"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26726400
  says: "that multisig acts on this many signatures"
  for: [justification, evidence-3, notes]
- id: switch-owners
  call: "0x1a694a09494e214a3be3652e4b343b7b81a73ad7"
  fn: "getOwners()(address[])"
  is: ["0x40482b9538a418cb62b92f14cc13d20092b3dbb4", "0x189d409b807ac1949fe82c143270992fe9457607", "0x60f030d621a4ab27dff024a8e43eb36e2d95fb02", "0xaa1e4eef723ceadd137b3ad39ea540da4b092f8e", "0x74a4c329aa5a6bfa16bd32baf37209f4c632173d", "0x020679ff2bc53758bebad1bbe0ab0cf7c1bed241", "0x59702bb067eeae05ac2c1b8c6f30dffd1cc29893"]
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
- who: r-c61af570, the row's refuter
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
    runs a call only when an admin sends it with the signature of one of its 2 signers, recovered with ECDSA and
    matched to its signer set. It stops verifying once all 2 of its signers move to real code (an EIP-7702 delegation
    keeps working); a quorum can swap a signer first. Replace a signer key through execute with setSigner before
    that signer''s account takes real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry.
    Refuter agreed.'
- who: "skylenet:T-01a2bf21-c5ae-76ea-aa91-eafe6e56c8b3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures recovers ECDSA against a fixed two-signer set; rotation is self-only and the receive library requires this DVN, so both signers taking code locks messages (unfixed third-party)."
  claims: "f97ce2f0ebc1d174b37afa5e1af154fb60264745e80dfb83f87cca831dd42d8f"
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from one of its two signers. If both take real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures and execute](https://etherscan.io/address/0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4#code) recover each signature with ECDSA; setSigner runs only through execute.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [USDY](https://etherscan.io/address/0xa6275720b3fb1efe3e6ef2b5bf2293148852307d) is one application that requires it; its delegate, a [4-of-7 multisig](https://etherscan.io/address/0x1a694a09494e214a3be3652e4b343b7b81a73ad7), can name another verifier.

## Reviewer notes

### Mechanism

execute (admin role) hashes each call and checks verifySignatures: exactly quorum (1) 65-byte signatures, each recovered with ECDSA.tryRecover, ascending, and in the signer set (2 signers at the block). setSigner and setQuorum are onlySelf, so a key change needs a signed execute. quorumChangeAdmin grants the admin role on quorum signatures alone, so the signers do not depend on a live admin. Once 2 signer(s) have real code no quorum can sign, rotation included, and only a new deployment helps. The DVN is not paused and holds no ETH; the money at stake sits in the OApps that require it. Signers at the block: 0xd2bc...caf9, 0x2a84...92d0, none with code.

### Checks

- Readers (check `readers`): at block 26,726,400, 10 applications need this verifier on an open route. 10 have an owner or delegate, not zero, who can name another. 3 more name it only as an optional verifier that others cover. Rated by them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, a 4-of-7 Safe (0x1a694a09). A call from it passes; a stranger's is refused.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: verifySignatures only recovers with ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: INFORMATIONAL to HIGH: rated by the applications that need it, which their owners can switch (#6053).
- 2026-12-28: names who can switch the example application.
- 2026-12-28: a line on tokens not read is dropped (#6034).
