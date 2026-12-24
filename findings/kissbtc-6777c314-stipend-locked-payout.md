---
id: kissbtc-6777c314-stipend-locked-payout
format: 2
title: 'KissBTC pays token sellers only by a send its oracle makes'
status: confirmed
severity: INFORMATIONAL
justification: 'Tokens are burned first, then the oracle pays by unchecked send; a coded seller gets nothing. Dormant until re-listed.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6777c314b412f0196aca852632969f63e7971340"
  name: "KissBTC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6777c314b412f0196aca852632969f63e7971340#code
  proxy_of:
  copies: 3
  family: '0xf74b3dcc495ae39832e5c72457c110763c7dc8e0a565361c0b6bde673ec3f9aa'
  upgradeable: "no"
  admin: "0x21aad1d057cdb50e1168f18a793c954e30d654c9"
value:
  usd: 4170
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Sellers: keep the selling account free of code that can''t take 2,300 gas. The contract can''t be changed.'
evidence_level: source
checks:
- id: gate
  source: '0x6777c314b412f0196aca852632969f63e7971340'
  file: KissBTC.sol
  line: 558
  has: 'if (msg.sender != oraclize_cbAddress()) throw;'
  says: 'only the oracle''s callback account can settle a sale'
  for: [what, evidence-1, evidence-2, justification]
- id: seller
  source: '0x6777c314b412f0196aca852632969f63e7971340'
  file: KissBTC.sol
  line: 537
  has: 'tasks[id].sender = msg.sender;'
  says: 'the seller is stored'
  for: [what, evidence-1]
- id: send
  source: '0x6777c314b412f0196aca852632969f63e7971340'
  file: KissBTC.sol
  line: 586
  has: 'sender.send(releasedEther);'
  says: 'the seller is paid by a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  data: '0x00000000'
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  override:
    '0x000042425e06b0b1e8e20a811c91d6864608324b':
      code: '0x73cb93ae25df9941677bc9d963db0893b44626163c31611fe0527f27dc297eb9f378b00d25e24b19084a7ecbcf3e6c2f1c12a8097c4a139607c287610000527f01a3e53f00000000000000000000000000000000000000000000000000000000610020527f0000004000000000000000000000000000000000000000000000000000000000610040527f00000006302e3031303600000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080525f5f6100845f7f0000000000000000000000000000000000000000000000000000000000000000736777c314b412f0196aca852632969f63e79713405af161200052611fe05173cb93ae25df9941677bc9d963db0893b44626163c3103612020526040612000f3'
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0xda28fc5fdbedeb34d50fa9dd6621490069dc71e48f7348fc044c999605d6f3e8': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x6777c314b412f0196aca852632969f63e7971340':
      stateDiff:
        '0x0d9cf2cd531699eed8dd34e40ff2884a14a698c4898184fba85194e6f6772d25': '0x0000000000000000000000cb93ae25df9941677bc9d963db0893b44626163c00'
        '0x0d9cf2cd531699eed8dd34e40ff2884a14a698c4898184fba85194e6f6772d26': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000d179dde9dea6a43'
  says: 'with that callback account listed again and the pending task turned into a sale of 1,000,000 units, the callback pays the seller 0.9434 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  data: '0x00000000'
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  override:
    '0x000042425e06b0b1e8e20a811c91d6864608324b':
      code: '0x73cb93ae25df9941677bc9d963db0893b44626163c31611fe0527f27dc297eb9f378b00d25e24b19084a7ecbcf3e6c2f1c12a8097c4a139607c287610000527f01a3e53f00000000000000000000000000000000000000000000000000000000610020527f0000004000000000000000000000000000000000000000000000000000000000610040527f00000006302e3031303600000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080525f5f6100845f7f0000000000000000000000000000000000000000000000000000000000000000736777c314b412f0196aca852632969f63e79713405af161200052611fe05173cb93ae25df9941677bc9d963db0893b44626163c3103612020526040612000f3'
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0xda28fc5fdbedeb34d50fa9dd6621490069dc71e48f7348fc044c999605d6f3e8': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x6777c314b412f0196aca852632969f63e7971340':
      stateDiff:
        '0x0d9cf2cd531699eed8dd34e40ff2884a14a698c4898184fba85194e6f6772d25': '0x0000000000000000000000cb93ae25df9941677bc9d963db0893b44626163c00'
        '0x0d9cf2cd531699eed8dd34e40ff2884a14a698c4898184fba85194e6f6772d26': '0x00000000000000000000000000000000000000000000000000000000000f4240'
    '0xcb93ae25df9941677bc9d963db0893b44626163c':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: unlisted
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0xda28fc5fdbedeb34d50fa9dd6621490069dc71e48f7348fc044c999605d6f3e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the oracle''s connector does not list callback account 0x00004242 now'
  for: [evidence-2, notes]
- id: was-listed
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0xda28fc5fdbedeb34d50fa9dd6621490069dc71e48f7348fc044c999605d6f3e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  at: 12000000
  says: 'it was listed at block 12,000,000'
  for: [notes]
- id: lister
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: 'the connector has addCbAddress'
  for: [evidence-2, notes]
- id: relist
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  data: '0x627fd3bb000000000000000000000000000042425e06b0b1e8e20a811c91d6864608324b0100000000000000000000000000000000000000000000000000000000000000'
  from: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: '0x'
  says: 'the admin''s call to list that account again succeeds'
  for: [evidence-2, notes]
- id: relist-other
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  data: '0x627fd3bb000000000000000000000000000042425e06b0b1e8e20a811c91d6864608324b0100000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  reverts: true
  says: 'the same call from another account fails'
  for: [notes]
- id: admin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: 'the connector''s admin is 0xa35fe1bc'
  for: [evidence-2, notes]
- id: admin-code
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: supply
  call: '0x6777c314b412f0196aca852632969f63e7971340'
  fn: totalSupply()(uint256)
  is: 6772647
  says: '6,772,647 units are outstanding'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x6777c314b412f0196aca852632969f63e7971340']
  is: 2781015890682386317
  says: 'the contract holds 2.781 ETH'
  for: [whose, notes]
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x736777c314b412f0196aca852632969f63e79713403f807301bfbb9b1a2abe32ceb0a9f2291e5d7e36e38b203f1460005101600052738194dc0083d43984ba45f2025ccc77a89e4fd2af3f146000510160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: '2 other addresses have this contract''s code hash'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: __callback only from the connector's callback account, pays by unchecked send (KissBTC.sol:558,586); the account it used is unlisted and its live admin can relist it: dormant (#4338 r4)"
  claims: "b1ac11c949cfa09a2d8d8b64b129b613175b4e22272424b15b75abf7c4824cee"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 3 and 0x01bfbb9b, 0x8194dc00 have the parent's code hash at block 26,660,000 (other-copies); the callback send still passes."
  claims: "35c7ab84a728ffccfb85185856212699201954e447118ad1091bf66a76661e66"
related: []
---

## What happens

KissBTC holds ETH behind a bitcoin-priced token. A sale burns the tokens at once; the oracle's callback later pays the seller with send. If the seller's account has code that can't take the 2,300-gas stipend, it gets nothing and the ETH stays. The callback account it last used is unlisted now.

## Evidence

- [__callback](https://etherscan.io/address/0x6777c314b412f0196aca852632969f63e7971340#code) accepts only the oracle's callback account, pays the stored seller with an unchecked send, then deletes the sale.
- Dormant: the [oracle's connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6#code) no longer lists the callback account it once used. Its admin, 0xa35fe1bc, can list one again with addCbAddress.

## Reviewer notes

### Mechanism

sellKissBTC burns the caller's units and stores it as the task's sender (line 537). __callback (lines 557-596) requires the connector's callback address (line 558), converts the units to ETH and pays with sender.send (line 586), then deletes the task whatever the send returned. The seller cannot call it, and nothing records the debt.

Reopening condition: the connector 0x3dbdc81a returns the transaction's origin as callback address only if its cbAddresses mapping lists it. 0x00004242 was listed at block 12,000,000 and is not now. Setter: addCbAddress on the connector, by its admin 0xa35fe1bc (an account without code, nonce 640 now and at block 20,000,000), presumed live. Other listed callback accounts were not ruled out; one would make the path live already. Filed as dormant on the lead's ruling (#4338, 2026-12-22).

At the block: 2.781 ETH held behind 6,772,647 units; no sale is pending (the one open task is a purchase). Sales can still be entered, and burn the units.

### Checks

- Header facts: this address alone, at block 26,660,000. 2 other addresses run this code (`other-copies`).
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on changed state: callback account listed again, the open task turned into a sale. The seller is paid without code, and gets nothing with code that writes storage.
- Ruled out: an owner rescue: the owner can take only 1% a day of what exceeds three times the obligations.
- Ruled out: another exit: retryOraclizeRequest only asks the oracle again.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed as dormant (#4338 ruling 4); What happens now says only that the callback account it last used is unlisted, since other listed accounts were not ruled out.
- 2026-12-23: #4478: `copies` is 3: 0x01bfbb9b, 0x8194dc00 run the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
