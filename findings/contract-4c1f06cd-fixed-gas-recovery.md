---
id: contract-4c1f06cd-fixed-gas-recovery
format: 2
title: 'This Oraclize lottery: only Provable''s sender could warm its 3,000-gas check'
status: candidate
severity: CRITICAL
justification: Only Provable's callback sender could warm the signer for the fixed 3,000 gas; the players who lose cannot.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0'
  code: decompiled
  code_url: code/0xa1a8e7872fcc26d4f66cd7e8e77a1b8e29c36e97b4512f7ed703d77c6a999b0f.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 509
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Have Oraclize settle a round so winners can claim the 0.28 ETH before EIP-8151 activates, if Provable answers
  again; the code cannot change.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0'
  has: 60208160808360006001610bb8f19250
  says: the call to the signature-recovery precompile (address 1) gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proof-fail
  bytecode: '0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0'
  has: 50726f6f6620566572696669636174696f6e204661696c6564
  says: the oracle callbacks emit 'Proof Verification Failed' when the proof check fails
  for:
  - what
- id: no-proxy
  storage: '0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: oar
  storage: '0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 0 holds Oraclize's address resolver
  for:
  - what
- id: pot
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0'
  is: '282104083655281302'
  says: the contract holds 0.282 ETH
  for:
  - action
  - what
  - whose
- id: kill-needs-zero
  bytecode: '0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0'
  has: 726571756972652062616c616e6365203d3d2030
  says: the owner's kill function requires a zero balance ('require balance == 0')
  for:
  - what
  - whose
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
  - action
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
  - action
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4c1f06cd, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the code has no refund; the pot leaves only through an Oraclize-settled round and ticket()
    claims (owner reopens with 0xf5306095). The owner''s payable setters 0x645a6f1c, 0xb2f64215 and 0xf5306095 move
    no ETH, so the action should say the team cannot refund through the contract and payout needs Oraclize to answer
    before activation (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: the study lead (2026-12-01): the card now also says Provable''s two known callback senders are silent since
    early 2022 (REFUTER.md rule), backed by the sender nonce checks; nothing else changed. CRITICAL PQ-14 kept.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled lines 152 and 283 limit the callbacks to the connector's cbAddress while players' 0.28 ETH pot is at risk; all checks pass and failure is stated only for a cold signer"
  claims: "5a703c08d361c10eccb51b63f7bf746335d99ddd9ce163bf96089060835df596"
related: []
---

## What happens

This Oraclize lottery's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and the 0.28 ETH pot stays. Provable's known senders are silent since early 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0#code) calls precompile 1 with PUSH2 0x0bb8 (3,000 gas).

## Reviewer notes

### Mechanism

Unverified code. The bytecode holds one call to precompile 1 with a constant 3,000 gas (6001610bb8f1), the Oraclize safer_ecrecover idiom used to verify the oracle's proof. Both callback selectors (0x27dc297e, 0x38bbfa50) check msg.sender against the connector's cbAddress, verify the proof and emit 'Proof Verification Failed' on failure (decompiled lines 137-260, 269-390); only after a proof passes do they draw the numbers and move the pot. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, the call runs out of gas and every proof fails. The owner's kill (0x41c0e1b5) requires a zero balance, so it moves nothing out. No proxy slot and no upgrade function. At the block, slot 7's status byte is 0, which the callbacks require to be at least 1; selector 0x3b7104f2 (payable, no caller check in the decompiler) raises it, so the lottery is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second recovery call: the 3,000-gas call occurs once in the runtime code and the decompiler shows no other.
- Ruled out: an owner path that moves the pot: kill requires a zero balance.
- Ruled out: the fixed-signer row on this address: the proof key comparison follows this same failing call; it is covered by this card.
- Ruled out: The draw path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### Questions

- Which functions besides the callbacks move ETH out (selectors 0x645a6f1c, 0xb2f64215, 0xf5306095 are payable and unread)? The card claims only that no round settles.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
