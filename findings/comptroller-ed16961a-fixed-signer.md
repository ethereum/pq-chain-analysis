---
id: comptroller-ed16961a-fixed-signer
format: 2
title: 'comptroller: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, whitelisted buyers lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed16961a447ed2c0f1051ce1b71afbdeb0b62444'
  name: comptroller
  code: verified
  code_url: https://etherscan.io/address/0xed16961a447ed2c0f1051ce1b71afbdeb0b62444#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c4fce80a2d6a08f7c51cd0f00a42b08a5788c72'
value:
  usd: 139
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
  source: '0xed16961a447ed2c0f1051ce1b71afbdeb0b62444'
  file: comptroller.sol
  line: 748
  has: return ecrecover(ethSigned(), _v, _r, _s) == Asigner;
  says: isWhite recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xed16961a447ed2c0f1051ce1b71afbdeb0b62444'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed16961a447ed2c0f1051ce1b71afbdeb0b62444'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xed16961a447ed2c0f1051ce1b71afbdeb0b62444'
  file: comptroller.sol
  line: 638
  has: address private constant Asigner = 0x5050efFf71c7DbEb50173bFbCdF87720905B8e05;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5050efff71c7dbeb50173bfbcdf87720905b8e05'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0xed16961a447ed2c0f1051ce1b71afbdeb0b62444"
  file: "comptroller.sol"
  line: 682
  has: "Holder memory wl = getHolder(msg.sender);"
  says: "whitelister acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0xed16961a447ed2c0f1051ce1b71afbdeb0b62444"
  file: "comptroller.sol"
  line: 667
  has: "(bool success,) = contributor.call{value: _amt1}(\"\");"
  says: "the sale proceeds go to the two contributors, not to holders"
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelisted buyers hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "db2826fa7bebc9c168aa47f62b5e85b9dcbcc62122c2b0f198ded660ca7b89db"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelisted buyers hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "1139de05705843e530262cc43aa66e8243084fb25b54da5c84c6f22e6b1ec88b"
related: []
---

## What happens

comptroller checks an ECDSA signature in isWhite and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Whitelisted buyers cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [isWhite](https://etherscan.io/address/0xed16961a447ed2c0f1051ce1b71afbdeb0b62444#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xed16961a447ed2c0f1051ce1b71afbdeb0b62444#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x5050…8e05](https://etherscan.io/address/0x5050efff71c7dbeb50173bfbcdf87720905b8e05), an account without code.

## Reviewer notes

### Mechanism

isWhite (comptroller.sol, line 746) recovers a signer on line 748 and tests it on line 748 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. Asigner is written on line 638 of comptroller.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: whitelisted buyers send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: the whitelist purchase has no pause or end; 74 tokens exist at the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
