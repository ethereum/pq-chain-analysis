---
id: bigone-dbef8a8e-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  name: "BigOne"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 371
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 156
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 157
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  lines:
  - 377
  - 379
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 405
  has: "plyr_[_pID].addr.transfer(_eth.sub(_withdrawFee));"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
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
  call: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  data: "0x3ccfd60b"
  from: "0x42ec78e6b891466b77b1580d3e20e3dcad2c901c"
  is: "0x"
  says: "withdraw called from player 3's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x42ec78e6b891466b77b1580d3e20e3dcad2c901c"
  is: "empty"
  says: "player 3's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x42ec78e6b891466b77b1580d3e20e3dcad2c901c"
  is: 1
  says: "player 3's key has sent a transaction"
  for:
  - notes
- id: player-id
  call: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x42ec78e6b891466b77b1580d3e20e3dcad2c901c"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  fn: "getPlayerVaults(uint256)(uint256[])"
  args:
  - 3
  is:
  - 0
  - 0
  - 65400000000000000
  says: "player 3 has 0.0654 ETH of referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: withdraw-fee
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 399
  has: "_withdrawFee = _eth / 10;"
  says: "withdraw keeps a tenth of each payout as a fee"
  for:
  - notes
- id: withdraw-fee-send
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  lines:
  - 402
  - 403
  has: "admin.transfer(_p2);"
  says: "the fee goes to shareCom and admin"
  for:
  - notes
- id: refund
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 612
  has: "plyr_[_pID].addr.transfer(msg.value);"
  says: "a buy that comes after a round is full sends the buyer's own payment back at once"
  for:
  - notes
- id: ext-admin
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 767
  has: "address(admin).call.value((_com / 2))()"
  says: "a buy's community share goes to admin"
  for:
  - notes
- id: ext-p3d
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  lines:
  - 783
  - 784
  has: "shareCom.transfer((_p3d / 2));"
  says: "the rest of a buy's fees go to shareCom and admin"
  for:
  - notes
- id: aff-group
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 799
  has: "groupCut.transfer(_aff1);"
  says: "a tenth of each buy goes to groupCut"
  for:
  - notes
- id: operators
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  lines:
  - 103
  - 105
  has: "address private groupCut = 0xC153a27a8e460A46fA28F796D5221Dc28828c5A4;"
  says: "admin, shareCom and groupCut are the operator's addresses, set in the code"
  for:
  - notes
- id: pid-new
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 716
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 723
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 699
  has: "msg.sender == address(UserDataManager)"
  says: "only the UserDataManager may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 98
  has: "0xD7c181F8de81f90020D5c7c3Dcb4DEED86ed8450"
  says: "the UserDataManager is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xd7c181f8de81f90020d5c7c3dcb4deed86ed8450"
  file: "UserDataManager.sol"
  line: 266
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the UserDataManager creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xd7c181f8de81f90020d5c7c3dcb4deed86ed8450"
  file: "UserDataManager.sol"
  line: 270
  has: "plyr_[pID_].addr = _addr;"
  says: "the UserDataManager writes an address only to the id it creates for it"
  for:
  - notes
- id: pot-winner
  source: "0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7"
  file: "BigOne.sol"
  line: 853
  has: "plyr_[_winPID].win = (round_[_rID].pot).add(plyr_[_winPID].win);"
  says: "when a round ends, its whole pot is credited to the winning player"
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (BigOne.sol 156-157) gates withdraw (377-379), the only payout of a vault (405); other sends go to admin, shareCom, groupCut or refund a buy at once (612); ids keep their address (716, 699); node calls agree"
  claims: "d13e6034b551db765c02a1e21f9cbe5004e6809026311ca4697ec1cfcda1931f"
related: []
---

## What happens

BigOne is a game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xdbef8a8e4ae5b2222d6696c0740f36af342bd9d7#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0x42ec78e6b891466b77b1580d3e20e3dcad2c901c), holding 0.0654 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (BigOne.sol lines 377-379) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 156-157). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (line 405), keeping a tenth as a fee for shareCom and admin (lines 399 and 402-403). A player's address comes from the UserDataManager at 0xd7c181f8de81f90020d5c7c3dcb4deed86ed8450, a constant of the code (line 98). The game writes it itself only for a caller new to the game (lines 716 and 723); otherwise only the UserDataManager may set it (line 699). The UserDataManager writes an address to an id only when it creates that id for a new address (UserDataManager.sol lines 266 and 270), so an id keeps the address it was created for. The other sends of ETH pay admin, shareCom and groupCut (lines 767, 773, 783-784 and 799; set at lines 103-105), or send a buyer's own payment straight back when the round is already full (line 612), which moves nothing the game kept. When a round ends, its whole pot is credited to the winner's vault (line 853), so what the game holds is the players'. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 3 (0x42ec78e6b891466b77b1580d3e20e3dcad2c901c), which has no code and has sent 1 transaction, it succeeds. Its vaults: 0.0654 ETH of referral rewards.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed. The player in the evidence is now player 3, who holds a balance, and the vaults check reads the array the game returns.
