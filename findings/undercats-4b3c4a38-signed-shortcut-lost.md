---
id: undercats-4b3c4a38-signed-shortcut-lost
format: 2
title: Undercats whitelist signature mint stops if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed whitelist route is lost; the public mint() stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  name: Undercats
  code: verified
  code_url: https://etherscan.io/address/0x4b3c4a3871e306e87132d489ec18375c78798f59#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57d72e930d229aa5432a7d94de061af246664998'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Keep the whitelist signer's account a plain key, or rely on the public mint(), which stays open.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  file: contracts/Undercats.sol
  line: 62
  has: _recoverAddress(msg.sender, signature) == _signerPublicKey,
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  file: contracts/Undercats.sol
  lines:
  - 157
  - 159
  has: function setSignerPublicKey(address signerPublicKey_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - notes
- id: signer
  storage: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  slot: '0x18'
  is: '0x00000000000000000000000068f33c145b310ad04e8a81b7dcb000f51de08677'
  says: the stored signer is 0x68f3..8677
  for:
  - what
- id: signer-eoa
  code: '0x68f33c145b310ad04e8a81b7dcb000f51de08677'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - what
- id: owner
  call: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  fn: owner()(address)
  is: '0x57d72e930d229aa5432a7d94de061af246664998'
  says: the owner is 0x57d7..4998
  for:
  - notes
- id: sold-out
  source: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  file: contracts/Undercats.sol
  line: 60
  has: require(totalSupply() < maxSupply, "sold out");
  says: whitelistMint reverts when supply has reached the cap
  for:
  - what
- id: supply
  call: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  fn: totalSupply()(uint256)
  is: '1500'
  says: 1,500 tokens exist
  for:
  - notes
- id: max
  call: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  fn: maxSupply()(uint256)
  is: '1500'
  says: the cap is 1,500
  for:
  - notes
- id: cap
  source: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  file: contracts/Undercats.sol
  lines:
  - 161
  - 163
  has: function setMaxSupply(uint256 maxSupply_) external onlyOwner {
  says: the owner can raise the cap
  for:
  - notes
- id: same-price
  call: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  fn: normalMintPrice()(uint256)
  is: '10000000000000000'
  says: public mint price 0.01 ETH, equal to whitelistMintPrice
  for:
  - justification
  - what
- id: public-open
  call: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  fn: isPublicSalesActive()(bool)
  is: 'true'
  says: the unsigned public mint is open
  for:
  - action
  - justification
  - what
- id: supply-earlier
  call: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  fn: totalSupply()(uint256)
  is: '1500'
  at: 26000000
  says: already sold out at an earlier block
  for:
  - what
- id: cap-setter
  source: '0x4b3c4a3871e306e87132d489ec18375c78798f59'
  file: contracts/Undercats.sol
  lines:
  - 161
  - 163
  has: function setMaxSupply(uint256 maxSupply_) external onlyOwner {
  says: owner can reopen the cap
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b3c4a38, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the unsigned public mint() does the same act at the same price, so this is PQ-19 (signed
    shortcut lost, direct call stays), not PQ-17; action: replacing the signer is not needed; the card should say
    the direct mint stays open; idleness: card should say supply was 1500 already at block 26,000,000 (the card
    was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Refuter''s objections accepted: the unsigned public mint() does the same act at the same price,
    so this is PQ-19 (a signed shortcut that stays open by a direct call), not PQ-17. The card is rewritten as PQ-19
    with the checks the refuter proposed (same-price, public-open, supply-earlier, cap-setter) and says the 1,500
    supply was already minted at block 26,000,000. Re-checked with the node and accepted by a reviewer model.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (Undercats.sol:62) needs ECDSA recovery equal to the stored EOA signer; public mint() stays open; the card states the path is sold out until setMaxSupply."
  claims: "9c2e2c6bc3a6438f77da585342034c646a7ee9a3f225a200536cdd2d1ad2887e"
related: []
---

## What happens

Undercats mints whitelist tokens on a stored signer's signature; the public mint() does the same act at the same price. If the signer's account takes real code its signatures stop counting; mint() stays open. All 1,500 tokens were minted by block 26,000,000; minting reverts until the cap is raised.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x4b3c4a3871e306e87132d489ec18375c78798f59#code) accepts a buyer only if ECDSA recovery of the signature equals the stored signer.

## Reviewer notes

### Mechanism

whitelistMint (Undercats.sol lines 56-96) recovers the signer of the typed hash of msg.sender with ECDSA.recover and compares it with _signerPublicKey (slot 24). setSignerPublicKey (lines 157-159) replaces it and is onlyOwner; the owner is an account with no code. No ERC-1271 path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code only calls ECDSA.recover (line 212).
- Ruled out: a direct owner path for the same act: batchMint mints for the owner, but does not replace the signed whitelist.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
