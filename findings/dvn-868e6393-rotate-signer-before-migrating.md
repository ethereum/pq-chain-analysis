---
id: dvn-868e6393-rotate-signer-before-migrating
format: 2
title: LayerZero DVN signers must be rotated before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "If one signer takes real code, two applications' messages stop, and no tokens wait on them."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  name: DVN
  code: bytecode
  code_url: https://etherscan.io/address/0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace a signer key through execute with setSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: committee
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - what
- id: len
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - what
- id: exec
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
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
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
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
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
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
  call: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  fn: quorum()(uint64)
  is: '2'
  says: quorum 2
  for:
  - justification
  - what
- id: size
  call: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  fn: signerSize()(uint256)
  is: '2'
  says: 2 signers
  for:
  - justification
  - what
- id: paused
  call: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  fn: paused()(bool)
  is: 'false'
  says: not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  is: '0'
  says: the DVN holds no ETH
  for:
  - notes
- id: is0
  call: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  fn: isSigner(address)(bool)
  args:
  - '0x323b238c6276f4805832812c25930c235d1b7490'
  is: 'true'
  says: 0x323b...7490 is a signer
  for:
  - justification
  - what
- id: code0
  code: '0x323b238c6276f4805832812c25930c235d1b7490'
  is: empty
  says: signer 0x323b...7490 has no code
  for:
  - justification
  - what
- id: is1
  call: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
  fn: isSigner(address)(bool)
  args:
  - '0x6e1428d00088760845b8e488819171072efc3057'
  is: 'true'
  says: 0x6e14...3057 is a signer
  for:
  - justification
  - what
- id: code1
  code: '0x6e1428d00088760845b8e488819171072efc3057'
  is: empty
  says: signer 0x6e14...3057 has no code
  for:
  - justification
  - what
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9565717b2cbb63cad0710533ed3a5b296eed7928/dvn-readers/README.md"
  says: "the search for the applications that name this verifier, and what it found"
  for: [notes, justification]
- id: reader-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9565717b2cbb63cad0710533ed3a5b296eed7928/dvn-readers/applications.tsv"
  says: "each application, with its owner and delegate"
  for: [notes]
- id: empty-receive
  source: "0x30da5c8e83a703578f4690f7cb71518d286d7a54"
  file: "Fiat24CryptoDeposit2.sol"
  lines: [475, 482]
  has: ") internal override {\n    }"
  says: "what Fiat24CryptoDeposit2, one of the two applications, does with a message: nothing"
  for: [what, justification, notes]
- id: hash-adapter
  selector: "0x9fbc03780c1aac814e6bad2c35af4f55fcb31d69"
  fn: "getHash(uint256,uint256)"
  says: "the other application serves block hashes of another chain"
  for: [what, justification, notes]
- id: declared-name
  source: '0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6'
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
- who: r-868e6393, the row's refuter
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran. Quorum 2 of 2 plain signers, recovered with ECDSA only (MultiSig.sol 94-108); setSigner and setQuorum run only through the signers' own execute. Of the two applications that need it, one's _lzReceive is empty (lines 475-482) and the other only records block hashes; no storage or code on mainnet to block 26,500,000 holds that one's address, so nobody's money waits. The PQ-5 card is another issue. A Similar Match only, so code: bytecode is right."
  claims: "282decc761ff8d3e7ea21b1747841906e1c5ab6a8206323f4c5fdf241f1bbd15"
related: []
---

## What happens

This LayerZero verifier attests messages only with ECDSA signatures from both signers. If one of them takes real code, it stops attesting and can't change its signers. Two applications need it: one ignores every message it gets, the other records block hashes. No tokens wait on it.

## Evidence

- [verifySignatures and execute](https://etherscan.io/address/0x868e6393aea25e8c7e58bc5d4c90a5237c573ff6#code) recover each signature with ECDSA; setSigner runs only through execute.

## Reviewer notes

### Mechanism

execute (admin role) hashes each call and checks verifySignatures: exactly quorum (2) 65-byte signatures, each recovered with ECDSA.tryRecover, ascending, and in the signer set (2 signers at the block). setSigner and setQuorum are onlySelf, so a key change needs a signed execute. quorumChangeAdmin grants the admin role on quorum signatures alone, so the signers do not depend on a live admin. Once 1 signer(s) have real code no quorum can sign, rotation included, and only a new deployment helps. The DVN is not paused and holds no ETH; the money at stake sits in the OApps that require it. Signers at the block: 0x323b...7490, 0x6e14...3057, none with code.

### Checks

- Readers (check `readers`): at block 26,726,400, two applications need this verifier on an open route. Fiat24CryptoDeposit2 0xd08b421a sends deposits out and does nothing with a message it receives (lines 475-482). 0x9fbc0378 records block hashes from chain 30184; its code is unverified and it holds no token functions. No tokens wait on either: INFORMATIONAL (the census on #6053). No contract's storage or code holds the address of 0x9fbc0378 (all changes and creations to block 26,500,000), so none is set to rely on the hashes it records.
- Header facts: this address alone, at block 26,438,999. Etherscan shows the source only as a Similar Match, so `code` is bytecode.
- Ruled out: An ERC-1271 path for a signer with code: verifySignatures only recovers with ECDSA.
- Ruled out: Funds locked here: the DVN holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: stays INFORMATIONAL: rated by the applications that name it (#6053).
- 2026-12-31: question closed: no contract is set to read 0x9fbc0378 (#6858; skylenet’s trace reading on #6782).
