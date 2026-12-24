---
id: limitorderexecutor-d835dbf0-entry-by-own-signature-only
format: 2
title: Limit orders here need the user's own ECDSA signature; real code ends them
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd835dbf0f36e4fc158e8b5c9fd14fafa6417b34c'
  name: LimitOrderExecutor
  code: verified
  code_url: https://etherscan.io/address/0xd835dbf0f36e4fc158e8b5c9fd14fafa6417b34c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x011443ccccabf001be7ca628225a69ea220935e1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users their orders here stop filling once their accounts take real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd835dbf0f36e4fc158e8b5c9fd14fafa6417b34c'
  file: LimitOrderExecutor.sol
  lines:
  - 1142
  - 1143
  has: recoveredAddress == user
  says: the order's signature is recovered with ecrecover and must equal the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0xd835dbf0f36e4fc158e8b5c9fd14fafa6417b34c'
  file: LimitOrderExecutor.sol
  line: 1106
  has: ) external onlyOwner {
  says: only the owner can send executeOrder, the call that checks the signature
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0xd835dbf0f36e4fc158e8b5c9fd14fafa6417b34c'
  file: LimitOrderExecutor.sol
  lines:
  - 1126
  - 1134
  has: IERC20(path[0]).transferFrom(user, address(this), amountIn);
  says: a filled order pulls the user's own approved tokens and swaps them to the user
  for:
  - what
  - whose
- id: owner
  call: '0xd835dbf0f36e4fc158e8b5c9fd14fafa6417b34c'
  fn: owner()(address)
  is: '0x011443ccccabf001be7ca628225a69ea220935e1'
  says: the owner, who alone sends executeOrder, is 0x011443cc
  for:
  - what
  - justification

- id: owner-eoa
  code: '0x011443ccccabf001be7ca628225a69ea220935e1'
  is: empty
  says: the owner is an account without code, not the users' wallets
  for:
  - what
- id: feewallet
  call: '0xd835dbf0f36e4fc158e8b5c9fd14fafa6417b34c'
  fn: feeWallet()(address)
  is: '0x011443ccccabf001be7ca628225a69ea220935e1'
  says: feeWallet is 0x0114..., the owner
  for:
  - what
  - justification

- id: fee-line
  source: '0xd835dbf0f36e4fc158e8b5c9fd14fafa6417b34c'
  file: LimitOrderExecutor.sol
  line: 1127
  has: IERC20(WETH).transferFrom(user, feeWallet, feeAmount);
  says: executeOrder sends the order's fee to feeWallet, the owner
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d835dbf0, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LimitOrderExecutor fills a user''s limit order only when ECDSA recovers the user, and only the owner
    (an account without code) sends executeOrder; no ERC-1271 path; tokens are pulled only on fill; 0 ETH and 0
    WETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule (15:00
    UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the
    owner rules (#3673). Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. LimitOrderExecutor fills a user's limit order only when ECDSA recovers the user, and only the owner (an account without code) sends executeOrder; no ERC-1271 path; tokens are pulled only on fill; 0 ETH and 0 WETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections."
  claims: "4c26111499aaadc116b4e7195413041b683ea1d7777690bfd46169d4bc1b3f54"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "32665d73d21dbb202e97933d97fd81bf233f1d58a969379678cf8d675645a04b"

related: []
---

## What happens

The owner submits a user's Uniswap limit order; the contract fills it only if the user named in it signed with ECDSA, then pulls the user's approved tokens. The owner sends it and earns the fee in WETH, so it can call the user's wallet first.

## Evidence

- [executeOrder](https://etherscan.io/address/0xd835dbf0f36e4fc158e8b5c9fd14fafa6417b34c#code) is owner-only and requires the recovered address to equal the user named in the order.

## Reviewer notes

### Mechanism

executeOrder (lines 1095-1138) is onlyOwner. It checks the deadline and the Uniswap V2 price against limitPrice, then _verifySignature (lines 1140-1144) hashes the order with this address and chainId, recovers it with ecrecover and requires the result to equal the user argument. It then transferFroms amountIn of path[0] and feeAmount of WETH from the user and swaps to the user. No other function places or fills an order: the rest are getMessageHash (view), setFeeWallet and the Ownable functions. owner() is 0x011443cc..., an EOA with nonce 90 at the block. The owner sends the call and its side earns the fee in WETH (the owner sends executeOrder and receives feeAmount in feeWallet, its own account (checks feewallet, fee-line)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for users with code: _verifySignature has none (lines 1140-1144).
- Ruled out: a direct path for a user: no function lets a user place or fill an order by calling, and executeOrder is onlyOwner (line 1106).
- Ruled out: funds locked: the contract holds 0 ETH and 0 WETH at the block; user tokens stay in the users' wallets until an order fills, and the swap output goes to the user (lines 1126-1136).
- Ruled out: a rated issue: no fixed gas amount is given to the precompile (a plain ecrecover), and no signature is checked later after another party relied on it.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
