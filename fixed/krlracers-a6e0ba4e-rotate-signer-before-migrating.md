---
id: krlracers-a6e0ba4e-rotate-signer-before-migrating
format: 2
title: KRL Racers collab mints stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner or sale modifier can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  name: KRLRacers
  code: verified
  code_url: https://etherscan.io/address/0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7dec074cea7dfd2df9588441e44eeaf71f576e89'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSignerwallet before the signer key's account moves to real code.
evidence_level: source
checks:
- id: collab
  source: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  file: KRLRacers.sol
  line: 2389
  has: function CollabMint(uint256 quantity, bytes calldata signature) public payable {
  says: CollabMint is a public payable mint that takes a signature
  for:
  - evidence-1
  - what
- id: collab-check
  source: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  file: KRLRacers.sol
  line: 2393
  has: require(checkCollabSign(signature,collabMinted[msg.sender])==_signerAddress, "Invalid Signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: collab-recover
  source: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  file: KRLRacers.sol
  lines:
  - 2423
  - 2425
  has: (getsignInput(msg.sender, quantity))
  says: the signed message binds the caller and its collab mint count, and is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: len65
  source: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  file: KRLRacers.sol
  line: 1766
  has: if (signature.length == 65) {
  says: recover accepts only 65-byte signatures
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  file: KRLRacers.sol
  line: 1865
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is checked with the ecrecover precompile
  for:
  - justification
  - what
- id: signer
  storage: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  slot: '0xa'
  is: '0x0000000000000000000000000bc28ed5095394177724c5cfd171c1d94249f837'
  says: the stored signer is 0x0bc28ed5…f837
  for:
  - what
- id: signer-code
  code: '0x0bc28ed5095394177724c5cfd171c1d94249f837'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0x0bc28ed5095394177724c5cfd171c1d94249f837'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: collab-live
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  data: '0xb3d319ce000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041b9f0bb08640d3c1c00761cdd0121209268f6fd3816bc98b9e6f3cc77bf82b69812ac7a61788a0fdc0e19180f14c945a8e1088a27d92a74dce81c0981fb6447441b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid Signature
  says: a CollabMint call with another key's signature passes every guard before the signer check and fails there
  for:
  - evidence-1
  - what
- id: supply
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  fn: totalSupply()(uint256)
  is: 2981
  says: 2,981 tokens are minted
  for:
  - what
- id: cap
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  fn: MAX_SUPPLY()(uint256)
  is: 12000
  says: the supply cap is 12,000
  for:
  - what
- id: cap-line
  source: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  file: KRLRacers.sol
  line: 2395
  has: require(totalSupply().add(quantity)<=MAX_SUPPLY, "Exceeding Max Limit");
  says: collab mints are capped by the total supply limit
  for:
  - what
- id: setter
  source: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  file: KRLRacers.sol
  lines:
  - 2340
  - 2341
  has: _signerAddress = _signerWallet;
  says: changeSignerwallet replaces the stored signer, guarded by isModifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: modifier
  source: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  file: KRLRacers.sol
  line: 2274
  has: require(msg.sender == owner() || msg.sender ==saleModifier, "You cant do it");
  says: isModifier lets the owner or the sale modifier call
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  fn: owner()(address)
  is: '0x7dec074cea7dfd2df9588441e44eeaf71f576e89'
  says: the owner
  for:
  - evidence-2
  - what
- id: salemod
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  fn: saleModifier()(address)
  is: '0xdefad64ebcde4e20dccfca526d2ea4b963a2b994'
  says: the sale modifier
  for:
  - evidence-2
  - what
- id: rotate-owner
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  data: '0x8c2595fc0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x7dec074cea7dfd2df9588441e44eeaf71f576e89'
  is: 0x
  says: the owner can call changeSignerwallet at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-mod
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  data: '0x8c2595fc0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xdefad64ebcde4e20dccfca526d2ea4b963a2b994'
  is: 0x
  says: the sale modifier can call changeSignerwallet at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  data: '0x8c2595fc0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: You cant do it
  says: another address cannot replace the signer
  for:
  - evidence-2
- id: holder-off
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  fn: whenHolderSaleIsOn()(bool)
  is: false
  says: the holder sale is closed at the block
  for:
  - evidence-3
- id: holder-live
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  data: '0x30a78724000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041b9f0bb08640d3c1c00761cdd0121209268f6fd3816bc98b9e6f3cc77bf82b69812ac7a61788a0fdc0e19180f14c945a8e1088a27d92a74dce81c0981fb6447441b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Holder sale is not ON
  says: a holder mint fails at the sale window
  for:
  - evidence-3
- id: holder-sig
  source: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  file: KRLRacers.sol
  line: 2355
  has: require(checkSign(signature,quantity)==_signerAddress, "Invalid Signature");
  says: holder mints are signed by the same stored signer
  for:
  - evidence-3
- id: public-off
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  fn: whenPublicaleIsOn()(bool)
  is: false
  says: the public sale is closed
  for:
  - evidence-3
- id: allow-off
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  fn: whenAllowlistSaleIsOn()(bool)
  is: false
  says: the allowlist sale is closed
  for:
  - evidence-3
- id: time-setters
  source: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  file: KRLRacers.sol
  lines:
  - 2322
  - 2334
  has: function changePublicSaleTime(uint256 startTime, uint256 endTime) public isModifier {
  says: the holder, allowlist and public sale windows each have an isModifier setter
  for:
  - evidence-3
- id: reopen-mod
  call: '0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7'
  data: '0xe5b6943d000000000000000000000000000000000000000000000000000000006afd0da8000000000000000000000000000000000000000000000000000000006b49d200'
  from: '0xdefad64ebcde4e20dccfca526d2ea4b963a2b994'
  is: 0x
  says: the sale modifier can set a new public sale window at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a6e0ba4e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; CollabMint live; changeSignerwallet writes the key it checks; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CollabMint (KRLRacers.sol:2389-2398) has no window; the call reverts only at the signer check; changeSignerwallet runs from owner and saleModifier at the block"
  claims: "61f723c3efbf86ba9fcbabac26bfb7d53be192760d9aed12b8c4a3130a45fa1e"
related: []
---

## What happens

Collab mints need an ECDSA signature from a stored signer key. The path has no sale window and is open: 2,981 of 12,000 tokens are minted. If the signer's account takes real code, collab mints stop until the owner or sale modifier replaces the key; an EIP-7702 delegation still works.

## Evidence

- [CollabMint](https://etherscan.io/address/0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7#code) recovers a 65-byte ECDSA signature and requires the stored signer; it has no sale window.
- changeSignerwallet lets the [owner](https://etherscan.io/address/0x7dec074cea7dfd2df9588441e44eeaf71f576e89) or the [sale modifier](https://etherscan.io/address/0xdefad64ebcde4e20dccfca526d2ea4b963a2b994) replace the signer.
- The holder sale, signed by the same key, and the public and allowlist sales are closed; the owner or sale modifier can reopen each with its [time setter](https://etherscan.io/address/0xa6e0ba4e8df9429878bfd43eb26f50f1b462c8f7#code).

## Reviewer notes

### Mechanism

CollabMint (lines 2389-2398) marks the signature used, adds quantity to the caller's collab count, and requires checkCollabSign to recover the stored _signerAddress (slot 10) from an eth_sign hash of the caller and that count; then it takes 0.09 ETH per token and checks the 12,000 supply cap. checkCollabSign uses OpenZeppelin ECDSA.recover, which accepts only 65-byte signatures and calls ecrecover. holderMintNew (lines 2348-2363) uses the same signer inside the holder sale window. changeSignerwallet (lines 2340-2342) is guarded by isModifier: the owner or saleModifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: recover takes only 65-byte signatures and calls ecrecover (lines 1766, 1865); the result is compared with the stored signer (line 2393).
- Ruled out: a closed signed path: a CollabMint call with a well-formed signature from another key reaches the signer check and reverts with Invalid Signature, not a window or pause guard.
- Ruled out: an unset or contract signer: slot 10 holds 0x0bc28ed5…f837, an account with no code and nonce 0.
- Ruled out: a rotation nobody can call: changeSignerwallet runs from the owner and from the sale modifier, and reverts with You cant do it from another address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
