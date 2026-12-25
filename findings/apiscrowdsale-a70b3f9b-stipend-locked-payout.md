---
id: apiscrowdsale-a70b3f9b-stipend-locked-payout
format: 2
title: 'Token sale refunds its buyers only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner can refund, by transfer; a coded buyer''s refund fails, and nothing obliges the owner to pay it by hand.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa70b3f9b1f877fc86c072398cea6b155a28743f2"
  name: "ApisCrowdSale"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa70b3f9b1f877fc86c072398cea6b155a28743f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x13d48de1e8ebfce35ab75872f4df8fc83cf67999"
value:
  usd: 1499
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Refund a buyer before its account takes code; after that the owner can withdraw the ETH and repay the buyer by hand.'
evidence_level: source
checks:
- id: refund
  source: '0xa70b3f9b1f877fc86c072398cea6b155a28743f2'
  file: ApisToken.sol
  line: 1026
  has: 'function refundByOwner(address _funder) onlyOwner public {'
  says: 'only the owner can refund a buyer'
  for: [what, evidence-1, justification]
- id: push
  source: '0xa70b3f9b1f877fc86c072398cea6b155a28743f2'
  file: ApisToken.sol
  line: 1033
  has: '_funder.transfer(amountFunds);'
  says: 'the refund is a transfer to the buyer'
  for: [what, evidence-1, justification, action]
- id: sweep
  source: '0xa70b3f9b1f877fc86c072398cea6b155a28743f2'
  file: ApisToken.sol
  line: 1052
  has: 'function withdrawalFunds(bool remainRefundable) onlyOwner public {'
  says: 'the owner can withdraw the balance to itself'
  for: [evidence-2, action, notes]
- id: push-plain
  call: '0xa70b3f9b1f877fc86c072398cea6b155a28743f2'
  data: '0xc3508d58000000000000000000000000f9fb6c39a05d2826d28b618af987b20283858b60'
  from: '0x13d48de1e8ebfce35ab75872f4df8fc83cf67999'
  is: '0x'
  says: 'the owner refunds buyer 0xf9fb6c39'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xa70b3f9b1f877fc86c072398cea6b155a28743f2'
  data: '0xc3508d58000000000000000000000000f9fb6c39a05d2826d28b618af987b20283858b60'
  from: '0x13d48de1e8ebfce35ab75872f4df8fc83cf67999'
  override:
    '0xf9fb6c39a05d2826d28b618af987b20283858b60':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: 'the same call reverts once that account has code that needs more than 2,300 gas'
  for: [evidence-1, justification, what, action]
- id: reserved
  call: '0xa70b3f9b1f877fc86c072398cea6b155a28743f2'
  fn: saleStatus()(uint256,uint256)
  is: [800000000000000000, 200000000000000000]
  says: '0.8 ETH is reserved for buyers who have not taken tokens'
  for: [evidence-2, whose, notes]
- id: owner
  call: '0xa70b3f9b1f877fc86c072398cea6b155a28743f2'
  fn: owner()(address)
  is: '0x13d48de1e8ebfce35ab75872f4df8fc83cf67999'
  says: 'the owner is 0x13d48de1'
  for: [evidence-2, notes]
- id: buyer-code
  code: '0xf9fb6c39a05d2826d28b618af987b20283858b60'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: owner-code
  code: '0x13d48de1e8ebfce35ab75872f4df8fc83cf67999'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa70b3f9b1f877fc86c072398cea6b155a28743f2']
  is: 1000000000000000000
  says: 'the contract holds 1 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Only the owner refunds a buyer, by transfer (ApisToken.sol:1026,1033); runs: paid without code, reverts with code; the owner's withdrawalFunds is its own path (#4338 r1)"
  claims: "708b8d86e0e37ff7c0a3515f0071dd95cfe4e7c0fac492be2ecc8bf05caff2a7"
related: []
---

## What happens

ApisCrowdSale keeps buyers' ETH until they claim tokens. An unclaimed purchase can be refunded only by the owner, with transfer to the buyer. If the buyer's account has code that can't take the 2,300-gas stipend, the refund fails and the ETH stays. The buyer has no ETH refund of its own.

## Evidence

- [refundByOwner](https://etherscan.io/address/0xa70b3f9b1f877fc86c072398cea6b155a28743f2#code) is for the owner alone and pays the stored buyer with transfer; it reverts once that account has code that needs more gas.
- [The contract](https://etherscan.io/address/0xa70b3f9b1f877fc86c072398cea6b155a28743f2#code) reserves 0.8 of its 1 ETH for buyers. The owner, 0x13d48de1, can also withdraw everything to itself with withdrawalFunds(false).

## Reviewer notes

### Mechanism

refundByOwner(_funder) (lines 1026-1045) is onlyOwner: it reads the buyer's reserved ETH and pays it with _funder.transfer (line 1033); a failure reverts, so the record and the ETH stay. The buyer's own calls (claimMyApis, claimApis) give it tokens, not its ETH.

The owner's path: withdrawalFunds(false) (lines 1052-1067), only the owner 0x13d48de1, sends the balance to the owner itself. It could then repay the buyer elsewhere, but nothing obliges it, so it does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 1 ETH; saleStatus shows 0.8 ETH reserved; the sale ended in March 2018. Buyer 0xf9fb6c39 (no code) can still be refunded. The owner last acted on it in 2018 and is presumed live.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: the call succeeds while the payee has no code, and reverts once it has code that writes storage (over 2,300 gas).
- Ruled out: a buyer's own ETH refund: no function gives one.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed; the owner-only refund pays the buyer by transfer, and the owner's withdrawalFunds doesn't take it out (#4338 ruling 1).
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
