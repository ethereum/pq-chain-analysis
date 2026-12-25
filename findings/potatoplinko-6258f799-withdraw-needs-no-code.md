---
id: potatoplinko-6258f799-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw their winnings"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-21
block: 26679000
contract:
  address: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  name: "PotatoPlinko"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6258f79931f9d88292bd90a9641db797d65f9c0a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaf885f20f1cdd30d2d31478510b06e5dfccac379"
value:
  usd: 26
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their USDT winnings before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: iscontract
  source: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  file: "PotatoPlinko.sol"
  line: 103
  has: "size := extcodesize(account)"
  says: "isContract reads the code size of the account"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  file: "PotatoPlinko.sol"
  lines:
  - 526
  - 527
  has: "require (!_account.isContract(),\"Address not be Contract Address\");"
  says: "NotContract refuses an account that has code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  file: "PotatoPlinko.sol"
  line: 567
  has: "NotContract(_user) NotContract(_msgSender())"
  says: "withdraw carries the code check on the user and on the caller"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout
  source: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  file: "PotatoPlinko.sol"
  line: 573
  has: "nativeToken.safeTransfer(_user, _amount);"
  says: "withdraw pays the user's USDT winnings"
  for:
  - what
  - evidence-1
  - notes
- id: emergency-gated
  source: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  file: "PotatoPlinko.sol"
  line: 582
  has: ") external onlyOwner NotContract(_user) {"
  says: "the owner's emergencyWithdraw refuses a user with code too"
  for:
  - what
  - notes
- id: native-token
  call: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  fn: "nativeToken()(address)"
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: "the payout token is USDT"
  for:
  - evidence-3
  - notes
- id: paused
  call: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  fn: "paused()(bool)"
  is: false
  says: "the game is not paused at the block"
  for:
  - notes
- id: signer
  call: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  fn: "signer()(address)"
  is: "0x277ba1e14413b628984850252b72eb27677b057b"
  says: "withdraw requires a signature from this signer"
  for:
  - notes
- id: usdt-balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  is: 26321103
  says: "the contract holds 26.321103 USDT at the block"
  for:
  - evidence-3
  - notes
- id: caller-with-code
  call: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  data: "0x8f1ed6770000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Address not be Contract Address"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: user-with-code
  call: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  data: "0x8f1ed677000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  reverts_with: "Address not be Contract Address"
  says: "withdraw naming a user with code reverts at the same check"
  for:
  - what
  - evidence-2
- id: caller-without-code
  call: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  data: "0x8f1ed6770000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  reverts_with: "ECDSA: invalid signature"
  says: "the same withdraw from a codeless account passes the code-size check and stops at the signature"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  is: "empty"
  says: "the calling account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  is: 371
  says: "the calling account's key has sent transactions"
  for:
  - notes
- id: deposit-pool
  source: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  file: PotatoPlinko.sol
  lines:
  - 560
  - 563
  has: "nativeToken.safeTransferFrom(_msgSender(), address(this), _amount);"
  says: "deposit pulls the player's USDT into the contract and records no per-player balance"
  for:
  - what
  - whose
  - evidence-3
- id: payout-any
  source: "0x6258f79931f9d88292bd90a9641db797d65f9c0a"
  file: PotatoPlinko.sol
  line: 571
  has: "require(_amount <= nativeToken.balanceOf(address(this)), \"Insufficient Contract Balance\");"
  says: "withdraw pays any amount the operator signs, up to the whole pool"
  for:
  - what
  - whose
  - evidence-3
sources:
- who: "skylenet:T-01a2992d-10f9-748f-a181-b290ce5f0c01, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs at block 26,679,000 and the header facts match the tool. withdraw and the owner's emergencyWithdraw both carry NotContract(_user), so no path pays a player with code; the gate is on every payout. Corrected in this reading: deposits go into one pool with no per-player record (lines 560-563) and withdraw pays any operator-signed amount up to the pool (line 571), so whose is mixed and the card says the USDT is pooled, not held for players."
  claims: "836a919e309c5fa11b44f28bb7a41ee035b1426801bdaf83fce34cbc52164abf"
related: []
---

## What happens

This game pools players' USDT deposits and pays out amounts the operator signs in withdraw, which refuses a caller that has code. A player whose account moves to code cannot withdraw again, and the owner's emergencyWithdraw refuses it too. The code cannot change.

## Evidence

- The verified [source](https://etherscan.io/address/0x6258f79931f9d88292bd90a9641db797d65f9c0a#code) gates withdraw, deposit and emergencyWithdraw on the caller's code size and pays players with safeTransfer.
- Called from a contract, [withdraw](https://etherscan.io/address/0x6258f79931f9d88292bd90a9641db797d65f9c0a#code) reverts with "Address not be Contract Address"; from a codeless player it passes that check and stops at the signature.
- The [contract](https://etherscan.io/address/0x6258f79931f9d88292bd90a9641db797d65f9c0a#code) holds 26.32 USDT in one pool; it records no per-player balance, and withdraw pays any amount the operator signs.

## Reviewer notes

### Mechanism

The verified source is PotatoPlinko.sol. NotContract (lines 526-527) requires !_account.isContract(), and Address.isContract (line 103) reads extcodesize. withdraw (line 567) carries NotContract(_user) and NotContract(_msgSender()) and pays nativeToken.safeTransfer(_user, _amount) (line 573) after verifySignature (lines 613-620) recovers the operator signer from prepareHash(_user, _amount, _expiry) (lines 596-606). deposit (line 560) carries NotContract(_msgSender()), and emergencyWithdraw (lines 578-594) carries onlyOwner and NotContract(_user), so the owner cannot pay a coded player either. No other function transfers tokens or ETH out. nativeToken is USDT, paused is false, signer is 0x277ba1e14413b628984850252b72eb27677b057b and owner is 0xaf885f20f1cdd30d2d31478510b06e5dfccac379. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- Header facts: this address alone, at block 26,679,000; verified name PotatoPlinko; owner 0xaf885f20f1cdd30d2d31478510b06e5dfccac379; not a proxy, no upgrade selector; value $26 = 26.321103 USDT.
- At block 26,679,000: nativeToken() is USDT, paused() is false, signer() is 0x277ba1e14413b628984850252b72eb27677b057b.
- withdraw from WETH reverts "Address not be Contract Address"; with _user set to WETH from a codeless account it reverts the same; from 0x8cc22505687941aec66019c4f0d5d304482dd74b (no code, 371 transactions) with _user itself and a dummy signature it passes the gate and reverts "ECDSA: invalid signature".
- deposit and emergencyWithdraw carry the same NotContract modifier; no other function sends tokens or ETH.

### History

- 2026-12-21: filed from #4208's ranking of #3514's inactive matches (PQ-26), read at block 26,679,000.
- 2026-12-21: second reading (#4295): whose users to mixed, and What happens and evidence-3 reworded: deposits go into one pool with no per-player record (lines 560-563), and withdraw pays any amount the operator signs up to the pool (line 571).
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
