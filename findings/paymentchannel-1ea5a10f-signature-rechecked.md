---
id: paymentchannel-1ea5a10f-signature-rechecked
format: 2
title: "Channel participant loses its balance if the other's account takes real code"
status: confirmed
severity: CRITICAL
justification: "A peer that settles alone and then takes real code blocks the challenge; the other loses and nobody can fix it."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e"
  name: "PaymentChannel"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a channel whose challenge does not need a signature from the peer that took code, and settle open channels."
evidence_level: source
checks:
- id: token-imm
  source: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  file: contracts/PaymentChannel.sol
  line: 46
  has: address public immutable token;
  says: the channel token is immutable
  for:
  - what
  - justification
  - action
- id: fund-sigs
  source: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  file: contracts/PaymentChannel.sol
  lines:
  - 99
  - 100
  has: _verifySignature(fundingHash, sig0, funding.address0);
  says: funding requires both parties' signatures
  for:
  - what
- id: unilateral-recover
  source: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  file: contracts/PaymentChannel.sol
  line: 186
  has: address signer = ECDSA.recover(balanceHash, sig);
  says: a unilateral settlement needs one party's signature
  for:
  - what
  - evidence-1
- id: unilateral-timelock
  source: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  file: contracts/PaymentChannel.sol
  lines:
  - 198
  - 200
  has: channel.maturity = block.timestamp + channel.timelock;
  says: the unilateral settlement starts the timelock
  for:
  - what
  - evidence-1
- id: challenge-sigs
  source: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  file: contracts/PaymentChannel.sol
  lines:
  - 237
  - 238
  has: _verifySignature(balanceHash, sig0, channel.address0);
  says: a challenge requires signatures from both parties
  for:
  - what
  - evidence-2
  - justification
- id: execute-payout
  source: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  file: contracts/PaymentChannel.sol
  lines:
  - 301
  - 302
  has: _executePayout(channelId, channel, payout0, payout1, penaltyApplied);
  says: the settlement pays out after the timelock
  for:
  - what
  - evidence-3
- id: verify-signature
  source: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  file: contracts/PaymentChannel.sol
  lines:
  - 393
  - 396
  has: address recovered = ECDSA.recover(structHash, sig);
  says: signatures are recovered with ECDSA.recover only
  for:
  - what
  - justification
  - action
- id: no-proxy
  storage: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - justification
- id: no-upgrade
  selector: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
  - justification
- id: no-owner
  selector: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - justification
  - action
- id: token-call
  call: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  fn: token()(address)
  is: '0xdde3ec717f220fc6a29d6a4be73f91da5b718e55'
  says: the channel token at the block
  for:
  - what
  - notes
- id: peer-pays
  source: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  file: contracts/PaymentChannel.sol
  line: 106
  has: "IERC20(token).safeTransferFrom(source, address(this), funding.amount);"
  says: the channel holds the two parties' own tokens
  for:
  - whose
- id: timelock-call
  call: '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  fn: MIN_TIMELOCK()(uint256)
  is: '259200'
  says: the minimum timelock is three days
  for:
  - what
- id: token-balance
  call: '0xdde3ec717f220fc6a29d6a4be73f91da5b718e55'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e'
  is: '0'
  says: the channel holds no USDU at the block
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a298e2-bad3-7189-8dca-79bfd13b40cd"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok. challenge needs both parties' ECDSA signatures (237-238) on a balance the peer relied on; no function cancels it, no upgrade path, no ERC-1271."
  claims: "11c45ac9bcd382eeedf15b4c5346cd2350643294deff93df28fdb5576d998850"
related: []
---

## What happens

Two parties fund a channel and exchange co-signed balances off chain. One may settle alone with its own figures; the other answers with a co-signed balance before the timelock ends. If the settling party's account takes real code first, that answer fails, its figures are paid and the other loses.

## Evidence

- [settleUnilateral](https://etherscan.io/address/0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e#code) starts a settlement with one party's signature and sets the timelock.
- [challenge](https://etherscan.io/address/0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e#code) needs both parties' signatures through ECDSA.recover, so real code at the settling party blocks it.
- [executeSettlement](https://etherscan.io/address/0x1ea5a10ffaf3e6f545e0cd49c9e9f25f2e48dc4e#code) pays the unilateral balance after the timelock; the contract has no owner or upgrade function.

## Reviewer notes

### Mechanism

PaymentChannel is a bilateral ERC20 channel, one contract per token (token immutable at 46, 67-68; EIP712 "PaymentChannel","1"). fund (81-140) verifies both parties' Funding signatures (99-100), pulls funding.amount from the source (106), and creates or tops up the channel. Off chain, parties sign Balance structs (channelId, balance0, balance1, nonce). settleCooperative (142-166) needs both signatures (158-159) and nonce max. settleUnilateral (168-210) takes a Balance with nonce max signed by either party: ECDSA.recover at 186; it stores the settlement and sets maturity = now + timelock (200). challenge (212-246) takes a Balance with nonce < max signed by both parties (237-238) and resets maturity (242). executeSettlement (248-303) pays the settlement or challenge after maturity, with a winner-takes-all penalty. _verifySignature (393-396) uses ECDSA.recover only, no ERC-1271. If a party starts settleUnilateral and then its account takes real code, challenge needs its signature (237-238), which ECDSA.recover cannot recover, so challenge reverts; executeSettlement pays the unilateral balance (302) and the other party loses the difference to the newer co-signed balance it held. Co-signed settleCooperative and challenges also fail after either party takes code. No owner, admin, setter or upgrade; token immutable.

### Checks

- Header facts: block 26,438,999; verified source PaymentChannel; 8,126 bytes; proxy slots empty; no upgrade selector; owner() and admin() revert; token() = USDU 0xdde3ec717f220fc6a29d6a4be73f91da5b718e55; MIN_TIMELOCK 259200; value 0; holds no USDU and no channel is open.
- Ruled out: ERC-1271; _verifySignature uses ECDSA.recover and reverts when the recovered address differs.
- Ruled out: update path; no owner, admin or setter in the source, token immutable, no proxy slot or upgrade function.
- Relied on: a party that gives value for a new balance holds the peer's signature on it, off chain, and its only use on chain is challenge (237-238) or settleCooperative (158-159), both later.
- Ruled out: the signer taking it back without migrating: a settlement with other figures stays open to a challenge for the timelock, at least three days (119, 200), the challenger then receives the whole balance (281-297), and no function cancels a co-signed balance.
- Ruled out: fixed gas; ECDSA.recover forwards all gas.
- Related: the PaymentChannels cards (0xa0fb83ad, 0xaffa8300, 0xd60eea94, 0xa10f9315) are a different contract (stakers and a notary); the ChannelMastercopy cards are a different code family.
- Deployment: block 24,361,757 from 0x9102eebc8f4fb55d3766ca6df6fb3d6aec334ce3; no channel events and no token held at the block.

### History

- 2026-12-22: reported for #4355 by the escrow-shape scan; scaffolded at block 26438999.
- 2026-12-22: read against PQ-15 for #4393 and confirmed; the text on who relies on the signature and on taking it back was sharpened.
