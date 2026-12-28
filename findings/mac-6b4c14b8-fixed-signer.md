---
id: mac-6b4c14b8-fixed-signer
format: 2
title: 'MAC: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  name: MAC
  code: verified
  code_url: https://etherscan.io/address/0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9cdbaa763086b6e92dcf11d0139b716e3915a5c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  file: contracts/MAC.sol
  line: 193
  has: address signatory = ecrecover(digest, v, r, s);
  says: preMintMAC recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  file: contracts/MAC.sol
  line: 194
  has: require(signatory == admin, "Invalid signatory");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  file: contracts/MAC.sol
  line: 47
  has: address private admin = 0x536054D3E91BaE0b09aabAF28AbaBC0b6eF685B7;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x536054d3e91bae0b09aabaf28ababc0b6ef685b7'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  file: 'contracts/MAC.sol'
  line: 185
  has: 'require(isSale, "Sale must be active to mint");'
  says: 'preMintMAC, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  fn: 'isSale()(bool)'
  is: false
  says: 'At the block isSale() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  file: 'contracts/MAC.sol'
  lines:
  - 112
  - 113
  has: 'function setSaleStatus(bool _isSale) external onlyOwner {'
  says: 'The owner can reopen it with setSaleStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  fn: 'owner()(address)'
  is: '0x9cdbaa763086b6e92dcf11d0139b716e3915a5c9'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: public-flag
  call: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  fn: 'isPublicSale()(bool)'
  is: true
  says: 'The public sale flag is on, so the presale is over too'
  for:
  - what
  - evidence-2
  - notes
- id: public-condition
  source: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  file: 'contracts/MAC.sol'
  line: 186
  has: 'require(!isPublicSale, "Presale is over.");'
  says: 'preMintMAC also needs the public sale flag off'
  for:
  - what
  - evidence-2
  - notes
- id: public-setter
  source: '0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6'
  file: 'contracts/MAC.sol'
  lines:
  - 119
  - 120
  has: 'function setPublicSaleStatus(bool _isPublicSale) external onlyOwner {'
  says: 'The owner can turn the public sale flag off'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6"
  file: "contracts/MAC.sol"
  line: 200
  has: "_safeMint(msg.sender, currentMintCount + i);"
  says: "preMintMAC acts for its sender: presale buyers send it with the signature"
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isSale, \"Sale must be active to mint\");') that fails at the block ( fn: 'isSale()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setSaleStatus(bool _isSale) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "ec67b937244082ecc51eaa6ab03b3f59192ed7cbe16bebf8b998b167b61e7490"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "4d25cdbe19f44643663172d5a9361fdfc1e5956a7f84e89eadf2506368898b66"
related: []
---

## What happens

MAC checks the signer's ECDSA signature for presale mints, but the sale is off and the presale is over. The owner can reopen it; then a signer that takes real code breaks presale mints. Presale buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [preMintMAC](https://etherscan.io/address/0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6b4c14b83d1343c2db2b6b95d5f65a146e39a1c6#code) and nothing rewrites it; the sale is off and the presale over, and the owner can reopen both.
- The address recovered in its latest signature check on record is [0x5360…85b7](https://etherscan.io/address/0x536054d3e91bae0b09aabaf28ababc0b6ef685b7), an account without code.

## Reviewer notes

### Mechanism

preMintMAC (contracts/MAC.sol, line 180) recovers a signer on line 193 and tests it on line 194 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. admin is written on line 47 of contracts/MAC.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isSale() is false, so preMintMAC, the signed entry, reverts at line 185. The owner, an account without code that has sent transactions, can reopen it with setSaleStatus (line 112); the path is not closed for good. preMintMAC also needs isPublicSale() off (line 186), which is true; setPublicSaleStatus (line 119) clears it.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
