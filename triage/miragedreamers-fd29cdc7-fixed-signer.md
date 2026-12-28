---
id: miragedreamers-fd29cdc7-fixed-signer
format: 2
title: 'mirageDreamers: its signer cannot be replaced and must not take real code'
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the coupon mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd29cdc7868cacece537571bd0c879df55f2bc51'
  name: mirageDreamers
  code: verified
  code_url: https://etherscan.io/address/0xfd29cdc7868cacece537571bd0c879df55f2bc51#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1db7f1e160b9e2faddd8a1a4fcd0bd09b9190305'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xfd29cdc7868cacece537571bd0c879df55f2bc51'
  file: mirageDreamers.sol
  line: 2106
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfd29cdc7868cacece537571bd0c879df55f2bc51'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfd29cdc7868cacece537571bd0c879df55f2bc51'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfd29cdc7868cacece537571bd0c879df55f2bc51'
  file: mirageDreamers.sol
  line: 2107
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xfd29cdc7868cacece537571bd0c879df55f2bc51'
  file: mirageDreamers.sol
  line: 1987
  has: _adminSigner = adminSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x1539330800eb03c4da74cdd25c5dad03a7ec3623'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xfd29cdc7868cacece537571bd0c879df55f2bc51'
  file: 'mirageDreamers.sol'
  line: 2049
  has: 'require(phase >= salePhase.memberSale && phase < salePhase.publicSale, "Not in member sale phase");'
  says: 'intelligentMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xfd29cdc7868cacece537571bd0c879df55f2bc51'
  fn: 'phase()(uint8)'
  is: 4
  says: 'At the block phase() is 4, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xfd29cdc7868cacece537571bd0c879df55f2bc51'
  file: 'mirageDreamers.sol'
  lines:
  - 1999
  - 2001
  has: 'function updateMintStatus(salePhase phase_) external onlyOwner {'
  says: 'The owner can set an earlier phase with updateMintStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xfd29cdc7868cacece537571bd0c879df55f2bc51'
  fn: 'owner()(address)'
  is: '0x1db7f1e160b9e2faddd8a1a4fcd0bd09b9190305'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0xfd29cdc7868cacece537571bd0c879df55f2bc51"
  file: "mirageDreamers.sol"
  line: 2059
  has: "_safeMint(msg.sender,numberOfTokens);"
  says: "intelligentMint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: signer-const
  bytecode: "0xfd29cdc7868cacece537571bd0c879df55f2bc51"
  has: "7f0000000000000000000000001539330800eb03c4da74cdd25c5dad03a7ec36236001600160a01b0316"
  says: "the code pushes the immutable signer 0x1539...3623 and masks it for the comparison"
  for:
  - what
  - evidence-3
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(phase >= salePhase.memberSale && phase < salePhase.publicSale, \"Not in mem) that fails at the block ( fn: 'phase()(uint8)'  is: 4 ); the owner, an account without code, can reopen it ('function updateMintStatus(salePhase phase_) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "ffcf385415e9bdf75f6c6e18feed753f71b1871e0420c291d2d1a9317363b852"
related: []
---

## What happens

mirageDreamers checks the signer's ECDSA signature for coupon mints, but the sale is in its public phase. The owner can set an earlier phase; then a signer that takes real code breaks coupon mints. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0xfd29cdc7868cacece537571bd0c879df55f2bc51#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xfd29cdc7868cacece537571bd0c879df55f2bc51#code) and nothing rewrites it; the coupon phases are over, and the owner can set an earlier phase with updateMintStatus.
- The address recovered in its latest signature check on record is [0x1539…3623](https://etherscan.io/address/0x1539330800eb03c4da74cdd25c5dad03a7ec3623), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (mirageDreamers.sol, line 2105) recovers a signer on line 2106 and tests it on line 2107 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _adminSigner is written on line 1987 of mirageDreamers.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers need the key's signature and lose the coupon mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase() is 4, publicSale, so intelligentMint, the signed entry, reverts at line 2049. The owner, an account without code that has sent transactions, can set an earlier phase with updateMintStatus (line 1999); the path is not closed for good. The other coupon entries need the presale or open-sale phase below publicSale (lines 2064, 2076), so they are shut the same way.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: census reading: a check of the code ties the signer to the contract.
