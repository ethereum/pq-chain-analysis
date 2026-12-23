---
id: okamipklong-c0c2d062-withdraw-needs-no-code
format: 2
title: Players whose account takes code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then withdraw, its only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  name: "OkamiPKlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc0c2d062306fe840e11f7fcf394df831a09ef20c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 15925
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before their accounts take code.
evidence_level: onchain
checks:
- id: gate
  source: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  file: "OkamiPKlong.sol"
  line: 728
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  file: "OkamiPKlong.sol"
  line: 729
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  file: "OkamiPKlong.sol"
  lines:
  - 896
  - 898
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  file: "OkamiPKlong.sol"
  line: 928
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address when it also ends a round"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  file: "OkamiPKlong.sol"
  line: 957
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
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
- id: caller-without-code
  call: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  data: "0x3ccfd60b"
  from: "0xce7aed496f69e2afdb99979952d9be8a38ad941d"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xce7aed496f69e2afdb99979952d9be8a38ad941d"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xce7aed496f69e2afdb99979952d9be8a38ad941d"
  is: 6
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xce7aed496f69e2afdb99979952d9be8a38ad941d"
  is: 10
  says: "the address is player 10 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 10
  is:
  - 0
  - 0
  - 1682134875123872241
  says: "player 10 has 1.6821 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  has: "c4665811782e94d0f496c715ca38d02dc687f982"
  says: "the game's code holds the PlayerBook address as a constant"
  for:
  - notes
- id: playerbook-only
  source: "0xc0c2d062306fe840e11f7fcf394df831a09ef20c"
  file: "OkamiPKlong.sol"
  line: 1491
  has: "require (msg.sender == address(PlayerBook)"
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
  - justification
- id: vaults
  source: '0xc0c2d062306fe840e11f7fcf394df831a09ef20c'
  file: OkamiPKlong.sol
  line: 1938
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - whose
  - notes
- id: fee-1
  source: '0xc0c2d062306fe840e11f7fcf394df831a09ef20c'
  file: OkamiPKlong.sol
  line: 1622
  has: Community_Wallet1.transfer(_com / 2);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: addr-new
  source: '0xc0c2d062306fe840e11f7fcf394df831a09ef20c'
  file: OkamiPKlong.sol
  line: 1554
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0xc4665811782e94d0f496c715ca38d02dc687f982'
  file: PlayerBook.sol
  lines:
  - 1170
  - 1172
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
  - notes
- id: delegated-code
  code: '0xf2a9a3f59b5327be4feac80e6668e53bac3bb7f9'
  is: delegation
  target: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  says: this player's account holds an EIP-7702 delegation
  for:
  - evidence-3
  - notes
- id: delegated-refused
  call: '0xc0c2d062306fe840e11f7fcf394df831a09ef20c'
  data: '0x3ccfd60b'
  from: '0xf2a9a3f59b5327be4feac80e6668e53bac3bb7f9'
  reverts_with: sorry humans only
  says: withdraw from that account reverts at the code-size check
  for:
  - what
  - evidence-3
  - notes
- id: other-game
  source: '0xc0c2d062306fe840e11f7fcf394df831a09ef20c'
  file: OkamiPKlong.sol
  line: 1817
  has: otherOPK_.potSwap.value(_long)();
  says: this ETH send pays the paired game the devs set, not a player
  for:
  - notes
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b60a3606051116100b0577f630664340000000000000000000000000000000000000000000000000000000061010052606051610104526000610200526000610220526000610240526060610200602461010073c0c2d062306fe840e11f7fcf394df831a09ef20c5afa156100aa5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000004800000000000000000000000000000000000000000000000098c290dcade06af6'
  says: 'a loop over all 163 player ids: 72 have vaults, 11.0075 ETH in all'
  for:
  - whose
  - notes
- id: operator-1
  call: '0xc0c2d062306fe840e11f7fcf394df831a09ef20c'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000171790c951d377b1'
  says: player 1 is 0x008d20ea, whose vaults add up to 1.6640 ETH
  for:
  - whose
  - notes
- id: operator-1-book
  call: '0xc4665811782e94d0f496c715ca38d02dc687f982'
  data: '0x10f01eba000000000000000000000000008d20ea31021bb4c93f3051ad7763523bbb0481'
  at: 6199146
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x008d20ea is player 1 from the block that created the player book
  for:
  - whose
  - notes
- id: operator-10
  call: '0xc0c2d062306fe840e11f7fcf394df831a09ef20c'
  data: '0x63066434000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000175824c1b00df1f1'
  says: player 10 is 0xce7aed49, whose vaults add up to 1.6821 ETH
  for:
  - whose
  - notes
- id: operator-10-book
  call: '0xc4665811782e94d0f496c715ca38d02dc687f982'
  data: '0x10f01eba000000000000000000000000ce7aed496f69e2afdb99979952d9be8a38ad941d'
  at: 6199146
  is: '0x000000000000000000000000000000000000000000000000000000000000000a'
  says: 0xce7aed49 is player 10 from the block that created the player book
  for:
  - whose
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (728-729) gates withdraw (896-898), the only payout to a player (928, 957); other sends go to fee contracts and the dev-set paired game (1622, 1817); node: WETH and 7702 account revert"
  claims: "5023cf8f89b49385a7d75681ede5108548cf611df47110e32856f82f2db1a7f4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose users to mixed, by the operator's own accounts."
  claims: "bb19ca1ce574ea6eebd76b20da4cc34a74f4322bf3b771b5a6723c28bcf276a7"
related: []
---

## What happens

OkamiPKlong keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0xc0c2d062306fe840e11f7fcf394df831a09ef20c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 10](https://etherscan.io/address/0xce7aed496f69e2afdb99979952d9be8a38ad941d#code), holding 1.6821 ETH, succeeds.
- [An account with an EIP-7702 delegation](https://etherscan.io/address/0xf2a9a3f59b5327be4feac80e6668e53bac3bb7f9) is refused by withdraw today.

## Reviewer notes

### Mechanism

withdraw (lines 896-898) carries isHuman, which reads the caller's code size (lines 728-729) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1938 (lines 928 and 957). The game's other ETH sends pay fee addresses and a paired game the devs set (lines 1622 and 1817), never a player. The game writes a player's address when a new caller first plays (line 1554); the PlayerBook at 0xc4665811782e94d0f496c715ca38d02dc687f982 may also send one, and gives an address only to a player id it has just created (PlayerBook lines 1170-1172). Account 0xf2a9a3f59b5327be4feac80e6668e53bac3bb7f9 holds an EIP-7702 delegation, and withdraw from it reverts with "sorry humans only".

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 10 (0xce7aed496f69e2afdb99979952d9be8a38ad941d), which has no code and has sent 6 transactions, it succeeds. The player's vaults: 1.6821 ETH.
- Whose: the operator's own accounts, registered as the player book was created: player 1 (0x008d20ea, 1.6640 ETH), player 10 (0xce7aed49, 1.6821 ETH). Together 3.3461 ETH, 30.4% of the 11.0076 ETH held, so mixed. All 163 player ids were read.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-18: confirmed by a second reader.
- 2026-12-23: #4849: every player read; `whose` users to mixed, by the operator's own accounts.
