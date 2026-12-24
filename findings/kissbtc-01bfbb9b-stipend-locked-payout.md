---
id: kissbtc-01bfbb9b-stipend-locked-payout
format: 2
title: "KissBTC pays token sellers only by a send its oracle makes"
status: confirmed
severity: INFORMATIONAL
justification: "Tokens are burned first, then the oracle pays by unchecked send; a coded seller gets nothing. Dormant until re-listed."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x01bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b20"
  name: "KissBTC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x01bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b20#code
  proxy_of:
  copies: 3
  family: '0xf74b3dcc495ae39832e5c72457c110763c7dc8e0a565361c0b6bde673ec3f9aa'
  upgradeable: "no"
  admin: "0x21aad1d057cdb50e1168f18a793c954e30d654c9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Sellers: keep the selling account free of code that can't take 2,300 gas. The contract can't be changed."
evidence_level: source
checks:
- id: push-plain
  call: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  data: '0x00000000'
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x3661000657005b6000600060006000670de0b6b3a76400006000355af160005260206000f3'
    '0x01bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b20':
      stateDiff:
        '0x92e85d02570a8092d09a6e3a57665bc3815a2699a4074001bf1ccabf660f5a36': '0x27dc297eb9f378b00d25e24b19084a7ecbcf3e6c2f1c12a8097c4a139607c287'
        '0x92e85d02570a8092d09a6e3a57665bc3815a2699a4074001bf1ccabf660f5a37': '0x0000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d00'
        '0x92e85d02570a8092d09a6e3a57665bc3815a2699a4074001bf1ccabf660f5a38': '0x00000000000000000000000000000000000000000000000000000000000f4240'
        '0x92e85d02570a8092d09a6e3a57665bc3815a2699a4074001bf1ccabf660f5a3a': '0x0000000000000000000000000000000000000000000000000000000069430580'
        '0x39a8ca4004dfd53ff400d4475473d2fa27328a7f44f756dced7c9b723b6b98b9': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000002'
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0xda28fc5fdbedeb34d50fa9dd6621490069dc71e48f7348fc044c999605d6f3e8': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x000042425e06b0b1e8e20a811c91d6864608324b':
      code: '0x341561000757005b7301bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b206000526020611fc06020600060006f219ab540356cbb839cbe05303d7705fa5af1612000527f27dc297e27dc297eb9f378b00d25e24b19084a7ecbcf3e6c2f1c12a8097c4a136000527f9607c287000000000000000000000000000000000000000000000000000000006020527c40000000000000000000000000000000000000000000000000000000006040527c06302e3031303600000000000000000000000000000000000000000000606052600060805273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc06084600060007301bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b205af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000d179dde9dea6a43'
  says: with the callback account listed again, 1 ETH in and one sale stored, the callback pays the seller 0.9434 ETH
  for:
  - what
  - evidence-1
  - justification
  - action
- id: push-coded
  call: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  data: '0x00000000'
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x3661000657005b6000600060006000670de0b6b3a76400006000355af160005260206000f3'
    '0x01bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b20':
      stateDiff:
        '0x92e85d02570a8092d09a6e3a57665bc3815a2699a4074001bf1ccabf660f5a36': '0x27dc297eb9f378b00d25e24b19084a7ecbcf3e6c2f1c12a8097c4a139607c287'
        '0x92e85d02570a8092d09a6e3a57665bc3815a2699a4074001bf1ccabf660f5a37': '0x0000000000000000000000491bb449745c12b4f73bdc088ec7089f8605db0d00'
        '0x92e85d02570a8092d09a6e3a57665bc3815a2699a4074001bf1ccabf660f5a38': '0x00000000000000000000000000000000000000000000000000000000000f4240'
        '0x92e85d02570a8092d09a6e3a57665bc3815a2699a4074001bf1ccabf660f5a3a': '0x0000000000000000000000000000000000000000000000000000000069430580'
        '0x39a8ca4004dfd53ff400d4475473d2fa27328a7f44f756dced7c9b723b6b98b9': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000002'
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0xda28fc5fdbedeb34d50fa9dd6621490069dc71e48f7348fc044c999605d6f3e8': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x000042425e06b0b1e8e20a811c91d6864608324b':
      code: '0x341561000757005b7301bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b206000526020611fc06020600060006f219ab540356cbb839cbe05303d7705fa5af1612000527f27dc297e27dc297eb9f378b00d25e24b19084a7ecbcf3e6c2f1c12a8097c4a136000527f9607c287000000000000000000000000000000000000000000000000000000006020527c40000000000000000000000000000000000000000000000000000000006040527c06302e3031303600000000000000000000000000000000000000000000606052600060805273491bb449745c12b4f73bdc088ec7089f8605db0d31611fe0526020611fc06084600060007301bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b205af161200052611fe05173491bb449745c12b4f73bdc088ec7089f8605db0d3103612020526040612000f3'
    '0x491bb449745c12b4f73bdc088ec7089f8605db0d':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same once that account has code that needs more than 2,300 gas: nothing reaches it'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: still-open
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x341561000757005b7fd24ddcfe0000000000000000000000000000000000000000000000000000000060005260206120006004600067016345785d8a00007301bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b205af1507f61b8ce8c0000000000000000000000000000000000000000000000000000000060005260206120206004600060007301bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b205af1506040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002'
  says: 'a 0.1 ETH purchase is accepted: the next task number goes from 1 to 2'
  for:
  - what
  - evidence-2
  - notes
- id: supply
  call: '0x01bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b20'
  fn: totalSupply()(uint256)
  is: 0
  says: no token is outstanding
  for:
  - evidence-2
  - notes
- id: next
  call: '0x01bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b20'
  fn: nextId()(uint256)
  is: 1
  says: no purchase or sale has been made
  for:
  - evidence-2
  - notes
- id: unlisted
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0xda28fc5fdbedeb34d50fa9dd6621490069dc71e48f7348fc044c999605d6f3e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the oracle's connector does not list callback account 0x00004242 now
  for:
  - what
  - justification
  - notes
- id: relist
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  data: '0x627fd3bb000000000000000000000000000042425e06b0b1e8e20a811c91d6864608324b0100000000000000000000000000000000000000000000000000000000000000'
  from: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: 0x
  says: the admin's call to list that account again succeeds
  for:
  - notes
- id: admin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35fe1bc
  for:
  - notes
- id: admin-code
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b20'
  is: 0
  says: the contract holds nothing
  for:
  - evidence-2
  - notes
- id: same-code
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x736777c314b412f0196aca852632969f63e79713403f7301bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b203f1460005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: its code hash equals that of 0x6777c314, whose card is confirmed
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a441-e0b1-73cb-98cd-e58d8befd9de, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks show it empty but accepting a 0.1 ETH purchase, the callback account unlisted yet relistable by its admin, and the callback paying 0.9434 ETH by send while a coded seller gets nothing; the code hash matches the confirmed card's."
  claims: "30a6aa7d027dbc99c1062738722caed80b17d866ead96c1bb8878be4e0736286"
related: []
---

## What happens

This unused KissBTC still takes ETH for its token. A sale burns the tokens at once, and the oracle's callback later pays the seller with send. If the seller's account has code that can't take the 2,300-gas stipend, it gets nothing. The callback account of its oracle is unlisted now.

## Evidence

- [__callback](https://etherscan.io/address/0x01bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b20#code) accepts only the oracle's callback account, pays the stored seller with an unchecked send, then deletes the sale.
- [The contract](https://etherscan.io/address/0x01bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b20#code) holds nothing at the block and has no token outstanding, but it still accepts a purchase.

## Reviewer notes

### Mechanism

buyKissBTC stores a purchase; the oracle's callback turns it into tokens. sellKissBTC burns the caller's units and stores it as the task's sender. __callback requires the connector's callback address, converts the units to ETH and pays with sender.send, then deletes the task whatever the send returned. The seller can't call it, and nothing records the debt.

Reopening condition: the connector 0x3dbdc81a accepts a callback only from an account its cbAddresses mapping lists. 0x00004242 isn't listed now. Setter: addCbAddress on the connector, by its admin 0xa35fe1bc (no code), presumed live. Purchases are open to anyone meanwhile. The contract runs the code of 0x6777c314b412f0196aca852632969f63e7971340, which has a confirmed card of its own.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: verified; the path was read in it.
- Executed as read-only calls, with stand-ins for the accounts that act. The callback account is listed again, 1 ETH is in the contract and one sale of 1,000,000 units by the stand-in is stored. The payout reaches the payee while its account accepts a plain transfer, and nothing reaches it once its code writes storage on receipt (over 2,300 gas).
- Ruled out: another exit for a seller: retryOraclizeRequest only asks the oracle again.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4478: filed as a candidate under PQ-40: an empty copy of a carded code that can still be used, which gets a card by the lead's rulings of that day.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
