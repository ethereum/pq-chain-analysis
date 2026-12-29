---
id: dvn-cc35923c-rotate-signer-before-migrating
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
  address: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  name: DVN
  code: bytecode
  code_url: https://etherscan.io/address/0xcc35923c43893cc31f2815e216afd7efb60f1fb0#code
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
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: committee
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - what
- id: len
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - what
- id: exec
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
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
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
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
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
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
  call: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  fn: quorum()(uint64)
  is: '1'
  says: quorum 1
  for:
  - justification
  - what
- id: size
  call: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  fn: signerSize()(uint256)
  is: '2'
  says: 2 signers
  for:
  - justification
  - what
- id: paused
  call: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  is: '0'
  says: the DVN holds no ETH
  for:
  - notes
- id: is0
  call: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  fn: isSigner(address)(bool)
  args:
  - '0x16817774ed31ec390ea2f3f041b7b29391480ec6'
  is: 'true'
  says: 0x1681...0ec6 is a signer
  for:
  - justification
  - what
- id: code0
  code: '0x16817774ed31ec390ea2f3f041b7b29391480ec6'
  is: empty
  says: signer 0x1681...0ec6 has no code
  for:
  - justification
  - what
- id: is1
  call: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
  fn: isSigner(address)(bool)
  args:
  - '0xa05dc16591ba80e5fc4bb9fcf8c671ff5a698580'
  is: 'true'
  says: 0xa05d...8580 is a signer
  for:
  - justification
  - what
- id: code1
  code: '0xa05dc16591ba80e5fc4bb9fcf8c671ff5a698580'
  is: empty
  says: signer 0xa05d...8580 has no code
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
  args: ["0x15945526b5c32d963391343e9bc080838fe3e6d9", 30110]
  is: [3600, 2, 0, 0, ["0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0xcc35923c43893cc31f2815e216afd7efb60f1fb0"], []]
  at: 26726400
  says: "application 0x1594…e6d9 requires this verifier for messages from chain 30110"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000015945526b5c32d963391343e9bc080838fe3e6d9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e1000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a110000000000000000000000000000000000000000000000000000000000000000"
  from: "0x40907540d8a6c65c637785e8f8b742ae6b0b9968"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000015945526b5c32d963391343e9bc080838fe3e6d9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e1000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a110000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-vote
  call: "0x40907540d8a6c65c637785e8f8b742ae6b0b9968"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe478de485ad2fe566d49342cbd03e49ed7db3356"
  is: "0x"
  at: 26726400
  says: "the delegate, Curve's agent, runs any call its ownership vote sends"
  for: [justification, evidence-3, notes]
- id: switch-vote-other
  call: "0x40907540d8a6c65c637785e8f8b742ae6b0b9968"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "the agent refuses another account"
  for: [justification, evidence-3, notes]
- id: switch-vote-token
  call: "0xe478de485ad2fe566d49342cbd03e49ed7db3356"
  fn: "token()(address)"
  is: "0x5f3b5dfeb7b28cdbd7faba78963ee202a494e2a2"
  at: 26726400
  says: "that vote counts vote-escrowed CRV"
  for: [justification, evidence-3, notes]
- id: all-required
  source: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  file: "ReceiveUlnBase.sol"
  lines: [97, 101]
  has: "if (!_verified(_config.requiredDVNs[i], _headerHash, _payloadHash, _config.confirmations)) {"
  says: "a message counts as verified only when every required verifier has attested"
  for: [what, justification, evidence-2, notes]
- id: declared-name
  source: '0xcc35923c43893cc31f2815e216afd7efb60f1fb0'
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
- who: r-cc35923c, the row's refuter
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
- who: "skylenet:T-01a2be8d-bbca-72cb-851c-b4f498b01d16, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 11 folder 19 on #6034 (comment 8165350900), for claims 0093e9115aa4; the census (CPerezz:census-01a28342) ran the node part. The reader: Claims match checks: quorum 1 of 2, setSigner only through quorum execute, app requires it and Curve's ownership vote/agent can switch."
  claims: "14f7af6374c07bf361bafe9c3b196d73adebc44a7cd9da22f172de8292fa04ed"
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from one of its two signers. If both take real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures and execute](https://etherscan.io/address/0xcc35923c43893cc31f2815e216afd7efb60f1fb0#code) recover each signature with ECDSA; setSigner runs only through execute.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [A messenger that mints vault shares](https://etherscan.io/address/0x15945526b5c32d963391343e9bc080838fe3e6d9) is one application that requires it; its delegate, Curve's DAO, by [ownership vote](https://etherscan.io/address/0xe478de485ad2fe566d49342cbd03e49ed7db3356), can name another verifier.

## Reviewer notes

### Mechanism

execute (admin role) hashes each call and checks verifySignatures: exactly quorum (1) 65-byte signatures, each recovered with ECDSA.tryRecover, ascending, and in the signer set (2 signers at the block). setSigner and setQuorum are onlySelf, so a key change needs a signed execute. quorumChangeAdmin grants the admin role on quorum signatures alone, so the signers do not depend on a live admin. Once 2 signer(s) have real code no quorum can sign, rotation included, and only a new deployment helps. The DVN is not paused and holds no ETH (its tokens were not read); the money at stake sits in the OApps that require it. Signers at the block: 0x1681...0ec6, 0xa05d...8580, none with code.

### Checks

- Readers (check `readers`): at block 26,726,400, 4 applications need this verifier on an open route. 4 have an owner or delegate, not zero, who can name another. Rated by them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, Curve's agent (0x40907540), which runs what the DAO's ownership vote 0xe478de48 passes, a vote of locked CRV. A call from it passes; a stranger's is refused.
- Header facts: this address alone, at block 26,438,999. Etherscan shows the source only as a Similar Match, so `code` is bytecode.
- Ruled out: An ERC-1271 path for a signer with code: verifySignatures only recovers with ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: INFORMATIONAL to HIGH: rated by the applications that need it, which their owners can switch (#6053).
- 2026-12-28: names who can switch the example application.
