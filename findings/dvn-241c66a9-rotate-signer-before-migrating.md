---
id: dvn-241c66a9-rotate-signer-before-migrating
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
  address: '0x241c66a979125f230c239e79d103e0c2128c6618'
  name: DVN
  project:
  code: verified
  code_url: https://etherscan.io/address/0x241c66a979125f230c239e79d103e0c2128c6618#code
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
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: len
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - evidence-1
  - what
- id: committee
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner adds or removes a signer and runs only when the DVN calls itself
  for:
  - action
  - notes
  - justification
  - what
- id: self
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/DVN.sol
  line: 92
  has: if (address(this) != msg.sender) {
  says: 'onlySelf: the caller must be the DVN itself'
  for:
  - action
  - notes
  - what
- id: exec
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute, the only way the DVN calls itself, checks the quorum signatures on each instruction
  for:
  - action
  - notes
  - justification
  - what
- id: qca
  source: '0x241c66a979125f230c239e79d103e0c2128c6618'
  file: contracts/uln/dvn/DVN.sol
  line: 137
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: the signer quorum can appoint an admin without any existing admin
  for:
  - action
- id: q
  call: '0x241c66a979125f230c239e79d103e0c2128c6618'
  fn: quorum()(uint64)
  is: '1'
  says: quorum is 1
  for:
  - evidence-1
  - justification
  - what
- id: n
  call: '0x241c66a979125f230c239e79d103e0c2128c6618'
  fn: signerSize()(uint64)
  is: '1'
  says: the set has 1 signers
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x241c66a979125f230c239e79d103e0c2128c6618'
  is: '0'
  says: the DVN holds no ETH
  for:
  - notes
- id: s1
  code: '0xb7d7bd755ec85ee701f2308ee6f345ce9ae54497'
  is: empty
  says: signer 0xb7d7bd755ec85ee701f2308ee6f345ce9ae54497 has no code today
  for:
  - justification
- id: set
  call: '0x241c66a979125f230c239e79d103e0c2128c6618'
  fn: getSigners()(address[])
  is:
  - '0xb7d7bd755ec85ee701f2308ee6f345ce9ae54497'
  says: the stored signer set
  for:
  - justification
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
  args: ["0xd95e68b16299887c15bd647b4007acd17e5d71d6", 30102]
  is: [20, 5, 0, 0, ["0x0cea5a94f8cd3330c4f84944bf4500f8dacd440c", "0x241c66a979125f230c239e79d103e0c2128c6618", "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf", "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"], []]
  at: 26726400
  says: "application 0xd95e…71d6 requires this verifier for messages from chain 30102"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d95e68b16299887c15bd647b4007acd17e5d71d6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000cea5a94f8cd3330c4f84944bf4500f8dacd440c000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x85dc5c3109c9d9402c68ba0b338052fa973a44c4"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d95e68b16299887c15bd647b4007acd17e5d71d6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000cea5a94f8cd3330c4f84944bf4500f8dacd440c000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-key
  code: "0x85dc5c3109c9d9402c68ba0b338052fa973a44c4"
  is: empty
  at: 26726400
  says: "the delegate is a plain account, held by a key"
  for: [justification, evidence-3, notes]
- id: switch-key-live
  nonce: "0x85dc5c3109c9d9402c68ba0b338052fa973a44c4"
  min: 16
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
- who: r-241c66a9, the row's refuter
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
    DVN verifies messages only with ECDSA signatures from one of its one stored signer. If its only signer moves
    to real code, it stops verifying and can no longer change its signers, which needs the same signatures. An EIP-7702
    delegation keeps working. Replace a signer through a signed setSigner instruction in execute before that signer''s
    account moves to INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a2be64-ca43-7321-ba2f-02cd1f35788a, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block: quorum 1/1 ECDSA signer, SYLV requires it, plain-key delegate can switch, no ERC-1271 or upgrade path."
  claims: "5a848f534483b358c03690660199a922adb53f0cf88afbf1a4ed6bf4109f13dc"
- who: "skylenet:T-01a2c0a8-65f7-7314-8d57-15d26b84741b, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team is empty, the LayerZero-publishing ref removed, and History says who runs it is not named; only project, its check and History differ from main, and every check passed."
  claims: "69583cd95f05b7ea99a84d6f73106183acc07883198ecb99d53e6ccd4c8728cc"
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from its one signer. If that signer takes real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x241c66a979125f230c239e79d103e0c2128c6618#code) recovers each signature with ECDSA and requires one address from the stored set.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [SYLV](https://etherscan.io/address/0xd95e68b16299887c15bd647b4007acd17e5d71d6) is one application that requires it; its delegate, [a plain account](https://etherscan.io/address/0x85dc5c3109c9d9402c68ba0b338052fa973a44c4), can name another verifier.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (line 93) requires quorum*65 bytes (line 94), recovers each signature with ECDSA.tryRecover (line 104, ecrecover) and requires ascending addresses in the signer set (line 108). At the block quorum is 1 of 1 signers, all accounts without code. DVN.execute (line 176, ADMIN_ROLE) checks these signatures on each instruction before calling its target; setSigner and setQuorum are onlySelf (line 92), so they run only through execute with quorum signatures. quorumChangeAdmin (line 137) lets the quorum appoint an admin without one. Once 1 signer(s) have real code, no quorum can sign: verification and every signer change stop, and the contract is not upgradeable. The DVN holds no ETH (its tokens were not read); the money at stake sits in the OApps that require it.

### Checks

- Readers (check `readers`): at block 26,726,400, 4 applications need this verifier on an open route. 4 have an owner or delegate, not zero, who can name another. 2 more name it only as an optional verifier that others cover. Rated by them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, a plain account (0x85dc5c31) that has sent transactions. A call from it passes; a stranger's is refused.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verifySignatures only calls tryRecover.
- Ruled out: an upgrade path: the DVN is not a proxy.
- Ruled out: a signer change without signatures: setSigner is onlySelf and only execute or quorumChangeAdmin, both checking quorum signatures, reach it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: INFORMATIONAL to HIGH: rated by the applications that need it, which their owners can switch (#6053).
- 2026-12-28: names who can switch the example application.
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
