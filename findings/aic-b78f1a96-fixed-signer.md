---
id: aic-b78f1a96-fixed-signer
format: 2
title: 'AIC: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb78f1a96f6359ef871f594acb26900e02bfc8d00'
  name: AIC
  code: verified
  code_url: https://etherscan.io/address/0xb78f1a96f6359ef871f594acb26900e02bfc8d00#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6398e2dbe98aaace3c9826aee6d168027bbc23e5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xb78f1a96f6359ef871f594acb26900e02bfc8d00'
  file: AIC.sol
  line: 1401
  has: return SIGNER == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb78f1a96f6359ef871f594acb26900e02bfc8d00'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb78f1a96f6359ef871f594acb26900e02bfc8d00'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xb78f1a96f6359ef871f594acb26900e02bfc8d00'
  file: AIC.sol
  line: 1375
  has: address private SIGNER = 0x7F83ddA23f8001C5c6323C1b205C7f53102AbF32;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x7f83dda23f8001c5c6323c1b205c7f53102abf32'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xb78f1a96f6359ef871f594acb26900e02bfc8d00'
  file: 'AIC.sol'
  line: 1405
  has: 'require(mintLive, "MINT_CLOSED");'
  says: mint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xb78f1a96f6359ef871f594acb26900e02bfc8d00'
  fn: 'mintLive()(bool)'
  is: false
  says: At the block mintLive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xb78f1a96f6359ef871f594acb26900e02bfc8d00'
  file: 'AIC.sol'
  lines:
  - 1426
  - 1427
  has: 'function toggleMintStatus() external onlyOwner {'
  says: The owner can reopen it with toggleMintStatus
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xb78f1a96f6359ef871f594acb26900e02bfc8d00'
  fn: 'owner()(address)'
  is: '0x6398e2dbe98aaace3c9826aee6d168027bbc23e5'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0xb78f1a96f6359ef871f594acb26900e02bfc8d00"
  file: "AIC.sol"
  line: 1413
  has: "_safeMint(msg.sender, _tokensMinted.current());"
  says: "mint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(mintLive, \"MINT_CLOSED\");') that fails at the block ( fn: 'mintLive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleMintStatus() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "79c5294e5b205aea71cc3735eab66b60e3338baf75786e9928150c31d4ef8209"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "4dd67d71f17f75ecf35c6317498091c45612ede3e3a4fd01fbfcc38c1690774d"
related: []
---

## What happens

AIC checks the signer's ECDSA signature for signed mints, but minting is closed. The owner can reopen it; then a signer that takes real code breaks signed mints. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xb78f1a96f6359ef871f594acb26900e02bfc8d00#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xb78f1a96f6359ef871f594acb26900e02bfc8d00#code) and nothing rewrites it; minting is closed, and the owner can reopen it with toggleMintStatus.
- The address recovered in its latest signature check on record is [0x7f83…bf32](https://etherscan.io/address/0x7f83dda23f8001c5c6323c1b205c7f53102abf32), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (AIC.sol, line 1396) recovers a signer on line 1401 and tests it on line 1401 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. SIGNER is written on line 1375 of AIC.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintLive() is false, so mint, the signed entry, reverts at line 1405. The owner, an account without code that has sent transactions, can reopen it with toggleMintStatus (line 1426); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
