---
id: contract-ca09b7f7-fixed-gas-recovery
format: 2
title: 'This betting game: only Provable''s sender could warm its 3,000-gas check'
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
  address: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  code: decompiled
  code_url: code/0xcd15a141b1d528072b8c51432fb4b4320d0e0f277b919e422fe0d3add09e4248.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Tell players not to bet: a draw pays only if Provable answers again and warms the signer; the code cannot change.'
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  has: 60208160808360006001610bb8f1
  says: the call to the signature-recovery precompile (address 1) gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: no-kill
  selector: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  fn: kill()
  absent: true
  says: the code has no kill function
  for:
  - what
- id: oar
  storage: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 0 holds Oraclize's address resolver
  for:
  - what
- id: pot
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  is: '100000000000000000'
  says: the contract holds 0.1 ETH
  for:
  - what
  - whose
- id: total-bet
  call: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  fn: totalBet()(uint256)
  is: '100000000000000000'
  says: the bets placed total 0.1 ETH, the whole balance
  for:
  - whose
- id: bets
  call: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  fn: numberOfBets()(uint256)
  is: '1'
  says: one bet is placed
  for:
  - what
  - whose
- id: max-bets
  call: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  fn: maxAmountOfBets()(uint256)
  is: '5'
  says: a game takes five bets
  for:
  - what
- id: winner
  call: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  fn: numberWinner()(uint256)
  is: '0'
  says: no winning number is drawn
  for:
  - what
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
  bytecode: '0xca09b7f77739c9c7868d20f8e3c7965321549746'
  has: 6112a0565b600160a060020a0316331461048257fe5b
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
- who: r-ca09b7f7, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: Bytes 60208160808360006001610bb8f1 are the one call to 0x01, a literal 3,000 gas in the proof check; no proxy, no upgrade or kill selector, so the bet stays once proofs fail."
  claims: "fbb6c5379a226003d893160d2764a13c8f32acdd005593c937640b7f77d2726b"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cb-sender (0x046a) checks CALLER against subroutine 0x12a0, whose only cbAddress() call follows getAddress; both callbacks reach it, so only Provable's sender pays a draw"
  claims: "34b6afa2310c8fac6d1f61cc4f2d0c059662334d77bedf9e111f2f7ac6d245ea"
related: []
---

## What happens

This betting game's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and the 0.1 ETH bet stays. Provable's known senders are silent since early 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0xca09b7f77739c9c7868d20f8e3c7965321549746#code) calls precompile 1 with PUSH2 0x0bb8 (3,000 gas).

## Reviewer notes

### Mechanism

Unverified code. The bytecode holds one call to precompile 1 with a constant 3,000 gas (6001610bb8f1 at pc 9076-9083), the Oraclize safer_ecrecover idiom: out of gas, the call leaves the hash in the output word, so the recovered address never matches the proof key and the proof fails. Both callback selectors (0x27dc297e, 0x38bbfa50) verify the Ledger proof before the number is set (decompiled lines 260-300, a lead). bet() takes up to maxAmountOfBets (5) bets on numbers 1-10; generateNumberWinner() asks Oraclize for a random number once the game is full; distributePrizes() (0x7ce52eb6) pays the bettors on numberWinner only when the game is full (decompiled lines 139-155). The only value-carrying CALL is that transfer; there is no SELFDESTRUCT and no kill selector. Slot 5 (the deployer, 0x662dbb56…) is never read by the runtime code. No proxy slot, no upgrade function. At the block: numberOfBets 1, maxAmountOfBets 5, numberWinner 0, totalBet 0.1 ETH equal to the balance. Under the amended EIP-8151 a cold signer costs 5,900 gas, so unless the callback's sender warms it the call fails even if the game fills and Oraclize answers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second recovery call: the 3,000-gas call occurs once in the runtime code; every other CALL forwards GAS.
- Ruled out: an owner path that moves the bet: no kill selector, and the stored deployer address (slot 5) is never read by the runtime code.
- Ruled out: the fixed-signer row on this address: the proof key comparison follows this same failing call; it is covered by this card.
- Ruled out: The draw path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
