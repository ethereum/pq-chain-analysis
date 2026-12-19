---
id: fomo3dlong-bd5bbd30-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 419
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 670
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 671
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  lines:
  - 970
  - 972
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 1002
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 1031
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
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
  call: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  data: "0x3ccfd60b"
  from: "0x7a9f5d9f4bdcf4c2aa93e929d823fcfbd1fa19d0"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x7a9f5d9f4bdcf4c2aa93e929d823fcfbd1fa19d0"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x7a9f5d9f4bdcf4c2aa93e929d823fcfbd1fa19d0"
  is: 5
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x7a9f5d9f4bdcf4c2aa93e929d823fcfbd1fa19d0"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 0
  says: "player 1 has 0 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: gate-origin
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 666
  has: "require (_addr == tx.origin);"
  says: "isHuman also requires the caller to be the transaction's sender"
  for:
  - notes
- id: pid-new
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 1644
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 1653
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 1608
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 580
  has: "0x1a7bADBc3a718Aacd2723a73D01f34DAf5B69dAb"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x1a7badbc3a718aacd2723a73d01f34daf5b69dab"
  file: "PlayerBook.sol"
  line: 953
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x1a7badbc3a718aacd2723a73d01f34daf5b69dab"
  file: "PlayerBook.sol"
  line: 957
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1747
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 1747
  has: "teamWallet.transfer(_com);"
  says: "endRound sends ETH to teamWallet"
  for:
  - whose
  - notes
- id: send-1863
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 1863
  has: "teamWallet.transfer(_com);"
  says: "distributeExternal sends ETH to teamWallet"
  for:
  - notes
- id: send-1889
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 1889
  has: "teamWallet.transfer(_aff);"
  says: "distributeExternal sends ETH to teamWallet"
  for:
  - notes
- id: decl-teamwallet
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 582
  has: "address public teamWallet = 0x7a9f5d9f4BdCf4C2Aa93e929d823FCFBD1fa19D0"
  says: "teamWallet is set here"
  for:
  - notes
- id: com-pot
  source: "0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778"
  file: "FoMo3Dlong.sol"
  line: 1728
  has: "uint256 _com = (_pot.mul(40) / 100)"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMo3Dlong.sol 670-671) gates withdraw (970), the only payout to a player (1002, 1031); other sends go to operator addresses; ids keep their address (1644, 1608); node calls agree"
  claims: "9b68fe4607239dbf61bd499971781e48f0e26205732eb75365086004d543d8bb"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xbd5bbd30aafaf76a2b7bfa92c9c0f92218609778#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0x7a9f5d9f4bdcf4c2aa93e929d823fcfbd1fa19d0), holding 0 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 970-972) carries isHuman, which requires the caller to be the transaction's sender (line 666) and reads the code size of the caller, reverting with "sorry humans only" unless it is zero (lines 670-671). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 1002 and 1031). A player's address comes from the PlayerBook at 0x1a7badbc3a718aacd2723a73d01f34daf5b69dab, a constant of the code (line 580). The game writes it itself only for a caller new to the game (lines 1644 and 1653); otherwise only the PlayerBook may set it (line 1608). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 953 and 957), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1747, 1863 and 1889), pay teamWallet only (teamWallet is set at line 582). When a round ends, a share of the pot goes to the operator (lines 1728 and 1747), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 1 (0x7a9f5d9f4bdcf4c2aa93e929d823fcfbd1fa19d0), which has no code and has sent 5 transactions, it succeeds. Its vaults: 0 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
