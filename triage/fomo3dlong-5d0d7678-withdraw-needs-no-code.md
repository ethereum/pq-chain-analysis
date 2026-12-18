---
id: fomo3dlong-5d0d7678-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 7770
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  line: 677
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  line: 678
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  lines:
  - 977
  - 979
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  line: 1009
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address when it also ends a round"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  line: 1038
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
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
  call: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  data: "0x3ccfd60b"
  from: "0x136a93725c13e6c99c95a73454e34221a49b40fc"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x136a93725c13e6c99c95a73454e34221a49b40fc"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x136a93725c13e6c99c95a73454e34221a49b40fc"
  is: 147
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x136a93725c13e6c99c95a73454e34221a49b40fc"
  is: 100
  says: "the address is player 100 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 100
  is:
  - 0
  - 119898287650247897
  - 0
  says: "player 100 has 0.1199 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  has: "19db4339c0ad1be41fe497795ff2c5263962a573"
  says: "the game's code holds the PlayerBook address as a constant"
  for:
  - notes
- id: playerbook-only
  source: "0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2"
  file: "FoMo3Dlong.sol"
  line: 1604
  has: "require (msg.sender == address(PlayerBook)"
  says: "only the PlayerBook can set a player's address in the game"
  for:
  - notes
  - justification
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

FoMo3Dlong is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x5d0d76787d9d564061dd23f8209f804a3b8ad2f2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 100](https://etherscan.io/address/0x136a93725c13e6c99c95a73454e34221a49b40fc#code), holding 0.1199 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 977-979) carries isHuman, which reads extcodesize of the caller (lines 677-678) and reverts with "sorry humans only" unless it is zero. withdraw is the only function that sends a player's vaults out: it pays the player's own address (lines 1009, 1038). A player's address is set once when it first registers, by the PlayerBook at 0x19dB4339c0ad1BE41FE497795FF2c5263962a573 held as a constant in the game. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 100 (0x136a93725c13e6c99c95a73454e34221a49b40fc), which has no code and has sent 147 transactions, it succeeds. The player's vaults: 0.1199 ETH. Value read: $7,770.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
