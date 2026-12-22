---
id: bgccsupporter-d4908201-fixed-signer
format: 2
title: BGCC Genesis allowlist mints fail if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Fails only if the signer takes real code; the key is fixed in the code and minters cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  name: BGCCSupporter
  code: verified
  code_url: https://etherscan.io/address/0xd4908201e1d9ab6943af1bb31a39d6165df47665#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc9ac68d37cbb2443fee55695eef6b7b293aa16a6'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Finish the allowlist before the signer's account takes real code; after that, use the public mint, which
  needs no signature.
evidence_level: source
checks:
- id: key
  source: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  file: contracts/BGCCSupporter.sol
  line: 26
  has: address public signatureSigner = 0x0eD61e354A47FEB7016Af01d2C39FDB93cef7f4B;
  says: the signer is fixed in the code, the one write to it in the source
  for:
  - justification
  - what
- id: al
  source: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  file: contracts/BGCCSupporter.sol
  lines:
  - 93
  - 104
  has: require(!redeemed[claimId], "Already redeemed");
  says: the allowlist mint
  for:
  - evidence-1
  - what
- id: compare
  source: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  file: contracts/BGCCSupporter.sol
  line: 97
  has: require(ecr(hash, v, r, s) == signatureSigner, "Signature invalid");
  says: the recovered signer must be the fixed key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  file: contracts/BGCCSupporter.sol
  lines:
  - 128
  - 131
  has: return ecrecover(msgh, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: close
  source: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  file: contracts/BGCCSupporter.sol
  line: 95
  has: require(_countTracker.current() < 250, "Allow List Mint Closed");
  says: the allowlist closes at 250 mints
  for:
  - what
- id: give
  source: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  file: contracts/BGCCSupporter.sol
  line: 102
  has: _mintOneItem(msg.sender, tokenId);
  says: the token goes to the caller
  for:
  - what
- id: public
  source: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  file: contracts/BGCCSupporter.sol
  lines:
  - 107
  - 118
  has: require(msg.value >= mintPrice * _count, "Insufficient funds");
  says: the public mint takes no signature
  for:
  - action
  - what
- id: wd
  source: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  file: contracts/BGCCSupporter.sol
  lines:
  - 133
  - 137
  has: function withdrawAll() public onlyOwner
  says: the owner takes the proceeds out
  for:
  - whose
- id: name
  call: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  fn: name()(string)
  is: BGCC Genesis
  says: the collection
  for:
  - what
- id: total
  call: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  fn: totalMinted()(uint256)
  is: 155
  says: 155 tokens are minted
  for:
  - what
- id: room
  call: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  fn: tokenMinted(uint256)(uint256)
  args:
  - 0
  is: 34
  says: 34 of 100 are minted of the first token
  for:
  - what
- id: r1
  call: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  fn: tokenMinted(uint256)(uint256)
  args:
  - 1
  is: 33
  says: 33 of 100 of the second
  for:
  - notes
- id: r2
  call: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  fn: tokenMinted(uint256)(uint256)
  args:
  - 2
  is: 44
  says: 44 of 100 of the third
  for:
  - notes
- id: r3
  call: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  fn: tokenMinted(uint256)(uint256)
  args:
  - 3
  is: 44
  says: 44 of 100 of the fourth
  for:
  - notes
- id: price
  call: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  fn: mintPrice()(uint256)
  is: 0
  says: the public mint is free at the block
  for:
  - action
  - what
- id: keynow
  call: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  fn: signatureSigner()(address)
  is: '0x0ed61e354a47feb7016af01d2c39fdb93cef7f4b'
  says: the signer at the block
  for:
  - notes
- id: keycode
  code: '0x0ed61e354a47feb7016af01d2c39fdb93cef7f4b'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: used
  tx: '0x124dc2e1ad3f906db2c611353ca46caa9c545e87f61245ccc40e6de5e7b4cbed'
  to: '0xd4908201e1d9ab6943af1bb31a39d6165df47665'
  ok: true
  says: an allowlist mint of January 2023 went through
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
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
- who: r-d4908201, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter agreed"
  claims: "5ebdbd767ddb01a9a1100ea10cf96a797811b17648927a6c4b0de790968e3847"
related: []
---

## What happens

BGCC Genesis mints a token to callers with a signature of one key, fixed in the code. If that key's account takes real code, these mints fail, and minters cannot make it vouch. The path is open: 155 tokens are minted and it closes at 250. The public mint, free today, needs no signature.

## Evidence

- [mintAllowList](https://etherscan.io/address/0xd4908201e1d9ab6943af1bb31a39d6165df47665#code) reverts unless the signature recovers to signatureSigner.
- [An allowlist mint](https://etherscan.io/tx/0x124dc2e1ad3f906db2c611353ca46caa9c545e87f61245ccc40e6de5e7b4cbed) went through in January 2023.

## Reviewer notes

### Mechanism

mintAllowList (BGCCSupporter.sol lines 93-104) recovers the signer with ecrecover (128-131) and requires signatureSigner (97), set in its declaration (26) and written by no function. An empty recovery gives the zero address, which is not the signer, so the call reverts. The minter is the caller, so the signer cannot send the mint for it, and the minter cannot make the signer vouch: third-party.

State: open. The counter of all mints is 155 and the allowlist closes at 250; four tokens exist with 34, 33, 44 and 44 of 100 minted each. There is no pause or date. The public mint (107-118) costs mintPrice, which is 0 at the block, so what an allowlisted user loses today can be had without the signature. The owner can set a price.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: signatureSigner is not written after its declaration; not a proxy.
- Ruled out: a closed path: fewer than 250 are minted and every token has room.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: locked funds: withdrawAll is the owner's and needs no signature; the balance is 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
