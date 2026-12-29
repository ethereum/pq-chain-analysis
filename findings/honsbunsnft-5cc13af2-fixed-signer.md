---
id: honsbunsnft-5cc13af2-fixed-signer
format: 2
title: HonsBuns allow-list mint dies if its coupon signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the coupon mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0'
  name: HonsBunsNFT
  code: verified
  code_url: https://etherscan.io/address/0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa9572ced788bfef4240f0741a5da879fc69dff5c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the coupon signer key as a plain account or EIP-7702 delegation while allow-list minting is open.
evidence_level: source
checks:
- id: recover
  source: '0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0'
  file: contracts/HonsBunsNFT.sol
  lines:
  - 121
  - 126
  has: return signer == _adminSigner;
  says: the recovered coupon signer must equal _adminSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0'
  file: contracts/HonsBunsNFT.sol
  line: 35
  has: address private immutable _adminSigner;
  says: the signer is immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintal
  source: '0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0'
  file: contracts/HonsBunsNFT.sol
  line: 143
  has: require(_isVerifiedCoupon(digest, coupon), "Invalid coupon");
  says: allow-list mint requires a valid coupon
  for:
  - what
  - whose
- id: publicmint
  source: '0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0'
  file: contracts/HonsBunsNFT.sol
  lines:
  - 151
  - 160
  has: require(saleIsActive, "Sale must be active to mint");
  says: the public mint checks no coupon
  for:
  - what
- id: signer-bytes
  bytecode: '0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0'
  has: 7f000000000000000000000000ca9a1bdc716d5f41356034aa46af98c3fb762858
  says: the immutable signer is 0xca9a1bdc716d5f41356034aa46af98c3fb762858
  for:
  - justification
  - what
- id: signer-code
  code: '0xca9a1bdc716d5f41356034aa46af98c3fb762858'
  is: empty
  says: the coupon signer has no code at the block
  for:
  - action
- id: al-active
  call: '0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0'
  fn: isAllowListActive()(bool)
  is: 'true'
  says: allow-list mint is open
  for:
  - what
- id: sale-active
  call: '0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0'
  fn: saleIsActive()(bool)
  is: 'true'
  says: public mint is open
  for:
  - what
- id: "who-sends"
  source: "0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0"
  file: "contracts/HonsBunsNFT.sol"
  line: 148
  has: "_safeMint(msg.sender, numberOfTokens);"
  says: "mintAllowList acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-5cc13af2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HonsBuns NFT (verified): allow-list mint coupons pass only when the recovered signer equals a
    key set at deployment (line 35, checked at 121-126), no setter, no ERC-1271 path; the public mint needs no coupon.
    Re-rated from MEDIUM to INFORMATIONAL PQ-17; 212 of 2,491 minted, holds 0 ETH. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowList requires ecrecover to equal the immutable _adminSigner (HonsBunsNFT.sol:35,120-143); no setter or ERC-1271 path; signer bytes and empty code checked"
  claims: "20d24fcff167433e025dcf123e850ca85ff569eba3184c7b13d9d7fb3c497ae6"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowList requires _isVerifiedCoupon comparing ecrecover to immutable _adminSigner (lines 35, 121-126), no setter; allowlist and public mints open; signer no code; allowlisted buyers lose, unfixed third-party"
  claims: "686e7a65723fa4c02bef431989d13e9c54f425075036b19004b975c756c55213"
related: []
---

## What happens

HonsBuns NFT lets allow-listed buyers mint with an ECDSA coupon from a key fixed at deployment. No function replaces that key. If its account takes real code, coupons stop verifying, and the public mint needs no coupon. Allowlisted buyers cannot make it vouch. Both mints are open at the block.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0x5cc13af28893eb5c2cdd82d355ba8643d0f91ff0#code) recovers the coupon signer with ecrecover and accepts it only if it equals the immutable _adminSigner.

## Reviewer notes

### Mechanism

mintAllowList (lines 131-149) builds digest keccak256(abi.encode(AllowList, msg.sender)) and requires _isVerifiedCoupon (lines 120-127): ecrecover, nonzero, equal to _adminSigner. _adminSigner is immutable (line 35), set in the constructor; it is 0xca9a1bdc716d5f41356034aa46af98c3fb762858 in the runtime code, an account with no code and nonce 0 at the block. No setter exists and the contract is not upgradeable. mint (lines 151-161) is a public sale without a coupon. isAllowListActive and saleIsActive are both true; 212 of 2491 minted. Amended text: allowlisted buyers need the key's signature and lose the coupon mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _isVerifiedCoupon has none (lines 120-127).
- Ruled out: a setter for the signer: _adminSigner is immutable (line 35).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
