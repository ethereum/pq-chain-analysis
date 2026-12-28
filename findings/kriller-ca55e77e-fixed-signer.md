---
id: kriller-ca55e77e-fixed-signer
format: 2
title: 'Kriller: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  name: Kriller
  code: verified
  code_url: https://etherscan.io/address/0xca55e77ea8a3c671ce330a6c72f0be604b797ee8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xecaa643997033b1ba605d32748cfe9bdad141880'
value:
  usd: 232
  whose: operator
  basis: held
activity:
  txs_90d: 28
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  file: contracts/Kriller.sol
  line: 374
  has: address signer = recover(hash, pass);
  says: validateTicket recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  file: contracts/Kriller.sol
  line: 375
  has: if (signer != presaleSigner) revert InvalidPresalePass();
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  file: contracts/Kriller.sol
  line: 175
  has: presaleSigner = _presaleSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x16e3b84e33fa34a1b51fd1264822dd145418c27c'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  file: 'Kriller.sol'
  line: 270
  has: 'if (!presaleActive()) revert SaleNotStarted();'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  file: 'Kriller.sol'
  lines: [471, 472]
  has: 'function setStartMintDate(uint256 _startMintDate) external onlyOwner { startMintDate = _startMintDate;'
  says: 'the owner can set new dates with setStartMintDate'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  fn: 'owner()(address)'
  is: '0xecaa643997033b1ba605d32748cfe9bdad141880'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xca55e77ea8a3c671ce330a6c72f0be604b797ee8'
  file: 'Kriller.sol'
  line: 289
  has: 'if (!presaleActive()) revert SaleNotStarted();'
  says: 'presaleMintCollection, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: "who-sends"
  source: "0xca55e77ea8a3c671ce330a6c72f0be604b797ee8"
  file: "contracts/Kriller.sol"
  line: 276
  has: "_mintNFT(numberOfTokens, msg.sender);"
  says: "presaleMint acts for its sender: presale buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0xca55e77ea8a3c671ce330a6c72f0be604b797ee8"
  file: "@openzeppelin/contracts/finance/PaymentSplitter.sol"
  line: 145
  has: "function release(address payable account) public virtual {"
  says: "the ETH held goes to the payment splitter's shares, the team's"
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleActive() read; Kriller.sol:270); the owner can reopen it with setStartMintDate (line 471); recovery against the signer, no 1271 selector."
  claims: "9bf5daf7f3009d19359942133add78341e0ceed655182f971b4f9e4f44992ecf"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "b2ccca4c1632681576b2c91c8e0014e69db292233285250a0bfc13fb4f67d171"
related: []
---

## What happens

Kriller's presaleMint needs an ECDSA signature from a signer fixed at deployment. If its account takes real code, that mint fails and presale buyers can't make it vouch; only a new contract changes the signer. The presale closed in June 2023; the owner can set new dates.

## Evidence

- [validateTicket](https://etherscan.io/address/0xca55e77ea8a3c671ce330a6c72f0be604b797ee8#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block the presale window closed in June 2023; the owner can set new dates with [setStartMintDate](https://etherscan.io/address/0xca55e77ea8a3c671ce330a6c72f0be604b797ee8#code).
- The address recovered in its latest signature check on record is [0x16e3…c27c](https://etherscan.io/address/0x16e3b84e33fa34a1b51fd1264822dd145418c27c), an account without code.

## Reviewer notes

### Mechanism

validateTicket (contracts/Kriller.sol, line 368) recovers a signer on line 374 and tests it on line 375 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. presaleSigner is written on line 175 of contracts/Kriller.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false, as startMintDate() (June 2023) has passed, so presaleMint (line 270) and the other ticketed mint (line 289) revert. The owner, an account without code that has sent transactions, can set new dates with setStartMintDate (line 471) and setStartPresaleDate; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
