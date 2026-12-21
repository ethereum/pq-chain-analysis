---
id: caliplug-2897c7fb-rotate-signer-before-migrating
format: 2
title: CaliPlug presale mints stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  name: CaliPlug
  code: verified
  code_url: https://etherscan.io/address/0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x207e4adcbfa2d7d5019841bc3054f47ddacb15c7'
value:
  usd: 469
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before its account takes real code, and before reopening the presale.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  file: CaliPlug.sol
  lines:
  - 1114
  - 1115
  has: ecrecover(
  says: the recovered address is compared with the stored signerAddress, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: presale-gate
  source: '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  file: CaliPlug.sol
  line: 1150
  has: require(isValidAccessMessage(v, r, s), "Not whitelisted.");
  says: preSaleMint requires the signer's signature
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  slot: '0x4'
  is: '0x0000000000000000000000001c183d9dab1abae93b1d9488976d6d93ddd74f2d'
  says: the stored signer is 0x1c18...4f2d
  for:
  - what
- id: signer-code
  code: '0x1c183d9dab1abae93b1d9488976d6d93ddd74f2d'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: setter
  source: '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  file: CaliPlug.sol
  lines:
  - 1085
  - 1087
  has: function setSignerAddress(address addr) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  fn: owner()(address)
  is: '0x207e4adcbfa2d7d5019841bc3054f47ddacb15c7'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x207e4adcbfa2d7d5019841bc3054f47ddacb15c7'
  is: 82
  says: the owner is a used account, presumed live
  for:
  - action
  - justification
- id: presale-off
  call: '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  fn: preSaleIsActive()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - what
- id: public-start
  call: '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  fn: publicSaleStart()(uint32)
  is: 1645923600
  says: the public sale started in February 2022, which closed the presale
  for:
  - what
- id: set-public
  source: '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  file: CaliPlug.sol
  line: 1093
  has: function setPublicSaleStart(uint32 timestamp) external onlyOwner {
  says: the owner can move the public sale start, which reopens the presale window
  for:
  - what
- id: withdraw
  source: '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  file: CaliPlug.sol
  line: 1184
  has: function withdraw() external onlyOwner {
  says: the ETH held is sale proceeds the owner withdraws to the team's fixed addresses
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4'
  is: 260000000000000000
  says: the contract holds 0.26 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2897c7fb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CaliPlug presale mints check one stored ECDSA signer, replaceable by the owner (nonce 82) with
    setSignerAddress; presale closed since Feb 2022 but reopenable via setPublicSaleStart. PQ-17, INFORMATIONAL
    (re-rated from LOW); funds the operator''s. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidAccessMessage (CaliPlug.sol:1107-1123) compares ecrecover with stored signerAddress, no ERC-1271; owner can replace it (setSignerAddress:1085) and reopen presale (setPublicSaleStart:1093)"
  claims: "1aa6264a0999c5538b46e395167e7fb51ec38811fd78b8fb92f5110ec66f61a9"
related: []
---

## What happens

CaliPlug's presale mints NFTs only for buyers who show an ECDSA signature from one stored signer key. The presale is closed at this block, and the owner can reopen it. If the signer's account takes real code, presale mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x2897c7fbf55e56d9c27852eab8ff5b3ffe59ccd4#code) compares the ECDSA-recovered address with the stored signer before a presale mint.
- The [owner](https://etherscan.io/address/0x207e4adcbfa2d7d5019841bc3054f47ddacb15c7) can replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

preSaleMint requires preSaleIsActive (preSaleStart <= now < publicSaleStart) and isValidAccessMessage, which hashes msg.sender, applies the Ethereum signed-message prefix, calls ecrecover and compares the result with the stored signerAddress (storage slot 4). setSignerAddress (onlyOwner) replaces it; setPreSaleStart and setPublicSaleStart (onlyOwner) move the sale windows. At block 26,438,999 publicSaleStart is 1645923600 (February 2022), so the presale is closed and publicSaleMint, which needs no signature, is open at 0.13 ETH; 1,387 of 5,555 are minted, so supply is left. The owner can reopen the presale by moving publicSaleStart into the future.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: isValidAccessMessage has none (lines 1107-1123).
- Ruled out: path closed for good: the owner 0x207e...15c7 is an account without code with nonce 82, and setPublicSaleStart is onlyOwner, so the presale can be reopened.
- Ruled out: signer already a contract or unset: slot 4 holds 0x1c18...4f2d, which has no code and nonce 0 at the block; it recovered in 171 presale calls in February 2022 (e.g. tx 0xdcebfddf...ff05b).
- Ruled out: a direct path: publicSaleMint mints without a signature, but at the higher public price; it is open at the block, so buyers can still mint.
- Ruled out: a failure with nobody migrating: the contract calls ecrecover with all gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
