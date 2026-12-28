---
id: landz-f8e3c44c-fixed-signer
format: 2
title: Landz mint stops if its fixed coupon signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the coupon mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8e3c44cac70fc926fdf57c71645adf49036dc0e'
  name: Landz
  code: verified
  code_url: https://etherscan.io/address/0xf8e3c44cac70fc926fdf57c71645adf49036dc0e#code
  copies: 1
  admin: '0x037a6d3bb3b88ec4791bdb7cac899672f3ddf807'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
unfixed: third-party
action: Keep the coupon signer free of real code while the sale runs; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xf8e3c44cac70fc926fdf57c71645adf49036dc0e'
  file: libraries/libraryfile.sol
  lines:
  - 62
  - 64
  has: return signer == DataLibrary._adminSigner;
  says: the ecrecover result must equal the constant admin signer
  for:
  - evidence-1
  - justification
  - what
- id: const
  source: '0xf8e3c44cac70fc926fdf57c71645adf49036dc0e'
  file: libraries/libraryfile.sol
  line: 45
  has: address public constant _adminSigner = 0x8345b7C47CA83De149b672472962cc6d6B7A8D70;
  says: the coupon signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: modifier
  source: '0xf8e3c44cac70fc926fdf57c71645adf49036dc0e'
  file: contracts/Landz.sol
  lines:
  - 105
  - 116
  has: verifyCoupon(coupon, couponType)
  says: mint requires a valid coupon
  for:
  - what
- id: freemint
  source: '0xf8e3c44cac70fc926fdf57c71645adf49036dc0e'
  file: contracts/Landz.sol
  lines:
  - 295
  - 302
  has: verifyCoupon(coupon, couponType)
  says: freeMint requires a valid coupon
  for:
  - what
- id: mint-to
  source: '0xf8e3c44cac70fc926fdf57c71645adf49036dc0e'
  file: contracts/Landz.sol
  line: 247
  has: _mint(to, quantityHq);
  says: buyers receive the minted NFTs
  for:
  - whose
- id: withdraw
  source: '0xf8e3c44cac70fc926fdf57c71645adf49036dc0e'
  file: contracts/Landz.sol
  lines:
  - 439
  - 440
  has: require(msg.sender == DataLibrary.landzAddress || msg.sender == DataLibrary.advisorA, "012");
  says: withdraw needs only a fixed caller, no signature
  for:
  - what
- id: phase
  call: '0xf8e3c44cac70fc926fdf57c71645adf49036dc0e'
  fn: phase()(uint8)
  is: '4'
  says: the sale is in its public phase
  for:
  - action
  - what
- id: paused
  call: '0xf8e3c44cac70fc926fdf57c71645adf49036dc0e'
  fn: paused()(bool)
  is: 'false'
  says: minting is not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf8e3c44cac70fc926fdf57c71645adf49036dc0e'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - whose
- id: signer-eoa
  code: '0x8345b7c47ca83de149b672472962cc6d6b7a8d70'
  is: empty
  says: the coupon signer has no code today
  for:
  - action
  - what
- id: "who-sends"
  source: "0xf8e3c44cac70fc926fdf57c71645adf49036dc0e"
  file: "contracts/Landz.sol"
  line: 119
  has: "require(msg.sender == DataLibrary.crossMintAddress, \"007\");"
  says: "mint acts for its sender: minters send it with the signature"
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
- who: r-f8e3c44c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Landz: mints and free mints need a coupon from a signer fixed in the code; the contract holds
    no ETH and withdrawal and transfers need no signature: a migration notice. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. Refuter agreed (settled late: the row was missed at 19:20 UTC).'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Minters bring the key's signature and lose the coupon mint; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "cb9c767e3c8ca446173ca3ca01c77ad05e7ad2ad6698bc3c3e0ed56ef723aa28"
related: []
---

## What happens

Landz NFTs are minted and free-minted only with a coupon signed by a signer fixed in the code; the public sale phase is set and not paused. If that signer takes real code, minting stops. Minters cannot make it vouch. The contract holds no ETH, and withdrawal and transfers need no signature.

## Evidence

- [isVerifiedCoupon](https://etherscan.io/address/0xf8e3c44cac70fc926fdf57c71645adf49036dc0e#code) recovers the coupon with ecrecover and compares it with the constant _adminSigner.

## Reviewer notes

### Mechanism

mint (Landz.sol 105-) and freeMint (295-) carry the verifyCoupon modifier (62-68), which hashes (couponType, msg.sender) and calls Library.isVerifiedCoupon (libraryfile.sol 58-65): ecrecover, then signer == DataLibrary._adminSigner, a constant (line 45). No setter or proxy can change it. The owner can only pause, setPhase and setBaseUri. Phase is 4 (Phase05, public sale) and not paused. giveAway mints once to a fixed address without a coupon; no other mint path. withdraw (439-) pays fixed addresses with no signature; the contract holds no ETH. Amended text: minters need the key's signature and lose the coupon mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for a signer with code: isVerifiedCoupon only compares the ecrecover result.
- Ruled out: a direct path: mint and freeMint both require a coupon; giveAway is a one-off for a fixed address.
- Ruled out: locked ETH: the contract holds none, and withdraw needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
