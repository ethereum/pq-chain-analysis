---
id: contract-f9cd040c-rotate-signer-before-migrating
format: 2
title: Token launch factory's price signer must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the price signer's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  code: bytecode
  code_url: https://etherscan.io/address/0xf9cd040c73167947781917b5b9d507e24661ffcb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa586197e2642495191f73c798384267ab33028d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the price signer with setPriceSigner before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  has: 60015afa15610b9057
  says: the code calls the ecrecover precompile (address 1) with all remaining gas and reverts if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  has: 5b6006546001600160a01b03908116911603610c9d
  says: the recovered address is compared with storage slot 6 and the launch reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  slot: '0x6'
  is: '0x0000000000000000000000009296698ab7dcde04d0e4b05d0d87cb21b6bc5ca2'
  says: slot 6 holds the price signer, a set key
  for:
  - evidence-1
  - what
- id: signer-call
  call: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  fn: priceSigner()(address)
  is: '0x9296698ab7dCDe04D0E4B05d0d87cB21b6bC5CA2'
  says: priceSigner() returns the same key as slot 6
  for:
  - notes
- id: signer-eoa
  code: '0x9296698ab7dcde04d0e4b05d0d87cb21b6bc5ca2'
  is: empty
  says: the price signer has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: setter
  bytecode: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  has: 7fc8e268a3443d7823031f4ed6f704b06ce23eaddc8edc0ccd5d2a1da102aa64ae926001600160601b0360a01b6006541617600655604051908152a100
  says: setPriceSigner writes the new key into slot 6 and emits PriceSignerSet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  bytecode: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  has: 5b5f546001600160a01b03163303610fc057
  says: the owner guard compares the caller with slot 0 and reverts otherwise
  for:
  - notes
- id: owner
  call: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  fn: owner()(address)
  is: '0xa586197E2642495191F73c798384267AB33028d3'
  says: the owner is set, not zero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xa586197e2642495191f73c798384267ab33028d3'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xa586197e2642495191f73c798384267ab33028d3'
  is: 85
  says: the owner has sent 85 transactions, so it is a live key
  for:
  - evidence-2
- id: paused
  call: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  fn: paused()(bool)
  is: 'false'
  says: launches are not paused at the block
  for:
  - what
- id: count
  call: '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  fn: launchCount()(uint256)
  is: '0'
  says: no launch has completed at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf9cd040c73167947781917b5b9d507e24661ffcb'
  is: '0'
  says: the factory holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9cd040c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Stockpad launch factory (unverified): launches need a price quote signed by one stored key, compared
    after ecrecover, no ERC-1271; the live owner can setPriceSigner. Live, never used. Key-rotation notice: INFORMATIONAL
    (PQ-17), from LOW. Refuter agreed. Candidate: bytecode only, whose open.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; bytecode shows ECDSA against one stored key and an owner-only setter. A migration notice at INFORMATIONAL."
  claims: "19339accc8ddc8984ddf0494cc9d2fee439df3a8d94ea7f6be013801d96c69a0"
related: []
---

## What happens

This factory launches a token only with a price quote signed by one stored key. At the block it is not paused, its signer is set, and no launch has completed yet. If that key's account takes real code, launches fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xf9cd040c73167947781917b5b9d507e24661ffcb#code) recovers the quote's signer with ecrecover and reverts unless it equals the stored price signer.
- The owner, [an account](https://etherscan.io/address/0xa586197e2642495191f73c798384267ab33028d3) that has sent 85 transactions, can replace the price signer with setPriceSigner.

## Reviewer notes

### Mechanism

Selector 0xdd4dfd7a (payable launch) checks the pause flag, that the quote token is enabled, that msg.value covers creationFee and the quote deadline, then hashes the quote with PRICE_TYPEHASH under the EIP-712 domain StockpadLaunchFactory, recovers it with OpenZeppelin ECDSA.recover (ecrecover via STATICCALL with all gas, at 0x23d0; any error reverts), loads slot 6 (priceSigner) and reverts with error 0xb5cbb5a2 when they differ (0x431-0x446); on a match it increments launchNonce[msg.sender]. setPriceSigner (0x14ca) requires caller == slot 0 (owner, 0x1b20) and a non-zero argument, then writes slot 6. The owner is an EOA with nonce 85; the price signer is an EOA with nonce 0 that has never sent a transaction (a signing key, presumed live). Nobody but this one key can authorise a launch: one key on the only signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL forwards all remaining gas (GAS opcode), so the higher price breaks nothing by itself.
- Ruled out: a closed path: paused() is false and priceSigner is set at the block; launchCount() is 0, so the signed path is live but has never completed a launch. The last three calls in 90 days were owner configuration (registerQuote, setHook).
- Ruled out: funds at stake here: the address holds 0 ETH at the block; whose money creation fees are, and where they go, was not established, so whose is left empty.
- Ruled out: the token contract the factory deploys (creation code embedded at 0x2406) is not judged here; the scanner counts one recovery for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
