---
id: feralfileexhibitionv3-2-d156b029-signed-shortcut-lost
format: 2
title: Feral File token owners with real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: 'The owner or a trustee sends the signed transfer and earns nothing, so a holder with real code cannot vouch in it.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  name: FeralfileExhibitionV3_2
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0xd156b0297f33ddd706ddeb018371ffdf02868e79#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell token owners, before their accounts take real code, to call transferFrom themselves instead of signing
  transfers.
evidence_level: source
checks:
- id: gate
  source: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 726
  - 729
  has: require(trustees[msg.sender] || msg.sender == owner());
  says: the caller must be a trustee or the contract's owner
  for:
  - evidence-1
  - what
- id: entry
  source: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2542
  - 2549
  has: onlyAuthorized
  says: authorizedTransfer carries that caller check
  for:
  - evidence-1
  - evidence-3
  - what
- id: compare
  source: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2531
  - 2537
  has: return signer == owner_;
  says: the signer recovered with ECDSA must equal the account the token leaves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: empty
  source: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2150
  - 2153
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature
  for:
  - what
- id: request
  source: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2578
  - 2587
  has: transferParam_.from,
  says: the signature is checked against the account the token leaves
  for:
  - evidence-1
- id: move
  source: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2589
  - 2594
  has: _safeTransfer(
  says: a valid request moves the token from the signer to the recipient
  for:
  - what
- id: direct
  source: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 1482
  - 1491
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token's owner as the caller and takes no signature
  for:
  - action
  - evidence-2
  - justification
- id: filter
  source: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 776
  - 784
  has: if (from != msg.sender) {
  says: the operator filter is skipped when the token owner is the caller
  for:
  - evidence-2
- id: name
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  fn: name()(string)
  args: []
  is: Feral File — COLORS OF NOISE
  says: the token names Feral File on chain
  for:
  - project
  - what
- id: supply
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  fn: totalSupply()(uint256)
  args: []
  is: '50'
  says: 50 tokens exist at the block
  for:
  - what
- id: holder
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  fn: ownerOf(uint256)(address)
  args:
  - '37847030808823349563907102097979397284732682243657619279198386116874638698893'
  is: '0x166d6af7f8ca819f5639717b905dd30ab39794f3'
  says: this account owns the token used in the calls below
  for:
  - notes
- id: holder-not-trustee
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  fn: trustees(address)(bool)
  args:
  - '0x166d6af7f8ca819f5639717b905dd30ab39794f3'
  is: false
  says: that token owner is not a trustee
  for:
  - what
- id: direct-works
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  data: '0x23b872dd000000000000000000000000166d6af7f8ca819f5639717b905dd30ab39794f3000000000000000000000000000000000000000000000000000000000000dead53aca90a9d0a56bec2793b6bbad99778e732c19399a47b352efaad7bfd57a98d'
  from: '0x166d6af7f8ca819f5639717b905dd30ab39794f3'
  is: 0x
  says: a simulated direct transfer by that token's owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: open
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000166d6af7f8ca819f5639717b905dd30ab39794f3000000000000000000000000000000000000000000000000000000000000dead53aca90a9d0a56bec2793b6bbad99778e732c19399a47b352efaad7bfd57a98d0000000000000000000000000000000000000000000000000000000f4865700111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  reverts_with: 'ECDSA: invalid signature'
  says: sent by the contract's owner with a made-up signature, the call passes every earlier check and stops only
    at the signature
  for:
  - what
- id: open-trustee
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000166d6af7f8ca819f5639717b905dd30ab39794f3000000000000000000000000000000000000000000000000000000000000dead53aca90a9d0a56bec2793b6bbad99778e732c19399a47b352efaad7bfd57a98d0000000000000000000000000000000000000000000000000000000f4865700111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  reverts_with: 'ECDSA: invalid signature'
  says: the same call sent by a trustee also stops only at the signature
  for:
  - what
- id: holder-refused
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000166d6af7f8ca819f5639717b905dd30ab39794f3000000000000000000000000000000000000000000000000000000000000dead53aca90a9d0a56bec2793b6bbad99778e732c19399a47b352efaad7bfd57a98d0000000000000000000000000000000000000000000000000000000f4865700111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x166d6af7f8ca819f5639717b905dd30ab39794f3'
  reverts: true
  says: the same call sent by the token's owner is refused with no reason, as the caller check does
  for:
  - what
- id: admin
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  fn: owner()(address)
  args: []
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the contract's owner at the block
  for:
  - notes
- id: admin-eoa
  code: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  is: empty
  says: the contract's owner is an account without code
  for:
  - notes
- id: trustee
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  fn: trustees(address)(bool)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: true
  says: this account is a trustee at the block
  for:
  - evidence-3
- id: admin-holds
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  is: '0'
  says: the contract's owner holds no token
  for:
  - what
- id: trustee-holds
  call: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: '0'
  says: this trustee holds no token
  for:
  - what
- id: used
  tx: '0xa80f109a89c75b1ef1c9f7d344f38ca78e096698717588a57cab8e0197e44f46'
  to: '0xd156b0297f33ddd706ddeb018371ffdf02868e79'
  ok: true
  says: a trustee sent this authorizedTransfer and it succeeded
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: empty for an account with real code unless its own code vouched in that transaction; an EIP-7702 delegation
    still recovers
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d156b029, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Feral File exhibition: the holder signs a transfer, only the owner or a trustee sends it, and transferFrom
    does the same directly: PQ-19, INFORMATIONAL, liveness, no-vouch. Neither the owner nor the known trustee holds
    a token here. The refuter agreed. Mine: ''other holders'', since the owner can send too, with the checks of
    both balances.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. A Feral File exhibition: the holder signs a transfer, only the owner or a trustee sends it, and transferFrom does the same directly: PQ-19, INFORMATION"
  claims: "f4f72b60b722afa493c088d6829b7f0a3112b5fef6bf3b9908947042a556fe13"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner or a trustee sends the call and earns nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "24923488a4a2e83d18ede185f34b5160d5c813953262c0d9ecade782e6932da3"
related: []
---

## What happens

Feral File's contract owner or a trustee can move a token when its holder signs the transfer, and is paid nothing. Once the holder's account takes real code, that signature is refused, and the holder cannot vouch in the sender's call. The path is open; direct transfers still work.

## Evidence

- [authorizedTransfer](https://etherscan.io/address/0xd156b0297f33ddd706ddeb018371ffdf02868e79#code) admits the contract's owner and its trustees, and requires the recovered signer to equal the account the token leaves.
- [transferFrom](https://etherscan.io/address/0xd156b0297f33ddd706ddeb018371ffdf02868e79#code) lets a token's holder move it with no signature.
- [A past transfer](https://etherscan.io/tx/0xa80f109a89c75b1ef1c9f7d344f38ca78e096698717588a57cab8e0197e44f46) sent by a trustee on a signature used this path.

## Reviewer notes

### Mechanism

authorizedTransfer (lines 2542-2549) is onlyAuthorized: a trustee or owner() (lines 726-729). For each entry _authorizedTransfer (lines 2551-2595) requires that the token exists, that `from` is its owner or approved, that the request has not expired, and that isValidRequest holds: ECDSA.recover must return `from` (lines 2531-2537). It then calls _safeTransfer, which requires `from` to own the token. A `from` with real code recovers to nothing and ECDSA.recover reverts, and the whole batch with it. The signer is the one who loses the signed path. The sender is a trustee or the contract's owner, so the signer's own code has not run when the signature is checked, unless the signer is itself a trustee or owner(). The same transfer stays open to the holder through transferFrom and safeTransferFrom (lines 2789-2812), where the operator filter is skipped for the holder's own call. At the block 50 tokens exist; owner() is an account without code and one trustee is known. Calls from both reach the signature check: no pause, sale window or cap stands before it. Only a trustee or the owner can send authorizedTransfer, which moves the token and pays nobody (25 calls sent, XATU), so the signer's wallet has no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: isValidRequest only compares the ECDSA result (lines 2531-2537).
- Ruled out: a holder sending authorizedTransfer itself: the call from a current holder reverts at the caller check, while the same call from owner() or the trustee reaches the signature check. A holder that is a trustee or owner() could send it and vouch in it; owner() and the known trustee hold no token.
- Ruled out: a full list of trustees: addTrustee emits no event (lines 731-733), so other trustees may exist. None of the 41 accounts that hold the 50 tokens at the block is one: trustees() is false for each.
- Ruled out: a closed path: the calls from owner() and the trustee stop only at the made-up signature.
- Ruled out: a locked token: the simulated transferFrom from a current holder succeeds without a signature.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards the remaining gas (line 2150).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: the owner or a trustee sends the call and earns nothing, so it stays no-vouch.
