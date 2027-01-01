---
id: metamallows-08f6e642-fixed-signer
format: 2
title: 'Metamallows: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08f6e64290f36c64ef7d73456b05745342f92aca'
  name: Metamallows
  code: verified
  code_url: https://etherscan.io/address/0x08f6e64290f36c64ef7d73456b05745342f92aca#code
  copies: 1
  upgradeable: 'no'
  admin: '0x941942e6ac3799944d67b86306401f4e8c863f81'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x08f6e64290f36c64ef7d73456b05745342f92aca'
  file: Metamallows.sol
  line: 67
  has: require(ECDSA.recover(keccak256(abi.encodePacked(saleState, msg.sender, _nonce)), _signature) == signer,
    "Sign
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x08f6e64290f36c64ef7d73456b05745342f92aca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x08f6e64290f36c64ef7d73456b05745342f92aca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x08f6e64290f36c64ef7d73456b05745342f92aca'
  file: Metamallows.sol
  line: 30
  has: address private signer = 0xeFB45a786C8A9fE6D53DdE0E3A4DB6aF54C73DA7;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xefb45a786c8a9fe6d53dde0e3a4db6af54c73da7'
  is: empty
  says: 'the signer has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x08f6e64290f36c64ef7d73456b05745342f92aca'
  file: 'Metamallows.sol'
  line: 65
  has: 'require(saleState == State.PRESALE, "PRESALE unavailable");'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x08f6e64290f36c64ef7d73456b05745342f92aca'
  fn: 'saleState()(uint8)'
  is: 0
  says: 'At the block saleState() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x08f6e64290f36c64ef7d73456b05745342f92aca'
  file: 'Metamallows.sol'
  lines:
  - 120
  - 121
  has: 'function setSale(uint8 _saleState) external onlyOwner(){'
  says: 'The owner can reopen it with setSale'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x08f6e64290f36c64ef7d73456b05745342f92aca'
  fn: 'owner()(address)'
  is: '0x941942e6ac3799944d67b86306401f4e8c863f81'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x08f6e64290f36c64ef7d73456b05745342f92aca"
  file: "Metamallows.sol"
  line: 72
  has: "_safeMint(msg.sender, _mintAmount);"
  says: "presaleMint acts for its sender: presale buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: signer-slot
  storage: "0x08f6e64290f36c64ef7d73456b05745342f92aca"
  slot: "0x10"
  is: "0x000000000000000000000000efb45a786c8a9fe6d53dde0e3a4db6af54c73da7"
  says: "the stored signer is 0xefb4...3da7"
  for: [what, justification, notes, evidence-3]
- id: owner-code
  code: '0x941942e6ac3799944d67b86306401f4e8c863f81'
  is: empty
  says: 'the owner has no code'
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x941942e6ac3799944d67b86306401f4e8c863f81'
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
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(saleState == State.PRESALE, \"PRESALE unavailable\");') that fails at the block ( fn: 'saleState()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function setSale(uint8 _saleState) external onlyOwner(){'). Every claim is backed by a check that passed on the node."
  claims: "50ff15b45d3bf4ac4b4fde4b92820e744745c73b789711eeac15770132810054"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Metamallows.sol:30 sets signer, slot 0x10 holds it; presaleMint recovers it (line 67); saleState 0, owner (nonce 98) can setSale; signer has no code; no setter or 1271 path"
  claims: "e8bea63502ba818aa096cc8f227b3c66b83a2d3146ba940d7a3d4c27e3096238"
related: []
---

## What happens

Metamallows checks the signer's ECDSA signature for presale mints, but the sale is closed. The owner can reopen it; then a signer that takes real code breaks presale mints. Presale buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [presaleMint](https://etherscan.io/address/0x08f6e64290f36c64ef7d73456b05745342f92aca#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x08f6e64290f36c64ef7d73456b05745342f92aca#code) and nothing rewrites it; the presale is closed, and the owner can reopen it with setSale.
- The signer kept in the contract is [0xefb4…3da7](https://etherscan.io/address/0xefb45a786c8a9fe6d53dde0e3a4db6af54c73da7), an account without code.

## Reviewer notes

### Mechanism

presaleMint (Metamallows.sol, line 64) recovers a signer on line 67 and tests it on line 67 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 30 of Metamallows.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 0, CLOSED, so presaleMint, the signed entry, reverts at line 65. The owner, an account without code that has sent transactions, can reopen it with setSale (line 120); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-29: screened for a reader: a check ties the signer to the contract (#209).
