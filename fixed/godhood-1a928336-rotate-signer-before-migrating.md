---
id: godhood-1a928336-rotate-signer-before-migrating
format: 2
title: 'GODHOOD: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sales have finished at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  name: GODHOOD
  code: verified
  code_url: https://etherscan.io/address/0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa90749e444d042c8dd80cfc2669973a26eeecfad'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  file: GODHOOD.sol
  line: 1926
  has: return (_recover(hash, sign) == _signer);
  says: _verifySign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  file: GODHOOD.sol
  line: 1884
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xcf4022e42d0d3cd99c6f599ac5239cae8ff1ebdc'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  file: 'GODHOOD.sol'
  line: 1726
  has: 'require(status == Status.DiamondSale, "GODHOOD: Diamond sale is not active");'
  says: 'diamondMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  fn: 'status()(uint8)'
  is: 5
  says: 'status at the block: diamondMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  file: 'GODHOOD.sol'
  lines: [1889, 1890]
  has: 'function setStatus(Status _status) external onlyOwner { status = _status;'
  says: 'the owner can set a sale status with setStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  fn: 'owner()(address)'
  is: '0xa90749e444d042c8dd80cfc2669973a26eeecfad'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  file: 'GODHOOD.sol'
  line: 1754
  has: 'require(status == Status.PreSale, "GODHOOD: Presale is not active");'
  says: 'presaleMint, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-2
  source: '0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd'
  file: 'GODHOOD.sol'
  line: 1780
  has: 'require(status == Status.FreeSale, "GODHOOD: Freemint is not active");'
  says: 'freeMint, another signed entry, reverts unless this holds'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: diamondMint is shut at the block (status() read; GODHOOD.sol:1726); the owner can reopen it with setStatus (line 1889); recovery against the signer, no 1271 selector."
  claims: "e5e31b58106572643584eed09a1ef774ed510347f416d3ebb76e4d033ddfac01"
related: []
---

## What happens

GODHOOD's diamondMint checks the stored signer's ECDSA signature, and at the block diamondMint is shut: the sale status is Finished. The owner can set a sale status; then a signer that takes real code breaks diamondMint. The signer can be replaced first.

## Evidence

- [_verifySign](https://etherscan.io/address/0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setStatus](https://etherscan.io/address/0x1a9283365ff331dd1ba55dd6bbc581d69591f3cd#code) change the signer and reopen diamondMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xcf40…ebdc](https://etherscan.io/address/0xcf4022e42d0d3cd99c6f599ac5239cae8ff1ebdc), an account without code.

## Reviewer notes

### Mechanism

_verifySign (GODHOOD.sol, line 1925) recovers a signer on line 1926 and tests it on line 1926 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (GODHOOD.sol, line 1884) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 5 at the block, so diamondMint reverts (line 1726). The owner, an account without code that has sent transactions, can set a sale status with setStatus (line 1889); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
