---
id: dvn-38179d3b-rotate-signer-before-migrating
format: 2
title: LayerZero DVN signers must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: "If its signers take real code, no application's messages stop: none needs this verifier."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
  name: DVN
  project:
  code: verified
  code_url: https://etherscan.io/address/0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace a signer through a signed setSigner instruction in execute before that signer's account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: len
  source: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
  file: contracts/uln/dvn/MultiSig.sol
  line: 82
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly quorum signatures are required
  for:
  - evidence-1
  - what
- id: committee
  source: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
  file: contracts/uln/dvn/MultiSig.sol
  line: 95
  has: if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);
  says: each recovered address must be in the stored signer set
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: setSigner adds or removes a signer and runs only when the DVN calls itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: self
  source: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
  file: contracts/uln/dvn/DVN.sol
  line: 87
  has: if (address(this) != msg.sender) {
  says: 'onlySelf: the caller must be the DVN itself'
  for:
  - action
  - evidence-2
  - what
- id: exec
  source: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute, the only way the DVN calls itself, checks the quorum signatures on each instruction
  for:
  - action
  - evidence-2
  - justification
  - what
- id: qca
  source: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
  file: contracts/uln/dvn/DVN.sol
  line: 132
  has: function quorumChangeAdmin(ExecuteParam calldata _param) external {
  says: the signer quorum can appoint an admin without any existing admin
  for:
  - action
- id: q
  call: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
  fn: quorum()(uint64)
  is: '1'
  says: quorum is 1
  for:
  - evidence-1
  - justification
  - what
- id: n
  call: '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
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
  - '0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8'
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38179d3b, the row's refuter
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
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL migration notice holds: the DVN verifies only with ECDSA signer quorums, signer rotation needs the same quorum, and the readers find only optional verifiers that others cover; only the signer's own move to code stops it, and rotating first avoids that."
  claims: "89d02982c4662ea39f001ec06d14ac4d97b1e4d1e6bcb5f12a22d10f0037eac7"
related: []
---

## What happens

This LayerZero verifier attests messages only with ECDSA signatures from its one signer. If that signer takes real code, it stops attesting and can't change its signers. No application needs it to receive a message.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8#code) recovers each signature with ECDSA and requires one address from the stored set.
- [setSigner](https://etherscan.io/address/0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8#code) runs only when the DVN calls itself, through execute with the quorum's signatures.

## Reviewer notes

### Mechanism

MultiSig.verifySignatures (line 81) requires quorum*65 bytes (line 82), recovers each signature with ECDSA.tryRecover (line 91, ecrecover) and requires ascending addresses in the signer set (line 95). At the block quorum is 1 of 1 signers. DVN.execute (line 171, ADMIN_ROLE) checks these signatures on each instruction before calling its target; setSigner and setQuorum are onlySelf (line 87), so they run only through execute with quorum signatures. quorumChangeAdmin (line 132) lets the quorum appoint an admin without one. Once 1 signer(s) have real code, no quorum can sign: verification and every signer change stop, and the contract is not upgradeable. The DVN holds no ETH; the money at stake sits in the OApps that require it.

### Checks

- Readers (check `readers`): at block 26,726,400, it is named only as an optional verifier that others cover. Nobody's money waits on it: INFORMATIONAL (the census on #6053).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verifySignatures only calls tryRecover.
- Ruled out: an upgrade path: the DVN is not a proxy.
- Ruled out: a signer change without signatures: setSigner is onlySelf and only execute or quorumChangeAdmin, both checking quorum signatures, reach it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: stays INFORMATIONAL: rated by the applications that name it (#6053).
- 2026-12-29: #6359: the team is who runs this verifier, not LayerZero, who wrote its code; nobody's own source names it, so it is empty.
- 2026-12-31: read and confirmed for #6856.
