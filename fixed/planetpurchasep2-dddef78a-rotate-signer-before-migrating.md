---
id: planetpurchasep2-dddef78a-rotate-signer-before-migrating
format: 2
title: Planet sale stops if its invoice signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdddef78a89392b0415bb48c112fdac442e4788f8'
  name: PlanetPurchaseP2
  code: verified
  code_url: https://etherscan.io/address/0xf4ea1e1002ade17739635dc4a88976aa602149c9#code
  proxy_of: '0xf4ea1e1002ade17739635dc4a88976aa602149c9'
  copies: 2
  family: 4570c96118f6ef8e3b6b1a7edf527039
  upgradeable: 'yes'
  admin: '0x169fccbb561b29069aec8699c2400ba0084d2f9e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf4ea1e1002ade17739635dc4a88976aa602149c9'
  file: contracts/PlanetPurchaseP2.sol
  line: 94
  has: if (ecrecover(keccak256(invoice), v, r, s) == _signer) {
  says: the invoice signature is recovered with ecrecover and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xf4ea1e1002ade17739635dc4a88976aa602149c9'
  file: contracts/PlanetPurchaseP2.sol
  line: 132
  has: revert("The signatures are different");
  says: a purchase reverts when the recovered address is not the signer
  for:
  - evidence-1
  - what
- id: transfer
  source: '0xf4ea1e1002ade17739635dc4a88976aa602149c9'
  file: contracts/PlanetPurchaseP2.sol
  lines:
  - 117
  - 118
  has: SafeERC20Upgradeable.safeTransferFrom(_USDT, msg.sender, _sfTreasury, treasuryAmount);
  says: a signed purchase pulls USDT from the buyer to the treasuries
  for:
  - what
- id: setsigner
  source: '0xf4ea1e1002ade17739635dc4a88976aa602149c9'
  file: contracts/PlanetPurchaseP2.sol
  lines:
  - 157
  - 160
  has: function setSigner(address signer) external onlyOwner { require(signer != address(0), "new signer is the
    zero address"); _signer = signer; }
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xdddef78a89392b0415bb48c112fdac442e4788f8'
  fn: owner()(address)
  is: '0x169fccbb561b29069aec8699c2400ba0084d2f9e'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x169fccbb561b29069aec8699c2400ba0084d2f9e'
  is: 52
  says: the owner has sent 52 transactions
  for:
  - evidence-2
  - justification
- id: ownercode
  code: '0x169fccbb561b29069aec8699c2400ba0084d2f9e'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: signer
  call: '0xdddef78a89392b0415bb48c112fdac442e4788f8'
  fn: _signer()(address)
  is: '0xfdb0b44b8ec4f0cdca3b94847440d0edf404dafd'
  says: the stored invoice signer is set
  for:
  - what
- id: signercode
  code: '0xfdb0b44b8ec4f0cdca3b94847440d0edf404dafd'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: activated
  call: '0xdddef78a89392b0415bb48c112fdac442e4788f8'
  fn: _activated()(bool)
  is: true
  says: the sale is activated
  for:
  - what
- id: salesinfo
  call: '0xdddef78a89392b0415bb48c112fdac442e4788f8'
  fn: getSalesInfo()(uint32,uint256)
  is:
  - 14
  - 6
  says: the current round is 14 and 6 sales are complete
  for:
  - what
- id: slot
  storage: '0xdddef78a89392b0415bb48c112fdac442e4788f8'
  slot: 201
  is: '0x000000000000fdb0b44b8ec4f0cdca3b94847440d0edf404dafd01000003e701'
  says: planets per round 1, end round 999, activated, and the signer, packed in one slot
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dddef78a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PlanetPurchaseP2 (proxy): a planet purchase in USDT needs an invoice signed by one stored key,
    checked with ecrecover, no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only
    if the signer''s account takes real code, and the owner (live, nonce 52) can replace it with setSigner. The
    sale is open at the block (round 14 of 999), last sale at block 17,022,802. The refuter agreed on every part;
    no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requestPurchase compares ecrecover with _signer only (PlanetPurchaseP2.sol:94, reverts :132); owner EOA (nonce 52) can setSigner (:157); _activated, round 14<999, treasuries set at block"
  claims: "e84b327acdd7c156791cc2e4b39147c2352a532288ae8bbca07ca68b62ef6494"
related: []
---

## What happens

This planet sale takes a buyer's USDT only with an invoice signed by one stored key, checked with ECDSA. The sale is open at this block. If that key's account takes real code, purchases revert until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [requestPurchase](https://etherscan.io/address/0xf4ea1e1002ade17739635dc4a88976aa602149c9#code) recovers the invoice signer with ecrecover and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0xf4ea1e1002ade17739635dc4a88976aa602149c9#code) lets the [owner](https://etherscan.io/address/0x169fccbb561b29069aec8699c2400ba0084d2f9e), an account that has sent transactions, replace the signer.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to PlanetPurchaseP2 (UUPS, upgrade gated by onlyOwner, line 55). requestPurchase (lines 80-134) requires _activated, a non-zero _signer and both treasuries, then compares ecrecover(keccak256(invoice), v, r, s) with _signer (line 94); on a match it parses the invoice, checks round, end round, planet and serial number, and pulls USDT from msg.sender straight to the two treasuries (lines 117-118); otherwise it reverts (line 132). setSigner (lines 157-160) is onlyOwner. At block 26,438,999: _activated is true, _signer is 0xfdb0...dafd (no code, nonce 0), round 14 with end round 999, 6 sales completed, ROUND_PLANET_COUNT 1 (slot 201), planet 1401 unsold, owner 0x169f...2f9e an EOA with nonce 52. Planet 1301 was sold at block 17,022,802.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: requestPurchase has none (lines 80-134).
- Ruled out: a direct path: sendTreasury (lines 136-143) pays the treasuries without recording a planet, and no owner function records a purchase; it is not the same act.
- Ruled out: a closed path: _activated is true, the signer and treasuries are set, round 14 is below end round 999 and ROUND_PLANET_COUNT is 1, so the signed path is open at the block.
- Ruled out: a key already with code: the signer 0xfdb0b44b8ec4f0cdca3b94847440d0edf404dafd has no code at the block.
- Ruled out: a rated issue: the recovery forwards all gas (a plain ecrecover call), and nothing here breaks under EIP-8151 unless the signer's account takes real code.
- Ruled out: the implementation 0xf4ea1e1002ade17739635dc4a88976aa602149c9 on its own: this card is about the proxy in use; other copies of the code were not searched.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
