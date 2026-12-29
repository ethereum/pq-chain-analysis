---
id: dvn-589dedbd-rotate-signer-before-migrating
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
  address: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  name: DVN
  project: layerzero
  code: verified
  code_url: https://etherscan.io/address/0x589dedbd617e0cbcb916a9223f4d1300c294236b#code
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
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: len
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 82
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - evidence-1
  - what
- id: committee
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 95
  has: if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner adds or removes a signer and runs only when the DVN calls itself
  for:
  - action
  - notes
  - justification
  - what
- id: self
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/DVN.sol
  line: 87
  has: if (address(this) != msg.sender) {
  says: 'onlySelf: the caller must be the DVN itself'
  for:
  - action
  - notes
  - what
- id: exec
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute, the only way the DVN calls itself, checks the quorum signatures on each instruction
  for:
  - action
  - notes
  - justification
  - what
- id: qca
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: the signer quorum can appoint an admin without any existing admin
  for:
  - action
- id: q
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: '2'
  says: quorum is 2
  for:
  - evidence-1
  - justification
  - what
- id: n
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: signerSize()(uint64)
  is: '3'
  says: the set has 3 signers
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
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
  args: ["0x58538e6a46e07434d7e7375bc268d3cb839c0133", 30102]
  is: [20, 2, 3, 2, ["0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0x8bd47cbd47980cc6f3f8451fa7586548014b10db"], ["0x380275805876ff19055ea900cdb2b46a94ecf20d", "0x394fe81886baf6e2d5bee37ffa24b07133c320c6", "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"]]
  at: 26726400
  says: "application 0x5853…0133 requires this verifier for messages from chain 30102"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000058538e6a46e07434d7e7375bc268d3cb839c0133000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a110000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0xe8dc0fab349ea169283c48ccfd09d797e6db7c94"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000058538e6a46e07434d7e7375bc268d3cb839c0133000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a110000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-proposer
  call: "0xe8dc0fab349ea169283c48ccfd09d797e6db7c94"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862"]
  is: true
  at: 26726400
  says: "a multisig may propose in the delegate, a timelock"
  for: [justification, evidence-3, notes]
- id: switch-executor
  call: "0xe8dc0fab349ea169283c48ccfd09d797e6db7c94"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862"]
  is: true
  at: 26726400
  says: "the same multisig may execute there"
  for: [justification, evidence-3, notes]
- id: switch-delay
  call: "0xe8dc0fab349ea169283c48ccfd09d797e6db7c94"
  fn: "getMinDelay()(uint256)"
  is: 86400
  at: 26726400
  says: "the timelock waits one day"
  for: [justification, evidence-3, notes]
- id: switch-threshold
  call: "0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862"
  fn: "getThreshold()(uint256)"
  is: 5
  at: 26726400
  says: "that multisig acts on this many signatures"
  for: [justification, evidence-3, notes]
- id: switch-owners
  call: "0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862"
  fn: "getOwners()(address[])"
  is: ["0x66096e581863ec2682e4e317da41b80510a274f6", "0x18d32b1ab042b5e9a3430e77fde8b4783a019234", "0xb93c042c688f1cf038bab03c4f832f2630bb7d8f", "0x66892c66711b2640360c3123e6c23c0cfa50550f", "0xe3f95f2e1adec092337fb5d93c1fe87558658b11", "0x99682f56f4cccf61bd7e449924f2f62d395e1e45", "0x980742edea6b0df3566c19ff4945c57e95449a13", "0x54d0d64f7326b128959bf37ed7b5f2510656a471", "0xe987e14b2e204fdf5827a3cfca7d476e8df6a99e", "0xe5ca87da3a209ad85fdcbb515e1bd92644e9e1a6"]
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
- id: operator
  ref: "https://github.com/LayerZero-Labs/lz-address-book/blob/c7c7c8f1cde9612fee901d81bffd1c9cb7f724d3/src/generated/LZWorkers.sol#L777"
  says: "LayerZero Labs' own address book lists this verifier as LayerZero Labs'"
  for: [project]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-589dedbd, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LayerZero DVN signers must be replaced before their accounts move to real code. This LayerZero
    DVN verifies messages only with ECDSA signatures from two of its three stored signers. If two of its signers
    move to real code, it stops verifying and can no longer change its signers, which needs the same signatures.
    An EIP-7702 delegation keeps working. Replace a signer through a signed setSigner instruction in execute before
    that signer''s account moves to INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter
    agreed.'
- who: "skylenet:T-01a2be8d-bbca-72cb-851c-b4f498b01d16, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 /home/user/workspace/.amp/in/orb-backup/pq_reader.py {prompt} {folder}: Claims match checks: quorum 2 of 3, setSigner only through quorum execute, ENA requires it and the timelock's 5-of-10 Safe can switch."
  claims: "6ff200f4d9ad992a4a77b4dd52116161e85ddf69c36a1a70fd4a46e43aba97c0"
- who: "skylenet:T-01a2c0a8-65f7-7314-8d57-15d26b84741b, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LayerZero stays the team, now backed by its own address book at a full commit naming this verifier as LayerZero Labs'; History line added and only its check and History differ from main."
  claims: "7050d5fccd0df02a373f2d3374f955b3aed772deb38d21082619c8be86a138f5"
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from two of its three signers. If two of them take real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x589dedbd617e0cbcb916a9223f4d1300c294236b#code) recovers each signature with ECDSA and requires two distinct addresses from the stored set.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [ENA](https://etherscan.io/address/0x58538e6a46e07434d7e7375bc268d3cb839c0133) is one application that requires it; its delegate, a one-day timelock run by a [5-of-10 multisig](https://etherscan.io/address/0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862), can name another verifier.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (line 81) requires quorum*65 bytes (line 82), recovers each signature with ECDSA.tryRecover (line 91, ecrecover) and requires ascending addresses in the signer set (line 95). At the block quorum is 2 of 3 signers. DVN.execute (line 171, ADMIN_ROLE) checks these signatures on each instruction before calling its target; setSigner and setQuorum are onlySelf (line 87), so they run only through execute with quorum signatures. quorumChangeAdmin (line 132) lets the quorum appoint an admin without one. Once 2 signer(s) have real code, no quorum can sign: verification and every signer change stop, and the contract is not upgradeable. The DVN holds no ETH (its tokens were not read); the money at stake sits in the OApps that require it.

### Checks

- Readers (check `readers`): at block 26,726,400, 2,253 applications need this verifier on an open route. 2,091 have an owner or delegate, not zero, who can name another. For 162 nobody was found who can; the record lists them (check `reader-list`). 1,049 more name it only as an optional verifier that others cover. Rated by most of them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, a one-day timelock (0xe8dc0fab); the 5-of-10 Safe 0x3b0aaf6e proposes and executes there. A call from it passes; a stranger's is refused.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verifySignatures only calls tryRecover.
- Ruled out: an upgrade path: the DVN is not a proxy.
- Ruled out: a signer change without signatures: setSigner is onlySelf and only execute or quorumChangeAdmin, both checking quorum signatures, reach it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: INFORMATIONAL to HIGH: rated by the applications that need it, most of which their owners can switch (#6053).
- 2026-12-28: names who can switch the example application.
- 2026-12-29: #6359: the team is still LayerZero, now by a source that says it runs this verifier.
