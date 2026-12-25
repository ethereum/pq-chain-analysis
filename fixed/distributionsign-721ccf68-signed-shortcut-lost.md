---
id: distributionsign-721ccf68-signed-shortcut-lost
format: 2
title: Distribution makers with real code get claims only through a vouching wallet
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the recipient sends and receives payment, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x721ccf685a11d357ee7da3b16b26be59e4a1d402'
  name: DistributionSign
  code: verified
  code_url: https://etherscan.io/address/0x721ccf685a11d357ee7da3b16b26be59e4a1d402#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call a maker's wallet to vouch before sending its signed claim; a maker can still pay recipients by direct transfer.
evidence_level: source
checks:
- id: ecdsa
  source: '0x721ccf685a11d357ee7da3b16b26be59e4a1d402'
  file: contracts/DistributionSign.sol
  line: 113
  has: if (ecrecover(calculatedHashToSign, v, r, s) == maker) {
  says: the order is accepted when ECDSA recovers the maker named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: personal
  source: '0x721ccf685a11d357ee7da3b16b26be59e4a1d402'
  file: contracts/DistributionSign.sol
  lines:
  - 115
  - 132
  has: ) == maker
  says: the only other accepted form is the same ECDSA recovery over the personal_sign hash; otherwise false
  for:
  - evidence-1
- id: sender
  source: '0x721ccf685a11d357ee7da3b16b26be59e4a1d402'
  file: contracts/DistributionSign.sol
  lines:
  - 157
  - 160
  has: msg.sender == owner.target
  says: only the recipient named in the maker's order can send the claim
  for:
  - evidence-2
  - justification
  - what
- id: first-auth
  source: '0x721ccf685a11d357ee7da3b16b26be59e4a1d402'
  file: contracts/DistributionSign.sol
  lines:
  - 198
  - 205
  has: owner.maker,
  says: claim checks the first order's signature against its maker
  for:
  - what
- id: pay
  source: '0x721ccf685a11d357ee7da3b16b26be59e4a1d402'
  file: contracts/DistributionSign.sol
  lines:
  - 218
  - 222
  has: IERC20(owner.token).transferFrom(
  says: a passing claim moves the maker's tokens straight to the recipient who sent it, with transferFrom
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x721ccf685a11d357ee7da3b16b26be59e4a1d402'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x721ccf685a11d357ee7da3b16b26be59e4a1d402'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
- id: eoa-ok
  call: '0x721ccf685a11d357ee7da3b16b26be59e4a1d402'
  fn: validateOrderAuthorization(bytes32,address,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x17c5185167401eD00cF5F5b2fc97D9BBfDb7D025'
  - '0x000000000000000000000000000000000000000000000000000000000000001cf4db60bd658f1fa72c35ac674faf7f5a25d0c2c224d97b352565f3eac70005bf3aa88da2ad6330cc024a57c0315c47ee2db46e96494d2d0b7ac54af8e975d472'
  is: true
  says: a signature by a throwaway key over hashToSign(0x11..11) is accepted for that key's address as maker
  for:
  - evidence-1
- id: other-false
  call: '0x721ccf685a11d357ee7da3b16b26be59e4a1d402'
  fn: validateOrderAuthorization(bytes32,address,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000000000000000000000000000001cf4db60bd658f1fa72c35ac674faf7f5a25d0c2c224d97b352565f3eac70005bf3aa88da2ad6330cc024a57c0315c47ee2db46e96494d2d0b7ac54af8e975d472'
  is: false
  says: 'the same signature is refused for any other maker: the recovered address must equal the maker'
  for:
  - evidence-1
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-721ccf68, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DistributionSign (verified, not a proxy): claim may be sent only by the recipient named in a maker''s
    order and moves the maker''s approved tokens to it when ECDSA recovers the maker, with no ERC-1271 path. Moved
    from entry-by-own-signature-only to signed-shortcut-lost (PQ-19), INFORMATIONAL, by the author: there is no
    join or register step, the maker keeps its tokens and can pay by direct transfer. Impact liveness, whose users.
    Kept not covered, with unfixed: no-vouch under the lead''s ruling of 2026-12-21 (#4194, details on #209): only
    the recipient sends the checking call (check sender). Corrections by the reader: the author left unfixed out
    and the refuter agreed (calling third-party arguable); I applied the ruling, rewrote the second sentence of
    What happens to name the sender, and added whose users (check pay).'
- who: "reader-185"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: claim may be sent only by the recipient named in the maker's order, validateOrderAuthorization accepts only an ECDSA (or personal_sign) recovery equal to the maker with no ERC-1271 selector in the code, and a passing claim moves the maker's tokens straight to the recipient. The recipient sends, so the maker's wallet code never runs first, and unfixed: no-vouch holds (the lead's ruling of 2026-12-21 on #4194)."
  claims: "f5c3c9a5b466b0bc1b4b014a8129b60e44208539fefc8eba7af4471a538425ab"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the recipient sends claim and receives the maker's tokens, so it can call the maker's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the recipient sends claim and receives the maker's tokens, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "6c09b887bdad59a307beb701a07509fddb4787e0bb83f66f745c1eabbb3ba640"
related: []
---

## What happens

This contract pays a recipient from a maker's approved tokens when the recipient sends a claim the maker signed with ECDSA. The recipient sends the call and receives the payment, so it can call the maker's wallet first and the wallet vouches for the signature.

## Evidence

- [validateOrderAuthorization](https://etherscan.io/address/0x721ccf685a11d357ee7da3b16b26be59e4a1d402#code) accepts a claim only if ECDSA recovers the maker named in it.
- [claim](https://etherscan.io/address/0x721ccf685a11d357ee7da3b16b26be59e4a1d402#code) moves the tokens straight from the maker to the recipient, who must send the call.

## Reviewer notes

### Mechanism

claim (lines 150-228) requires msg.sender to be owner.target, checks both orders' expiry (lines 135-148), that the target has not claimed before (line 180) and that the order is unfilled (lines 182-185). validateOrderAuthorization (lines 100-133) recovers the signature over the EIP-712 hash, then over its personal_sign form, and accepts only if either equals the maker named in the order; there is no ERC-1271 branch (EIP1271.sol is imported but never used, and neither ERC-1271 selector is in the code). On success, claim calls transferFrom(owner.maker, owner.target, owner.amount) on the token named in the order, so the tokens stay in the maker's account until a claim pays. The recipient named in the order sends the claim and receives the payment (msg.sender is owner.target and transferFrom pays owner.target; checks sender, pay), so it loses the deal if the maker's signature fails and calls the maker's wallet first; covered by the amended EIP-8151. The second order's maker (claimer.maker) is any address the caller names with a matching signature, so a recipient can sign it with any ordinary key. No function of the contract moves a maker's tokens without its signature; the admin role from AccessControl gates no function here. A maker that takes real code loses only this signed path; its tokens stay with it, and it can send them to recipients by a direct token transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with code: none; the bytecode contains neither 0x1626ba7e nor 0x20c13b0b, and validateOrderAuthorization only compares ecrecover results (lines 113-130).
- Ruled out: a rated voucher finding (signature checked after others relied on it): the maker can already void any signed claim without migrating, by lowering its token allowance or moving the tokens, so migrating adds nothing for the recipient; and the tokens are the maker's own until paid.
- Ruled out: entry by one's own signature (the row's old issue): nobody registers or joins here; the recovered address is the maker whose tokens pay, and the recipient's second signature can come from any key it names (lines 208-215).
- Covered by the amended text: the recipient sends the claim and receives the maker's tokens (checks sender, pay).
- Ruled out: a fault under EIP-8151 with nobody migrating: the recovery is a plain ecrecover with all gas forwarded (no fixed gas in the source).
- Ruled out: use of this address: the dossier has no activity leads, and logs were not scanned; the card does not state any use.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the recipient sends and receives the payment, so it calls the maker's wallet first; covered by the amended text, moves to fixed/.
