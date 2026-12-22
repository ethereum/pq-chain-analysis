---
id: transitstation-49aaa987-sender-gas-limits
format: 2
title: Tight-limit orders reaching TransitStation run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real order passes today and reverts under EIP-8151 with its sender's limit; whoever sets the limit
  can raise it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  name: TransitStation
  code: verified
  code_url: https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0000000000417626ef34d62c4dc189b021603f2f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3690
impact: liveness
action: Have the apps and senders that submit orders reaching this station re-estimate their gas limits under EIP-8151.
evidence_level: executed
checks:
- id: recover-line
  source: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  file: src/transit/TransitStation.sol
  line: 595
  has: address signer = ECDSA.recover(digest, signature);
  says: submit recovers the quote signature with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: compare-line
  source: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  file: src/transit/TransitStation.sol
  line: 596
  has: if (signer != quoteSigner) revert InvalidSigner(signer);
  says: the recovered address must equal the stored quoteSigner
  for:
  - evidence-1
  - what
- id: gas-all
  bytecode: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  has: 6020604051602081039080840390855afa
  says: 'the call to the recovery precompile passes GAS: no fixed gas amount'
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  fn: quoteSigner()(address)
  is: '0xe4a40e9e04eb7f33368d998fd423073b778ce420'
  says: the stored quote signer is the address the traces recover
  for:
  - notes
- id: signer-eoa
  code: '0xe4a40e9e04eb7f33368d998fd423073b778ce420'
  is: empty
  says: the quote signer has no code, so EIP-8151 only raises the recovery's price
  for:
  - what
- id: tight-tx
  tx: '0xc34c14ecdf1fd6759b5955175a1129fb81fb3b177d0dd0ac78531f0bcb3937b5'
  to: '0x260790b15bbae85c85987cbb0a533e3c2ce9ca53'
  ok: true
  says: the tight order is sent by 0x2607...ca53 to its own account, which sets its gas limit
  for:
  - action
  - evidence-2
  - what
- id: tight-log
  logs: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  topic: '0xdb8d7e461c9f91207b1268823064173589c267d3024f14a2492383dc58cf2cbe'
  from: 26395158
  to: 26395158
  count: 1
  has: 1231deb6f5749ef6ce6943a275a1d3e7486f4eae
  says: in that block the station logged one OrderSubmitted whose caller is the LI.FI diamond
  for:
  - evidence-2
  - what
- id: tight-today
  replay: '0xc34c14ecdf1fd6759b5955175a1129fb81fb3b177d0dd0ac78531f0bcb3937b5'
  run: today
  ok: true
  says: the tight order succeeds as sent today
  for:
  - evidence-2
  - justification
  - what
- id: tight-8151
  replay: '0xc34c14ecdf1fd6759b5955175a1129fb81fb3b177d0dd0ac78531f0bcb3937b5'
  run: eip8151
  ok: false
  says: the tight order reverts under EIP-8151 with its 645,202 gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: facet
  call: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x5080ffe2'
  is: '0x94a3edca65424775651e6fbce63c89c8cb69a66f'
  says: the diamond routes selector 0x5080ffe2 to facet 0x94a3...a66f
  for:
  - notes
- id: facet-no-ec
  bytecode: '0x94a3edca65424775651e6fbce63c89c8cb69a66f'
  has: 6020604051602081039080840390855afa
  absent: true
  says: the facet has no call of the ecrecover shape
  for:
  - notes
- id: direct-tx
  tx: '0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc'
  to: '0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28'
  ok: true
  says: a transaction sent straight to the station
  for:
  - notes
- id: direct-replay
  replay: '0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc'
  run: eip8151
  ok: true
  says: that transaction still passes under EIP-8151 with its own gas limit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49aaa987, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: ''a gas card belongs to the contract that transaction calls'' is no rule of PQ-18;
    tx 0xc34c14ec reaches this station, its only recovery is the station''s of an EOA signer, and it reverts under
    EIP-8151, so the row stays a PQ-18 LOW card here, telling the sender or integrator (LI.FI path) to re-estimate
    gas limits; disproof: the dossier lists no eip8151_more_gas run for 0xc34c14ec, so ''succeeds with more gas''
    needs that run before the card cites it; that gap is not grounds for removal (the card was edited after this
    answer)'
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: 0x49aaa987 is a TransitStation: order 0xc34c14ec reaches it through the LI.FI diamond (whose facet
    recovers no signature), succeeds today and reverts under EIP-8151 at its 645,202 gas limit; the station''s quote
    recovery gets all remaining gas. PQ-18, LOW kept, candidate: no more-gas replay exists, and whether the sender''s
    own 7702 account code also recovers in that transaction is open. Proposed as not affected; the refuter showed
    the card belongs here, and the author corrected it.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: re-run checks settle it: ECDSA.recover at TransitStation.sol:595-596, GAS forwarded to the precompile, quoteSigner is code-less, tight tx 0xc34c14ec logged OrderSubmitted; replays stand as stated"
  claims: "e834bbe11b816f47b28b269df3a6e29370e446b348779623e988606e43f27d98"
related: []
---

## What happens

TransitStation checks a backend-signed quote with ECDSA on every order and gives that recovery all remaining gas. One real order, sent through the LI.FI diamond with a 645,202 gas limit, passes today and reverts under EIP-8151, which raises the recovery's price.

## Evidence

- [_verifyAndCollect](https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code) recovers the quote signature with ECDSA and requires the stored quoteSigner.
- [This order](https://etherscan.io/tx/0xc34c14ecdf1fd6759b5955175a1129fb81fb3b177d0dd0ac78531f0bcb3937b5) passes today and reverts under EIP-8151 with its 645,202 gas limit.

## Reviewer notes

### Mechanism

submitOrder and submitOrderWithPermit call _verifyAndCollect, which recovers the EIP-712 quote digest with OpenZeppelin ECDSA.recover (line 595) and requires the stored quoteSigner (line 596). The precompile call passes GAS, so the code fixes no gas amount. quoteSigner 0xe4a4...e420 has no code, so EIP-8151 still recovers it, at a higher price. Tx 0xc34c14ec (block 26,395,158) is sent by 0x2607...ca53 to its own EIP-7702 account (ERC-7821 execute), which approves a token and calls the LI.FI diamond; the diamond's facet for selector 0x5080ffe2 calls this station, which logs one OrderSubmitted with the diamond as caller. The study's replay: ok today at 576,309 gas used; under EIP-8151 it reverts at 620,748 used of the 645,202 limit, so the revert is an inner shortfall, not the top-level limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery STATICCALL takes GAS (bytecode 6020604051602081039080840390855afa); 0x0bb8 appears only as a jump target.
- Ruled out: another recovery in the LI.FI facet 0x94a3...a66f: its code has two STATICCALLs, allowance (0xdd62ed3e) and balanceOf (0x70a08231), and no call of the ecrecover shape.
- Ruled out: a transaction sent straight to the station: 0x983a6163 still passes under EIP-8151 with its own limit.
- Ruled out: the quote signer 0xe4a4...e420 moving to real code (the direct replay reverts with signer code and passes with a delegation): a separate migration notice, not this row.

### Questions

- The dossier lists no eip8151_more_gas run for 0xc34c14ec: does it pass with more gas? That more gas fixes it rests on the station forwarding all gas to its recovery; the LI.FI path and the sender's delegate code between them were not measured.
- The sender's EIP-7702 delegate code 0x63c0c19a...e32b contains an ecrecover call: does it run in this self-sent execute, adding a second recovery to the transaction? Not established from its unverified bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
