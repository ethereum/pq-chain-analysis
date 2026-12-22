---
id: popeye-09ebcc1c-rotate-signer-before-migrating
format: 2
title: 'POPEYE: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Its only drop is sold out. If the admin adds a drop, a signer with real code breaks signed buys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  name: POPEYE
  code: verified
  code_url: https://etherscan.io/address/0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x246cd0529fc31ecc5bde42019b17322b11e2c73b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  file: POPEYE.sol
  line: 124
  has: address addr = ecrecover(digest, v, r, s);
  says: buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  file: POPEYE.sol
  line: 125
  has: 'require(hasRole(MINTER_ROLE, addr), "POPEYE: Invalid signer");'
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xd3a94f0630329ab9096826cc96f203a6709e1744'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  file: POPEYE.sol
  line: 168
  has: '(drop.tokenCounter + quantity) <= drop.totalNum,'
  says: buy mints through mintNew, which reverts unless the drop has supply left for the quantity
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  fn: _drop(uint256)(uint8,uint256,uint256,uint256,uint256,bytes32,uint256)
  args:
  - 0
  is:
  - 1
  - 100001221906000001
  - 2000
  - 3
  - 3
  - '0xadc914f393a016d327d3163437fa9b315571b252f26d65d03b4f29cf2fd9d848'
  - 2000
  says: At the block the only drop has minted 2,000 of its 2,000 tokens, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-no-other-drop
  call: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  fn: _drop(uint256)(uint8,uint256,uint256,uint256,uint256,bytes32,uint256)
  args:
  - 1
  reverts: true
  says: At the block there is no second drop
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  file: POPEYE.sol
  lines:
  - 61
  - 68
  has: 'function addDrop( uint8 status, uint256 initTokenId, uint256 totalNum, uint256 maxPreWallet, uint256 maxPreWhiteList, bytes32 whiteListProofRoot ) public onlyRole(DEFAULT_ADMIN_ROLE) {'
  says: The admin role can open a new drop with addDrop
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x246cd0529fc31ecc5bde42019b17322b11e2c73b'
  is: true
  says: 0x246c…c73b holds the admin role and can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x246cd0529fc31ecc5bde42019b17322b11e2c73b'
  is: empty
  says: The admin is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x246cd0529fc31ecc5bde42019b17322b11e2c73b'
  min: 1
  says: The admin has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy needs a MINTER_ROLE signature (POPEYE.sol:124-125); _drop(0) minted 2000/2000 with no totalNum setter and _drop(1) reverts; admin EOA 0x246c\u2026c73b holds DEFAULT_ADMIN_ROLE for addDrop and grantRole"
  claims: "8c11bac899c30615b646fa4ab72cda78a4ae0a38aad5bb964c847569fbf3b44a"
related: []
---

## What happens

POPEYE checks a signing-role holder's ECDSA signature for buy, but its only drop is sold out. Its admin can add a new drop; then a signer that takes real code breaks buy. EIP-7702 delegations still work. grantRole changes who may sign.

## Evidence

- [buy](https://etherscan.io/address/0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole and addDrop](https://etherscan.io/address/0x09ebcc1c63467fabb78ef51f54ade44d0009a9c6#code) change who may sign and open a new drop; buy is off while the only drop is sold out. Only the admin role can call them.
- The address recovered in its latest signature check on record is [0xd3a9…1744](https://etherscan.io/address/0xd3a94f0630329ab9096826cc96f203a6709e1744), an account without code.

## Reviewer notes

### Mechanism

buy (POPEYE.sol, line 103) recovers a signer on line 124 and tests it on line 125 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the only drop, _drop(0), has minted 2,000 of 2,000 and _drop(1) does not exist, so buy reverts in mintNew at line 168 for any quantity, which line 128 requires to be above 0. The holder of DEFAULT_ADMIN_ROLE, 0x246c…c73b, an account without code that has sent transactions, can open a new drop with addDrop (line 61); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
