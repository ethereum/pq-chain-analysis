---
id: myavatarnationpass-4f82c09b-rotate-signer-before-migrating
format: 2
title: Whitelist mint signers must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A signer that takes real code stops being recovered; the owner's setters can replace each signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  name: MyAvatarNationPass
  code: verified
  code_url: https://etherscan.io/address/0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x42f521e6a0deb14ea030c4e4f72331a8a04439c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer with its setter before moving that signer's account to real code.
evidence_level: source
checks:
- id: name-line
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: contract MyAvatarNationPass is ERC721A, Ownable {
  says: the contract declaration line
  line: 19
  for:
  - name
- id: gm-head
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: function guardianMint(
  says: the guardian mint function header
  line: 74
  for:
  - what
- id: cwm-head
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: function citizenWhitelistMint(
  says: the citizen whitelist mint function header
  line: 118
  for:
  - what
- id: gm-body
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: whitelistSigned(msg.sender, signature)
  says: guardianMint calls whitelistSigned with the caller and the signature
  lines:
  - 74
  - 110
  for:
  - what
- id: cwm-body
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: whitelistSignedCitizen(msg.sender, signature)
  says: citizenWhitelistMint calls whitelistSignedCitizen with the caller and the signature
  lines:
  - 118
  - 157
  for:
  - what
- id: ws-head
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: function whitelistSigned(
  says: the guardian signature check header
  line: 227
  for:
  - evidence-1
- id: ws-cmp
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: signerAddress ==
  says: 'whole function: the stored signer is compared with the recovered address'
  lines:
  - 227
  - 235
  for:
  - evidence-1
  - justification
  - what
- id: ws-rec
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: ECDSA.toEthSignedMessageHash(_hash).recover(signature);
  says: 'whole function: the address is recovered from the signature with ECDSA'
  lines:
  - 227
  - 235
  for:
  - evidence-1
  - what
- id: wsc-head
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: function whitelistSignedCitizen(
  says: the citizen signature check header
  line: 242
  for:
  - notes
- id: wsc-cmp
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: citizenSignerAddress ==
  says: 'whole function: the stored citizen signer is compared with the recovered address'
  lines:
  - 242
  - 250
  for:
  - justification
  - what
- id: wsc-rec
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: ECDSA.toEthSignedMessageHash(_hash).recover(signature);
  says: 'whole function: the address is recovered from the signature with ECDSA'
  lines:
  - 242
  - 250
  for:
  - what
- id: signer-decl
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: address private signerAddress;
  says: the guardian signer variable declaration
  line: 45
  for:
  - notes
- id: csigner-decl
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: address private citizenSignerAddress;
  says: the citizen signer variable declaration
  line: 46
  for:
  - notes
- id: stage-decl
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: uint8 public stage;
  says: the stage variable declaration
  line: 42
  for:
  - notes
- id: gm-stage
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: require(stage == 1,
  says: guardianMint requires stage 1
  line: 79
  for:
  - what
- id: cwm-stage
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: stage == 2,
  says: citizenWhitelistMint requires stage 2
  line: 124
  for:
  - what
- id: gm-cap
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: guardiansMinted + _mintAmount <= GUARDIAN_MAX_SUPPLY
  says: guardianMint requires the guardians minted plus the amount to be at most the guardian cap
  lines:
  - 94
  - 97
  for:
  - notes
- id: gcap-decl
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: uint256 public GUARDIAN_MAX_SUPPLY = 111;
  says: the guardian cap declaration
  line: 26
  for:
  - notes
- id: gmint-decl
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: uint256 public guardiansMinted;
  says: the guardians minted counter declaration
  line: 28
  for:
  - notes
- id: stage-read
  call: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  fn: stage()(uint8)
  is: '1'
  says: stage reads 1
  for:
  - what
- id: gmint-read
  call: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  fn: guardiansMinted()(uint256)
  is: '5'
  says: 5 guardians minted
  for:
  - notes
- id: gcap-read
  call: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  fn: GUARDIAN_MAX_SUPPLY()(uint256)
  is: '111'
  says: guardian cap reads 111
  for:
  - notes
- id: signer-slot
  storage: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  slot: '0x14'
  is: '0x0000000000000000000000ad7ebd6c39f7af60f690dfd769491a59c4e9354701'
  says: slot 20 holds the stage byte 01 and the guardian signer address
  for:
  - what
- id: csigner-slot
  storage: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  slot: '0x15'
  is: '0x000000000000000000000000d1e0938a93995385472d91b6219a63d01aaf5a04'
  says: slot 21 holds the citizen signer address
  for:
  - what
- id: signer-code
  code: '0xad7ebd6c39f7af60f690dfd769491a59c4e93547'
  is: empty
  says: the guardian signer address has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xad7ebd6c39f7af60f690dfd769491a59c4e93547'
  is: 0
  says: the guardian signer has sent no transaction
  for:
  - what
- id: csigner-code
  code: '0xd1e0938a93995385472d91b6219a63d01aaf5a04'
  is: empty
  says: the citizen signer address has no code
  for:
  - what
- id: csigner-nonce
  nonce: '0xd1e0938a93995385472d91b6219a63d01aaf5a04'
  is: 0
  says: the citizen signer has sent no transaction
  for:
  - what
- id: set-head
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: function setSignerAddress(address _signer) public onlyOwner {
  says: the guardian signer setter and its guard
  line: 280
  for:
  - action
  - justification
  - what
- id: cset-head
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: contracts/MyAvatarNationPass.sol
  has: function setCitizenSignerAddress(address _signer) public onlyOwner {
  says: the citizen signer setter and its guard
  line: 287
  for:
  - action
  - justification
  - what
- id: owner-read
  call: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  fn: owner()(address)
  is: '0x42f521e6a0deb14ea030c4e4f72331a8a04439c7'
  says: the owner is this address
  for:
  - notes
- id: owner-code
  code: '0x42f521e6a0deb14ea030c4e4f72331a8a04439c7'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x42f521e6a0deb14ea030c4e4f72331a8a04439c7'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: owner-guard
  source: '0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x4f82c09b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer that takes real code stops being recovered; the owner''s setters
    can replace each signer. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both whole-function reads (MyAvatarNationPass.sol:227-235, 242-250) compare stored signers with an ECDSA-recovered address; signers have no code, nonce 0, onlyOwner setters at 280/287; stage reads 1."
  claims: "44439b1dd9b25b066e89aeebee48f0128b0b1550d186d6dbeaa69f01f485fb50"
related: []
---

## What happens

Whitelist mints compare the address recovered from a signature with a stored signer. Both stored signers have no code and have sent no transaction. Stage reads 1; guardianMint requires 1 and citizenWhitelistMint requires 2. Each signer has an onlyOwner setter.

## Evidence

- [whitelistSigned](https://etherscan.io/address/0x4f82c09b772e1d8623a51bc9c2f7f22f8f96c9aa#code) compares the stored signer with the address recovered from the signature.

## Reviewer notes

### Mechanism

gm-body and cwm-body call the signature checks; ws-cmp and wsc-cmp compare the stored signer with the recovered address; signer-slot and csigner-slot read the stored signers (declared in signer-decl and csigner-decl); set-head and cset-head are the setters with owner-guard, and owner-read, owner-code and owner-nonce read the owner. stage-read with gm-stage and cwm-stage, and gmint-read, gcap-read with gm-cap, read the guards.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Neither signature check function reads an ERC-1271 call: ws-cmp and wsc-cmp are whole-function reads.

### Questions

- Per-wallet mint limits and the ETH sent depend on the caller and were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
