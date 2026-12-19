---
id: tokenunidirectional-59b941b5-signature-rechecked
format: 2
title: Token channel receivers lose unclaimed payments if the sender takes real code
status: confirmed
severity: CRITICAL
justification: "No update path: a sender that moves to real code voids the payments it signed, and receivers cannot claim them."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x59b941b53403f84f42d5c11117b35564881b72f6"
  name: "TokenUnidirectional"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x59b941b53403f84f42d5c11117b35564881b72f6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: The receiver of the open channel should claim it now; new channels belong on a version that accepts ERC-1271.
evidence_level: source
checks:
- id: lib-recover
  source: "0x59b941b53403f84f42d5c11117b35564881b72f6"
  file: TokenUnidirectional.sol
  line: 100
  has: return ecrecover(hash, v, r, s);
  says: the internal ECRecovery library recovers the signer with ecrecover only
  for:
  - what
  - evidence-1
  - justification
- id: claim-check
  source: "0x59b941b53403f84f42d5c11117b35564881b72f6"
  file: TokenUnidirectional.sol
  lines: [413, 415]
  has: 'bool isReceiver = origin == channel.receiver; bytes32 hash = recoveryPaymentDigest(channelId, payment, channel.tokenContract); bool isSigned = channel.sender == ECRecovery.recover(hash, signature);'
  says: only the receiver claims, and only with a payment the channel's sender signed
  for:
  - what
  - evidence-1
  - justification
- id: claim-pay
  source: "0x59b941b53403f84f42d5c11117b35564881b72f6"
  file: TokenUnidirectional.sol
  line: 434
  has: require(token.transfer(channel.receiver, payment), "Unable to transfer token to channel receiver");
  says: the claim pays the receiver from the channel's deposit
  for:
  - what
  - whose
- id: settle-wait
  source: "0x59b941b53403f84f42d5c11117b35564881b72f6"
  file: TokenUnidirectional.sol
  line: 376
  has: channel.settlingUntil = block.number.add(channel.settlingPeriod);
  says: the sender gets its deposit back only after a settling period it starts
  for:
  - what
  - notes
- id: settle-pay
  source: "0x59b941b53403f84f42d5c11117b35564881b72f6"
  file: TokenUnidirectional.sol
  line: 399
  has: require(token.transfer(channel.sender, channel.value), "Unable to transfer token to channel sender");
  says: settle returns the whole deposit to the sender
  for:
  - what
  - notes
- id: open-channel
  call: "0x59b941b53403f84f42d5c11117b35564881b72f6"
  fn: channels(bytes32)(address,address,uint256,uint256,uint256,address)
  args:
  - "0xde7a38de6be29eb61bda89e3ab5e013a54610bf7fc35a45ac5eb9377f286387d"
  is: ["0x514cfcf63d71187cd7add4fd44076f06aa951f0d", "0xc7a7bfd76f46df6dff1caf61d8588ffbb54e114e", "19932152861300782320", "34560", "0", "0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359"]
  says: one channel holds 19.93 single-collateral DAI for its receiver, with a settling period of 34,560 blocks and no settling started
  for:
  - evidence-2
  - whose
  - notes
- id: held
  call: "0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359"
  fn: balanceOf(address)(uint256)
  args:
  - "0x59b941b53403f84f42d5c11117b35564881b72f6"
  is: "19932152861300782320"
  says: the contract holds those 19.93 tokens
  for:
  - evidence-2
- id: claim-tx
  tx: "0x95ea4cf6a5c32c221d130680cf4329d571160efb5e67b709a328c077a86d9ce3"
  to: "0x59b941b53403f84f42d5c11117b35564881b72f6"
  ok: true
  says: a receiver's claim succeeded at block 7,939,198
  for:
  - evidence-1
  - action
- id: no-upgrade
  selector: "0x59b941b53403f84f42d5c11117b35564881b72f6"
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
  - justification
- id: no-owner
  selector: "0x59b941b53403f84f42d5c11117b35564881b72f6"
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - admin
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "T-01a28fa9-c366-7151-88c9-12538bdf8587, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim pays the receiver only when ECRecovery returns the channel sender, and the open channel has not started settling, so the receiver can still claim now; no owner or upgrade."
  claims: "7210440f17067cd67634560ae3a91bdddc305b3c9594afa01bea08b2fc7c093d"
related: []
---

## What happens

A token channel's sender signs payments to a receiver, who serves against them and claims with the latest one. If the sender then takes real code, the claim fails; after its settling period the sender takes the deposit. Only the sender's own code could vouch, which the receiver cannot make it do.

## Evidence

- [claim](https://etherscan.io/address/0x59b941b53403f84f42d5c11117b35564881b72f6#code) pays the receiver only when ecrecover returns the channel's sender; [a receiver claimed this way](https://etherscan.io/tx/0x95ea4cf6a5c32c221d130680cf4329d571160efb5e67b709a328c077a86d9ce3).
- [The contract](https://etherscan.io/address/0x59b941b53403f84f42d5c11117b35564881b72f6) holds 19.93 single-collateral DAI in one open channel that is not settling.

## Reviewer notes

### Mechanism

claim (lines 425-442), callable by the receiver only, requires canClaim: the sender must equal ECRecovery.recover of the payment digest (lines 413-415), an internal library that ends in a plain ecrecover (line 100), with no ERC-1271 path. The receiver is paid and the rest goes back to the sender (lines 431-437). The sender's own way out is startSettling (lines 372-379) and, once settlingPeriod blocks have passed, settle (lines 393-403). Under EIP-8151 a sender whose account has real code recovers to nothing, so payments the receiver served against stop paying, and the sender settles once its period passes. The sender gains from that and will not vouch; the receiver, who sends the claim, cannot.

### Checks

- Header facts: this address alone, at block 26,660,000. The token twin of the Unidirectional ETH channel contract filed separately.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by an owner: no owner and no upgrade function, and the recovery library is internal (no DELEGATECALL).
- Ruled out: a migration notice: the open channel has not started settling, so its sender cannot take the deposit back without the receiver's window.
- Not part of this card: the single-collateral DAI it holds has no on-chain price in the value list, so value is $0.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3739.
