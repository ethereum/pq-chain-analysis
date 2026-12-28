---
id: mfmt-vrfbingo-wlv2-7b2121cc-fixed-signer
format: 2
title: 'MFMT_VRFBingo_WLv2: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b2121cc78611b2ee746c8f7c4e7de7735df2357'
  name: MFMT_VRFBingo_WLv2
  code: verified
  code_url: https://etherscan.io/address/0x7b2121cc78611b2ee746c8f7c4e7de7735df2357#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6119dc1f2fc434130a8b3724f09dfd27accf599'
value:
  usd: 917
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x7b2121cc78611b2ee746c8f7c4e7de7735df2357'
  file: gmf-mt.sol
  line: 335
  has: return signerAdmin == _payload.recover(_signature);
  says: matchSignerAdmin recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7b2121cc78611b2ee746c8f7c4e7de7735df2357'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7b2121cc78611b2ee746c8f7c4e7de7735df2357'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x7b2121cc78611b2ee746c8f7c4e7de7735df2357'
  file: gmf-mt.sol
  line: 23
  has: address signerAdmin = 0x88EbCC12aa77674E0795F2AC0E4e3e418391E65c;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x88ebcc12aa77674e0795f2ac0e4e3e418391e65c'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x7b2121cc78611b2ee746c8f7c4e7de7735df2357'
  file: 'gmf-mt.sol'
  line: 86
  has: 'require( preSaleOn == true,                         "PNO" );'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x7b2121cc78611b2ee746c8f7c4e7de7735df2357'
  fn: 'preSaleOn()(bool)'
  is: false
  says: 'At the block preSaleOn() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x7b2121cc78611b2ee746c8f7c4e7de7735df2357'
  file: 'gmf-mt.sol'
  lines:
  - 299
  - 300
  has: 'function preSaleToggle() external onlyOwner {'
  says: 'The owner can turn it on with preSaleToggle'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x7b2121cc78611b2ee746c8f7c4e7de7735df2357'
  fn: 'owner()(address)'
  is: '0xa6119dc1f2fc434130a8b3724f09dfd27accf599'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x7b2121cc78611b2ee746c8f7c4e7de7735df2357"
  file: "gmf-mt.sol"
  line: 87
  has: "require( hashTransaction(_nonce, msg.sender) == _payload, \"HCF\" );"
  says: "presaleMint acts for its sender: presale buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x7b2121cc78611b2ee746c8f7c4e7de7735df2357"
  file: "gmf-mt.sol"
  line: 322
  has: "function withdrawTokens(IERC20 _token) external onlyOwner {"
  says: "the owner withdraws the tokens held, its LINK for random numbers"
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require( preSaleOn == true,                         \"PNO\" );') that fails at the block ( fn: 'preSaleOn()(bool)'  is: false ); the owner, an account without code, can reopen it ('function preSaleToggle() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "004ff98e6d5ce8809b1e0e57e87aa98d03ea88f8e9a904224041611a7fc6e964"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks re-ran ok; presale mint is a refused act on a fixed signer; the tokens held are the operator's (whose-money) and withdrawn without a signature."
  claims: "d809c12b4ac22dc35827ad48aeb4a0221111036c94b664957d25d384cc83ba0e"
related: []
---

## What happens

MFMT_VRFBingo_WLv2 checks the signer's ECDSA signature for presale mints, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale mints. Presale buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [matchSignerAdmin](https://etherscan.io/address/0x7b2121cc78611b2ee746c8f7c4e7de7735df2357#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x7b2121cc78611b2ee746c8f7c4e7de7735df2357#code) and nothing rewrites it; the presale is off, and the owner can turn it on with preSaleToggle.
- The address recovered in its latest signature check on record is [0x88eb…e65c](https://etherscan.io/address/0x88ebcc12aa77674e0795f2ac0e4e3e418391e65c), an account without code.

## Reviewer notes

### Mechanism

matchSignerAdmin (gmf-mt.sol, line 334) recovers a signer on line 335 and tests it on line 335 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAdmin is written on line 23 of gmf-mt.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleOn() is false, so presaleMint, the signed entry, reverts at line 86. The owner, an account without code that has sent transactions, can turn it on with preSaleToggle (line 299); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
