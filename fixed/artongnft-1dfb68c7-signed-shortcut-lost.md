---
id: artongnft-1dfb68c7-signed-shortcut-lost
format: 2
title: Creators whose accounts take real code lose signed lazy-mint sales here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer loses by the call, so it can call the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dfb68c77a7ef6a8a2ff5488844553b6134f9b67'
  name: ArtongNFT
  project: artong
  code: verified
  code_url: https://etherscan.io/address/0xb68c8ce82bade6455d220c90428ecc7a4798a1a8#code
  proxy_of: '0xb68c8ce82bade6455d220c90428ecc7a4798a1a8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa249430540e482ea5f5a01e7210aa44cc96570d1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell creators to mint with mint instead of signed vouchers once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xb68c8ce82bade6455d220c90428ecc7a4798a1a8'
  file: contracts/ArtongNFT.sol
  line: 234
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher signature is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: match
  source: '0xb68c8ce82bade6455d220c90428ecc7a4798a1a8'
  file: contracts/ArtongNFT.sol
  line: 127
  has: require(signer == voucher.creator, "Signature invalid");
  says: redeem requires the recovered signer to be the voucher's creator
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xb68c8ce82bade6455d220c90428ecc7a4798a1a8'
  file: contracts/ArtongNFT.sol
  line: 139
  has: 'sendArtongBalance{value: msg.value - feeAmount}(signer);'
  says: the buyer's payment, less the fee, is credited to the creator who signed
  for:
  - what
  - whose
  - justification

- id: mintfn
  source: '0xb68c8ce82bade6455d220c90428ecc7a4798a1a8'
  file: contracts/ArtongNFT.sol
  lines:
  - 107
  - 115
  has: require(policy == Policy.Immediate, "Policy only allows lazy minting");
  says: mint takes no signature and is open whenever the policy is Immediate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: policy
  call: '0x1dfb68c77a7ef6a8a2ff5488844553b6134f9b67'
  fn: policy()(uint8)
  is: '0'
  says: the policy is Immediate (0) at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x1dfb68c77a7ef6a8a2ff5488844553b6134f9b67'
  fn: paused()(bool)
  is: 'false'
  says: the collection is not paused at the block
  for:
  - what
- id: team
  source: '0xb68c8ce82bade6455d220c90428ecc7a4798a1a8'
  file: contracts/ArtongNFT.sol
  line: 15
  has: interface IArtongMarketplace {
  says: the verified source names the Artong marketplace it serves
  for:
  - project
- id: setpolicy
  source: '0xb68c8ce82bade6455d220c90428ecc7a4798a1a8'
  file: contracts/ArtongNFT.sol
  lines:
  - 144
  - 147
  has: function setPolicy(Policy _policy) public onlyOwner {
  says: the owner can switch the minting policy
  for:
  - notes
- id: owner
  call: '0x1dfb68c77a7ef6a8a2ff5488844553b6134f9b67'
  fn: owner()(address)
  is: '0x2d0a072a8852b49fe86d67cd699fe941cfb0d479'
  says: the collection's owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x2d0a072a8852b49fe86d67cd699fe941cfb0d479'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x2d0a072a8852b49fe86d67cd699fe941cfb0d479'
  is: 4
  says: the owner has sent four transactions
  for:
  - notes
- id: buyer-sends
  source: '0xb68c8ce82bade6455d220c90428ecc7a4798a1a8'
  file: contracts/ArtongNFT.sol
  line: 128
  has: require(msg.value >= voucher.minPrice, "Insufficient funds to redeem");
  says: the caller of redeem pays the price, so the buyer sends the call that checks the creator's voucher
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1dfb68c7, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ArtongNFT beacon proxy: redeem mints against a creator-signed voucher checked with ECDSA only (lines
    127, 234), sent and paid for by the buyer (check buyer-sends, line 128); mint needs no signature and is open
    at the block. Re-keyed to signed-shortcut-lost (PQ-19). INFORMATIONAL migration notice with unfixed: no-vouch
    under the lead''s interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call,
    so it stays in findings/ until the owner rules (#3673); the creator could only send redeem by buying its own
    token. Refuter agreed with the earlier text.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. ArtongNFT beacon proxy: redeem mints against a creator-signed voucher checked with ECDSA only (lines 127, 234), sent and paid for by the buyer (check buyer-sends, line 128); mint needs no signature and is open at the block. Re-keyed to signed-shortcut-lost (PQ-19). INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673); the creator could only send redeem by buying its own token. Refuter agreed with the earlier text."
  claims: "d0ff150e042750ef6ed96190df556c6302f2c45ed7619ed7a0f88cc8326986b4"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends redeem and loses the mint when the creator's voucher fails, so it can call the creator's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the buyer loses by the call, so it can call the wallet first.; checks re-ran on the node at the block"
  claims: "242c21441f03c0ad794a86006cadc342269b0a89d0813b1462a9130cc001ec59"

related: []
---

## What happens

A buyer pays to mint a token whose creator signed a voucher with ECDSA. A creator whose account takes real code no longer signs; an EIP-7702 delegation keeps working. The buyer loses by the call and can call the signer's wallet first. Direct minting needs no signature and is open.

## Evidence

- [redeem](https://etherscan.io/address/0xb68c8ce82bade6455d220c90428ecc7a4798a1a8#code) recovers the voucher's signer with ECDSA and requires it to equal the creator named in the voucher.
- [mint](https://etherscan.io/address/0xb68c8ce82bade6455d220c90428ecc7a4798a1a8#code) takes no signature and is open while the policy is Immediate, which it is at this block.

## Reviewer notes

### Mechanism

The address is a beacon proxy running ArtongNFT. redeem (lines 120-142) recovers the EIP-712 voucher signature with OpenZeppelin ECDSA.recover (_verify, lines 232-235) and requires the result to equal voucher.creator (line 127); it then pays the platform fee, mints the token to the creator, transfers it to the redeemer, and sends the rest of msg.value to the marketplace credited to the signer (line 139). There is no ERC-1271 path. mint (lines 107-115) mints to any address with no signature, whenNotPaused, while policy == Immediate (line 113). At the block policy() is 0 (Immediate) and paused() is false. The owner (an EOA with nonce 4) can switch the policy to Approved with setPolicy (lines 144-147), which would leave redeem as the only way to mint; the beacon owner can upgrade the code. The buyer sends the call and loses by it (the mint fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated signature-rechecked finding: the buyer pays in the same redeem call that checks the voucher, so no party has acted on the signature before the check.
- Ruled out: the old root issue (entry by own signature only): redeem is a signed sale of a creator's token, not a registration, and direct minting with mint stays open at the block.
- Ruled out: an ERC-1271 path for creators with code: _verify only calls ECDSA.recover (lines 232-235).
- Ruled out: a gas finding: OpenZeppelin ECDSA.recover forwards all gas to the precompile; no fixed amount.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
