---
id: contract-4865e85c-stipend-locked-payout
format: 2
title: 'TreasureChest pays investors only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay earlier investors by unchecked send; a coded one is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4865e85c72a27ca6c362da75ba6707c07464b953"
  name: TreasureChest
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4865e85c72a27ca6c362da75ba6707c07464b953#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6c8a7dba7c120f978758b24ffc5950216752412a"
value:
  usd: 250
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a listed investor''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0x4865e85c72a27ca6c362da75ba6707c07464b953'
  fn: enter()
  says: 'the code has enter(), the function that stores and pays'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x732400092fb7b2a016da577123d2dca9e2d400aed331611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f00000000000000000000000000000000000000000000000000b1a2bc2ec50000734865e85c72a27ca6c362da75ba6707c07464b9535af161200052611fe051732400092fb7b2a016da577123d2dca9e2d400aed33103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002aa1efb94e0000'
  says: 'a third party''s 0.05 ETH entry pays the first investor 0.012 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x732400092fb7b2a016da577123d2dca9e2d400aed331611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f00000000000000000000000000000000000000000000000000b1a2bc2ec50000734865e85c72a27ca6c362da75ba6707c07464b9535af161200052611fe051732400092fb7b2a016da577123d2dca9e2d400aed33103612020526040612000f3'
    '0x2400092fb7b2a016da577123d2dca9e2d400aed3':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: first
  call: '0x4865e85c72a27ca6c362da75ba6707c07464b953'
  fn: investors(uint256)(address,uint256)
  args: [0]
  is: ['0x2400092fb7b2a016da577123d2dca9e2d400aed3', 50000000000000000]
  says: 'the first investor put in 0.05 ETH'
  for: [evidence-2, notes]
- id: players
  call: '0x4865e85c72a27ca6c362da75ba6707c07464b953'
  fn: totalplayers()(uint256)
  is: 72
  says: '72 entries have been made'
  for: [evidence-2, notes]
- id: payee-code
  code: '0x2400092fb7b2a016da577123d2dca9e2d400aed3'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4865e85c72a27ca6c362da75ba6707c07464b953']
  is: 166940501333333376
  says: 'the contract holds 0.1669 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enter() pays earlier investors by unchecked send and lowers the pot either way; checks pass at block 26,660,000."
  claims: "3bc9c1304acdb5a4b5b94a774d37962e6a1ad31691dd5267f86bc4026e821cbe"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "47fd565339dfa71228ab26799c1af3b3752f49786195f2ed72791568de72f214"
related: []
---

## What happens

TreasureChest keeps a list of investors, and each new entry sends earlier ones 6% or 18% of what they put in, from the top of the list for as long as the pot lasts. An investor whose account has code that can't take the 2,300-gas stipend is passed over and its share stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x4865e85c72a27ca6c362da75ba6707c07464b953#code) adds the entrant to the list and pays earlier investors with an unchecked send in the later entrant's transaction, lowering the pot either way.
- [The contract](https://etherscan.io/address/0x4865e85c72a27ca6c362da75ba6707c07464b953#code) holds 0.1669 ETH for 72 entries, and any new entry of 0.05 ETH or more pays the first ones again.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) takes 0.05 ETH or more, stores msg.sender (line 64), sends the owner a fifteenth, and then walks the list from the first investor while the pot covers the next share, paying each by send (line 96). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the payout stays in the contract.

At the block: 72 entries; the first two are 0x2400092f's (no code), 0.05 ETH each. A 0.05 ETH entry pays it 0.012 ETH. Entry is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
