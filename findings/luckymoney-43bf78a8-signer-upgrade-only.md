---
id: luckymoney-43bf78a8-signer-upgrade-only
format: 2
title: Red packet claims stop when a packet creator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Collectors submit the creator's voucher and cannot make that key vouch; only a proxy upgrade adds
  another path.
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
impact: liveness
unfixed: third-party
action: Tell packet creators to have every collector claim before migrating; the proxy admin can upgrade to add an
  ERC-1271 path.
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
- id: submit-sender
  source: '0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb'
  file: LuckyMoney.sol
  lines:
  - 881
  - 882
  has: address sender = msg.sender;
  says: the collector sends submit, and the voucher is bound to the collector's address
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: distribute-open
  source: '0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb'
  file: LuckyMoney.sol
  line: 895
  has: function distribute(bytes32 luckyMoneyId) external {
  says: distribute takes no caller restriction, so the creator or a recorded collector can call it itself
  for:
  - evidence-2
  - what
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks re-ran ok at the block; every cited line matches the verified source; l.creator is written only in create and all ether exits are 2,300-gas transfers."
  claims: "45e530ca110fdf8c75a9abf33a73c07259d4880e3ef8f7f6b20670776d42cff0"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card holds: collectors submit the creator's voucher and cannot make that key vouch; the creator is fixed at creation and only a proxy upgrade replaces it, so unfixed: third-party fits."
  claims: "6d634d1883c9cbde986355a09fa5e371551170463e38d469784cc650b3b196e7"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the collector submits the creator's voucher and cannot make the creator's code vouch; distribute takes no caller restriction, so payouts do not lock: stays unfixed: third-party, liveness."
  claims: "6d634d1883c9cbde986355a09fa5e371551170463e38d469784cc650b3b196e7"
related: []
---

## What happens

A creator signs each collector a voucher. A collector submits it; only a voucher recovering to the stored creator counts. A collector cannot make that key vouch, so claims stop when the creator has real code; only an upgrade fixes it. The payouts do not lock: a holder calls distribute itself.

## Evidence

- [submit](https://etherscan.io/address/0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb#code) recovers the claim's signature and requires the packet's stored creator; the collector sends it.
- [distribute](https://etherscan.io/address/0xe93577cf0590c3cd7eceb6cb68d84b2a717c15bb#code) pays recorded collectors after expiry and the creator the rest; a holder calls it itself.
- The proxy's [upgradeTo](https://etherscan.io/address/0x43bf78a82bbc334b42dc2f9708d667d6ade79ec6#code) lets its admin replace the implementation; the stored creator is otherwise fixed at creation.

## Reviewer notes

### Mechanism

create (LuckyMoney.sol line 852) takes the creator's deposit, pays the fee receiver and stores msg.sender as the packet's creator (line 868). submit (line 881) is sent by the collector (line 882 takes msg.sender), hashes the packet id with the collector's address, recovers the voucher's signature with the compiler's ecrecover (line 1121, all remaining gas) and requires it to equal the stored creator (line 889); the source writes l.creator only in create. The collector submits the voucher and cannot make the creator's account vouch; the creator is stored at creation with no setter, so only a proxy upgrade replaces it (upgradeTo line 455, its ProxyAdmin owned by 0x91ab414bebb3f86b5708051042b03141f660c13a, the app's owner). distribute (line 895) takes no caller restriction, so the creator or a recorded collector calls it itself and its code runs first; the ether payouts are 2,300-gas transfers (lines 939 and 944) and the token payout is a plain transfer to the creator (line 955). State at the block: the contract is initialized (owner set), holds no ether, and no packet event appears in any of the 23 windows of 2,000 blocks read between setup and the block; the study's read counts no transactions in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no final ERC-1271 selector (no-erc1271) and submit asks none.
- Ruled out: a fixed gas amount on the recovery: ecrecover is the compiler builtin with all remaining gas (line 1121); nothing here fails on activation day.
- Ruled out: the rated signature-recheck issue: the voucher is checked once, in the same call that records the collector; no earlier reliance is re-judged on chain, so this is a notice.
- Ruled out: not used on its own; its proxy runs it: 0x43bf78a8.
- Ruled out: a direct claim path: no function records a collector without the voucher, and the owner's functions touch only settings and reward tokens.
- The unfixed reason: the collector sends submit with the creator's voucher (submit-sender) and cannot make that key vouch; the creator has no setter, so only an upgrade replaces it (upgrade, line 455).
- The 2,300-gas payouts are not a lock: distribute takes no caller restriction (distribute-open, line 895), so the holder sends it itself and its code runs first.
- Ruled out: packets in use: no packet event appears in the sampled windows and the packet mapping cannot be enumerated; the card does not depend on a packet existing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: read again under #3455: the 2,300-gas payouts do not lock (a holder calls distribute itself); kept with unfixed: third-party because collectors submit the creator's voucher and cannot make that key vouch, only a proxy upgrade replacing it.
