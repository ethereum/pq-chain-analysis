---
id: randomnumberconsumer-7404f9b6-stipend-locked-payout
format: 2
title: 'A betting game pays wins only by a transfer in the oracle''s callback'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the oracle''s callback pays a win, by transfer, and it runs once; a coded winner loses its win and its stake.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a"
  name: "RandomNumberConsumer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf8fb4a59846217eea1a15f5b776bf0b76b28ee67"
value:
  usd: 17
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: fn-11610c25
  bytecode: '0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a'
  has: '0x6311610c25'
  says: 'the function bet()'
  for: [what, evidence-1, justification]
- id: fn-94985ddd
  bytecode: '0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a'
  has: '0x6394985ddd'
  says: 'the oracle''s callback, rawFulfillRandomness'
  for: [what, evidence-1, justification]
- id: fn-3bed33ce
  bytecode: '0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a'
  has: '0x633bed33ce'
  says: 'the withdrawal withdrawEther(uint256)'
  for: [notes]
- id: push-plain
  call: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  data: '0x00000000'
  from: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  at: 13699100
  override:
    '0xf0d54349addcf704f77ae15b96510dea15cb7952':
      code: '0x36600557005b73f8fb4a59846217eea1a15f5b776bf0b76b28ee6731611fe0527f94985dddf36adc417d431f6db42233907f95c6123a1aa4a95a3ae505ee880996610000527f124e3e0200000000000000000000000000000000000000000000000000000000610020527f0000030800000000000000000000000000000000000000000000000000000000610040526000600061004460007f0000000000000000000000000000000000000000000000000000000000000000737404f9b6f6d95568060d7a9b8c5ea74f0765b49a5af161200052611fe05173f8fb4a59846217eea1a15f5b776bf0b76b28ee673103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000004693a86f4000'
  says: 'with the number 777, the callback pays the stored player 0.0000776 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  data: '0x00000000'
  from: '0xf0d54349addcf704f77ae15b96510dea15cb7952'
  at: 13699100
  override:
    '0xf0d54349addcf704f77ae15b96510dea15cb7952':
      code: '0x36600557005b73f8fb4a59846217eea1a15f5b776bf0b76b28ee6731611fe0527f94985dddf36adc417d431f6db42233907f95c6123a1aa4a95a3ae505ee880996610000527f124e3e0200000000000000000000000000000000000000000000000000000000610020527f0000030800000000000000000000000000000000000000000000000000000000610040526000600061004460007f0000000000000000000000000000000000000000000000000000000000000000737404f9b6f6d95568060d7a9b8c5ea74f0765b49a5af161200052611fe05173f8fb4a59846217eea1a15f5b776bf0b76b28ee673103612020526040612000f3'
    '0xf8fb4a59846217eea1a15f5b776bf0b76b28ee67':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args: ['0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a']
  is: 2001410000000000000
  says: 'the contract holds 2 LINK'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a']
  is: 1000000000000000
  says: 'the contract holds 0.001 ETH'
  for: [evidence-2, whose, notes]
- id: record
  source: '0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a'
  file: contracts/jogo2.sol
  line: 76
  has: 'listaJogadores[requestId1] = Game(gameId, 0, msg.value, payable (msg.sender) );'
  says: 'the payee is stored with its request'
  for: [what, evidence-1, whose]
- id: push
  source: '0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a'
  file: contracts/jogo2.sol
  line: 124
  has: 'listaJogadores[requestId].player.transfer(ganhou);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: withdraw
  source: '0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a'
  file: contracts/jogo2.sol
  line: 143
  has: 'admin.transfer(amount);'
  says: 'the admin withdraws the ETH with transfer'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e26-699c-76e3-beaf-c64f7d5f23fa, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source (lines 76, 124, 143) and push-plain/push-coded show the callback pays the stored player by transfer and fails once it has code; the admin can withdraw the ETH."
  claims: "63e8a8db27067b9f51700f20b9a6c3b75e7d79ea93872eb6c19579f7904e5699"
related: []
---

## What happens

Players of this game bet ETH, and Chainlink's callback draws a number and pays a win with transfer. If the player's account has code that can't take the 2,300-gas stipend, the callback fails and is not repeated. The win and the bet stay in the contract.

## Evidence

- [The callback](https://etherscan.io/address/0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a#code) can be sent only by Chainlink's coordinator and pays the player stored for the bet with a 2,300-gas transfer.
- [The contract](https://etherscan.io/address/0x7404f9b6f6d95568060d7a9b8c5ea74f0765b49a#code) holds 0.001 ETH from its one bet, and 2 LINK, enough for one more draw.

## Reviewer notes

### Mechanism

bet() (0x11610c25) asks Chainlink VRF v1 for a number and stores the player for that request (line 76). rawFulfillRandomness (0x94985ddd) turns the number into 1 to 998: 111 to 777 pay 2% to 8% of the pot, 888 pays all of it, and any other number with two equal digits pays 1%, paid with a CALL that carries the 2,300-gas stipend (line 124). The coordinator deletes the request first and ignores whether the callback succeeded, so a refused win is never paid.

The one bet, in block 13,699,090, drew 801 and lost. The simulation repeats its callback on the state before it (block 13,699,100) with the number 777. The admin 0xf8fb4a59 can withdraw the ETH with withdrawEther (0x3bed33ce, line 143). Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.001 ETH. The VRF v1 coordinator still answered in block 25,845,288. Dormant since November 2021.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before the real callback (block 13,699,100), from a stand-in at the coordinator's address and with the winning number 777: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim by the player in the verified source: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
