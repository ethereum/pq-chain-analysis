---
id: boysclub-71276afd-fixed-signer
format: 2
title: BoysClub coupon mints stop if the fixed coupon key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71276afd922f48721035b2b112413215a2627f6e'
  name: BoysClub
  code: decompiled
  code_url: code/0xe61b91c4738d8610d77c1b017ed9d791e93a62d84b3e906f44a94dc2971a76f6.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x3bcd745dcb84834c7cb7ef0dadaa88d77018bf43'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the coupon key's account free of real code (an EIP-7702 delegation keeps working) before turning the
  sale back on with toggleSale.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0x71276afd922f48721035b2b112413215a2627f6e'
  has: 96113cec2defde1b6d8e7050cbe4d9b17e620caf
  says: the coupon key is a constant in the runtime code
  for:
  - evidence-1
  - justification
  - what
- id: coupon
  bytecode: '0x71276afd922f48721035b2b112413215a2627f6e'
  has: 6d24b73b30b634b21031b7bab837b760911b
  says: the code holds the revert text "Invalid coupon" (pushed shifted by one bit)
  for:
  - evidence-1
  - what
- id: mint
  selector: '0x71276afd922f48721035b2b112413215a2627f6e'
  fn: mint(uint256,(bytes32,bytes32,uint8))
  says: the coupon mint is in the code
  for:
  - evidence-1
  - what
- id: sale
  call: '0x71276afd922f48721035b2b112413215a2627f6e'
  fn: isSaleActive()(bool)
  is: 'false'
  says: the sale is off at the block
  for:
  - justification
  - what
- id: toggle
  selector: '0x71276afd922f48721035b2b112413215a2627f6e'
  fn: toggleSale()
  says: toggleSale turns the sale back on
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x71276afd922f48721035b2b112413215a2627f6e'
  fn: owner()(address)
  is: '0x3bcd745dcb84834c7cb7ef0dadaa88d77018bf43'
  says: the owner is 0x3bcd745d
  for:
  - notes
- id: ownernonce
  nonce: '0x3bcd745dcb84834c7cb7ef0dadaa88d77018bf43'
  min: 43
  says: the owner is a live plain account
  for:
  - justification
- id: signercode
  code: '0x96113cec2defde1b6d8e7050cbe4d9b17e620caf'
  is: empty
  says: the coupon key's account has no code today
  for:
  - action
  - what
- id: name
  call: '0x71276afd922f48721035b2b112413215a2627f6e'
  fn: name()(string)
  is: BoysClub
  says: the token is named BoysClub
  for:
  - name
- id: "who-sends"
  tx: "0x528ea56fd8f4ba8802249539a2ed035624da7c30a54a5ec2db52fa316a8f0b9f"
  to: "0x71276afd922f48721035b2b112413215a2627f6e"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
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
- who: r-71276afd, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BoysClub: coupon mints need the key 0x96113cec fixed in the code (not the owner, no
    direct path: PQ-17); the sale is off but the live owner can reopen it (975 of 1,500 left): a migration notice.
    Re-rated MEDIUM to INFORMATIONAL, PQ-17 (candidate). Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "699ad2780d0c39fc0aeac76a172b0432291982495817410794d965db25433535"
related: []
---

## What happens

BoysClub mints to buyers only with a coupon signed by one key fixed in the code. If that key's account takes real code, no coupon passes. Buyers cannot make it vouch; an EIP-7702 delegation keeps working. The sale is off at the block; the owner can reopen it.

## Evidence

- The [bytecode](https://etherscan.io/address/0x71276afd922f48721035b2b112413215a2627f6e#code) holds the coupon key as a constant beside the "Invalid coupon" check of mint.

## Reviewer notes

### Mechanism

mint(uint256,(bytes32,bytes32,uint8)) requires isSaleActive, recovers the coupon with ECDSA, and requires the recovered address to equal the constant 0x96113cec2defde1b6d8e7050cbe4d9b17e620caf ("Invalid coupon"), then caps mints per buyer and the total supply at a constant. No function writes the key. toggleSale (owner only) flips the sale flag; the owner 0x3bcd745d is a plain account with 43 transactions. reserveMint (owner only) mints without a coupon, so the owner keeps a mint path; buyers do not. Amended text: buyers send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for a key with code: the bytecode only compares the recovered address with the constant.
- Ruled out: a closed sale: the flag is off, but the live owner can turn it back on, and totalSupply 525 is below the constant cap.
- Ruled out: the 90-day transaction 0x755127fd went to a delegation manager (0xdb9b1e94), not a coupon mint, and recovered nothing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
