---
id: qutiepacks-c785d5e1-rotate-signer-before-migrating
format: 2
title: Pack mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer account has to be replaced by updateSigner before it takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  name: QUTIEPacks
  code: verified
  code_url: https://etherscan.io/address/0xc785d5e1502ea3bf603e0c49d687cf6238b220e3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69f0554e003526d90b3927f52625f70f599d4a20'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call updateSigner with a new signer before the current signer account takes real code.
evidence_level: source
checks:
- id: ecdsa-mint
  source: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  file: contracts/QUTIEPacks.sol
  says: mintPack compares the recovered address with signerAddress
  has: require(recoveredSigner == signerAddress
  lines:
  - 303
  - 304
  for:
  - evidence-1
  - what
- id: ecdsa-reveal
  source: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  file: contracts/QUTIEPacks.sol
  says: revealPackOpening compares the recovered address with signerAddress
  has: require(recoveredSigner == signerAddress
  lines:
  - 411
  - 412
  for:
  - what
- id: setter
  source: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  file: contracts/QUTIEPacks.sol
  says: updateSigner writes signerAddress
  has: signerAddress = _newSigner;
  lines:
  - 617
  - 622
  for:
  - action
  - evidence-2
  - justification
- id: setter-guard
  source: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  file: contracts/QUTIEPacks.sol
  says: updateSigner is restricted by onlyOwner
  has: function updateSigner(address _newSigner) external onlyOwner
  line: 617
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  fn: owner()(address)
  is: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  says: owner reads the same account as signerAddress
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  fn: signerAddress()(address)
  is: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  says: signerAddress reads this account
  for:
  - what
- id: signer-nocode
  code: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  is: empty
  says: the signer account has no code
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  is: 33
  says: the signer account's nonce reads 33
  for:
  - what
- id: phase
  call: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  fn: currentPhase()(uint8)
  is: '1'
  says: currentPhase reads 1
  for:
  - what
- id: phase-req
  source: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  file: contracts/QUTIEPacks.sol
  says: mintPack requires phase WHITELIST or PUBLIC
  has: require(currentPhase == MintPhase.WHITELIST || currentPhase == MintPhase.PUBLIC
  line: 273
  for:
  - what
- id: mint-revert
  call: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  fn: mintPack(bytes32,uint256,uint256,bool,bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '9999999999'
  - '1'
  - 'false'
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Minting not open
  says: mintPack reverts with its own phase message
  for:
  - what
- id: chums
  call: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  fn: chumsContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: chumsContract reads zero
  for:
  - what
- id: chums-req
  source: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  file: contracts/QUTIEPacks.sol
  says: revealPackOpening requires chumsContract to be set
  has: require(chumsContract != address(0)
  line: 377
  for:
  - what
- id: claim-pams
  source: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  file: contracts/QUTIEPacks.sol
  says: claimPamsHolderPack requires the PaMs holder phase
  has: require(currentPhase == MintPhase.PAMS_HOLDER
  line: 182
  for:
  - notes
- id: enum
  source: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  file: contracts/QUTIEPacks.sol
  lines:
  - 42
  - 47
  has: "    enum MintPhase {\n        CLOSED,         // Minting disabled\n        PAMS_HOLDER,    // PaMs holders\
    \ can claim 1 pack per PaM (FREE)\n        WHITELIST,      // Only whitelisted users with signature\n      \
    \  PUBLIC          // Anyone can mint with signature\n    }"
  says: MintPhase lists CLOSED, PAMS_HOLDER, WHITELIST, PUBLIC in that order, so 1 is PAMS_HOLDER and 2 and 3 are
    WHITELIST and PUBLIC
  for:
  - what
- id: fn-mint
  source: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  file: contracts/QUTIEPacks.sol
  line: 265
  has: function mintPack(
  says: mintPack is declared here
  for:
  - evidence-1
  - what
- id: fn-reveal
  source: '0xc785d5e1502ea3bf603e0c49d687cf6238b220e3'
  file: contracts/QUTIEPacks.sol
  line: 368
  has: function revealPackOpening(
  says: revealPackOpening is declared here
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc785d5e1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer account has to be replaced by updateSigner before it takes
    real code.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPack (QUTIEPacks.sol:303-304) and revealPackOpening (411-412) compare recover() with signerAddress; updateSigner onlyOwner (617); phase 1 and chums zero read, states stated."
  claims: "0794e6ef33287b58f724f4b049dc316d625fb1fd102251098f61c97a8d3cb48a"
related: []
---

## What happens

mintPack and revealPackOpening require an ECDSA recovery to equal signerAddress. signerAddress reads an account with no code and nonce 33; owner reads it too. currentPhase reads 1, PAMS_HOLDER, where mintPack needs WHITELIST or PUBLIC; chumsContract reads zero where revealPackOpening needs one.

## Evidence

- [mintPack](https://etherscan.io/address/0xc785d5e1502ea3bf603e0c49d687cf6238b220e3#code) compares the recovered address with signerAddress.
- [updateSigner](https://etherscan.io/address/0xc785d5e1502ea3bf603e0c49d687cf6238b220e3#code) is restricted by onlyOwner and writes signerAddress.

## Reviewer notes

### Mechanism

fn-mint, fn-reveal, ecdsa-mint and ecdsa-reveal show the recovery compared with signerAddress; setter and setter-guard show updateSigner restricted by onlyOwner; owner and signer read the same account, signer-nocode and signer-nonce read its code and nonce; phase, enum, phase-req, mint-revert, chums and chums-req read the guards of the two signed functions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: claim-pams: claimPamsHolderPack requires the PaMs holder phase named on its require line; it is a different entitlement, not a twin of the signed call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
