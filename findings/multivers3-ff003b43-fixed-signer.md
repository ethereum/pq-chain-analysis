---
id: multivers3-ff003b43-fixed-signer
format: 2
title: 'multivers3: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff003b436c441ea8377dd3756b0e42e549d2704c'
  name: multivers3
  code: verified
  code_url: https://etherscan.io/address/0xff003b436c441ea8377dd3756b0e42e549d2704c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xff003b436c441ea8377dd3756b0e42e549d2704c'
  file: multivers3.sol
  line: 1639
  has: return hash.toEthSignedMessageHash().recover(v, r, s) == signer;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xff003b436c441ea8377dd3756b0e42e549d2704c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff003b436c441ea8377dd3756b0e42e549d2704c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xff003b436c441ea8377dd3756b0e42e549d2704c'
  file: multivers3.sol
  line: 1535
  has: address constant signer = 0xE68be8d5788646A3c9FD61fEc32C2dF27e23FE46;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xe68be8d5788646a3c9fd61fec32c2df27e23fe46'
  is: empty
  says: 'the signer has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xff003b436c441ea8377dd3756b0e42e549d2704c'
  file: 'multivers3.sol'
  line: 1566
  has: 'require(isFreeMintActive, "Free mint is not active");'
  says: 'freeMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xff003b436c441ea8377dd3756b0e42e549d2704c'
  fn: 'isFreeMintActive()(bool)'
  is: false
  says: 'At the block isFreeMintActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xff003b436c441ea8377dd3756b0e42e549d2704c'
  file: 'multivers3.sol'
  lines:
  - 1634
  - 1635
  has: 'function toggleFreeMintStatus() external onlyOwner {'
  says: 'The owner can turn it on with toggleFreeMintStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xff003b436c441ea8377dd3756b0e42e549d2704c'
  fn: 'owner()(address)'
  is: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0xff003b436c441ea8377dd3756b0e42e549d2704c"
  file: "multivers3.sol"
  line: 1573
  has: "require(_verifySignature(keccak256(abi.encodePacked(\"multivers3Free\", msg.sender, maxMintsFree)), v, r, s), \"Invalid sig\");"
  says: "freeMint acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: signer-const
  bytecode: "0xff003b436c441ea8377dd3756b0e42e549d2704c"
  has: "73e68be8d5788646a3c9fd61fec32c2df27e23fe46"
  says: "the code pushes the constant signer 0xe68b...fe46"
  for: [what, justification, notes, evidence-3]
- id: owner-code
  code: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
  is: empty
  says: 'the owner has no code'
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x3ff9b70d82f9c44786cda1490be155f3cff9ce3e'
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
  claims: "c1b5917ff5a131e88e8081f5c49e48786e2f3d43356ee4f8d4b0398d17528dde"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: multivers3.sol:1535 fixes the signer; freeMint recovers it (line 1639); free mint off, owner (nonce 181) can toggle; signer has no code; no 1271 path"
  claims: "fc9c2a32c3ab477a98e5bdae6bff740453c8cafb295270a7880b4ccd56721cfc"
related: []
---

## What happens

multivers3 checks the signer's ECDSA signature for free mints, but the free mint is off. The owner can turn it on; then a signer that takes real code breaks free mints. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xff003b436c441ea8377dd3756b0e42e549d2704c#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xff003b436c441ea8377dd3756b0e42e549d2704c#code) and nothing rewrites it; the free mint is off, and the owner can turn it on with toggleFreeMintStatus.
- The signer kept in the code is [0xe68b…fe46](https://etherscan.io/address/0xe68be8d5788646a3c9fd61fec32c2df27e23fe46), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (multivers3.sol, line 1638) recovers a signer on line 1639 and tests it on line 1639 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 1535 of multivers3.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isFreeMintActive() is false, so freeMint, the signed entry, reverts at line 1566. The owner, an account without code that has sent transactions, can turn it on with toggleFreeMintStatus (line 1634); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-29: screened for a reader: a check ties the signer to the contract (#209).
