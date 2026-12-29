---
id: dvn-373a6e5c-rotate-signer-before-migrating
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
  address: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  name: DVN
  project:
  code: verified
  code_url: https://etherscan.io/address/0x373a6e5c0c4e89e24819f00aa37ea370917aaff4#code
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
  source: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: len
  source: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - evidence-1
  - what
- id: committee
  source: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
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
  source: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  file: contracts/uln/dvn/DVN.sol
  line: 92
  has: if (address(this) != msg.sender) {
  says: 'onlySelf: the caller must be the DVN itself'
  for:
  - action
  - notes
  - what
- id: exec
  source: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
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
  source: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  file: contracts/uln/dvn/DVN.sol
  line: 137
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: the signer quorum can appoint an admin without any existing admin
  for:
  - action
- id: q
  call: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  fn: quorum()(uint64)
  is: '1'
  says: quorum is 1
  for:
  - evidence-1
  - justification
  - what
- id: n
  call: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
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
  - '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  is: '0'
  says: the DVN holds no ETH
  for:
  - notes
- id: s1
  code: '0xd031f474f7e6e28845e1d4856b9b1aef28970397'
  is: empty
  says: signer 0xd031f474f7e6e28845e1d4856b9b1aef28970397 has no code today
  for:
  - justification
- id: set
  call: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  fn: getSigners()(address[])
  is:
  - '0xd031f474f7e6e28845e1d4856b9b1aef28970397'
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
  args: ["0xf211d3b40a74632162f45f4d42a461b663694a9d", 30377]
  is: [1, 3, 0, 0, ["0x06559ee34d85a88317bf0bfe307444116c631b67", "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4", "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"], []]
  at: 26726400
  says: "application 0xf211…4a9d requires this verifier for messages from chain 30377"
  for: [what, evidence-3, notes]
- id: app-switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f211d3b40a74632162f45f4d42a461b663694a9d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a90000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b6700000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a110000000000000000000000000000000000000000000000000000000000000000"
  from: "0x592e0d5f382e83406eadc6532a559a457aae7d3b"
  is: "0x"
  at: 26726400
  says: "the application's delegate can name another verifier in its place"
  for: [what, justification, evidence-3, notes]
- id: app-switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f211d3b40a74632162f45f4d42a461b663694a9d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a90000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b6700000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a110000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777713"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: switch-threshold
  call: "0x592e0d5f382e83406eadc6532a559a457aae7d3b"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26726400
  says: "that multisig acts on this many signatures"
  for: [justification, evidence-3, notes]
- id: switch-owners
  call: "0x592e0d5f382e83406eadc6532a559a457aae7d3b"
  fn: "getOwners()(address[])"
  is: ["0x97df5af9a70f1420e74c11531e8603683c291e59", "0xebb45142b73656824b3cf61b653f737fd758154d", "0x8bb484e9a49b12586fe3243f8bb364e9f61b3c2f", "0x13b76c2be8f7d750c7713160ac606bf810e2a59a", "0x0e25544ce588b125bf45634a734ce161fa6d12b5", "0x6ece2bdb904bcfcb46a3c41b760062e551039101"]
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
- who: r-373a6e5c, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block: quorum 1/1 ECDSA signer, WETH requires it, 4-of-6 delegate can switch, no ERC-1271 or upgrade path."
  claims: "18fe2e54471264385847fe50b344859e4f650fbb859e5f880e0a75646a1172de"
- who: "skylenet:T-01a2c0a8-65f7-7314-8d57-15d26b84741b, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team is empty, the LayerZero-publishing ref removed, and History says who runs it is not named; only project, its check and History differ from main, and every check passed."
  claims: "e4c72b41351dbedfd05128b4af510cdee544a7e8bcc4e88e6d88a6db0c9528c2"
related: []
---

## What happens

Applications on LayerZero that require this verifier get a message, or tokens sent to Ethereum, only after it attests. It attests only with ECDSA signatures from its one signer. If that signer takes real code, those tokens wait until the application's owner names another verifier.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x373a6e5c0c4e89e24819f00aa37ea370917aaff4#code) recovers each signature with ECDSA and requires one address from the stored set.
- LayerZero's [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) takes a message as verified only when every required verifier has attested.
- [WETH](https://etherscan.io/address/0xf211d3b40a74632162f45f4d42a461b663694a9d) is one application that requires it; its delegate, a [4-of-6 multisig](https://etherscan.io/address/0x592e0d5f382e83406eadc6532a559a457aae7d3b), can name another verifier.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (line 93) requires quorum*65 bytes (line 94), recovers each signature with ECDSA.tryRecover (line 104, ecrecover) and requires ascending addresses in the signer set (line 108). At the block quorum is 1 of 1 signers, all accounts without code. DVN.execute (line 176, ADMIN_ROLE) checks these signatures on each instruction before calling its target; setSigner and setQuorum are onlySelf (line 92), so they run only through execute with quorum signatures. quorumChangeAdmin (line 137) lets the quorum appoint an admin without one. Once 1 signer(s) have real code, no quorum can sign: verification and every signer change stop, and the contract is not upgradeable. The DVN holds no ETH (its tokens were not read); the money at stake sits in the OApps that require it.

### Checks

- Readers (check `readers`): at block 26,726,400, 159 applications need this verifier on an open route. 144 have an owner or delegate, not zero, who can name another. For 15 nobody was found who can; the record lists them (check `reader-list`). 101 more name it only as an optional verifier that others cover. Rated by most of them: HIGH (the census on #6053).
- Who can switch: for the application in the Evidence, its delegate, a 4-of-6 Safe (0x592e0d5f). A call from it passes; a stranger's is refused.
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
