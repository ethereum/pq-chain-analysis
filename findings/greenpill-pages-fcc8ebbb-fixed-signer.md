---
id: greenpill-pages-fcc8ebbb-fixed-signer
format: 2
title: GreenPill Pages mints stop if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the page and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2'
  name: GreenPill_Pages
  code: verified
  code_url: https://etherscan.io/address/0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2#code
  copies: 2
  family: 36275c0e49dc489f21fbb0574cbd9ec2
  upgradeable: 'no'
  admin: '0xb010ca9be09c382a9f31b79493bb232bcc319f01'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signing account free of real code while pages are still to be minted, or deploy a new contract
  with a replaceable signer.
evidence_level: source
checks:
- id: recover
  source: '0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2'
  file: contracts/GreenPill_Pages.sol
  line: 146
  has: address signer = ecrecover(hash, v, r, s);
  says: mintIfSigned recovers the signer of the EIP-712 hash with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2'
  file: contracts/GreenPill_Pages.sol
  line: 149
  has: 'require(signer == owocki, "MyFunction: invalid signature");'
  says: the mint goes ahead only if the recovered address is the owocki address
  for:
  - evidence-1
  - justification
  - what
- id: signer-const
  source: '0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2'
  file: contracts/GreenPill_Pages.sol
  line: 29
  has: address immutable owocki = 0x00De4B13153673BCAE2616b67bf822500d325Fc3;
  says: the signer is an immutable fixed at deployment; no function can write it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-bytes
  bytecode: '0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2'
  has: 00de4b13153673bcae2616b67bf822500d325fc3
  says: the signer address is in the runtime code
  for:
  - notes
- id: soulbound
  source: '0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2'
  file: contracts/GreenPill_Pages.sol
  lines:
  - 179
  - 182
  has: 'SOULBOUND: Non-Transferable'
  says: pages can be minted or burned but not transferred
  for:
  - what
- id: signer-eoa
  code: '0x00de4b13153673bcae2616b67bf822500d325fc3'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - justification
  - what
- id: signer-live
  nonce: '0x00de4b13153673bcae2616b67bf822500d325fc3'
  is: 5919
  says: the signer account has sent 5,919 transactions, so its key is in use
  for:
  - action
- id: supply
  call: '0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2'
  fn: totalSupply()(uint256)
  is: 1
  says: one page has been minted at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: "who-sends"
  source: "0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2"
  file: "contracts/GreenPill_Pages.sol"
  line: 164
  has: "_mint(msg.sender, id);"
  says: "mintIfSigned acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-fcc8ebbb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Greenpill pages (verified): mintIfSigned mints a soulbound page only when the recovered signer
    equals the immutable owocki address (a live EOA), no setter, no ERC-1271; the only way to mint, one page per
    address. Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL; holds 0 ETH, pages not transferable,
    whose empty. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all claims settled: ecrecover (line 146) compared to immutable owocki (line 29), sole mint path, signer codeless with nonce 5919; fits PQ-17 fixed key"
  claims: "8f0e53b15f71002ead99209d3d72352c0455947e37cea4955bc900717c83861a"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Soulbound page mint needs an immutable signer; no owner mint; pledges forward ETH to Gitcoin and keep none; contract holds 0 ETH; refused act is a mint"
  claims: "60cc34a0f0e78962b49baeca113aef5a362d19fd027314840e43575b320bf6b2"
related: []
---

## What happens

GreenPill Pages mints a soulbound page to a caller who presents a signature from one signer address written into the code. That signer is an account without code today; if it takes real code, no new page can be minted. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [mintIfSigned](https://etherscan.io/address/0xfcc8ebbbb9783a18ed4cecebfc8a2bc1dd57dec2#code) recovers the signature with ecrecover and requires it to equal the immutable signer address.

## Reviewer notes

### Mechanism

mintIfSigned (GreenPill_Pages.sol, lines 113-165) requires the caller to hold no page, builds an EIP-712 hash over the immutable owocki address, the caller, and three strings, calls ecrecover (line 146) and requires the result to equal owocki (line 149), then mints the next id to the caller. owocki is an immutable (line 29) set to 0x00De4B13153673BCAE2616b67bf822500d325Fc3, which is in the runtime code; no function writes it. The mint has no pledgeOpen gate or other switch: togglePledging only gates pledge(), which forwards ETH to Gitcoin and keeps nothing. At the block the signer has no code and a nonce of 5,919, total supply is 1, and the contract holds no ETH. The owner is 0xb010ca9b... (a contract), but no owner function touches the signer or mints. Amended text: claimants need the key's signature and lose the page when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: mintIfSigned has none (lines 146-150).
- Ruled out: a direct mint without a signature: the only _mint call is in mintIfSigned (line 164); the owner has no mint function.
- Ruled out: a closed path: mintIfSigned checks only the caller's balance and the signature, and pledgeOpen does not gate it.
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity's builtin, which forwards all gas, so no fixed gas amount is in the path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
