---
id: ourgalaxypioneer-56a51f5c-previous-holder-payment
format: 2
title: 'Each mint pays the previous minter, so a coded minter stops the sale'
status: confirmed
severity: INFORMATIONAL
justification: 'A mint pays the last minter by transfer; once that account refuses it, nobody can mint.'
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x56a51f5cb707f1845b3d9a2d996663992fadc8cb"
  name: "OurGalaxyPioneer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x56a51f5cb707f1845b3d9a2d996663992fadc8cb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe39b3e7190be6f2e46b120a5ac49ab81412689a0"
value:
  usd: 102
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Credit the previous minter for a later withdrawal in a new deployment; this one can''t change how it pays.'
evidence_level: source
checks:
- id: entry
  selector: '0x56a51f5cb707f1845b3d9a2d996663992fadc8cb'
  fn: mint(uint256)
  says: 'the code has mint(uint256)'
  for: [what, evidence-1]
- id: src-pay
  source: '0x56a51f5cb707f1845b3d9a2d996663992fadc8cb'
  file: OurGalaxyPioneer.sol
  line: 1210
  has: 'payable(previousOwnerAddress).transfer(amount);'
  says: 'mint pays the stored previous minter with transfer'
  for: [what, evidence-1, justification]
- id: src-set
  source: '0x56a51f5cb707f1845b3d9a2d996663992fadc8cb'
  file: OurGalaxyPioneer.sol
  line: 1211
  has: 'previousOwnerAddress = msg.sender;'
  says: 'then stores the caller as the previous minter'
  for: [what, evidence-1, justification]
- id: holder
  call: '0x56a51f5cb707f1845b3d9a2d996663992fadc8cb'
  fn: checkPreviousOwnerAddress()(address)
  is: '0xcb8e4a1813cefdb7db4a7d7a51183a946f509359'
  says: 'the previous minter at the block is 0xcb8e4a18'
  for: [evidence-2, notes]
- id: holder-code
  code: '0xcb8e4a1813cefdb7db4a7d7a51183a946f509359'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: paused
  call: '0x56a51f5cb707f1845b3d9a2d996663992fadc8cb'
  fn: paused()(bool)
  is: false
  says: 'minting is not paused'
  for: [what, notes]
- id: supply
  call: '0x56a51f5cb707f1845b3d9a2d996663992fadc8cb'
  fn: totalSupply()(uint256)
  is: 13
  says: '13 tokens are minted'
  for: [notes]
- id: cost
  call: '0x56a51f5cb707f1845b3d9a2d996663992fadc8cb'
  fn: cost()(uint256)
  is: 14000000000000000
  says: 'a mint costs 0.014 ETH'
  for: [evidence-2, notes]
- id: owner
  call: '0x56a51f5cb707f1845b3d9a2d996663992fadc8cb'
  fn: owner()(address)
  is: '0xe39b3e7190be6f2e46b120a5ac49ab81412689a0'
  says: 'the owner is 0xe39b3e71'
  for: [notes]
- id: withdraw
  source: '0x56a51f5cb707f1845b3d9a2d996663992fadc8cb'
  file: OurGalaxyPioneer.sol
  line: 1305
  has: 'function withdraw() public onlyOwner {'
  says: 'the owner withdraws what the sale holds'
  for: [whose, notes]
- id: real-mint
  tx: '0x90adde6d21aa131fe82995cf9478fe643533d4d8ed950fef98e522d6f17d80ac'
  to: '0x56a51f5cb707f1845b3d9a2d996663992fadc8cb'
  ok: true
  says: 'the last mint that paid a previous minter, in block 17,294,836'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73cb8e4a1813cefdb7db4a7d7a51183a946f50935931611fe0527fa0712d68000000000000000000000000000000000000000000000000000000006000527f000000010000000000000000000000000000000000000000000000000000000060205260006000602460006631bced02db00007356a51f5cb707f1845b3d9a2d996663992fadc8cb5af161200052611fe05173cb8e4a1813cefdb7db4a7d7a51183a946f5093593103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000c6f3b40b6c000'
  says: 'at the block a mint that pays 0.014 ETH succeeds and pays the current holder 0.0035 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73cb8e4a1813cefdb7db4a7d7a51183a946f50935931611fe0527fa0712d68000000000000000000000000000000000000000000000000000000006000527f000000010000000000000000000000000000000000000000000000000000000060205260006000602460006631bced02db00007356a51f5cb707f1845b3d9a2d996663992fadc8cb5af161200052611fe05173cb8e4a1813cefdb7db4a7d7a51183a946f5093593103612020526040612000f3'
    '0xcb8e4a1813cefdb7db4a7d7a51183a946f509359':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0xcb8e4a1813cefdb7db4a7d7a51183a946f509359'
  data: '0x00000000'
  from: '0xcb8e4a1813cefdb7db4a7d7a51183a946f509359'
  at: 17294835
  override:
    '0xcb8e4a1813cefdb7db4a7d7a51183a946f509359':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73189f18bb7df9e8c5db564e5feb1d76e1de30a21131611fe0527fa0712d68000000000000000000000000000000000000000000000000000000006000527f00000001000000000000000000000000000000000000000000000000000000006020526000600060246000662e2f6e5e1480007356a51f5cb707f1845b3d9a2d996663992fadc8cb5af161200052611fe05173189f18bb7df9e8c5db564e5feb1d76e1de30a2113103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000b8bdb97852000'
  says: 'the real takeover of block 17,294,836, sent again on the state before it, succeeds and pays the previous holder 0.00325 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0xcb8e4a1813cefdb7db4a7d7a51183a946f509359'
  data: '0x00000000'
  from: '0xcb8e4a1813cefdb7db4a7d7a51183a946f509359'
  at: 17294835
  override:
    '0xcb8e4a1813cefdb7db4a7d7a51183a946f509359':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73189f18bb7df9e8c5db564e5feb1d76e1de30a21131611fe0527fa0712d68000000000000000000000000000000000000000000000000000000006000527f00000001000000000000000000000000000000000000000000000000000000006020526000600060246000662e2f6e5e1480007356a51f5cb707f1845b3d9a2d996663992fadc8cb5af161200052611fe05173189f18bb7df9e8c5db564e5feb1d76e1de30a2113103612020526040612000f3'
    '0x189f18bb7df9e8c5db564e5feb1d76e1de30a211':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same takeover with code at the previous holder that needs more than 2,300 gas fails'
  for: [evidence-2, notes]
sources:
- who: "skylenet:T-01a2a502-fdf1-75b6-903a-d02b474e4f69, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I sent the takeover again from a plain account: it passes at the block and reverts with code at the holder that needs over 2,300 gas; the source lines show who is paid and stored"
  claims: "e1cbe12c2e63165513586f3a0283abb8b4d4c4dabc127292d6a3ccb9e6cc1621"
related: []
---

## What happens

OurGalaxyPioneer sells NFTs. Each mint sends a quarter of its price to the previous minter with transfer and records the caller in its place. Once that account has code that can't take the 2,300-gas stipend, every mint reverts and the sale stops until its code changes.

## Evidence

- [mint](https://etherscan.io/address/0x56a51f5cb707f1845b3d9a2d996663992fadc8cb#code) pays the stored previous minter with transfer, then stores the caller as the next one; a refused payment reverts the mint.
- [The sale](https://etherscan.io/address/0x56a51f5cb707f1845b3d9a2d996663992fadc8cb#code) is open at the block: a 0.014 ETH mint pays 0xcb8e4a18 0.0035 ETH, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

mint(1) checks the amount and the supply (mintCompliance), that the sale is not paused and that msg.value covers cost; raises cost by 0.001 ETH; mints; sends 25% of msg.value to previousOwnerAddress with transfer (line 1210); then sets previousOwnerAddress to msg.sender (line 1211). A failed transfer reverts the whole mint, the buyer's payment included, so nothing is lost; the next minters are shut out. The previous minter can't give the position up: only a new mint replaces it. The owner's mintForAddress doesn't change it, and setPaused only stops minting. No upgrade path.

At the block: 13 of 3,844 tokens minted, not paused, cost 0.014 ETH, previous minter 0xcb8e4a18 (no code). The contract's ETH is sale proceeds the owner withdraws.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the mint with its price and reports whether it succeeded and what the previous minter gained: at the block, and the real mint of block 17,294,836 on the state before it. Each succeeds and pays the previous minter, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the minter withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who sent the takeover again from a plain account at the block, with and without code at the holder.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0xcb8e4a1813cefdb7db4a7d7a51183a946f509359; none has code at 26,699,774.
