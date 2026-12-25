---
id: findtherabbit-2e949438-entry-by-own-signature-only
format: 2
title: Players whose accounts take real code cannot enter a game here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for an opponent with real code; the other player sends and loses the game, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  name: FindTheRabbit
  code: verified
  code_url: https://etherscan.io/address/0x2e9494387868eb9ec6997b711d655de82f53713f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x676a49f1a1582b85a941a7a16fc008ae9987e89e'
value:
  usd: 6
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell players to finish or cancel games before moving accounts to real code, or accept ERC-1271 signatures.
evidence_level: source
checks:
- id: recover
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  line: 179
  has: return ecrecover(digest, uint8(v), r, s);
  says: the signature is recovered with ecrecover and all remaining gas
  for:
  - evidence-1
  - what
- id: accept-message
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 197
  - 205
  has: playerAddress = _recoverAddress(messageHash, signature);
  says: the recovered address signs the EIP-712 AcceptGame message over the bet, roles, opponent and both hashes
  for:
  - evidence-1
  - what
- id: entry-public
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 756
  - 766
  has: public payable
  says: createGame is public and payable and requires a bet of at least minBet
  for:
  - justification
  - what
  - whose
- id: opponent-sig
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 768
  - 775
  has: '_isHost ? _joinSignature : _hostSignature);'
  says: createGame recovers the opponent from the signature of the player who is not the caller
  for:
  - evidence-1
  - justification
  - what
- id: record
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 1253
  - 1254
  has: 'host: _isHost ? msg.sender : address(uint160(_opponent)),'
  says: the caller is stored as one participant and the recovered opponent as the other
  for:
  - evidence-1
  - justification
  - what
- id: second-check
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 787
  - 790
  has: require(game.host == opponent, "invalid host signature");
  says: the second call recovers the first player's signature and requires it to equal the stored host or join
  for:
  - notes
- id: no-1271
  bytecode: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-2
- id: win-recheck
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 825
  - 841
  has: require(host == game.host && join == game.join, "invalid reveals");
  says: win re-recovers both players' signatures and requires both to equal the stored participants
  for:
  - action
- id: secret-caller
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 1102
  - 1110
  has: require(msg.sender == player, "the received address does not match with msg.sender");
  says: isSecretDataValid requires the recovered signer to be the caller
  for:
  - notes
- id: dispute-timeout
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 945
  - 955
  has: winner = dispute.disputeOpener;
  says: closeDisputeOnTimeout pays the dispute opener after the dispute timer
  for:
  - notes
- id: cancel
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 962
  - 974
  has: recipient.transfer(game.bet);
  says: cancelGame returns an open game's bet to the participant by a direct call
  for:
  - action
- id: claim
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 731
  - 736
  has: function claimTokens(address _token) public onlyOwner {
  says: claimTokens is owner-only and sweeps ERC-20 tokens to the owner
  for:
  - notes
- id: payout
  source: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  file: FindTheRabbit.sol
  lines:
  - 1234
  - 1236
  has: _winner.transfer(winnerStake);
  says: winnings go to the winner and the commission to the team wallet
  for:
  - whose
- id: owner
  call: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  fn: owner()(address)
  is: '0x676a49f1a1582b85a941a7a16fc008ae9987e89e'
  says: owner() returns the multisig wallet 0x676a49f1a1582b85a941a7a16fc008ae9987e89e at the block
  for:
  - notes
- id: owner-code
  code: '0x676a49f1a1582b85a941a7a16fc008ae9987e89e'
  is: contract
  bytes: 5726
  says: the owner account is a contract at the block
  for:
  - notes
- id: owner-required
  call: '0x676a49f1a1582b85a941a7a16fc008ae9987e89e'
  fn: required()(uint256)
  is: 2
  says: the owner wallet requires 2 confirmations
  for:
  - notes
- id: owner-owners
  call: '0x676a49f1a1582b85a941a7a16fc008ae9987e89e'
  fn: getOwners()(address[])
  is:
  - '0x955f81886c9e2f12906384f5bf3f0b2dc0d7bcf6'
  - '0xa53a30a6f755900fc20c7c68160c78d7bc46482b'
  says: the owner wallet has two owner accounts
  for:
  - notes
- id: no-proxy
  storage: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - notes
- id: minbet
  call: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  fn: minBet()(uint256)
  is: '10000000000000000'
  says: the minimum bet is 0.01 ETH at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2e9494387868eb9ec6997b711d655de82f53713f'
  is: '3600000000000000'
  says: the contract holds 0.0036 ETH at the block
  for:
  - evidence-2
  - whose
- id: create-call
  call: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  fn: createGame(bool,bytes32,bytes32,bytes,bytes)
  args:
  - false
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: must be greater than the minimum value
  says: a call to createGame from an unrelated sender reaches the minimum-bet check
  for:
  - justification
  - what
- id: claim-gate
  call: '0x2e9494387868eb9ec6997b711d655de82f53713f'
  fn: claimTokens(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: not owner
  says: 'claimTokens is owner-only: an unrelated sender reverts not owner'
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e949438, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch: FindTheRabbit''s createGame
    recovers the opponent from the other player''s EIP-712 signature and stores it as a participant; the opponent
    (the signer) is never the sender of createGame and cannot vouch in that transaction, so a player whose account
    takes real code can no longer be entered into games (liveness). The contract holds 0.0036 ETH (users'' bets),
    has no ERC-1271 path and no upgrade path; the owner is a 2-of-2 multisig. Author and refuter agree; no reader
    correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: createGame recovers the opponent from the other player's EIP-712 signature and requires the recovered opponent to match the stored participant; the signer is never the sender and cannot vouch, so unfixed no-vouch fits; no other card covers this contract."
  claims: "5c3fd666d9c79b496cf79758bb88f0b74ac1f2ffe288882e7f94c1608f44ca86"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the other player sends the call and loses the game when the opponent's signature fails, so it calls the opponent's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The other player sends the call and loses the game if the opponent's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "950ff7cf25e785b996ffc0d14fc36e32abde6c65313229b2353b383cb2ee05c6"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: opponent-sig and record show the caller plays the other player and loses the game when the opponent's signature fails: covered"
  claims: "950ff7cf25e785b996ffc0d14fc36e32abde6c65313229b2353b383cb2ee05c6"
related: []
---

## What happens

createGame takes a bet and the opponent's ECDSA signature; the recovered opponent becomes the other participant. The other player sends the call and loses the game if that signature fails, so it can call the opponent's wallet first, which vouches.

## Evidence

- The [verified code](https://etherscan.io/address/0x2e9494387868eb9ec6997b711d655de82f53713f#code) recovers the opponent from the other player's EIP-712 signature in createGame and records it as the game's participant.
- The [contract](https://etherscan.io/address/0x2e9494387868eb9ec6997b711d655de82f53713f) holds 0.0036 ETH at the block; no ERC-1271 selector is in its runtime code.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

createGame (FindTheRabbit.sol 756-796) is public payable, requires msg.value >= minBet (766) and takes two signatures. gameId = keccak256(hostSignature, joinSignature) (767); it recovers the opponent (768-775) from _isHost ? _joinSignature : _hostSignature, the non-caller's signature: _getSignerAddress (185-206) hashes the AcceptGame message (bet, isHost, opponentAddress=msg.sender, both hashes); _recoverAddress (157-180) prefixes DOMAIN_SEPARATOR and calls ecrecover with all gas (179). require(opponent != msg.sender) (775). _recordGameInfo (1243-1262) stores the caller as host or join and the opponent as the other participant (1253-1254); the second call requires it to equal the stored host or join (785, 789) and sets Filled (793). No ERC-1271 selector is in the runtime code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so an opponent with real code recovers as address(0): the first call stores a zero opponent, the second reverts. The other player sends the call and loses the game when the opponent's signature fails, so it can call the opponent's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code; _recoverAddress calls ecrecover directly (179).
- Ruled out: Fixed gas (PQ-14): ecrecover is called with all gas (179); no replay is listed for this contract.
- Ruled out: Stored signer (PQ-17): the recovered address is compared with the stored participants (785, 789, 841) or the caller (1110), not an operator key.
- Ruled out: Re-checked signature (PQ-15): win re-recovers both signatures, but the other player can openDispute and closeDisputeOnTimeout to take the pot; the migrating signer loses.
- Ruled out: Direct path (PQ-19): cancelGame (962-977) refunds an open game's bet by a direct call; no direct call fills or claims a filled game's pot.
- Ruled out: Admin fix: the owner is a 2-of-2 multisig; it sets timers, minBet, percentages and teamWallet and sweeps ERC-20 tokens (claimTokens 731-736); no upgradeTo selector or EIP-1967 slot.
- Ruled out: Path open: no pause or stop exists; createGame is public and payable and minBet is 0.01 ETH.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
