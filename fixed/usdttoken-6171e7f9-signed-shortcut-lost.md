---
id: usdttoken-6171e7f9-signed-shortcut-lost
format: 2
title: USDTToken holders here lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An account that takes real code loses the signed approve; the direct approve call still works, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  name: USDTToken
  code: verified
  code_url: https://etherscan.io/address/0x6171e7f9d8571004de0bb6b7a629286967af27dd#code
  copies: 4
  family: b1cbf290d43ae908885c623bb6ab7f2c
  upgradeable: 'no'
  admin: '0x2dd33059566d94498b814da4a2823d2a1fce1996'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Warn holders that permit stops once their account takes real code, and that a direct approve call keeps
  working.
evidence_level: source
checks:
- id: code
  code: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  is: contract
  bytes: 7304
  says: the address runs its own 7,304 bytes of code, not a proxy
  for:
  - notes
- id: permit-selector
  selector: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - what
- id: approve-selector
  selector: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  fn: approve(address,uint256)
  says: the code has a direct approve call
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check of a holder's account
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 check either
  for:
  - evidence-1
- id: permit-recover
  source: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  file: USDTToken.sol
  line: 4643
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  file: USDTToken.sol
  line: 4644
  has: if (signer != owner) {
  says: the recovered address must equal the named holder
  for:
  - evidence-1
  - justification
- id: permit-public
  source: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  file: USDTToken.sol
  lines:
  - 4617
  - 4628
  has: ) public virtual {
  says: permit is public and carries no pause or owner gate
  for:
  - notes
- id: approve-direct
  source: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  file: USDTToken.sol
  lines:
  - 441
  - 447
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  file: USDTToken.sol
  line: 1123
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers through the ecrecover precompile
  for:
  - what
- id: supply
  call: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - evidence-3
  - what
- id: name
  call: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  fn: name()(string)
  is: USDT Token
  says: this contract's token is named USDT Token
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  fn: symbol()(string)
  is: USDT
  says: its symbol is USDT, the same symbol Tether's token uses
  for:
  - notes
- id: paused
  call: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  fn: owner()(address)
  is: '0x2dd33059566d94498b814da4a2823d2a1fce1996'
  says: the owner at the block is 0x2dd33059566d94498b814da4a2823d2a1fce1996
  for:
  - notes
- id: relayer
  call: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  fn: relayer()(address)
  is: '0x0Bce3372eCfEFf28BC839BEfd956890a27412413'
  says: the relayer that can mint is 0x0Bce3372eCfEFf28BC839BEfd956890a27412413
  for:
  - notes
- id: mint
  source: '0x6171e7f9d8571004de0bb6b7a629286967af27dd'
  file: USDTToken.sol
  has: external onlyRelayer
  says: mintBridge is relayer-only and can mint to holders
  lines:
  - 5014
  - 5019
  for:
  - notes
- id: tether-name
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: name()(string)
  is: Tether USD
  says: the priced USDT elsewhere is a different token named Tether USD
  for:
  - notes
- id: tether-supply
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: totalSupply()(uint256)
  is: '84296691994493958'
  says: the priced USDT elsewhere has a supply of 84,296,691,994.49 at the block
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns no address for an account with real code and keeps a 7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6171e7f9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDTToken at this address is a verified OpenZeppelin ERC20Permit token whose permit recovers the
    signer with ECDSA and requires it to equal the named holder, with neither ERC-1271 selector in the code, while
    approve sets the caller''s own allowance; a holder whose account takes real code loses the signed path and an
    EIP-7702 delegation keeps it. A migration notice, INFORMATIONAL under PQ-19; the fix is to warn holders to approve
    directly before moving. This is not Tether''s token: it is named USDT Token, has no supply at the block, and
    its relayer-only mintBridge can mint later, which is why it is filed. The author''s 19 checks re-ran ok and
    the refuter agreed, adding its own valid-permit and wrong-signer probes. One correction: the Reviewer notes
    said the 3 other addresses of the code family each have a row, which is not shown (the queue has no row for
    them), so the sentence now says the card is about this address alone; the card was checked again after the correction.'
- who: "reader-89"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the address runs its own verified 7,304-byte code, permit recovers the signer with ECDSA and compares it with the named holder (USDTToken.sol 4643-4644) with neither ERC-1271 selector present, approve sets the caller's own allowance (441-447), the token has no supply and is not paused, and the priced USDT elsewhere is a different contract named Tether USD."
  claims: "c565b45bb02776bbbc0e6fbe43dc10baf52b8038d3e9b2f458880008208fa4b2"
related: []
---

## What happens

The token at this address is named USDT Token; it lets a holder approve a spender with an ECDSA permit signature or a direct approve call. An account that takes real code loses permit; an EIP-7702 delegation keeps working. A direct approve call still works, and the token has no supply at this block.

## Evidence

- [permit](https://etherscan.io/address/0x6171e7f9d8571004de0bb6b7a629286967af27dd#code) recovers the signer with ECDSA and requires it to equal the holder; no ERC-1271 check exists.
- [approve](https://etherscan.io/address/0x6171e7f9d8571004de0bb6b7a629286967af27dd#code) sets the caller's own allowance without a signature.
- [This token](https://etherscan.io/address/0x6171e7f9d8571004de0bb6b7a629286967af27dd#code) is named USDT Token and has no supply at this block.

## Reviewer notes

### Mechanism

permit (USDTToken.sol, lines 4617-4649, OpenZeppelin ERC20Permit) builds the EIP-712 digest from the named holder, the spender, the value, the holder's nonce and the deadline, recovers the signer with ECDSA.recover (line 4643; the library calls ecrecover at line 1123) and reverts unless the recovered address equals the named holder (line 4644); it then sets the allowance (line 4648). Nothing asks the holder's account: neither isValidSignature selector is in the code. approve (lines 441-449) sets the caller's own allowance from _msgSender(), so the same act stays open by a direct call. The token has no supply at the block and the tool's 90-day read counts no call to this address; mintBridge (line 5014) lets the relayer (0x0Bce3372eCfEFf28BC839BEfd956890a27412413) mint to holders later, so the path can matter after the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 path for holders with real code: neither isValidSignature selector is in the code (checks no-1271, no-1271-legacy) and permit has no branch on the holder's code.
- Ruled out: A second signed function left out of this card: the only call of ECDSA.recover in the source is permit's at line 4643, and the only ecrecover is the ECDSA library's at line 1123; mintBridge is relayer-only (lines 5014-5019).
- Ruled out: A pause or owner gate that would make the signed path dormant: permit is public with no modifier (lines 4617-4628) and paused() is false at the block.
- Ruled out: A direct alternative that keeps the act open: approve (lines 441-449) sets the caller's own allowance; a holder needs no signature to grant one.
- Ruled out: An unused address: this is not an implementation or a retired copy; it is a standalone token with its own owner and relayer set at the block, and 3 other addresses run the same code; this card is about this address alone.
- Ruled out: The real Tether token: the priced USDT at 0xdAC17F958D2ee523a2206206994597C13D831ec7 is named Tether USD and has a supply of 84,296,691,994.49 at the block; this address's token is named USDT Token with 0 supply, and the card is about this address only.
- Ruled out: A replay or a transaction of this address: the dossier holds no recovery and no window call for it, so the finding rests on the verified source and the reads above, not on a replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
