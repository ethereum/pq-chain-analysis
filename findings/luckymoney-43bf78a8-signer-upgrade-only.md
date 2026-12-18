---
id: luckymoney-43bf78a8-signer-upgrade-only
format: 2
title: Red packet claims stop when a packet creator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop verifying once a creator's account takes real code; the packet's ether leaves only by
  2,300-gas transfers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43bf78a82bbc334b42dc2f9708d667d6ade79ec6'
  name: LuckyMoney
  code: verified
  code_url: https://etherscan.io/address/0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb#code
  proxy_of: '0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbeefe81b67ee714e47ada93f98542477b417a143'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: Tell packet creators to have every collector claim before moving that account to real code; an upgrade could
  add an ERC-1271 path.
evidence_level: source
checks:
- id: recover
  source: '0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb'
  file: LuckyMoney.sol
  line: 889
  has: require(recoverSigner(hash, signature) == l.creator, "signature not signed by creator");
  says: a claim is accepted only when its signature recovers to the packet's stored creator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: creator-set
  source: '0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb'
  file: LuckyMoney.sol
  lines:
  - 852
  - 868
  has: l.creator = sender;
  says: create stores the depositing caller as the packet's creator
  for:
  - action
  - justification
  - what
- id: no-erc1271
  bytecode: '0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: builtin
  source: '0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb'
  file: LuckyMoney.sol
  line: 1121
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the recovery is the compiler's ecrecover call with all remaining gas
  for:
  - notes
- id: expiry
  source: '0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb'
  file: LuckyMoney.sol
  line: 897
  has: require(l.nonce == l.collectorCount || block.timestamp > l.expireTime, "luckyMoney not fully collected or
    expired");
  says: an uncompleted packet pays out only after it expires
  for:
  - evidence-2
- id: refund-transfer
  source: '0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb'
  file: LuckyMoney.sol
  lines:
  - 939
  - 944
  has: payable(creator).transfer(remainTokenAmount);
  says: the recorded collectors and the creator are paid by 2,300-gas transfers
  for:
  - evidence-2
  - justification
- id: upgrade
  source: '0x43bf78a82bbc334b42dc2f9708d667d6ade79ec6'
  file: LuckyMoneyUpgradeableProxy.sol
  line: 455
  has: function upgradeTo(address newImplementation) external virtual ifAdmin {
  says: the proxy's admin can install a new implementation
  for:
  - action
  - evidence-3
- id: owner-set
  call: '0x43bf78a82bbc334b42dc2f9708d667d6ade79ec6'
  fn: owner()(address)
  is: '0x91ab414bebb3f86b5708051042b03141f660c13a'
  says: the contract is initialized; an owner is set at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x43bf78a82bbc334b42dc2f9708d667d6ade79ec6'
  is: 0
  says: the contract holds no ether at the block
  for:
  - notes
- id: impl-uninit
  call: '0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation holds no live state on its own; the live state is the proxy's
  for:
  - notes
- id: admin-owner
  call: '0xbeefe81b67ee714e47ada93f98542477b417a143'
  fn: owner()(address)
  is: '0x91ab414bebb3f86b5708051042b03141f660c13a'
  says: the proxy's admin contract is owned by the address that owns the app
  for:
  - notes
- id: owner-live
  nonce: '0x91ab414bebb3f86b5708051042b03141f660c13a'
  min: 1
  says: the address that owns the app and the proxy admin has sent transactions
  for:
  - notes
- id: setup-logs
  logs: '0x43bf78a82bbc334b42dc2f9708d667d6ade79ec6'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  from: 14877225
  to: 14877925
  has: e93577cf0590c3cd7eceb6cb68d84b2a717c15bb
  says: the proxy was pointed at this implementation when it was set up
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x43bf78a8, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The LuckyMoney packet app (a live UUPS proxy): a collector''s claim on a packet is accepted only
    when the voucher recovers to the packet''s stored creator (written at create, rewritable by no function, so
    only a proxy upgrade replaces it), so claims die once a creator''s account takes real code while an EIP-7702
    delegation still recovers - a PQ-17 (signer-upgrade-only) migration notice re-rated LOW to INFORMATIONAL, impact
    funds-locked: the packet''s ether leaves only by 2,300-gas payouts at source lines 939 and 944, and the amended
    text does not cover that path (unfixed: no-signature). Kept at root issue signer-upgrade-only: the voucher is
    checked in the same call that records the collector, and an unclaimed packet''s creator recovers its funds without
    migrating. Use is thin and stated as such: 0 transactions in the study''s 90-day read, no ether held, and no
    packet event in 23 sampled 2,000-block log windows since setup. The old bulk note''s SyntheticPunks.recoverSigner
    claim was wrong for this address and is dropped; the upgrade path is live (ProxyAdmin owned by the EOA that
    owns the app, nonce 66). The implementation holds no live state on its own; the live state is the proxy''s.
    Author and refuter agree; the unfixed marker was added on the model check''s rejection.'
- who: "reader-123"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the source: only create writes l.creator (line 868), submit requires recovery to it (line 889), and all packet ETH exits are 2,300-gas transfers (lines 939/944)."
  claims: "a12c0bbf95fc1a7cc21db94fcb59933a6b0b151d01eee423b0ff1ac14dcd1336"
related: []
---

## What happens

A creator funds a red packet and signs each collector a claim voucher. A collector claims only with a voucher that recovers to the packet's stored creator, which no function rewrites. Once a creator's account takes real code, claims stop recovering; a 7702 delegation still works.

## Evidence

- [submit](https://etherscan.io/address/0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb#code) recovers the claim's signature and requires the packet's stored creator.
- [distribute](https://etherscan.io/address/0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb#code) pays recorded collectors after expiry and returns the rest to the creator through a 2,300-gas transfer.
- The proxy's [upgradeTo](https://etherscan.io/address/0x43bf78a82bbc334b42dc2f9708d667d6ade79ec6#code) lets its admin replace the implementation; the stored creator is otherwise fixed at creation.

## Reviewer notes

### Mechanism

create (LuckyMoney.sol line 852) takes the creator's deposit, pays the fee receiver and stores msg.sender as the packet's creator (line 868). submit (line 881) hashes the packet id with the collector's address, recovers the voucher's signature with the compiler's ecrecover (line 1121, all remaining gas) and requires it to equal the stored creator (line 889); the source writes l.creator only in create. distribute (line 895) runs once the packet is full or expired (line 897), pays the recorded collectors and returns the remainder to the creator; both ether payouts are 2,300-gas transfers (lines 939 and 944) and the token payout is a plain transfer to the creator (line 955). No function rewrites a packet's creator, so only an upgrade of the proxy changes the check: the proxy's upgradeTo (line 455) is gated on the EIP-1967 admin, a ProxyAdmin contract owned by 0x91ab414bebb3f86b5708051042b03141f660c13a, the same address that owns the app. State at the block: the contract is initialized (owner set), holds no ether, and no packet event appears in any of the 23 windows of 2,000 blocks read between setup and the block; the study's read counts no transactions in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no final ERC-1271 selector (no-erc1271) and submit asks none.
- Ruled out: a fixed gas amount on the recovery: ecrecover is the compiler builtin with all remaining gas (line 1121); nothing here fails on activation day.
- Ruled out: the rated signature-recheck issue: the voucher is checked once, in the same call that records the collector; no earlier reliance is re-judged on chain, so this is a notice.
- Ruled out: the implementation used on its own: its own owner() is the zero address at the block (impl-uninit); the live state is the proxy's.
- Ruled out: a direct claim path: no function records a collector without the voucher, and the owner's functions touch only settings and reward tokens.
- Ruled out: packets in use: no packet event appears in the sampled windows and the packet mapping cannot be enumerated; the card does not depend on a packet existing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
