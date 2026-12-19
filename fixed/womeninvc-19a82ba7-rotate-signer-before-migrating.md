---
id: womeninvc-19a82ba7-rotate-signer-before-migrating
format: 2
title: Women in VC whitelist signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  name: WomenInVC
  code: verified
  code_url: https://etherscan.io/address/0x19a82ba71ea0710a741fcb285ecab4c8bafb887a#code
  copies: 3
  family: bfbf84cb653f1bd8152774e720d04d65
  upgradeable: 'no'
  admin: '0x614e4e0fcd078a45c38c96f87fb71d781753e2b3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Set a new whitelist signing key with setSigningAddress before the current key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  file: contracts/EIP712Common.sol
  line: 94
  has: address recoveredAddress = digest.recover(signature);
  says: the whitelist pass is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  file: contracts/EIP712Common.sol
  line: 95
  has: require(recoveredAddress == signingKey, "Invalid Signature");
  says: the recovered address must equal the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  file: contracts/EIP712Common.sol
  lines:
  - 60
  - 62
  has: function setSigningAddress(address newSigningKey) public onlyOwner {
  says: the owner replaces the signing key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: publicmint
  source: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  file: contracts/womaninvc.sol
  lines:
  - 66
  - 67
  has: require(saleIsActive, "Sale not active");
  says: the public mint needs no signature, only the sale flag
  for:
  - what
- id: signer
  storage: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  slot: '0xa'
  is: '0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4'
  says: the signing key is set to 0xd05f9d82c76076d0af50d14ad7273984d25fa9e4
  for:
  - what
- id: signercode
  code: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: empty
  says: the signing key's account has no code
  for:
  - evidence-2
- id: wlactive
  call: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  fn: whitelistIsActive()(bool)
  is: true
  says: whitelist minting is open
  for:
  - what
- id: saleactive
  call: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  fn: saleIsActive()(bool)
  is: true
  says: the public sale is open
  for:
  - what
- id: wlprice
  call: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  fn: WHITELIST_PRICE()(uint256)
  is: '40000000000000000'
  says: the whitelist price is 0.04 ETH
  for:
  - what
- id: price
  call: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  fn: PRICE()(uint256)
  is: '60000000000000000'
  says: the public price is 0.06 ETH
  for:
  - what
- id: supply
  call: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  fn: totalSupply()(uint256)
  is: '1052'
  says: 1,052 tokens minted, under the cap
  for:
  - what
- id: cap
  call: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  fn: MAX_PUBLIC_SUPPLY()(uint256)
  is: '3844'
  says: the public cap is 3,844
  for:
  - what
- id: owner
  call: '0x19a82ba71ea0710a741fcb285ecab4c8bafb887a'
  fn: owner()(address)
  is: '0x614e4e0fcd078a45c38c96f87fb71d781753e2b3'
  says: the owner that can set the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x614e4e0fcd078a45c38c96f87fb71d781753e2b3'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe needing 2 signatures
  for:
  - evidence-2
- id: safeowners
  call: '0x614e4e0fcd078a45c38c96f87fb71d781753e2b3'
  fn: getOwners()(address[])
  is:
  - '0x0cf6fa8f8a9961984c75171746de90185aa5be3c'
  - '0x122bf6a63c9e6a20c7a3585aef1164c2c380bed3'
  says: the Safe has 2 owners
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-19a82ba7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: wording only: dropped ''at the block'' from What happens; no claim changed; refuter''s answer
    stands'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Women in VC whitelist signer must be replaced before it moves to real code: all 15 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card cov"
  claims: "76ffa388ddb2deb63b87c88347fb18465afebf195692c15c2e6f46cc7cc9ba2d"
related: []
---

## What happens

This NFT sale mints at the whitelist price only with a pass signed by one stored key, checked with ECDSA; the whitelist and the public sale are open. If that key's account moves to real code, passes stop working until the owner sets a new key; public mints at the higher price stay open.

## Evidence

- [requiresWhitelist](https://etherscan.io/address/0x19a82ba71ea0710a741fcb285ecab4c8bafb887a#code) recovers the pass with ECDSA and requires the stored key; setSigningAddress (owner only) replaces it.
- The [owner](https://etherscan.io/address/0x614e4e0fcd078a45c38c96f87fb71d781753e2b3) is a 2-of-2 Safe; the signing key is an account without code.

## Reviewer notes

### Mechanism

whitelistMint (womaninvc.sol lines 98-115) runs the requiresWhitelist modifier (EIP712Common.sol lines 83-97): it requires signingKey to be set, builds the EIP-712 digest of the caller's address, recovers the signature with OpenZeppelin ECDSA.recover and requires the result to equal signingKey. It then requires whitelistIsActive, the public supply cap, the per-call cap, the whitelist price and the per-wallet limit. setSigningAddress (onlyOwner, line 60) replaces signingKey. Under EIP-8151 a signingKey account with real code recovers nothing, so every pass fails with Invalid Signature until the owner sets a new key. mint (lines 66-84) needs no signature and is open while saleIsActive, at PRICE instead of WHITELIST_PRICE.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: requiresWhitelist only compares the ECDSA result with signingKey (lines 94-95).
- Ruled out: a closed path: at block 26,438,999 signingKey is set (slot 10), whitelistIsActive and saleIsActive are true, totalSupply is 1,052 of which 156 reserved, under the public cap of 3,844, so the signed path is live.
- Ruled out: a rechecked signature: a pass is used in the same call that mints, and buyers hold nothing they paid for before it is checked.
- Ruled out: requiresClaim: the modifier exists but no function uses it.
- Ruled out: a dead owner: the owner is a Safe 1.3.0 with threshold 2 of 2 owners and nonce 11, so it can call setSigningAddress.
- Ruled out: a rated issue from gas: ECDSA.recover forwards all gas to the precompile; the dossier lists no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
