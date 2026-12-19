---
id: millionaire-98bdbc85-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x98bdbc858822415c626c13267594fbc205182a1f"
  name: "Millionaire"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x98bdbc858822415c626c13267594fbc205182a1f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 895
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to sell their MF coins and withdraw before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 177
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 178
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  lines:
  - 265
  - 268
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays-274
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 274
  has: "msg.sender.transfer(amount);"
  says: "withdraw pays the caller"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0x98bdbc858822415c626c13267594fbc205182a1f"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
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
- id: keyed-by-address
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 272
  has: "uint256 amount = plyr_[msg.sender].eth;"
  says: "withdraw pays out what the game keeps for the caller's own address"
  for:
  - what
  - notes
- id: sell-credits
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  lines:
  - 535
  - 536
  has: "plyr_[msg.sender].eth = plyr_[msg.sender].eth.add(_eth);"
  says: "selling MF coins credits their ETH to the seller's balance here, not to its address"
  for:
  - what
  - notes
- id: game-closed
  call: "0xf856f6a413f7756ffaf423aa2101b37e2b3affd9"
  fn: "checkGameClosed(address)(bool)"
  args:
  - "0x20da2ff263e28e8db8ef44f590ff4576bac770e2"
  is: true
  says: "the MilFold game is closed, so a sale credits the whole amount"
  for:
  - notes
- id: caller-without-code
  call: "0x98bdbc858822415c626c13267594fbc205182a1f"
  data: "0x3ccfd60b"
  from: "0x219da023416209c8c6cfb47d9903353541a359dc"
  is: "0x"
  says: "withdraw called from the holder's address, which has no code, passes the check"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x219da023416209c8c6cfb47d9903353541a359dc"
  is: "empty"
  says: "the holder's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x219da023416209c8c6cfb47d9903353541a359dc"
  is: 25
  says: "the holder's key has sent transactions"
  for:
  - notes
- id: player-coins
  call: "0x98bdbc858822415c626c13267594fbc205182a1f"
  fn: "getMFBalance(address)(uint256)"
  args:
  - "0x219da023416209c8c6cfb47d9903353541a359dc"
  is: 3015082684146871415278
  says: "the holder has 3,015 MF coins"
  for:
  - evidence-2
- id: coin-supply
  call: "0x98bdbc858822415c626c13267594fbc205182a1f"
  fn: "totalSupply_()(uint256)"
  is: 3038236137063031779503
  says: "3,038 MF coins exist"
  for:
  - notes
- id: coins-worth
  call: "0x98bdbc858822415c626c13267594fbc205182a1f"
  fn: "calcEthReceived(uint256)(uint256)"
  args:
  - 3015082684146871415278
  is: 607630200659119086
  says: "those coins sell for 0.61 ETH"
  for:
  - evidence-2
  - notes
- id: coin-pool
  call: "0x98bdbc858822415c626c13267594fbc205182a1f"
  fn: "mfCoinPool_()(uint256)"
  is: 612261147706815672
  says: "0.612 ETH of what the game holds backs the players' MF coins"
  for:
  - whose
  - notes
- id: fund-fee-1
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 295
  has: "fundAddr_.transfer(msg.value);"
  says: "the affiliate fee goes straight to the foundation address"
  for:
  - whose
  - notes
- id: fund-fee-2
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 359
  has: "fundAddr_.transfer(_general);"
  says: "the foundation's share of an investment is sent at once"
  for:
  - notes
- id: fund-fee-3
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 422
  has: "fundAddr_.transfer("
  says: "the foundation's share of a MilFold buy is sent at once"
  for:
  - notes
- id: fund-fee-4
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 474
  has: "fundAddr_.transfer("
  says: "the foundation's share of a vault play is sent at once"
  for:
  - notes
- id: fund-const
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 149
  has: "address constant private fundAddr_"
  says: "the foundation address is a constant of the code"
  for:
  - notes
- id: pot-1
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 250
  has: "milFold_.addPot.value(pot)();"
  says: "part of an ICO buy goes to MilFold's pot"
  for:
  - notes
- id: pot-2
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 482
  has: "milFold_.addPot.value(_eth.sub(_milFee))();"
  says: "a play paid from a player's balance goes to MilFold's pot"
  for:
  - notes
- id: pot-3
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 545
  has: "milFold_.addPot.value(_eth.sub(earnAmount))();"
  says: "while MilFold is open, a tenth of a sale goes to its pot"
  for:
  - notes
- id: milfold-once
  source: "0x98bdbc858822415c626c13267594fbc205182a1f"
  file: "Millionaire.sol"
  line: 303
  has: "require(address(milFold_) == 0, \"milFold has been set\");"
  says: "MilFold's address can be set only once"
  for:
  - notes
- id: milfold-addr
  call: "0x98bdbc858822415c626c13267594fbc205182a1f"
  fn: "milFold_()(address)"
  is: "0x20da2ff263e28e8db8ef44f590ff4576bac770e2"
  says: "MilFold is set"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (Millionaire.sol 177-178) gates withdraw (265-268), which pays msg.sender its balance (272, 274); a coin sale only credits that balance (535-536); other sends go to the foundation or MilFold's pot; node calls agree"
  claims: "5e2e1937c264cd601d4bbda72f8a3a6a5b7d3bb90574357321486a043d4fc9c3"
related: []
---

## What happens

Millionaire keeps each player's earnings, and the ETH its MF coins sell for, in a balance per address, and pays it out only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x98bdbc858822415c626c13267594fbc205182a1f#code) puts withdraw behind isHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [the largest coin holder](https://etherscan.io/address/0x219da023416209c8c6cfb47d9903353541a359dc), whose 3,015 MF coins sell for 0.61 ETH, passes it.

## Reviewer notes

### Mechanism

isHuman (Millionaire.sol lines 177-178) reads the code size of the caller and reverts with "sorry humans only" unless it is zero. withdraw (lines 265-268) carries it and pays msg.sender what the game keeps for that address (lines 272 and 274). sellMFCoins has no such check but only credits the sale to the seller's balance here (lines 535-536); MilFold is closed, so the whole amount is credited. The other sends of ETH go to the foundation address, a constant (lines 149, 295, 359, 422 and 474), or to MilFold's pot (lines 250, 482 and 545), whose address can be set only once (line 303). mfCoinPool_, 0.612 ETH of the 0.6185 ETH held, backs the players' coins, and the foundation's shares leave at once, so what the game holds is the players'. An account that adopts code under EIP-8298 keeps it for good, so its balance stays here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from 0x219da023416209c8c6cfb47d9903353541a359dc, which has no code and has sent 25 transactions, it passes. That address holds 3,015 of the 3,038 MF coins, which sell for 0.61 ETH.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
- 2026-12-19: #3557: the question on other payouts answered from the source (a sale only credits the balance here; other sends go to the foundation or MilFold's pot); confirmed.
