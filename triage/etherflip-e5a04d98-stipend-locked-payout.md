---
id: etherflip-e5a04d98-stipend-locked-payout
format: 2
title: EtherFlip's oracle pays a coded player only by a 2,300-gas transfer
status: candidate
severity: INFORMATIONAL
justification: The oracle callback is the only payout path and pays the stored player by transfer; coded receive code blocks it.
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df"
  name: "EtherFlip"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x165c74e3954817d007a2038bac8eaaed87c982fa"
value:
  usd: 1179751
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Replace the transfers with call in a new deployment; the oracle callback's 2,300-gas transfer blocks a coded player's payout.
evidence_level: onchain
sources:
- who: "skylenet:T-01a28f1f-7b1c-71f9-b11c-a24a16726d72, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- etherflip-e5a04d98-fixed-gas-recovery
checks:
- id: oracle-only
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1052
  has: if (msg.sender != oraclize_cbAddress()) throw;
  says: only the oracle's callback address runs the callback
  for:
  - what
  - evidence-1
  - justification
- id: callback
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1139
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) oraclizeAction {
  says: __callback carries the oracle-only modifier
  for:
  - what
  - evidence-1
  - justification
- id: stored-player
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1134
  has: playerAddress[queryId] = msg.sender;
  says: a bet stores the player's address by query id
  for:
  - what
  - whose
- id: refund-transfer
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1144
  has: playerAddress[_queryId].transfer(amount);
  says: the failed-proof branch refunds the bet by a 2,300-gas transfer
  for:
  - what
  - evidence-2
  - justification
  - action
- id: win-transfer
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1154
  has: playerAddress[_queryId].transfer((amount - oraclizeFee - eFee) * 2);
  says: a win pays the stored player by a 2,300-gas transfer
  for:
  - what
  - evidence-2
  - justification
  - action
- id: fallback-bet
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1128
  has: if (msg.value > maxBet || msg.value < minBet) throw;
  says: the fallback accepts bets between minBet and maxBet
  for:
  - what
  - notes
- id: owner-refund
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1207
  has: outboundAddress.transfer(amount);
  says: the owner's refundTransfer sends any amount of the balance, so the balance is mixed
  for:
  - whose
  - notes
- id: owner-mod
  source: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  file: EtherFlip.sol
  line: 1047
  has: if (msg.sender != owner) throw;
  says: owner functions require the owner address
  for:
  - notes
- id: owner
  call: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  fn: owner()(address)
  is: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  says: the owner is 0x165c74e3954817d007a2038bac8eaaed87c982fa
  for:
  - notes
- id: owner-eoa
  code: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: minbet
  call: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  fn: minBet()(uint256)
  is: 90000000000000000
  says: minBet is 0.09 ETH
  for:
  - notes
- id: maxbet
  call: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  fn: maxBet()(uint256)
  is: 5000000000000000000
  says: maxBet is 5 ETH
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  is: 753107637452335750807
  says: the contract holds 753.107637452 ETH
  for:
  - whose
  - what
  - notes
- id: callback-reverts
  call: '0xe5a04d98538231b0fab9aba60cd73ce4ff3039df'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - ''
  - '0x'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: __callback from another address reverts
  for:
  - what
  - evidence-3
  - justification
---

## What happens

EtherFlip takes bets and pays the winner or refunds the bet in the oracle callback, which sends the stored player ETH by transfer. A player whose account has code that cannot take the 2,300-gas stipend blocks the callback, and the bet stays in the contract.

## Evidence

- [__callback](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) pays the stored player with playerAddress[_queryId].transfer; only the oracle can call it.
- The [fallback](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) stores playerAddress[queryId] = msg.sender when a bet is placed; the callback pays that address.
- Called from another address, [__callback](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) reverts; the contract holds 753.11 ETH at the block.

## Reviewer notes

### Mechanism

EtherFlip is a coin-flip game using Oraclize. The payable fallback (EtherFlip.sol lines 1126-1137) accepts a bet between minBet and maxBet (line 1128), creates a random query and stores playerAddress[queryId] = msg.sender (line 1134) and playerAmount[queryId] = msg.value (line 1135). __callback (lines 1139-1185) is public with oraclizeAction (lines 1051-1054: it reverts unless msg.sender == oraclize_cbAddress()). On a failed proof it refunds playerAddress[_queryId].transfer(amount) (line 1144); on a valid result it pays playerAddress[_queryId].transfer((amount - oraclizeFee - eFee) * 2) when the result wins (line 1154). The player has no function to withdraw a bet or win; refundTransfer (lines 1206-1208) and walletSend (lines 1210-1213) are ownerAction (lines 1046-1049). The callback is sent by the oracle, not the player, and the oracle does not lose by its failure beyond gas. The stored player's account is cold in that transaction; a proxy wallet fails because the implementation access costs more than 2,300 gas, and receive code that writes storage, forwards value or reverts fails even warm. The contract is not upgradeable.

At the block, owner() is 0x165c74e3954817d007a2038bac8eaaed87c982fa (an EOA with nonce 228), minBet is 0.09 ETH, maxBet is 5 ETH, callbackGas is 250000, and the contract holds 753.107637452 ETH. __callback called from 0x000000000000000000000000000000000000beef reverts. The balance is mixed: the owner's refundTransfer can send any amount (line 1207), while players' bets and wins are paid from it.

The existing card etherflip-e5a04d98-fixed-gas-recovery covers the fixed 3,000-gas recovery under PQ-14; this card covers the 2,300-gas transfer to the stored player under PQ-40.

### Checks

- Header facts: this address alone, at block 26,663,900.
- The fallback stores msg.sender as the player for each query; __callback is oracle-only and pays that stored address by transfer.
- The contract holds 753.107637452 ETH; minBet 0.09 ETH, maxBet 5 ETH; the owner is an EOA with nonce 228.
- Ruled out: the player has no function to withdraw a bet or win; refundTransfer and walletSend are owner-only.
- Ruled out: no upgrade path (not a proxy, no DELEGATECALL, no upgrade selector).
- Ruled out: the oracle's callback cannot pay a different address; it pays playerAddress[_queryId].

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: filed as a candidate under PQ-40.
