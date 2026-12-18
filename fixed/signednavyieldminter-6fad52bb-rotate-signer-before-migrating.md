---
id: signednavyieldminter-6fad52bb-rotate-signer-before-migrating
format: 2
title: NAV yield minter signer keys must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a key's account takes real code that cannot answer ERC-1271; the admin can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fad52bb2fbdff41755492c64b08317ff53213a2'
  name: SignedNavYieldMinter
  code: verified
  code_url: https://etherscan.io/address/0x6fad52bb2fbdff41755492c64b08317ff53213a2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2af4fe2fa6fed42a2f2c4ee317cd56496cfe1cc6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Rotate a signer with setKmsSigner or setAccountableSigner before its account takes real code that cannot
  answer ERC-1271.
evidence_level: source
checks:
- id: kms
  source: '0x6fad52bb2fbdff41755492c64b08317ff53213a2'
  file: contracts/yield/SignedNavYieldMinter.sol
  line: 218
  has: SignatureChecker.isValidSignatureNow(kmsSigner, orderHash, orderSig)
  says: the order signature is checked against the stored kmsSigner
  for:
  - evidence-1
  - what
- id: att
  source: '0x6fad52bb2fbdff41755492c64b08317ff53213a2'
  file: contracts/yield/SignedNavYieldMinter.sol
  line: 493
  has: SignatureChecker.isValidSignatureNow(accountableSigner, attHash, attSig)
  says: the statement signature is checked against the stored accountableSigner
  for:
  - what
- id: sigchk
  source: '0x6fad52bb2fbdff41755492c64b08317ff53213a2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 24
  - 29
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: a signature counts on an ECDSA match, or else if the signer's account answers ERC-1271
  for:
  - justification
  - what
- id: setk
  source: '0x6fad52bb2fbdff41755492c64b08317ff53213a2'
  file: contracts/yield/SignedNavYieldMinter.sol
  line: 364
  has: function setKmsSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setKmsSigner replaces the order signer and needs the admin role
  for:
  - action
  - justification
  - what
- id: seta
  source: '0x6fad52bb2fbdff41755492c64b08317ff53213a2'
  file: contracts/yield/SignedNavYieldMinter.sol
  line: 356
  has: function setAccountableSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setAccountableSigner replaces the statement signer and needs the admin role
  for:
  - action
  - justification
  - what
- id: admin
  call: '0x6fad52bb2fbdff41755492c64b08317ff53213a2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2af4fe2fa6fed42a2f2c4ee317cd56496cfe1cc6'
  is: 'true'
  says: the admin address holds the admin role
  for:
  - action
  - justification
  - what
- id: kmscode
  code: '0xfe2f9302c030155f61dfb6e1ecd578957c68f8fa'
  is: empty
  says: the order signer account has no code
  for:
  - what
- id: attcode
  code: '0x837f1950e7b5826c5be5b0925dbaee1b77431b0b'
  is: empty
  says: the statement signer account has no code
  for:
  - what
- id: paused
  call: '0x6fad52bb2fbdff41755492c64b08317ff53213a2'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: kmsget
  call: '0x6fad52bb2fbdff41755492c64b08317ff53213a2'
  fn: kmsSigner()(address)
  is: '0xFE2f9302c030155f61dFB6e1ecd578957c68F8FA'
  says: the stored order signer is the address with no code below
  for:
  - what
- id: attget
  call: '0x6fad52bb2fbdff41755492c64b08317ff53213a2'
  fn: accountableSigner()(address)
  is: '0x837f1950E7B5826c5be5b0925dbAee1B77431b0b'
  says: the stored statement signer is the address with no code below
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6fad52bb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): both signature checks (stored signers) are replaced
    only by admin-only setters; the signers are accounts without code; not paused.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both executeYieldMint (line 218) and _acceptStatement (line 493) verify stored signers with SignatureChecker; both signers are codeless, admin-rotatable, contract not paused; no unsigned mint path."
  claims: "e4b5ab41dd42f0b32f9bd61492e6688391b8440ee65dbb5003d9417b32825f21"
related: []
---

## What happens

Minting needs an order signed by one stored key and a NAV statement signed by a second stored key. Each signature is checked with ECDSA, then by asking the key's account through ERC-1271. Both keys are accounts without code today, and the admin can replace them. The contract is not paused.

## Evidence

- [executeYieldMint](https://etherscan.io/address/0x6fad52bb2fbdff41755492c64b08317ff53213a2#code) checks the order signature against the stored key with SignatureChecker.

## Reviewer notes

### Mechanism

kms and att: both entry paths verify a stored signer with isValidSignatureNow. sigchk: that helper accepts an ECDSA match or an ERC-1271 answer. setk, seta, admin: the setters are admin-only and the admin holds the role. kmsget, attget: the stored signers are 0xFE2f9302…F8FA and 0x837f1950…1b0b. kmscode, attcode: those two addresses have no code at the block. paused: the entry paths are not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback exists (sigchk), so a signer account with code that answers it still counts; the notice is only for code that does not.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
