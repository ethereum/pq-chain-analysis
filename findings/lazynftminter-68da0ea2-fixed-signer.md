---
id: lazynftminter-68da0ea2-fixed-signer
format: 2
title: Mint voucher signer is set in the constructor
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, voucher holders lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68da0ea2daaa113ab42b3d8d69193f50b27c1c3b'
  name: LazyNFTMinter
  code: verified
  code_url: https://etherscan.io/address/0x68da0ea2daaa113ab42b3d8d69193f50b27c1c3b#code
  copies: 2
  family: 586a19956588b67be389605404c6b9ef
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: "Keep the voucher signer's account plain while vouchers are open, or deploy a new minter with a replaceable signer first."
evidence_level: source
checks:
- id: name
  source: '0x68da0ea2daaa113ab42b3d8d69193f50b27c1c3b'
  file: src/LazyNFTMinter.sol
  line: 12
  has: contract LazyNFTMinter is AccessControl, Voucher {
  says: the contract is named LazyNFTMinter
  for:
  - name
- id: redeem
  source: '0x68da0ea2daaa113ab42b3d8d69193f50b27c1c3b'
  file: src/LazyNFTMinter.sol
  lines:
  - 25
  - 26
  has: require(IsValidSignature(voucher)
  says: redeem requires the voucher check to pass
  for:
  - what
- id: valid
  source: '0x68da0ea2daaa113ab42b3d8d69193f50b27c1c3b'
  file: src/Voucher.sol
  lines:
  - 55
  - 58
  has: ECDSA.recover(digest, voucher.signature) == adminAddress
  says: the voucher check compares the recovered address with the admin address
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x68da0ea2daaa113ab42b3d8d69193f50b27c1c3b'
  file: src/Voucher.sol
  lines:
  - 15
  - 17
  has: adminAddress = _adminAddress;
  says: the constructor sets the admin address
  for:
  - action
  - justification
  - what
  - action
- id: admin
  call: '0x68da0ea2daaa113ab42b3d8d69193f50b27c1c3b'
  fn: adminAddress()(address)
  is: '0xE8ECD4b2B6fE58C3c77C9e44FA567Ae5d5476eC4'
  says: the admin address at the block
  for:
  - what
- id: admin-code
  code: '0xe8ecd4b2b6fe58c3c77c9e44fa567ae5d5476ec4'
  is: empty
  says: the admin address holds no code
  for:
  - what
- id: admin-nonce
  nonce: '0xe8ecd4b2b6fe58c3c77c9e44fa567ae5d5476ec4'
  is: 0
  says: the admin address has sent no transaction
  for:
  - what
- id: minter
  call: '0xe777e038bfdf4773b9d39fc42dda4e74f7386bad'
  fn: isMinter(address)(bool)
  args:
  - '0x68da0ea2daaa113ab42b3d8d69193f50b27c1c3b'
  is: true
  says: the NFT contract reports this contract as a minter
  for:
  - what
- id: "who-sends"
  source: "0x68da0ea2daaa113ab42b3d8d69193f50b27c1c3b"
  file: "src/LazyNFTMinter.sol"
  line: 25
  has: "function redeem(NFTVoucher calldata voucher) public returns (uint256) {"
  says: "redeem doesn't limit who sends it: any account can bring the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x68da0ea2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The voucher check compares the recovered address with the stored admin address,
    which the constructor sets. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: redeem/valid/ctor source checks, admin call, empty code, nonce 0, isMinter true; live state stated as an open question of a candidate."
  claims: "e463055b00a93104bc92a31fee8dfe3d39eeabed58aa5f3c890c6e42209eeb99"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "a5fa1c516620a7f66d0eb8da66971cd1d4e3b965fd946304b00144f7d1658b02"
related: []
---

## What happens

redeem mints when a voucher's ECDSA signature recovers to the admin address stored at deployment. No function changes it. If its account takes real code, vouchers are refused and their holders can't make it vouch; an EIP-7702 delegation keeps working. The NFT contract lists this one as a minter.

## Evidence

- [IsValidSignature](https://etherscan.io/address/0x68da0ea2daaa113ab42b3d8d69193f50b27c1c3b#code) compares the recovered address with the admin address.

## Reviewer notes

### Mechanism

redeem (check redeem) calls the voucher check (check valid), which compares the recovered address with the admin address that the constructor sets (check ctor); admin reads the address in check admin. Amended text: voucher holders need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signer holding real code: the admin address has no code (admin-code) and has sent no transaction (admin-nonce).
- Last use: 360 redeem calls, the last at block 21,894,777. The NFT contract's minted count is a private variable, so whether its limit is reached is not read; nothing here ends redeem.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
