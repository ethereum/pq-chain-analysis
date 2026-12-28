---
id: blackisbeautiful-9b0674fe-fixed-signer
format: 2
title: 'BlackIsBeautiful: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  name: BlackIsBeautiful
  code: verified
  code_url: https://etherscan.io/address/0x9b0674fe9c91414378a5dfafb3376775a65cdeba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: BlackIsBeautiful.sol
  line: 122
  has: return recoverSigner(ethSignedMessageHash, signature) == ALLOWLIST_SIGNER;
  says: isAllowlisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: BlackIsBeautiful.sol
  line: 58
  has: address public constant ALLOWLIST_SIGNER = 0x8430e0B7be3315735C303b82E4471D59AC152Aa5;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: ALLOWLIST_SIGNER()(address)
  is: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  says: A signer fixed at deployment is 0x8430e0b7be3315735c303b82e4471d59ac152aa5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  line: 176
  has: 'require(!salePaused && enableAllowlistSale, "Sale Paused");'
  says: allowlistMintNFT, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: 'enableAllowlistSale()(bool)'
  is: false
  says: At the block enableAllowlistSale() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  lines:
  - 366
  - 367
  has: 'function setEnableAllowlistSale(bool _enableAllowlistSale) public onlyOwner {'
  says: The owner can turn them on with setEnableAllowlistSale
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: 'owner()(address)'
  is: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: amb-condition
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  line: 206
  has: 'require(!salePaused && enableAmbassadorSale, "Sale Paused");'
  says: ambassadorMintNFT, the other signed entry, needs its sale enabled
  for:
  - what
  - evidence-2
  - notes
- id: amb-state
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: 'enableAmbassadorSale()(bool)'
  is: false
  says: At the block the ambassador sale is off too
  for:
  - what
  - evidence-2
  - notes
- id: amb-setter
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  lines:
  - 370
  - 371
  has: 'function setEnableAmbassadorSale(bool _enableAmbassadorSale) public onlyOwner {'
  says: The owner can turn the ambassador sale on
  for:
  - what
  - evidence-2
  - notes
- id: supply-require
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  lines:
  - 193
  - 210
  has: 'require((s + numberOfNfts) <= (maxSupply - reserved), "Exceeds Max Supply");'
  says: the allowlist and ambassador mints also require the minted count to fit under maxSupply minus reserved
  for:
  - what
  - notes
- id: supply-minted
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: 'totalSupply()(uint256)'
  is: 1000
  says: At the block totalSupply() is 1000
  for:
  - what
  - notes
- id: supply-cap
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: 'maxSupply()(uint256)'
  is: 1000
  says: At the block maxSupply() is 1000, so the supply require fails for any amount
  for:
  - what
  - evidence-2
  - notes
- id: supply-reserved
  call: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  fn: 'reserved()(uint256)'
  is: 0
  says: At the block reserved() is 0
  for:
  - what
  - notes
- id: reserved-setter
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  lines:
  - 325
  - 326
  has: 'function setReserved(uint256 _reserved) public onlyOwner {'
  says: setReserved frees or re-reserves the headroom under the cap
  for:
  - what
  - notes
- id: maxsupply-setter
  source: '0x9b0674fe9c91414378a5dfafb3376775a65cdeba'
  file: 'BlackIsBeautiful.sol'
  lines:
  - 341
  - 342
  has: 'function setMaxSupply(uint256 _newMaxSupply) public onlyOwner {'
  says: setMaxSupply raises the cap, so the owner can reopen the supply gate
  for:
  - what
  - notes
- id: "who-sends"
  source: "0x9b0674fe9c91414378a5dfafb3376775a65cdeba"
  file: "BlackIsBeautiful.sol"
  line: 197
  has: "_mint(msg.sender, s + i);"
  says: "allowlistMintNFT acts for its sender: allowlisted buyers send it with the signature"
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
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!salePaused && enableAllowlistSale, \"Sale Paused\");') that fails at the block ( fn: 'enableAllowlistSale()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setEnableAllowlistSale(bool _enableAllowlistSale) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "f58dbcd5613c05f4b12e680a3d5bb8067ae3b6cc8753e143e26a9fc62f5c9088"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran ok: both signed mints sit behind disabled sales and the full 1000-token cap, and the enable-setters plus setMaxSupply or setReserved (onlyOwner, live owner) reopen both"
  claims: "4b0d8b83ffedbfdde7f0361d545d78edd5056b0527632a3ce2ac5de257586f3c"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran ok: both signed mints sit behind disabled sales and the full 1000-token cap, and the enable-setters plus setMaxSupply or setReserved (onlyOwner, live owner) reopen both"
  claims: "317d95a625df7a30c2db828e64143efaaf3785993dc0cc7c0d2054ca8d3b1f64"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "2970937a4920478c9d54d9dcdef09aa47c37c6e70dcb600ea39613b0ce2271a4"
related: []
---

## What happens

BlackIsBeautiful's allowlist and ambassador mints need an ECDSA signature from one signer. If its account takes real code, both fail and listed buyers can't make it vouch; EIP-7702 delegations still work. Both are off and the supply is minted out; the owner can reopen them.

## Evidence

- [isAllowlisted](https://etherscan.io/address/0x9b0674fe9c91414378a5dfafb3376775a65cdeba#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x9b0674fe9c91414378a5dfafb3376775a65cdeba#code) and nothing rewrites it; both signed sales are off, the supply is fully minted, and the owner can turn the sales on and raise the cap.
- The signer at the block is [0x8430…2aa5](https://etherscan.io/address/0x8430e0b7be3315735c303b82e4471d59ac152aa5), an account without code.

## Reviewer notes

### Mechanism

isAllowlisted (BlackIsBeautiful.sol, line 119) recovers a signer on line 122 and tests it on line 122 against a signer fixed at deployment (ALLOWLIST_SIGNER() returns 0x8430e0b7be3315735c303b82e4471d59ac152aa5). Neither isValidSignature selector is in the code, so that account is never asked. ALLOWLIST_SIGNER is written on line 58 of BlackIsBeautiful.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Both signed mints also require the minted count to fit under maxSupply minus reserved (lines 193 and 210); at the block 1000 tokens are minted against a 1000 cap with reserved 0, so that require fails for any amount, and setMaxSupply (line 341) and setReserved (line 325) change it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: enableAllowlistSale() is false, so allowlistMintNFT, the signed entry, reverts at line 176, and the supply require at line 193 also fails (1000 of the 1000 cap minted, reserved 0). The owner, an account without code that has sent transactions, can reopen both with setEnableAllowlistSale (line 366) and a supply change (setMaxSupply line 341 or setReserved line 325); the path is not closed for good. ambassadorMintNFT, the other signed entry, needs enableAmbassadorSale (line 206), which is false, and hits the same supply require at line 210; setEnableAmbassadorSale (line 370) turns it on. The allowlist sale also has an end time the owner can reset (line 383).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-09: the second reading finds the supply gate also shut (totalSupply 1000 equals maxSupply 1000 with reserved 0); reopening needs setMaxSupply or setReserved besides the enable-setters.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
