---
id: contract-e639a9dc-fixed-gas-recovery
format: 2
title: 'This HexLotto copy: only Provable''s sender could warm its 3,000-gas check'
status: confirmed
severity: CRITICAL
justification: Only Provable's callback sender can warm the signer for the fixed 3,000 gas; players cannot, so the check stays
  cold.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  code: decompiled
  code_url: code/0xe0d4cbde2206cd5e8575849762f3bec50dddb4bef40bbd6b660e11a40059c51d.sol
  copies: 2
  family: cb29fcb8dd7349d673c30c44f906496d
  upgradeable: 'no'
  admin: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Triggering finishHourly only queues an Oraclize request; it pays only if Provable answers again.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  has: 6001610bb8f1
  says: the precompile is called with a fixed 3,000 gas, same as the verified sibling
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert-sel
  bytecode: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  has: 50726f6f6620766572696669636174696f6e206661696c65642e
  says: the ASCII revert string 'Proof verification failed.' is present
  for:
  - evidence-2
  - what
- id: cb-sel
  bytecode: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  has: 7636b4a1
  says: the distributeToHex2 selector from the verified sibling's layout is present (dispatcher shares the sibling's
    shape)
  for:
  - what
- id: ver-sel
  bytecode: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  has: 6001610bb8f1
  says: the recovery call sits in the same safer_ecrecover idiom as the verified sibling
  for:
  - what
- id: pay-sel
  bytecode: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  has: f375e4e0
  says: finishHourly's selector (shared with the verified sibling) is present
  for:
  - what
- id: hourlypot
  call: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  fn: hourlyPot()(uint256)
  is: '6210000000000'
  says: 'hourly pot: 62,100 HEX'
  for:
  - action
  - what
  - whose
- id: hourlytix
  call: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  fn: hourlyTickets()(uint256)
  is: '18'
  says: 18 tickets bought, above the minimum of 3
  for:
  - what
  - whose
- id: lasthourly
  call: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  fn: lastHourly()(uint256)
  is: '1583608295'
  says: 'last hourly draw: 2020-03-07, long past the one-hour interval'
  for:
  - what
- id: minparticipants
  call: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  fn: minimumParticipants()(uint256)
  is: '3'
  says: minimum participants for a draw
  for:
  - what
- id: minpot
  call: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  fn: minimumPotAmount()(uint256)
  is: '2550000000000'
  says: 'minimum pot: 25,500 HEX, cleared by the hourly pot alone'
  for:
  - action
- id: hexbal
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe639a9dc33a169b53aac079436b346be86763ea2'
  is: '7635000000003'
  says: the contract holds 76,350 HEX
  for:
  - whose
- id: fh
  bytecode: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  has: f375e4e0
  says: finishHourly is callable; it only checks the pot, ticket count and timer, all already satisfied
  for:
  - action
- id: minpot-sel
  bytecode: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  has: 41e24127
  says: setMinimumPot's selector (owner-only) is present
  for:
  - action
- id: owner
  call: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  fn: owner()(address)
  is: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  says: the owner, the same key as the verified sibling
  for:
  - action
- id: owner-eoa
  code: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  is: empty
  says: the owner is a key without code
  for:
  - action
- id: owner-nonce
  nonce: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  is: 133
  says: the owner key has sent transactions
  for:
  - action
- id: no-proxy
  storage: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: cb-sender
  bytecode: '0xe639a9dc33a169b53aac079436b346be86763ea2'
  has: f66112b1565b6001600160a01b0316336001600160a01b031614610813576000
  says: the callback compares the caller with the cbAddress() result and stops when they differ
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e639a9dc-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: the study lead (2026-12-01): the card now also says Provable''s two known callback senders are silent since
    early 2022 (REFUTER.md rule), backed by the sender nonce checks; nothing else changed. CRITICAL PQ-14 kept.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 6001610bb8f1 give the proof check a literal 3,000 gas and the string Proof verification failed. is its revert, as in the verified HexLotto; no proxy or upgrade path."
  claims: "c472e0b7ce45a2c4d775eb5306efa3f4ec691a1154316b7a3b1a60eb0854e2f6"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cb-sender (0x07ee) checks CALLER against subroutine 0x12b1, the only cbAddress() call; both callback selectors jump to 0x07ee, so only Provable's sender can warm the check"
  claims: "3d60b2b3b202bb8c17074f0b3c39042a314db8a8f943fc05b94a955943989265"
related: []
---

## What happens

This HexLotto copy's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and the hourly pot stays. Provable's known senders are silent since early 2022.

## Evidence

- [Runtime bytecode](https://etherscan.io/address/0xe639a9dc33a169b53aac079436b346be86763ea2#code) calls precompile 1 with a fixed 3,000 gas, identical in layout to the verified HexLotto's safer_ecrecover.
- [__callback](https://etherscan.io/address/0xe639a9dc33a169b53aac079436b346be86763ea2#code) reverts with 'Proof verification failed.' on a failed proof, the same string as the verified sibling.

## Reviewer notes

### Mechanism

Unverified code; the heimdall decompile is unclear on several selectors, so this reads the raw runtime bytes and compares them to the verified HexLotto at 0xb9b2c647 (same study, same owner). The dispatcher has the same shape minus the daily/weekly tiers plus a one-time setFounder (0x7a341bc7); hourly, monthly, yearly and three-yearly remain. The runtime holds 6001610bb8f1 (PUSH1 1, PUSH2 0x0bb8=3000, CALL) at offset 17,250, the same safer_ecrecover idiom: a fixed 3,000 gas call to the precompile inside the Oraclize randomDS proof check, reached only from the oracle's __callback. The ASCII string 'Proof verification failed.' matches the verified sibling's revert on a failed proof. Under the amended EIP-8151 a cold signer costs 5,900 gas, so unless the callback's sender warms it the call fails and every callback reverts; only its success branch pays a pot to a drawn winner (same structure as the verified contract, by the matching selectors and gas constant, not read line-by-line since unverified). At block 26,438,999 the contract holds 76,350 HEX; the hourly pot (62,100 HEX, 18 tickets, minimum 3) clears its own minimum (25,500 HEX) and was last drawn in March 2020, so finishHourly only queues a fresh randomDS request toward the oracle's known senders, silent since January 2022; the draw pays out only if one answers, and after the amended EIP-8151 only if Provable's sender warms the signer. The monthly, yearly and three-yearly pots (9,000, 3,600, 900 HEX) are below the minimum; the owner can lower it with setMinimumPot.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: another path that pays the pots: the dispatcher has no selector beyond the four finish/callback pairs and the owner's setters (ticket price, minimum pot, gas amounts, founder) that reads or clears a pot.
- Ruled out: an update path: the EIP-1967 implementation slot is empty; setGasAmounts only changes the Oraclize callback's gas limit, not the 3,000 given to the precompile.
- Ruled out: the row's own small ETH balance (0.0039 ETH): it is oracle-fee float, not the players' HEX.
- Ruled out: the path is dormant, not closed for good: the Provable connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
