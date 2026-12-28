---
id: dvn-7e65bdd1-rotate-signer-before-migrating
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
  address: '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
  name: DVN
  code: verified
  code_url: https://etherscan.io/address/0x7e65bdd15c8db8995f80abf0d6593b57dc8be437#code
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
  source: '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: committee
  source: '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
  file: contracts/uln/dvn/MultiSig.sol
  line: 95
  has: if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - what
- id: len
  source: '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
  file: contracts/uln/dvn/MultiSig.sol
  line: 82
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - what
- id: exec
  source: '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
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
  source: '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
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
  source: '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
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
  call: '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
  fn: quorum()(uint64)
  is: '1'
  says: quorum 1
  for:
  - justification
  - what
- id: size
  call: '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
  fn: signerSize()(uint64)
  is: '1'
  says: 1 signers
  for:
  - justification
  - what
- id: paused
  call: '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e65bdd15c8db8995f80abf0d6593b57dc8be437'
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
  args: ["0x23e086a3ad04e8dab40c263fe18fa1f32ed28fb7", 30109]
  is: [768, 4, 0, 0, ["0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0x7e65bdd15c8db8995f80abf0d6593b57dc8be437", "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"], []]
  at: 26726400
  says: "application 0x23e0…8fb7 requires this verifier for messages from chain 30109"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000023e086a3ad04e8dab40c263fe18fa1f32ed28fb7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8c9c001f821c04513616fd7962b2d8c62f925fd2"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000023e086a3ad04e8dab40c263fe18fa1f32ed28fb7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-key
  code: "0x8c9c001f821c04513616fd7962b2d8c62f925fd2"
  is: empty
  at: 26726400
  says: "the delegate is a plain account, held by a key"
  for: [justification, evidence-3, notes]
- id: switch-key-live
  nonce: "0x8c9c001f821c04513616fd7962b2d8c62f925fd2"
  min: 135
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
- who: r-7e65bdd1, the row's refuter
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
- who: "skylenet:T-01a2be8d-bbca-72cb-851c-b4f498b01d16, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 /home/user/workspace/.amp/in/orb-backup/pq_reader.py {prompt} {folder}: Claims match checks: quorum 1 of 1, signer with no code, setSigner only through execute, Latte requires it and its plain delegate can switch."
  claims: "c22183c1d156382cfd0d5d6ceec8b32d53977be26a8a5a4fcd78c21bae845d0e"
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from its one signer. If that signer takes real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures and execute](https://etherscan.io/address/0x7e65bdd15c8db8995f80abf0d6593b57dc8be437#code) recover each signature with ECDSA; setSigner runs only through execute.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [Latte](https://etherscan.io/address/0x23e086a3ad04e8dab40c263fe18fa1f32ed28fb7) is one application that requires it; its delegate, [a plain account](https://etherscan.io/address/0x8c9c001f821c04513616fd7962b2d8c62f925fd2), can name another verifier.

## Reviewer notes

### Mechanism

execute (admin role) hashes each call and checks verifySignatures: exactly quorum (1) 65-byte signatures, each recovered with ECDSA.tryRecover, ascending, and in the signer set (1 signers at the block). setSigner and setQuorum are onlySelf, so a key change needs a signed execute. quorumChangeAdmin grants the admin role on quorum signatures alone, so the signers do not depend on a live admin. Once 1 signer(s) have real code no quorum can sign, rotation included, and only a new deployment helps. The DVN is not paused and holds no ETH (its tokens were not read); the money at stake sits in the OApps that require it.

### Checks

- Readers (check `readers`): at block 26,726,400, 10 applications need this verifier on an open route. 10 have an owner or delegate, not zero, who can name another. 7 more name it only as an optional verifier that others cover. Rated by them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, a plain account (0x8c9c001f) that has sent transactions. A call from it passes; a stranger's is refused.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: verifySignatures only recovers with ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: INFORMATIONAL to HIGH: rated by the applications that need it, which their owners can switch (#6053).
- 2026-12-28: names who can switch the example application.
