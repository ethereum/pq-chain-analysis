---
id: mendelexoodus-a333f972-fixed-signer
format: 2
title: 'MendelExoodus: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the free or presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  name: MendelExoodus
  code: verified
  code_url: https://etherscan.io/address/0xa333f9722b4980f4aca6e897f97193b25a719bf5#code
  copies: 2
  family: 'a420f10eed75cac6c2adb526e1ad4c67'
  upgradeable: 'no'
  admin: '0x4911bfc29c707d958a5d913459d05732352d6b77'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  file: MendelExoodus.sol
  line: 151
  has: return hash.toEthSignedMessageHash().recover(v, r, s) == signer;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  file: MendelExoodus.sol
  line: 33
  has: address constant signer = 0x6a6b0c3D0c9123777eA2bF2e6344071a18da3c42;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6a6b0c3d0c9123777ea2bf2e6344071a18da3c42'
  is: empty
  says: 'the signer has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  file: 'MendelExoodus.sol'
  line: 64
  has: 'require(isFreeMintActive, "Free mint is not active");'
  says: 'freeMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  fn: 'isFreeMintActive()(bool)'
  is: false
  says: 'At the block isFreeMintActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  file: 'MendelExoodus.sol'
  lines:
  - 144
  - 145
  has: 'function toggleFreeMintStatus() external onlyOwner {'
  says: 'The owner can turn them on with toggleFreeMintStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  fn: 'owner()(address)'
  is: '0x4911bfc29c707d958a5d913459d05732352d6b77'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: day-condition
  source: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  file: 'MendelExoodus.sol'
  line: 83
  has: 'require(saleDay == SaleDay.PRESALE_DAY_1 || saleDay == SaleDay.PRESALE_DAY_2'
  says: 'presaleMint, the other signed entry, needs a presale day'
  for:
  - what
  - evidence-2
  - notes
- id: day-state
  call: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  fn: 'saleDay()(uint8)'
  is: 0
  says: 'At the block the sale day is CLOSED'
  for:
  - what
  - evidence-2
  - notes
- id: day-setter
  source: '0xa333f9722b4980f4aca6e897f97193b25a719bf5'
  file: 'MendelExoodus.sol'
  lines:
  - 140
  - 141
  has: 'function setMintDay(SaleDay day) external onlyOwner {'
  says: 'The owner can set a sale day'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0xa333f9722b4980f4aca6e897f97193b25a719bf5"
  file: "MendelExoodus.sol"
  line: 71
  has: "require(_verifySignature(keccak256(abi.encodePacked(\"free\", msg.sender, maxMintsFree)), v, r, s), \"Invalid sig\");"
  says: "freeMint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: signer-const
  bytecode: "0xa333f9722b4980f4aca6e897f97193b25a719bf5"
  has: "736a6b0c3d0c9123777ea2bf2e6344071a18da3c42"
  says: "the code pushes the constant signer 0x6a6b...3c42"
  for: [what, justification, notes, evidence-3]
- id: owner-code
  code: '0x4911bfc29c707d958a5d913459d05732352d6b77'
  is: empty
  says: 'the owner has no code'
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x4911bfc29c707d958a5d913459d05732352d6b77'
  min: 1
  says: 'the owner is an account that sends transactions'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isFreeMintActive, \"Free mint is not active\");') that fails at the block ( fn: 'isFreeMintActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleFreeMintStatus() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "dbbaa18f24771a2aa11e7f5a4c4914668c7363ae8e83bd06c239c8d4dcc51af1"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MendelExoodus.sol:33 fixes the signer; _verifySignature recovers it (line 151); free and presale mints are off, owner (nonce 91) can reopen; signer has no code; no 1271 path"
  claims: "781480782d22fc5970d7f2d8729e5001883c44348338b65ba42f9cb08fddcd58"
related: []
---

## What happens

MendelExoodus checks the signer's ECDSA signature for free and presale mints, but both signed sales are off. The owner can turn them on; then a signer that takes real code breaks free and presale mints. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xa333f9722b4980f4aca6e897f97193b25a719bf5#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xa333f9722b4980f4aca6e897f97193b25a719bf5#code) and nothing rewrites it; both signed sales are off, and the owner can turn them on.
- The signer kept in the code is [0x6a6b…3c42](https://etherscan.io/address/0x6a6b0c3d0c9123777ea2bf2e6344071a18da3c42), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (MendelExoodus.sol, line 150) recovers a signer on line 151 and tests it on line 151 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 33 of MendelExoodus.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers need the key's signature and lose the free or presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isFreeMintActive() is false, so freeMint, the signed entry, reverts at line 64. The owner, an account without code that has sent transactions, can turn them on with toggleFreeMintStatus (line 144); the path is not closed for good. presaleMint, the other signed entry, needs a presale day (line 83); saleDay() is 0, CLOSED, and setMintDay (line 140) sets it.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-29: screened for a reader: a check ties the signer to the contract (#209).
