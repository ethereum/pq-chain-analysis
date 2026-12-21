---
id: robthebank-51e9244b-stipend-locked-payout
format: 2
title: RobTheBank's lottery pays a coded winner only by a 2,300-gas transfer
status: confirmed
severity: INFORMATIONAL
justification: Only the service sends the lottery and pays the winner by transfer; a winner's code that can't take it blocks the round.
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x51e9244bae3fca7473fe48651dfd7db53aa55856"
  name: "RobTheBank"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51e9244bae3fca7473fe48651dfd7db53aa55856#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe67e6e677d272a087a3828209e21fe62fe8d4881"
value:
  usd: 21644
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Replace the transfers with call in a new deployment; the service's lottery transfer blocks a coded winner's prize.
evidence_level: onchain
sources:
- who: "skylenet:T-01a28f1f-7b1c-71f9-b11c-a24a16726d72, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lottery is onlyService and the only payout of a round's prize and jackpot, by transfer to the stored winner; with revert-only code there it reverts and the round stalls. PQ-40, ruling B leg 1."
  claims: "5613c0f3567e1bbfd77e8286263aa1d2f97fe88863213118d2a7bdf897f64ee2"
related: []
checks:
- id: only-service
  source: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  file: RobTheBank.sol
  line: 131
  has: require(msg.sender == service, "only service");
  says: onlyService requires the service address
  for:
  - what
  - evidence-1
  - justification
- id: lottery
  source: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  file: RobTheBank.sol
  line: 248
  has: function lottery(address _winner, uint256 _checkIndex) external onlyService whenNotPaused{
  says: lottery is external, onlyService and whenNotPaused
  for:
  - what
  - evidence-1
  - justification
- id: stored-keys
  source: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  file: RobTheBank.sol
  line: 252
  has: KeyPurchases storage keys = userXkeyPurchases[bigId][smallId][_winner];
  says: lottery reads the winner's stored key purchases
  for:
  - what
  - evidence-2
  - whose
- id: win-key
  source: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  file: RobTheBank.sol
  lines:
  - 255
  - 255
  has: if(smallRound[bigId][smallId].winKey >= checkKeys.startId && smallRound[bigId][smallId].winKey <= checkKeys.endId){
  says: the winner must hold the key range containing the round's winKey
  for:
  - what
  - evidence-2
  - justification
- id: prize-transfer
  source: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  file: RobTheBank.sol
  line: 257
  has: _winner.transfer(smallRound[bigId][smallId].winnerProfit);
  says: the small round prize is paid by a 2,300-gas transfer
  for:
  - what
  - evidence-1
  - justification
  - action
- id: jackpot-transfer
  source: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  file: RobTheBank.sol
  line: 295
  has: _winner.transfer(_winnerProfit);
  says: the jackpot is paid by a 2,300-gas transfer
  for:
  - what
  - justification
  - action
- id: create-winner
  source: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  file: RobTheBank.sol
  line: 239
  has: function createWinner() public onlyService whenNotPaused{
  says: only the service fixes the round's winKey
  for:
  - what
  - notes
- id: start-game
  source: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  file: RobTheBank.sol
  line: 165
  has: function startGame() public onlyOwner{
  says: the owner can start a new round on the current ids
  for:
  - what
  - notes
- id: withdraw-own
  source: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  file: RobTheBank.sol
  line: 317
  has: msg.sender.transfer(money);
  says: a player's profit withdrawal pays the caller directly
  for:
  - notes
  - whose
- id: dev-withdraw
  source: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  file: RobTheBank.sol
  line: 322
  has: owner.transfer(devFee);
  says: the owner can take the dev fee, so the balance is mixed
  for:
  - whose
  - notes
- id: owner
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: owner()(address)
  is: '0xe67e6e677d272a087a3828209e21fe62fe8d4881'
  says: the owner is 0xe67e6e677d272a087a3828209e21fe62fe8d4881
  for:
  - notes
- id: service
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: service()(address)
  is: '0xe67e6e677d272a087a3828209e21fe62fe8d4881'
  says: the service is the same account as the owner
  for:
  - evidence-1
  - notes
- id: owner-eoa
  code: '0xe67e6e677d272a087a3828209e21fe62fe8d4881'
  is: empty
  says: the service is an account with no code
  for:
  - evidence-1
  - notes
- id: owner-nonce
  nonce: '0xe67e6e677d272a087a3828209e21fe62fe8d4881'
  min: 1
  says: the service has sent transactions
  for:
  - notes
- id: big-id
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: bigId()(uint256)
  is: 3
  says: the current big round is 3
  for:
  - notes
- id: small-id
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: smallId()(uint256)
  is: 6
  says: the current small round is 6
  for:
  - notes
- id: paused
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: isPaused()(bool)
  is: false
  says: the game is not paused
  for:
  - notes
- id: big-round
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: bigRound(uint256)(uint256,uint256,uint256,address,uint256)
  args:
  - 3
  is:
  - 61
  - 1886373356800000000
  - 283638333635457
  - '0x0000000000000000000000000000000000000000'
  - 0
  says: big round 3 has 61 keys and a 1.8863733568 ETH jackpot
  for:
  - whose
  - what
  - notes
- id: small-round
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: smallRound(uint256,uint256)(uint256,address,uint256,uint256,uint256,uint256)
  args:
  - 3
  - 5
  is:
  - 7
  - '0x50c5e398267465dcbc19c512ed7ca8e345e35d67'
  - 1540310344
  - 1540351744
  - 4
  - 2637600000000000
  says: round 3,5 had 7 keys, winKey 4 and winner 0x50c5e398267465dcbc19c512ed7ca8e345e35d67
  for:
  - evidence-2
  - evidence-3
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  is: 13816435704142530176
  says: the contract holds 13.816435704142530176 ETH
  for:
  - whose
  - what
  - notes
- id: lottery-other-reverts
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: lottery(address,uint256)()
  args:
  - '0x50c5e398267465dcbc19c512ed7ca8e345e35d67'
  - 1
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: only service
  says: a caller other than the service cannot run the lottery
  for:
  - what
  - evidence-1
  - justification
- id: lottery-succeeds
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: lottery(address,uint256)()
  args:
  - '0x50c5e398267465dcbc19c512ed7ca8e345e35d67'
  - 1
  from: '0xe67e6e677d272a087a3828209e21fe62fe8d4881'
  override:
    '0x51e9244bae3fca7473fe48651dfd7db53aa55856':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x'
  says: with the current round moved to 3,5, the service's lottery succeeds for the stored winner
  for:
  - what
  - evidence-3
  - justification
- id: lottery-reverts-code
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: lottery(address,uint256)()
  args:
  - '0x50c5e398267465dcbc19c512ed7ca8e345e35d67'
  - 1
  from: '0xe67e6e677d272a087a3828209e21fe62fe8d4881'
  override:
    '0x51e9244bae3fca7473fe48651dfd7db53aa55856':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000000000000000000000000000000000000000000005'
    '0x50c5e398267465dcbc19c512ed7ca8e345e35d67':
      code: '0x600080fd'
  reverts: true
  says: with revert-only code at the winner, the same lottery reverts
  for:
  - what
  - evidence-3
  - justification
  - action
- id: small-round-now
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: smallRound(uint256,uint256)(uint256,address,uint256,uint256,uint256,uint256)
  args:
  - 3
  - 6
  is:
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 1540353564
  - 1540394964
  - 0
  - 0
  says: the current round 3,6 ran in October 2018 and ended with no keys, no winner and no prize
  for:
  - notes
- id: start-game-call
  call: '0x51e9244bae3fca7473fe48651dfd7db53aa55856'
  fn: startGame()()
  from: '0xe67e6e677d272a087a3828209e21fe62fe8d4881'
  is: '0x'
  says: the owner can call startGame on the current round
  for:
  - what
  - notes
---

## What happens

RobTheBank runs rounds where the service picks the winner from stored key purchases and pays the prize by transfer. If the winner's account has code that cannot take the 2,300-gas stipend, lottery reverts and the round's prize and jackpot stay in the contract.

## Evidence

- [lottery](https://etherscan.io/address/0x51e9244bae3fca7473fe48651dfd7db53aa55856#code) is onlyService and pays _winner.transfer(winnerProfit); the service sends it, not the winner.
- [The contract](https://etherscan.io/address/0x51e9244bae3fca7473fe48651dfd7db53aa55856#code) checks the winner's stored key range against winKey before paying, so stored purchases fix the winner.
- With smallId at 5, [lottery](https://etherscan.io/address/0x51e9244bae3fca7473fe48651dfd7db53aa55856#code) succeeds from the service; with revert-only code at the winner it reverts.

## Reviewer notes

### Mechanism

RobTheBank is a key lottery; players buy keys (buy, line 172) stored in userXkeyPurchases[bigId][smallId][player]. The owner starts the round (startGame, line 165, onlyOwner) and the service (the owner address) fixes winKey (createWinner, line 239, onlyService). lottery(address _winner, uint256 _checkIndex) (lines 248-263) is external onlyService whenNotPaused: it requires the balance to exceed the round's winnerProfit (line 250), checks winKey against the winner's stored key range (lines 252-255), then sets the winner and pays _winner.transfer(smallRound[bigId][smallId].winnerProfit) (line 257). _bigLottery then may pay the jackpot with _winner.transfer(_winnerProfit) (line 295). A transfer gives the winner's code 2,300 gas; if the winner's account has code that cannot take the stipend, the transfer reverts and the whole lottery reverts, so the round does not advance (smallId increments only in _bigLottery, line 306) and the prize and jackpot stay in the contract. The winner cannot call lottery themselves (onlyService, lines 130-133); the service sends the transaction and does not lose by its failure. Players' own profit withdrawals use withdraw (lines 311-319), which pays msg.sender.transfer(money) (line 317); that is the holder's own path and not this issue.

At the block, bigId is 3, smallId is 6, isPaused is false, and the contract holds 13.816435704142530176 ETH; bigRound(3) has 61 keys and a 1.8863733568 ETH jackpot. Round 3,6 ran in October 2018 and ended with no keys, winner or prize; round 3,5 had 7 keys, winKey 4 and winner 0x50c5e398267465dcbc19c512ed7ca8e345e35d67 with a 0.0026376 ETH prize. The game is dormant: no round is running and no holder has a prize pending at the block. The owner can call startGame on the current round. With smallId overridden to 5, lottery(0x50c5..., 1) from the service succeeds; with revert-only code at that winner it reverts. The owner can take the dev fee (devWithdraw, line 322), so the balance is mixed.

### Checks

- Header facts: this address alone, at block 26,663,900.
- lottery is onlyService; a caller other than the service reverts with "only service".
- Ruled out: withdraw pays msg.sender only (the player's own profit), not the round prize.
- Ruled out: another payout: the service can't name another winner (winKey and key range) and devWithdraw pays only devFee.
- Ruled out: no upgrade path (not a proxy, no DELEGATECALL, no upgrade selector).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: filed as a candidate under PQ-40.
- 2026-12-21: #4158: confirmed from the verified source and the state at block 26,663,900: lottery is the only path that pays a round's prize and jackpot, only the service sends it, and a winner whose code can't take the stipend stalls the round with both in the contract (the owner's ruling B on #3455, first leg); the dormancy now rests on a read of round 3,6.
