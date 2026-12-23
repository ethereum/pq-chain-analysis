---
id: collectible-bd6507e5-rotate-signer-before-migrating
format: 2
title: Signed sale fails if its signer moves to real code; no signer is set today
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a future signer moves to real code, and an admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd6507e58e60f633c38e71036ba950254409ed56'
  name: Collectible
  code: verified
  code_url: https://etherscan.io/address/0xbd6507e58e60f633c38e71036ba950254409ed56#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc852d035129c16387d446dc2b291049b885393e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the sale signer with editSale before moving that signer's account to real code, if the signed sale
  reopens.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbd6507e58e60f633c38e71036ba950254409ed56'
  file: contracts/Collectible.sol
  lines:
  - 430
  - 434
  has: ECDSA.recover(
  says: when requireSignature is set, purchase recovers the signer of the buyer's message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbd6507e58e60f633c38e71036ba950254409ed56'
  file: contracts/Collectible.sol
  line: 436
  has: == saleConfiguration.signerAddress,
  says: the recovered address must equal the stored sale signer
  for:
  - evidence-1
  - justification
  - what
- id: edit
  source: '0xbd6507e58e60f633c38e71036ba950254409ed56'
  file: contracts/Collectible.sol
  lines:
  - 388
  - 408
  has: saleConfiguration.signerAddress = signerAddress;
  says: editSale replaces the stored sale signer and the other sale settings
  for:
  - action
  - evidence-2
  - justification
  - what
- id: editrole
  source: '0xbd6507e58e60f633c38e71036ba950254409ed56'
  file: contracts/Collectible.sol
  line: 398
  has: external onlyRole(CONTRACT_ADMIN_ROLE)
  says: only an account with CONTRACT_ADMIN_ROLE can call editSale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: config
  call: '0xbd6507e58e60f633c38e71036ba950254409ed56'
  fn: saleConfiguration()(bool,bool,uint256,uint256,uint256,uint256,uint256,bool,address,uint256)
  is:
  - false
  - false
  - 0
  - 0
  - 0
  - 0
  - 0
  - false
  - '0x0000000000000000000000000000000000000000'
  - 0
  says: the sale is closed, signatures are not required and the signer is the zero address
  for:
  - evidence-2
  - what
- id: role
  call: '0xbd6507e58e60f633c38e71036ba950254409ed56'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2ce8d04a9c35987429af538825cd2438cc5c5bb5dc427955f84daaa3ea105016'
  - '0xc852d035129c16387d446dc2b291049b885393e1'
  is: true
  says: 0xc852...93e1 holds CONTRACT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: admincode
  code: '0xc852d035129c16387d446dc2b291049b885393e1'
  is: empty
  says: the admin account has no code
  for:
  - action
  - what
- id: adminnonce
  nonce: '0xc852d035129c16387d446dc2b291049b885393e1'
  min: 453
  says: the admin account has sent 453 transactions, so its key is live
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bd6507e5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Collectible: purchase checks one stored sale signer with plain ECDSA, no ERC-1271 path; the sale
    is closed and no signer set at the block, but an admin (a live key) can reopen it with editSale. A key-rotation
    notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter agreed. Candidate: whose and the other
    admin-role holders are open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e8a6a949cfcdf83efbbc41c2426b6358825b7c5bdc3ca39dcae503527b92798e"
related: []
---

## What happens

Collectible's sale can require each buyer to bring an ECDSA signature from a signer kept in its sale settings. The sale is closed and no signer is set today; an admin can reopen it and set one. A signer that moves its account to real code stops counting until an admin replaces it.

## Evidence

- [purchase](https://etherscan.io/address/0xbd6507e58e60f633c38e71036ba950254409ed56#code) recovers the buyer's signature with ECDSA and compares it with the stored signer when signatures are required.
- [editSale](https://etherscan.io/address/0xbd6507e58e60f633c38e71036ba950254409ed56#code) lets a contract admin replace the signer; at this block the sale is off and the signer unset.

## Reviewer notes

### Mechanism

purchase (Collectible.sol, lines 418-480) checks the pause, quantity, isSaleOpen and tokenType, and when requireSignature is set recovers an eth-signed hash of (sender, quantity, tokenType) with OpenZeppelin ECDSA.recover and requires it to equal saleConfiguration.signerAddress (lines 430-439). editSale (lines 388-408, onlyRole CONTRACT_ADMIN_ROLE) rewrites the whole sale configuration, signer included. At block 26,438,999 saleConfiguration is all zero: sale closed, requireSignature false, signer the zero address. The account 0xc852...93e1, which holds CONTRACT_ADMIN_ROLE and DEFAULT_ADMIN_ROLE, has no code and has sent 453 transactions, so it can reopen the sale and set a signer. The signed sale is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: purchase calls ECDSA.recover only (lines 430-439).
- Ruled out: a closed path: the sale settings are all zero, but editSale (onlyRole CONTRACT_ADMIN_ROLE) can set them, and an admin is an account with no code that has sent 453 transactions.
- Ruled out: a failure with nobody migrating: no gas amount is fixed for the recovery, and the dossier lists no replays and no recoveries in the trace window.
- Ruled out: redeem and fusion check no signature; mints there do not depend on the signer.

### Questions

- Whose value: the contract holds no ETH and its sale is closed, so who would rely on a reopened signed sale (buyers, or the operator's proceeds) is not established.
- Which other accounts hold CONTRACT_ADMIN_ROLE needs the RoleGranted logs; only 0xc852d035129c16387d446dc2b291049b885393e1 is checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
