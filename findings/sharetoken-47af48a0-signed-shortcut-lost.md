---
id: sharetoken-47af48a0-signed-shortcut-lost
format: 2
title: emplifai holders on real code keep permit only if it answers ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving to real code that does not answer ERC-1271; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b'
  name: ShareToken
  code: verified
  code_url: https://etherscan.io/address/0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b#code
  copies: 31
  family: 3b282b7c87513b5d65d6da467e56df5a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit works on real code only if it answers ERC-1271; a direct approve call needs no
  signature.
evidence_level: source
checks:
- id: permit-body
  source: '0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b'
  file: src/misc/ERC20.sol
  line: 185
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, bytes memory signature)
    public {
  says: permit sets an allowance from the holder's signature
  for:
  - what
- id: sigcheck
  source: '0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b'
  file: src/misc/ERC20.sol
  line: 201
  has: require(SignatureLib.isValidSignature(owner, digest, signature), InvalidPermit());
  says: permit requires a valid signature of the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b'
  file: src/misc/libraries/SignatureLib.sol
  line: 28
  has: if (signer == ecrecover(digest, v, r, s)) {
  says: the signature is first checked with ECDSA against the holder
  for:
  - evidence-1
  - justification
  - what
- id: code-branch
  source: '0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b'
  file: src/misc/libraries/SignatureLib.sol
  lines:
  - 33
  - 37
  has: signer.staticcall(abi.encodeCall(IERC1271.isValidSignature, (digest, signature)));
  says: if ECDSA fails and the holder has code, the holder is asked through ERC-1271 with the full signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271-call
  bytecode: '0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b'
  has: 630b135d3f60e11b
  says: the code builds the ERC-1271 selector 0x1626ba7e (0x0b135d3f shifted left one bit) for its call to the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b'
  file: src/misc/ERC20.sol
  lines:
  - 126
  - 127
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: supply
  call: '0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
- id: symbol
  call: '0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b'
  fn: symbol()(string)
  is: emplifai
  says: the token's symbol is emplifai
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-47af48a0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ShareToken: permit tries ECDSA first and asks ERC-1271 only when that fails, so a holder whose new
    code does not answer ERC-1271 loses permit but can still approve directly (ECDSA-first, as OpenZeppelin 4.x/5.0).
    Supply 0 at the block. INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureLib.sol:28-37 tries ecrecover first and asks ERC-1271 only on a mismatch, so migrated holders whose code does not answer lose permit; approve (ERC20.sol:126-127) remains"
  claims: "53a63c10b5ca02e7fd3e113f27a851c3cc43247893dd4339cd6b62f49972faf1"
related: []
---

## What happens

The emplifai share token lets a holder approve a spender by signed permit or by a direct approve call; it has no supply at this block. Permit tries ECDSA, then asks a holder with real code through ERC-1271; a holder whose new code does not answer loses it.

## Evidence

- [permit](https://etherscan.io/address/0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b#code) accepts the holder's ECDSA signature or, for a holder with real code, its ERC-1271 answer.
- [approve](https://etherscan.io/address/0x47af48a041bb9c1d8b7f49dfcd042ce852d80e0b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Both permit functions (ERC20.sol lines 179-205) build the EIP-712 digest and require SignatureLib.isValidSignature(owner, digest, signature) (line 201). SignatureLib (lines 12-39) first compares ecrecover of a 65-byte signature with the owner (line 28); if that fails and the owner has code (line 33) it calls isValidSignature(bytes32,bytes) on the owner with the full signature and accepts the ERC-1271 magic value (lines 34-37). Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit then rests on the ERC-1271 answer; an EIP-7702 delegated owner still recovers. approve (lines 126-132) sets the caller's allowance directly. The bytecode carries the code-size test and the static call with selector 0x1626ba7e (pushed as 0x0b135d3f shifted left by one bit). The ecrecover call forwards all gas. The token is not a proxy and its totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: a not-affected verdict on the ERC-1271 path: it is reached only after ECDSA fails, so a holder whose new real code does not answer ERC-1271 for this digest loses permit (ECDSA-first order, SignatureLib line 28 before line 33).
- Ruled out: another signed function: ecrecover appears only in SignatureLib, and only permit (ERC20.sol line 201) calls it.
- Ruled out: a fixed gas amount: the ecrecover static call forwards GAS in the bytecode, no constant.
- Ruled out: an implementation used by proxies: the address has its own name, symbol and decimals set, and no EIP-1967 implementation slot; it is a direct deployment, one of a family of same-code tokens whose other addresses are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
