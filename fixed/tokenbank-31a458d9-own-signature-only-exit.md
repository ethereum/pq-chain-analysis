---
id: tokenbank-31a458d9-own-signature-only-exit
format: 2
title: Token bank depositors with real code cannot withdraw their tokens
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a depositor with real code; its bank is paid the signed fee, so the trader calls that wallet first.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  name: TokenBank
  code: verified
  code_url: https://etherscan.io/address/0x31a458d9c6979218a2fa9630e57207fb4ccd98d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe15ea0063eaeccc6c5f51cb12815ff517852005f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell depositors to withdraw before moving to real code; the owner can move a balance to another address
  with transfer.
evidence_level: source
checks:
- id: deposit-map
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 381
  - 382
  has: mapping(address => uint256) public deposited;
  says: deposited maps each user to their deposited token balance
  for:
  - what
  - whose
- id: deposit-top
  call: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  fn: deposited(address)(uint256)
  args:
  - '0xc0337559b9eae538a80f0da9eb8a8f130618e009'
  is: '86303000000000000000000'
  says: the largest depositor holds 86,303 SMT at the block
  for:
  - what
  - whose
- id: token-bal
  call: '0x4800f49f1574394df0939ca78776bc898432851c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  is: '100000000000000000000000'
  says: the bank holds 100,000 SMT, the whole token supply
  for:
  - evidence-3
  - what
  - whose
- id: total-supply
  call: '0x4800f49f1574394df0939ca78776bc898432851c'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000'
  says: the SMT total supply is 100,000 tokens
  for:
  - evidence-3
- id: binded-token
  call: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  fn: bindedToken()(address)
  is: '0x4800f49f1574394df0939ca78776bc898432851c'
  says: the bank's bound token is Sun Moon Token (SMT)
  for:
  - evidence-1
  - evidence-3
  - what
  - whose
- id: withdraw-gate
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 552
  - 559
  has: onlyTrader
  says: bulkWithdraw can be called only by a trader
  for:
  - evidence-2
  - justification
  - what
- id: transfer-gate
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 648
  - 655
  has: onlyTrader
  says: bulkTransfer can be called only by a trader
  for:
  - evidence-2
  - justification
  - what
- id: only-trader-mod
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 197
  - 200
  has: require(isTrader(msg.sender));
  says: onlyTrader requires the caller to hold the trader role
  for:
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 634
  - 637
  has: ecrecover(hashed, uint8(v), r, s) == from,
  says: the withdrawal check requires ecrecover of the request to equal from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-t
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 773
  - 776
  has: ecrecover(hashed, uint8(v), r, s) == from,
  says: the transfer check requires ecrecover of the request to equal from
  for:
  - what
- id: pay
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 536
  - 542
  has: bindedToken.safeTransfer(to, amount);
  says: a passing withdrawal check transfers the bound token to to
  for:
  - evidence-1
  - what
- id: owner-transfer
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 696
  - 706
  has: onlyOwner
  says: transfer is an owner-only function
  for:
  - action
  - what
- id: move
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 715
  - 730
  has: deposited[to] = deposited[to].add(amount);
  says: transfer moves a depositor's balance to another address without a signature
  for:
  - action
  - what
- id: set-fee
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 467
  - 470
  has: function setFeeCollector(address collector) external onlyOwner
  says: the owner can set the fee collector
  for:
  - notes
- id: collect-fee
  source: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  file: TokenBank.sol
  lines:
  - 475
  - 480
  has: bindedToken.safeTransfer(feeCollector, amount);
  says: the owner can pay a deposit out to the fee collector
  for:
  - notes
- id: owner
  call: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  fn: owner()(address)
  is: '0xe15ea0063eaeccc6c5f51cb12815ff517852005f'
  says: the owner is 0xe15e...005f
  for:
  - action
  - what
- id: owner-code
  code: '0xe15ea0063eaeccc6c5f51cb12815ff517852005f'
  is: empty
  says: the owner's account has no code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xe15ea0063eaeccc6c5f51cb12815ff517852005f'
  min: 1
  says: the owner's account has sent transactions
  for:
  - action
  - what
- id: trader-2
  call: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  fn: isTrader(address)(bool)
  args:
  - '0xb9838fcc87a783d06df3c31c99ed157c7eb482a1'
  is: true
  says: 0xb9838fcc...82a1 is a trader
  for:
  - evidence-2
  - justification
  - what
- id: trader-owner
  call: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  fn: isTrader(address)(bool)
  args:
  - '0xe15ea0063eaeccc6c5f51cb12815ff517852005f'
  is: true
  says: the owner is also a trader
  for:
  - notes
- id: deposit-top-not-trader
  call: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  fn: isTrader(address)(bool)
  args:
  - '0xc0337559b9eae538a80f0da9eb8a8f130618e009'
  is: false
  says: the largest depositor is not a trader
  for:
  - justification
  - what
- id: no1271
  selector: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 does not recover an account with real code unless its own code vouches; an EIP-7702
    delegation recovers
  for:
  - action
  - justification
  - what
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv#L1500
  says: the census records 2,022 recoveries here, the last at block 8,956,384 (2019-11-18)
  for:
  - evidence-3
  - what
- id: last-transfers
  logs: '0x31a458d9c6979218a2fa9630e57207fb4ccd98d9'
  topic: '0x719f07acaada4d190eb2be1296b8da03dcd2ea312d0c8d1e16f58768a7a9aa12'
  from: 8956384
  to: 8956384
  count: 98
  has: '0x000000000000000000000000c7b98bb5e4b7f3fab3fe587eee1130bb72672b89'
  says: 98 Transferred events in block 8,956,384, the last activity block
  for:
  - what
- id: "pays"
  source: "0x31a458d9c6979218a2fa9630e57207fb4ccd98d9"
  file: "TokenBank.sol"
  line: 537
  has: "deposited[feeCollector] = deposited[feeCollector].add(fee);"
  says: "the signed fee is credited to the fee collector"
  for:
  - what
  - justification
- id: "fee-to"
  call: "0x31a458d9c6979218a2fa9630e57207fb4ccd98d9"
  fn: "feeCollector()(address)"
  is: "0xd33df2bfdc0f087ac7c29b5fd773abf5ba960b61"
  says: "the fee collector is set at the block"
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
- who: r-31a458d9, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: TokenBank 0x31a458d9 (verified, not a proxy): bulkWithdraw and bulkTransfer are onlyTrader
    and recover the depositor''s ECDSA signature with ecrecover (TokenBank.sol 605-638, 744-777); no ERC-1271 path.
    PQ-16 migration notice, INFORMATIONAL, impact liveness, unfixed: no-vouch: the depositor whose signature is
    required loses the withdrawal, a trader sends the call and loses nothing, and the depositor cannot send it or
    vouch. The owner can move a balance with transfer; the bank holds 100,000 SMT credited to 145 depositors, the
    largest not a trader, and the last recovery is at block 8,956,384. Reader corrected the author''s unfixed from
    third-party to no-vouch and reworded what-2, ruled_out and mechanism to match; refuter agreed with no objection.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Trader-sent bulkWithdraw/bulkTransfer recover the depositor's ECDSA with no ERC-1271 path; owner can move balances; no other card."
  claims: "9786f24a49912204ccd2568abdfa3389eb78a0a8a49f42864d01cc117348ed17"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Trader-sent bulkWithdraw/bulkTransfer recover the depositor's ECDSA with no ERC-1271 path; owner can move balances; no other card."
  claims: "9786f24a49912204ccd2568abdfa3389eb78a0a8a49f42864d01cc117348ed17"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends the call and its bank is paid the signed fee, so it calls the depositor's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The trader sends the call and its bank is paid the signed fee, so by the sender ruling it can call the depositor's wallet first: covered."
  claims: "1c5cdbe83a909a32cf682f25ecf0107d0d22093582cb66bee36dc6321f84647e"
related: []
---

## What happens

This bank holds depositors' SMT and pays out on a depositor's ECDSA signature. The owner can also move a balance directly. The trader sends the call and its bank is paid the signed fee, so it loses if the signature fails and can call the depositor's wallet first, which vouches.

## Evidence

- The [verified source](https://etherscan.io/address/0x31a458d9c6979218a2fa9630e57207fb4ccd98d9#code) compares `ecrecover(...)` with `from` and pays the bound token to `to`.
- [bulkWithdraw](https://etherscan.io/address/0x31a458d9c6979218a2fa9630e57207fb4ccd98d9#code) and `bulkTransfer` require a trader, so a depositor cannot submit its own request unless it is a trader.
- The bank holds the whole [100,000 SMT supply](https://etherscan.io/address/0x4800f49f1574394df0939ca78776bc898432851c#code); the [census](https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv#L1500) records 2,022 recoveries, the last in 2019.

## Reviewer notes

### Mechanism

TokenBank.sol keeps per-user balances in deposited and the bound ERC-20 in bindedToken. At the block the bound token is Sun Moon Token (SMT), the bank holds 100,000 SMT (the whole supply), matching 145 depositors' balances; the largest, 0xc0337559...e009, holds 86,303 SMT and is not a trader. bulkWithdraw (552-591) is onlyTrader (197-200): _verifyWithdrawSigner (605-638) requires ecrecover(hashed, v, r, s) == from (line 635) over the request hash (this address, from, to, amount, fee, timestamp); _withdraw (536-542) subtracts amount+fee from deposited[from] and calls bindedToken.safeTransfer(to, amount). bulkTransfer (648-687) is also onlyTrader; _verifyTransferSigner (744-777) requires ecrecover(...) == from (line 774) before _transfer moves deposited[from] to deposited[to] (715-730). No ERC-1271 path. transfer (696-706) is onlyOwner and moves deposited[from] to deposited[to] with no signature; owner-only setFeeCollector (467-470) and collectFee (475-480) can pay a deposit out. The last recovery is at block 8,956,384. Under EIP-8151 an account with real code is not recovered (an EIP-7702 delegation still recovers), so a depositor with real code makes the trader's check fail. The trader sends the call and its bank is paid the signed fee, so it loses by a failure and can call the depositor's wallet first, whose code vouches. The owner can move the balance with transfer, so the impact is liveness.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the source has none and the runtime code has no isValidSignature selector (no1271).
- Ruled out: No fixed gas cap: the source calls the ecrecover builtin, which forwards all gas (recover, recover-t).
- Ruled out: Not PQ-15: the signature is checked in the same call that uses it.
- Ruled out: No direct user exit: bulkWithdraw/bulkTransfer are onlyTrader; transfer/collectFee/setFeeCollector/bindToken are onlyOwner; deposits only credit.
- Ruled out: Path open, dormant: no pause, no proxy, no upgradeTo; owner and second trader are live EOAs (nonces 6 and 38); the bank holds 100,000 SMT credited to 145 depositors and no recovery ran since 2019.
- Ruled out: Liveness, not locked: the owner can call transfer(from,to,amount,fee) without a signature to move any balance to another address, and setFeeCollector/collectFee can pay it out.
- Ruled out: The largest depositor 0xc0337559...e009 is not a trader at the block.
- Ruled out: Not a proxy or implementation: EIP-1967 slot 0 and no upgradeTo selector; this is the verified TokenBank itself, copies 1.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
