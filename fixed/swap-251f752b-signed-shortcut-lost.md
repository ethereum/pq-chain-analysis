---
id: swap-251f752b-signed-shortcut-lost
format: 2
title: Swap makers lose signed orders once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the taker loses by the call, so it can call the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x251f752b85a9f7e1b3c42d802715b5d7a8da3165'
  name: Swap
  code: verified
  code_url: https://etherscan.io/address/0x251f752b85a9f7e1b3c42d802715b5d7a8da3165#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell makers to authorize a separate signing key or their taker with authorize() before moving their accounts
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x251f752b85a9f7e1b3c42d802715b5d7a8da3165'
  file: Swap.sol
  line: 645
  has: return _order.signature.signer == ecrecover(
  says: isValid accepts an order only when ecrecover returns the order's named signer
  for:
  - evidence-1
  - justification
  - what
- id: auth-check
  source: '0x251f752b85a9f7e1b3c42d802715b5d7a8da3165'
  file: Swap.sol
  line: 520
  has: require(isAuthorized(_order.maker.wallet, _order.signature.signer),
  says: the named signer must be the maker or a delegate the maker authorized
  for:
  - action
  - what
- id: no-sig-path
  source: '0x251f752b85a9f7e1b3c42d802715b5d7a8da3165'
  file: Swap.sol
  lines:
  - 507
  - 513
  has: require(isAuthorized(_order.maker.wallet, msg.sender),
  says: with no signature (v == 0) the sender fills the order if the maker authorized it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorize
  source: '0x251f752b85a9f7e1b3c42d802715b5d7a8da3165'
  file: Swap.sol
  lines:
  - 599
  - 606
  has: delegateApprovals[msg.sender][_delegate] = _expiry;
  says: authorize is a direct call by which the caller approves a delegate until an expiry
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-erc20
  source: '0x251f752b85a9f7e1b3c42d802715b5d7a8da3165'
  file: Swap.sol
  line: 691
  has: require(IERC20(_token).transferFrom(_from, _to, _param));
  says: tokens are pulled from the parties' own wallets at fill time
  for:
  - what
  - whose
- id: transfer-erc721
  source: '0x251f752b85a9f7e1b3c42d802715b5d7a8da3165'
  file: Swap.sol
  line: 688
  has: IERC721(_token).safeTransferFrom(_from, _to, _param);
  says: NFTs are also pulled from the parties' own wallets
  for:
  - whose
- id: no-proxy
  storage: '0x251f752b85a9f7e1b3c42d802715b5d7a8da3165'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: taker-sends
  source: '0x251f752b85a9f7e1b3c42d802715b5d7a8da3165'
  file: Swap.sol
  lines:
  - 487
  - 500
  has: finalTakerWallet = msg.sender;
  says: the fill's sender is the taker, or must be the named taker or a delegate it authorized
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
- who: r-251f752b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: no-vouch is wrong; swap() is an ordinary call where the maker''s wallet can run first
    in the taker''s transaction and vouch, so the amended text covers this card (PQ-19 Fixed by vouch) and it belongs
    in fixed/ without unfixed; what-2: ''the maker''s own real code cannot run first to vouch'' is false; it should
    say signed orders fail unless the maker''s wallet vouches in the fill''s transaction; justification: ''a maker
    with real code cannot vouch'' is false for the same reason'
- who: reader-182, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Swap: a maker''s ECDSA-signed order fills only in the taker''s call (check taker-sends, lines 487-500),
    and the maker keeps a direct path through authorize() (lines 599-606), so it is signed-shortcut-lost (PQ-19),
    not entry-by-own-signature-only. INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim
    rule (15:00 UTC on #209): the maker who loses is the signer and the taker sends the checking call, so it stays
    in findings/ until the owner rules (#3673). The refuter objected that the taker''s transaction can call the
    maker''s wallet first (covered); the interim rule decides against that until the owner rules. No correction
    to the draft.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Swap: a maker's ECDSA-signed order fills only in the taker's call (check taker-sends, lines 487-500), and the maker keeps a direct path through authorize() (lines 599-606), so it is signed-shortcut-lost (PQ-19), not entry-by-own-signature-only. INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the maker who loses is the signer and the taker sends the checking call, so it stays in findings/ until the owner rules (#3673). The refuter objected that the taker's transaction can call the maker's wallet first (covered); the interim rule decides against that until the owner rules. No correction to the draft."
  claims: "88bfd440400da791dd4201ed682b87777c1ee952450f70d687c04c9c58cf5901"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends the fill and loses it when the maker's signature fails, so it can call the maker's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the taker loses by the call, so it can call the wallet first.; checks re-ran on the node at the block"
  claims: "3058bb99d4210cbf1668a81c5c6132a3871e1586dabe96cbd9f09678d2ba7842"

related: []
---

## What happens

Swap fills an order from the maker's wallet when its signer, the maker or its delegate, signs with ECDSA. The taker loses by the call and can call the signer's wallet first. An EIP-7702 delegation still works; a delegate the maker authorizes fills unsigned.

## Evidence

- [isValid](https://etherscan.io/address/0x251f752b85a9f7e1b3c42d802715b5d7a8da3165#code) accepts an order only if ecrecover returns the order's named signer.
- [authorize and swap](https://etherscan.io/address/0x251f752b85a9f7e1b3c42d802715b5d7a8da3165#code) let a maker approve a delegate that fills its orders with no signature.

## Reviewer notes

### Mechanism

swap (lines 459-561) marks the order taken, then checks the maker side. With v == 0 there is no signature: msg.sender must be the maker or a delegate the maker approved (isAuthorized, lines 627-633: same address, or delegateApprovals[maker][delegate] past now). With a signature, signature.signer must be the maker or an approved delegate (line 520), and isValid (lines 640-670) requires ecrecover of the EIP-712 hash (version 0x01) or the eth_sign hash (version 0x45) to equal signature.signer. transferToken then pulls the maker's and taker's tokens from their own wallets with transferFrom or safeTransferFrom (lines 679-692). authorize (lines 599-608) is a direct call by the approver. Under EIP-8151 a signer with real code recovers nothing and isValid returns false; the maker keeps the direct path by authorizing a delegate (an EOA signing key, or the taker itself). The taker sends the call and loses by it (the fill it wants fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValid has none (lines 640-670), only the two ECDSA versions.
- Ruled out: the old root issue (entry only by one's own signature): the maker can do the same act by a direct call, authorize() then a v == 0 fill by the delegate, so the signed path is a shortcut beside a direct one.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin with all gas (lines 645 and 655).
- Ruled out: a proxy: the EIP-1967 implementation slot is empty.
- Covered by the amended text: the taker sends the call and loses by it (the fill it wants fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
