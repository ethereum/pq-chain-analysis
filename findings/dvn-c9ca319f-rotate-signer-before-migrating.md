---
id: dvn-c9ca319f-rotate-signer-before-migrating
format: 2
title: "Tokens on their way to Ethereum lock if this LayerZero verifier's keys take code"
status: confirmed
severity: HIGH
justification: "If one of its signers takes real code, messages to Ethereum lock until each application's owner switches verifier."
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
impact: funds-locked
unfixed: third-party
action: "Swap each signer key through execute with setSigner before that signer's account takes real code."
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
  args: ["0x1713bd4cd1b8f0342c48fbd68658605346386324", 30102]
  is: [20, 2, 0, 0, ["0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8"], []]
  at: 26726400
  says: "application 0x1713…6324 requires this verifier for messages from chain 30102"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001713bd4cd1b8f0342c48fbd68658605346386324000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a110000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2750329d505cff310ef1005790f856aa72435420"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001713bd4cd1b8f0342c48fbd68658605346386324000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a110000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-key
  code: "0x2750329d505cff310ef1005790f856aa72435420"
  is: empty
  at: 26726400
  says: "the delegate is a plain account, held by a key"
  for: [justification, evidence-3, notes]
- id: switch-key-live
  nonce: "0x2750329d505cff310ef1005790f856aa72435420"
  min: 32
  at: 26726400
  says: "that account has sent transactions"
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
- who: "skylenet:T-01a2be8d-bbca-72cb-851c-b4f498b01d16, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 /home/user/workspace/.amp/in/orb-backup/pq_reader.py {prompt} {folder}: Claims match checks: quorum 3 of 3, three signers with no code, setSigner only through quorum execute, RADAR requires it and its plain delegate can switch."
  claims: "014c592cedfc698f93fde5a0928727bda103301f64ec97c09541cfc691babc8a"
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from all three signers. If one of them takes real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures and execute](https://etherscan.io/address/0xc9ca319f6da263910fd9b037ec3d817a814ef3d8#code) recover each signature with ECDSA; setSigner runs only through execute.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [RADAR](https://etherscan.io/address/0x1713bd4cd1b8f0342c48fbd68658605346386324) is one application that requires it; its delegate, [a plain account](https://etherscan.io/address/0x2750329d505cff310ef1005790f856aa72435420), can name another verifier.

## Reviewer notes

### Mechanism

execute (admin role) hashes each call and checks verifySignatures: exactly quorum (3) 65-byte signatures, each recovered with ECDSA.tryRecover, ascending, and in the signer set (3 signers at the block). setSigner and setQuorum are onlySelf, so a key change needs a signed execute. quorumChangeAdmin grants the admin role on quorum signatures alone, so the signers do not depend on a live admin. Once 1 signer(s) have real code no quorum can sign, rotation included, and only a new deployment helps. The DVN is not paused and holds no ETH (its tokens were not read); the money at stake sits in the OApps that require it. Signers at the block: 0x4326...4594, 0x6c1a...1c9a, 0xb416...1c26, none with code.

### Checks

- Readers (check `readers`): at block 26,726,400, 71 applications need this verifier on an open route. 70 have an owner or delegate, not zero, who can name another. For 1 nobody was found who can; the record lists them (check `reader-list`). 29 more name it only as an optional verifier that others cover. Rated by most of them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, a plain account (0x2750329d) that has sent transactions. A call from it passes; a stranger's is refused.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: verifySignatures only recovers with ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: INFORMATIONAL to HIGH: rated by the applications that need it, most of which their owners can switch (#6053).
- 2026-12-28: names who can switch the example application.
