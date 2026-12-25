---
id: rafldexcryptocoins-v1-2-10dfbcfc-stipend-locked-payout
format: 2
title: 'A raffle winner whose code refuses the prize loses it to the next draw'
status: confirmed
severity: INFORMATIONAL
justification: 'The oracle''s callback pays the ETH prize by transfer; a coded winner makes it revert, and the redraw can pick another.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x10dfbcfc732467c4cb0e18c21f20f8db54efcab7"
  name: "RafldexCryptoCoins_V1_2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x10dfbcfc732467c4cb0e18c21f20f8db54efcab7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x92e825169ee5d5e7235b548b9fb0709767df23db"
value:
  usd: 2506
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep the account you enter raffles with free of code that can''t take 2,300 gas; pay prizes with call, or let winners claim.'
evidence_level: source
checks:
- id: record
  source: '0x10dfbcfc732467c4cb0e18c21f20f8db54efcab7'
  file: contracts/RafldexCryptoCoins.sol
  line: 630
  has: 'player: msg.sender,'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x10dfbcfc732467c4cb0e18c21f20f8db54efcab7'
  file: contracts/RafldexCryptoCoins.sol
  line: 1062
  has: 'payable(to).transfer(tokenAmount);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x18c12ee003ea96cb6cffdc025f5c4b7fe31552b7d78151fadd04ec1b68c7bab7'
  to: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  ok: true
  says: 'the real payout, in block 18,605,722'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  data: '0x00000000'
  from: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  at: 18605721
  override:
    '0xd13b46290f61db3e6638be2746e88f0c04ab883f':
      code: '0x36600557005b731ce99932fd278e00911814dc4bd403e1293d8ed231611fe0527faf198b9780669c08119feabc584750f30c95437c6fb3d5d3938390b47b4f673e610000527fb1a1f98eabbef34cdaf65298ae1b1ee7ffc77093e3ceb770a5b81ce73c8f20a1610020527ff0295172832860a4ddaaf5b18dfa4dfd115aa04ca0cc3cf7e8b7f854ddbb3f0c610040527ffef3a2c0bbf085f44c9a88ce4d74f5fac2a732ad873f4a050b4b39f1ade741fb610060527f2e81cfe90a4f92a9dccdb14166456301bff85df02b89898393dddf687f46c37f610080527fc808d357b13e7cc85d533f0b1ee61a8dff41af457fd61842efc67574085d564b6100a0527fca3aad23d8487452071907d75bf9cff2539f3dde6dc338f730b0c647b2c9d4726100c0527fa7d5cea1000000000000000000000000e7c2d1efda95452bef492cfc4714775c6100e0527fcd3f2eb26546e576a60e5d5e34c6ae94e842f6ae2de7d2e122601eebc61c3a6a610100527fa97788d75e55d3bb2cdefa015f23baf0f732115c5f50c98db93f6ffb1a1f2231610120527fcc12b9b0ef6749b60e7de66976126bbb93125c2bb0c4927e3d0645e2ec449320610140527f903ce8c1f903ee85eec16aa8ea9dc3dd4de1d18c3f9c7c4451544e8889f5fc50610160527ff2238a53923a9978cf61d2670802c2768f0429bcf9b05c23c7e899e3e75af1aa610180527fffbc0928000000000000000000000000000000000000000000000000000000006101a0527f011be696000000000000000000000000000000000000000000000000000000006101c0527f0000032a000000000000000000000000000000000000000000000000000000006101e0527f002625a000000000000000000000000000000000000000000000000000000000610200527f0000000100000000000000000000000010dfbcfc732467c4cb0e18c21f20f8db610220527f54efcab700000000000000000000000000000000000000000000000000000000610240526000600061024460007f000000000000000000000000000000000000000000000000000000000000000073271682deb8c4e0901d1a1550ad2e64d568e699095af161200052611fe051731ce99932fd278e00911814dc4bd403e1293d8ed23103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001a6c5de98458000'
  says: 'Chainlink''s callback pays the drawn winner 0.119 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  data: '0x00000000'
  from: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  at: 18605721
  override:
    '0xd13b46290f61db3e6638be2746e88f0c04ab883f':
      code: '0x36600557005b731ce99932fd278e00911814dc4bd403e1293d8ed231611fe0527faf198b9780669c08119feabc584750f30c95437c6fb3d5d3938390b47b4f673e610000527fb1a1f98eabbef34cdaf65298ae1b1ee7ffc77093e3ceb770a5b81ce73c8f20a1610020527ff0295172832860a4ddaaf5b18dfa4dfd115aa04ca0cc3cf7e8b7f854ddbb3f0c610040527ffef3a2c0bbf085f44c9a88ce4d74f5fac2a732ad873f4a050b4b39f1ade741fb610060527f2e81cfe90a4f92a9dccdb14166456301bff85df02b89898393dddf687f46c37f610080527fc808d357b13e7cc85d533f0b1ee61a8dff41af457fd61842efc67574085d564b6100a0527fca3aad23d8487452071907d75bf9cff2539f3dde6dc338f730b0c647b2c9d4726100c0527fa7d5cea1000000000000000000000000e7c2d1efda95452bef492cfc4714775c6100e0527fcd3f2eb26546e576a60e5d5e34c6ae94e842f6ae2de7d2e122601eebc61c3a6a610100527fa97788d75e55d3bb2cdefa015f23baf0f732115c5f50c98db93f6ffb1a1f2231610120527fcc12b9b0ef6749b60e7de66976126bbb93125c2bb0c4927e3d0645e2ec449320610140527f903ce8c1f903ee85eec16aa8ea9dc3dd4de1d18c3f9c7c4451544e8889f5fc50610160527ff2238a53923a9978cf61d2670802c2768f0429bcf9b05c23c7e899e3e75af1aa610180527fffbc0928000000000000000000000000000000000000000000000000000000006101a0527f011be696000000000000000000000000000000000000000000000000000000006101c0527f0000032a000000000000000000000000000000000000000000000000000000006101e0527f002625a000000000000000000000000000000000000000000000000000000000610200527f0000000100000000000000000000000010dfbcfc732467c4cb0e18c21f20f8db610220527f54efcab700000000000000000000000000000000000000000000000000000000610240526000600061024460007f000000000000000000000000000000000000000000000000000000000000000073271682deb8c4e0901d1a1550ad2e64d568e699095af161200052611fe051731ce99932fd278e00911814dc4bd403e1293d8ed23103612020526040612000f3'
    '0x1ce99932fd278e00911814dc4bd403e1293d8ed2':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: create
  call: '0x10dfbcfc732467c4cb0e18c21f20f8db54efcab7'
  fn: createEnabledSubscribers()(bool)
  is: true
  says: 'subscriber raffles are enabled'
  for: [evidence-2, notes]
- id: redraw
  call: '0x10dfbcfc732467c4cb0e18c21f20f8db54efcab7'
  fn: requestRandomWordsRetry(uint256)(uint256)
  args: [0]
  from: '0x2300ae69d7d1ea0457ad79e822422888e3ee3e87'
  reverts_with: '0x1f6a65b6'
  says: 'an operator''s redraw reaches the coordinator, which answers InvalidSubscription'
  for: [justification, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x10dfbcfc732467c4cb0e18c21f20f8db54efcab7']
  is: 1671100000000000000
  says: 'the contract holds 1.6711 ETH'
  for: [evidence-2, whose, notes]
- id: no-subscription
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getSubscription(uint64)(uint96,uint64,address,address[])
  args: [810]
  reverts: true
  says: 'subscription 810 no longer exists'
  for: [notes]
- id: set-sub
  source: '0x10dfbcfc732467c4cb0e18c21f20f8db54efcab7'
  file: contracts/RafldexCryptoCoins.sol
  line: 664
  has: 'function ChangeSubscriptionId(uint64 _id)'
  says: 'an operator can set a new subscription'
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
  note: "tools/verify_card.py, another model, from --prepare: push-plain/push-coded show the callback pays the drawn winner by transfer and pays nothing once it has code; subscription 810 is gone and an operator redraw reverts InvalidSubscription."
  claims: "843fddf12e17dc8a786f71b68f07f76e03ba875be8447ca8c50a2ac022a5ee2f"
related: []
---

## What happens

Rafldex runs raffles whose prize can be ETH. Chainlink's callback draws the winner and pays it with transfer. If the winner's account has code that can't take the 2,300-gas stipend, the draw reverts. An operator can ask for a new draw, and then another entrant can win the prize.

## Evidence

- [safeTransferFrom](https://etherscan.io/address/0x10dfbcfc732467c4cb0e18c21f20f8db54efcab7#code) pays ETH prizes with transfer, inside the callback that only Chainlink's coordinator can send.
- [The contract](https://etherscan.io/address/0x10dfbcfc732467c4cb0e18c21f20f8db54efcab7#code) holds 1.6711 ETH, and raffles can still be created. The replayed prize was paid in block 18,605,722.

## Reviewer notes

### Mechanism

buyEntry stores the entrant (line 630). After the end, an operator asks Chainlink VRF v2 for a number; the callback finds the winner and pays the prize, ETH by transfer (line 1062), then the creator with call. A refusal reverts it all, and requestRandomWordsRetry, only for operators, draws again with another number. cancelRaffle refunds every entrant with transfer in one loop, so one coded entrant blocks it for all; it works only before the end.

At the block: balance 1.6711 ETH. Dormant: subscription 810 no longer exists, so a draw needs an operator to set a new one with ChangeSubscriptionId (line 664; 0x2300ae69 is one). createEnabledSubscribers is true, so subscriber raffles can still be created. The VRF v2 coordinator still answers (its last fulfilment was in block 26,428,818).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 18,605,722), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none.
- Ruled out: another payment of the prize: it goes only to the drawn winner, or back to the creator when a raffle is cancelled.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
