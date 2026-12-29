---
id: dvn-38027580-rotate-signer-before-migrating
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
  address: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  name: DVN
  project:
  code: verified
  code_url: https://etherscan.io/address/0x380275805876ff19055ea900cdb2b46a94ecf20d#code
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
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: len
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  file: contracts/uln/dvn/MultiSig.sol
  line: 82
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - evidence-1
  - what
- id: committee
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  file: contracts/uln/dvn/MultiSig.sol
  line: 95
  has: if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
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
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  file: contracts/uln/dvn/DVN.sol
  line: 87
  has: if (address(this) != msg.sender) {
  says: 'onlySelf: the caller must be the DVN itself'
  for:
  - action
  - notes
  - what
- id: exec
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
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
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: the signer quorum can appoint an admin without any existing admin
  for:
  - action
- id: q
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: quorum()(uint64)
  is: '2'
  says: quorum is 2
  for:
  - evidence-1
  - justification
  - what
- id: n
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: signerSize()(uint64)
  is: '2'
  says: the set has 2 signers
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x380275805876ff19055ea900cdb2b46a94ecf20d'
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
  args: ["0xb93e47a4901adccceae4cf7ac4cc74613abb4cf3", 30465]
  is: [5, 2, 2, 1, ["0x380275805876ff19055ea900cdb2b46a94ecf20d", "0x589dedbd617e0cbcb916a9223f4d1300c294236b"], ["0x3a4636e9ab975d28d3af808b4e1c9fd936374e30", "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"]]
  at: 26726400
  says: "application 0xb93e…4cf3 requires this verifier for messages from chain 30465"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b93e47a4901adccceae4cf7ac4cc74613abb4cf3000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000077010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a1100000000000000000000000000000000000000000000000000000000000000020000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e3000000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4"
  from: "0x8893335cb1d4638020c66a88c08726373f119169"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b93e47a4901adccceae4cf7ac4cc74613abb4cf3000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000077010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a1100000000000000000000000000000000000000000000000000000000000000020000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e3000000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-threshold
  call: "0x8893335cb1d4638020c66a88c08726373f119169"
  fn: "getThreshold()(uint256)"
  is: 2
  at: 26726400
  says: "that multisig acts on this many signatures"
  for: [justification, evidence-3, notes]
- id: switch-owners
  call: "0x8893335cb1d4638020c66a88c08726373f119169"
  fn: "getOwners()(address[])"
  is: ["0x59dc82a7ee06d825035d444a9064e8307fa7977a", "0xd3fa4fce22934807cf2fb194284b175bb3b7026e", "0x592ca55189e4a2e082d58d9a088ba2044412719f"]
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
- who: r-38027580, the row's refuter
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
    DVN verifies messages only with ECDSA signatures from two of its two stored signers. If any one of its signers
    moves to real code, it stops verifying and can no longer change its signers, which needs the same signatures.
    An EIP-7702 delegation keeps working. Replace a signer through a signed setSigner instruction in execute before
    that signer''s account moves to INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter
    agreed.'
- who: "skylenet:T-01a2be64-ca43-7321-ba2f-02cd1f35788a, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block: quorum 2/2 ECDSA signers, USDe requires it, 2-of-3 delegate can switch, no ERC-1271 or upgrade path."
  claims: "14e1a7f0dc1d63a4019a0700e1160e971dbff4adb4924241396af406be226640"
- who: "skylenet:T-01a2c0a8-65f7-7314-8d57-15d26b84741b, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team is empty, the LayerZero-publishing ref removed, and History says who runs it is not named; only project, its check and History differ from main, and every check passed."
  claims: "df245b65bb11c477dab312710f824134dd54fb064c68e763451c5f4d260fd4f5"
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from both signers. If one of them takes real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x380275805876ff19055ea900cdb2b46a94ecf20d#code) recovers each signature with ECDSA and requires two distinct addresses from the stored set.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [USDe](https://etherscan.io/address/0xb93e47a4901adccceae4cf7ac4cc74613abb4cf3) is one application that requires it; its delegate, a [2-of-3 multisig](https://etherscan.io/address/0x8893335cb1d4638020c66a88c08726373f119169), can name another verifier.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (line 81) requires quorum*65 bytes (line 82), recovers each signature with ECDSA.tryRecover (line 91, ecrecover) and requires ascending addresses in the signer set (line 95). At the block quorum is 2 of 2 signers. DVN.execute (line 171, ADMIN_ROLE) checks these signatures on each instruction before calling its target; setSigner and setQuorum are onlySelf (line 87), so they run only through execute with quorum signatures. quorumChangeAdmin (line 132) lets the quorum appoint an admin without one. Once 1 signer(s) have real code, no quorum can sign: verification and every signer change stop, and the contract is not upgradeable. The DVN holds no ETH (its tokens were not read); the money at stake sits in the OApps that require it.

### Checks

- Readers (check `readers`): at block 26,726,400, 583 applications need this verifier on an open route. 508 have an owner or delegate, not zero, who can name another. For 75 nobody was found who can; the record lists them (check `reader-list`). 1,157 more name it only as an optional verifier that others cover. Rated by most of them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, a 2-of-3 Safe (0x8893335c). A call from it passes; a stranger's is refused.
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
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
