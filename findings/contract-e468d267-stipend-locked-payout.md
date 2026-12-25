---
id: contract-e468d267-stipend-locked-payout
format: 2
title: 'Etheria returns offers by unchecked sends that drop a coded offerer''s ETH'
status: confirmed
severity: INFORMATIONAL
justification: 'Owner or offerer calls return offers by unchecked send; a coded offerer''s ETH stays and its offer is deleted.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe468d26721b703d224d05563cb64746a7a40e1f4"
  name: Etheria
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe468d26721b703d224d05563cb64746a7a40e1f4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 165
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Retract an open offer before your account takes code that can''t take 2,300 gas; a failed return is not recorded.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0xe468d26721b703d224d05563cb64746a7a40e1f4'
  fn: rejectOffer(uint8,uint8,uint8)
  says: 'the code has rejectOffer(uint8,uint8,uint8), the function that returns an offer'
  for: [what, evidence-1, justification, action]
- id: accept
  selector: '0xe468d26721b703d224d05563cb64746a7a40e1f4'
  fn: acceptOffer(uint8,uint8,uint8)
  says: 'the code has acceptOffer(uint8,uint8,uint8), which returns the offers it does not take'
  for: [what, notes]
- id: retract
  selector: '0xe468d26721b703d224d05563cb64746a7a40e1f4'
  fn: retractOffer(uint8,uint8)
  says: 'the code has retractOffer(uint8,uint8), the offerer''s own return'
  for: [what, evidence-1, notes]
- id: push-plain
  call: '0xb324459dacd18d463f20ba4fa7e10432f59d4043'
  data: '0x00000000'
  from: '0xb324459dacd18d463f20ba4fa7e10432f59d4043'
  override:
    '0xb324459dacd18d463f20ba4fa7e10432f59d4043':
      code: '0x3415600657005b731b086af7e34b3fd9e989e732a171adcd0fc3269431611fe0527fa713081c00000000000000000000000000000000000000000000000000000000610000527f0000000400000000000000000000000000000000000000000000000000000000610020527f0000000500000000000000000000000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060526000600061006460007f000000000000000000000000000000000000000000000000000000000000000073e468d26721b703d224d05563cb64746a7a40e1f45af161200052611fe051731b086af7e34b3fd9e989e732a171adcd0fc326943103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'the tile owner''s rejectOffer returns the offerer''s 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xb324459dacd18d463f20ba4fa7e10432f59d4043'
  data: '0x00000000'
  from: '0xb324459dacd18d463f20ba4fa7e10432f59d4043'
  override:
    '0xb324459dacd18d463f20ba4fa7e10432f59d4043':
      code: '0x3415600657005b731b086af7e34b3fd9e989e732a171adcd0fc3269431611fe0527fa713081c00000000000000000000000000000000000000000000000000000000610000527f0000000400000000000000000000000000000000000000000000000000000000610020527f0000000500000000000000000000000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060526000600061006460007f000000000000000000000000000000000000000000000000000000000000000073e468d26721b703d224d05563cb64746a7a40e1f45af161200052611fe051731b086af7e34b3fd9e989e732a171adcd0fc326943103612020526040612000f3'
    '0x1b086af7e34b3fd9e989e732a171adcd0fc32694':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: retract-plain
  call: '0x1b086af7e34b3fd9e989e732a171adcd0fc32694'
  data: '0x00000000'
  from: '0x1b086af7e34b3fd9e989e732a171adcd0fc32694'
  override:
    '0x1b086af7e34b3fd9e989e732a171adcd0fc32694':
      code: '0x3415600657005b731b086af7e34b3fd9e989e732a171adcd0fc3269431611fe0527fedffcd5700000000000000000000000000000000000000000000000000000000610000527f0000000400000000000000000000000000000000000000000000000000000000610020527f0000000500000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073e468d26721b703d224d05563cb64746a7a40e1f45af161200052611fe051731b086af7e34b3fd9e989e732a171adcd0fc326943103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'the offerer''s own retractOffer returns its 0.01 ETH'
  for: [what, evidence-1, justification, action, notes]
- id: offerer-code
  code: '0x1b086af7e34b3fd9e989e732a171adcd0fc32694'
  is: delegation
  says: 'that account has an EIP-7702 delegation at the block'
  for: [notes]
- id: tile-owner
  call: '0xe468d26721b703d224d05563cb64746a7a40e1f4'
  fn: getOwner(uint8,uint8)(address)
  args: [4, 5]
  is: '0xb324459dacd18d463f20ba4fa7e10432f59d4043'
  says: 'tile (4, 5) belongs to 0xb324459d'
  for: [evidence-2, notes]
- id: offerers
  call: '0xe468d26721b703d224d05563cb64746a7a40e1f4'
  fn: getOfferers(uint8,uint8)(address[])
  args: [4, 5]
  is: ['0x1b086af7e34b3fd9e989e732a171adcd0fc32694']
  says: 'its one offerer is 0x1b086af7'
  for: [evidence-2, notes]
- id: offers
  call: '0xe468d26721b703d224d05563cb64746a7a40e1f4'
  fn: getOffers(uint8,uint8)(uint256[])
  args: [4, 5]
  is: [10000000000000000]
  says: 'the offer is 0.01 ETH'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe468d26721b703d224d05563cb64746a7a40e1f4']
  is: 110000000000000001
  says: 'the contract holds 0.11 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rejectOffer and retractOffer return offers by unchecked send; push pays 0.01 ETH, coded offerer gets nothing; acceptOffer and retractOffer selectors present; one 0.01 ETH offer open, 0.11 ETH held."
  claims: "2f677189eed049d56c200f41799526a89c40c123ac345cc56572a0c6c19f7bf3"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "71fa9e3629f89ef45d6530bdcabd165ad9df89920c3458967d7d245264e3cd4a"
related: []
---

## What happens

Etheria is a map of tiles that players trade. An offer's ETH waits until the tile's owner accepts or rejects it, or the offerer retracts it, and the call returns it with send. If the offerer's account has code that can't take the 2,300-gas stipend, the offer is deleted and the ETH stays.

## Evidence

- [rejectOffer and retractOffer](https://etherscan.io/address/0xe468d26721b703d224d05563cb64746a7a40e1f4#code) return an offer with an unchecked send and delete it either way.
- [The contract](https://etherscan.io/address/0xe468d26721b703d224d05563cb64746a7a40e1f4#code) holds 0.11 ETH and is in use. Tile (4, 5) has an open offer of 0.01 ETH from 0x1b086af7, which its owner can reject.

## Reviewer notes

### Mechanism

Etherscan's verified source: makeOffer stores msg.sender and its ETH in the tile's offer list (line 363). rejectOffer, only for the tile's owner, returns one offer through removeOffer (line 418); acceptOffer returns all the offers it doesn't take. Neither checks the result, and the list is cleared afterwards, so the contract keeps no record of the debt.

An offerer can take its own offer back with retractOffer while it is open, through the same send; a tile owner can act first.

At the block: balance 0.11 ETH; tile (4, 5) belongs to 0xb324459d and has one offer, 0.01 ETH from 0x1b086af7 (an EIP-7702 delegation).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: an owner rescue: the creator receives fees alone, and no function withdraws the ETH.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 2 accounts are owed or hold value; at 26,699,774, 1 has an EIP-7702 delegation: 0x1b086af7e34b3fd9e989e732a171adcd0fc32694.
