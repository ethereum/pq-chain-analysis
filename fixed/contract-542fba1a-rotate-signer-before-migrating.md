---
id: contract-542fba1a-rotate-signer-before-migrating
format: 2
title: Paid mints stop if the voucher signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the voucher key's account takes real code; the contract's owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  code: bytecode
  code_url: https://etherscan.io/address/0x542fba1a58da3585014f15946e4221e0a7d3d571#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed0b7f17d27df8437253a640e904bd18e679f60b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the voucher signer with setSigner from the owner before that key's account is moved to real code.
evidence_level: bytecode
checks:
- id: voucher-recovers-signer
  call: '0x0000000000000000000000000000000000000001'
  data: '0x7b8cd6f184e0e35c1dfb13d1c1dc0c8c292ed6fb5b4efdf1deb8982b92c9854d000000000000000000000000000000000000000000000000000000000000001ca560c143cb5d2dea4617bfb118965b1055a8bb7d47a8d36f93780571ff2773156b47b3c6518955ec57e9f9df2a88321f9353d89dd4becc396269a91fb5eb4f91'
  is: '0x00000000000000000000000096d53ab1b4ba079fdcc29a7cd9f1fda372c432c6'
  says: the cited claim's voucher signature recovers the stored signer address
  for:
  - what
- id: stored-signer
  call: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  fn: signer()(address)
  is: '0x96d53ab1b4ba079fdcc29a7cd9f1fda372c432c6'
  says: the contract keeps one signer key and returns the address the voucher signatures recover
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  slot: '0x2'
  is: '0x00000000000000000000000096d53ab1b4ba079fdcc29a7cd9f1fda372c432c6'
  says: the signer key sits in plain storage slot 2
  for:
  - notes
- id: signer-account
  code: '0x96d53ab1b4ba079fdcc29a7cd9f1fda372c432c6'
  is: empty
  bytes: 0
  says: the signer key's account holds no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x96d53ab1b4ba079fdcc29a7cd9f1fda372c432c6'
  is: 0
  says: the signer key has never sent a transaction, so it is presumed live
  for:
  - notes
- id: setter-selector
  selector: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  fn: setSigner(address)
  says: the code has the setSigner(address) function that replaces the key
  for:
  - action
  - evidence-1
- id: signer-selector
  selector: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  fn: signer()
  says: the code has the signer() function that reads the stored key
  for:
  - notes
- id: guard-non-owner
  call: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  fn: setSigner(address)
  args:
  - '0x96d53ab1b4ba079fdcc29a7cd9f1fda372c432c6'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x59dc379f'
  says: a caller that is not the owner cannot replace the key (NotTokenOwner)
  for:
  - action
  - evidence-1
  - justification
- id: admin-owner
  call: '0x8f384ca6a81fc1fa8beda19ccba25a775e1d927c'
  fn: owner()(address)
  is: '0xed0b7f17d27df8437253a640e904bd18e679f60b'
  says: the owner whose caller the setter guard accepts, live at the block
  for:
  - action
  - admin
  - evidence-1
  - justification
- id: admin-code
  code: '0xed0b7f17d27df8437253a640e904bd18e679f60b'
  is: contract
  says: the owner is a live contract, not a zero or dead address
  for:
  - notes
- id: window-opens
  call: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  fn: windowOpens()(uint256)
  is: 1794931200
  says: the sale window opened 2026-11-17 16:00 UTC
  for:
  - notes
- id: window-closes
  call: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  fn: windowCloses()(uint256)
  is: 1795586399
  says: the sale window closes 2026-11-25 05:59:59 UTC, after the block
  for:
  - notes
- id: erc1271-absent
  bytecode: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  has: '0x1626ba7e'
  absent: true
  says: no ERC-1271 path asks a signer that holds code
  for:
  - notes
- id: high-s-guard
  bytecode: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  has: '0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0'
  says: the recovery checks the s value against half the curve order
  for:
  - notes
- id: claim-tx
  tx: '0xbd9a93f7a8d3151431a8c8dfbb04453ae1703cd6d040b74df548b6d42c5499a9'
  to: '0x542fba1a58da3585014f15946e4221e0a7d3d571'
  ok: true
  says: a real voucher claim against this contract succeeded
  for:
  - evidence-2
- id: replay-code
  replay: '0xbd9a93f7a8d3151431a8c8dfbb04453ae1703cd6d040b74df548b6d42c5499a9'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer's account the same claim reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0xbd9a93f7a8d3151431a8c8dfbb04453ae1703cd6d040b74df548b6d42c5499a9'
  run: eip8151_signer_delegated
  ok: true
  says: an EIP-7702 delegation at the signer's account keeps the claim working
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-542fba1a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified paid-mint contract (bytecode evidence, card stays a candidate): each voucher claim
    recovers a signature with the ecrecover precompile and reverts BadVoucher unless it equals the stored signer
    in slot 2; the signer is replaceable only by setSigner, guarded by ownership of two companion registries (same
    owner at the block, verified to succeed from there and revert NotTokenOwner for others). Re-rated LOW to INFORMATIONAL:
    PQ-17 migration notice — claims on vouchers revert only once the signer''s account takes real code, until the
    owner stores a new key; an EIP-7702 delegation keeps working. In use (5 transactions in 90 days; the cited claim
    paid 0.3 ETH); the sale window is open at the block (opens 2026-11-17, closes 2026-11-25). Open questions kept:
    who holds the signer key and who controls the owner metaproxy 0xed0b7f17f60b are not shown on chain. Author
    and refuter agree (the refuter disassembled the code, re-ran 12 checks including the dossier''s replays, and
    read the setter''s guard at the block); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold at block 26,438,999: the voucher's ecrecover returns the stored slot-2 signer; replays revert only with real code at the signer; eth_call shows setSigner works from owner 0xed0b7f17."
  claims: "db3417d3a0cd4b4682f7b0855153eb60de6e0f79020d93373c36ecfad48f1e38"
related: []
---

## What happens

A buyer claims a paid mint with a voucher signed by one stored key; the contract recovers the voucher's signer and compares it with that stored address. If that key's account takes real code, recovery fails and claims revert; an EIP-7702 delegation keeps working.

## Evidence

- [The runtime code](https://etherscan.io/address/0x542fba1a58da3585014f15946e4221e0a7d3d571#code) keeps one voucher signer in storage; setSigner replaces it and the owner guards it.
- A real [claim](https://etherscan.io/tx/0xbd9a93f7a8d3151431a8c8dfbb04453ae1703cd6d040b74df548b6d42c5499a9) paid 0.3 ETH and succeeded; under the change it reverts once the signer's account holds real code.

## Reviewer notes

### Mechanism

The payable mint entry (selector 0x9ba36850) passes a reentrancy flag in slot 4, then the sale window: windowOpens() returns 2026-11-17 16:00 UTC and windowCloses() 2026-11-25 05:59:59 UTC, and the entry reverts OutsideWindow outside them, so the signed path is live at the block. The voucher comes from raw calldata at fixed offsets (recipient, payee, name, price, deadline); past its deadline the entry reverts VoucherExpired. The code hashes the attached 137-byte proof block chunk by chunk, hashes the voucher EIP-712 style with a domain separator held as a constant, and recovers the voucher's signer with ecrecover, giving the precompile all remaining gas, with an s at most half the curve order and a zero-address check. A recovered address that is not the stored signer reverts BadVoucher. The stored signer is storage slot 2, which signer() returns. On a match the claim pays the voucher price (the cited claim paid 0.3 ETH to the owner contract) and mints into two companion registries. setSigner(address) writes the signer slot; its guard accepts a caller that is the owner of either companion registry (both return 0xed0b7f17d27df8437253a640e904bd18e679f60b at the block) and reverts NotTokenOwner otherwise. Under EIP-8151 an account with real code recovers as nothing, so a signer whose account takes real code no longer matches and claims on its vouchers revert; the study's replay of the cited claim shows exactly that, and an EIP-7702 delegation still recovering.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer that holds code: the final and legacy ERC-1271 selectors are absent from the runtime code (checked).
- Ruled out: A fixed gas amount to the precompile: the recovery runs with all remaining gas, and the study's replay of the real claim under the change with nobody migrating succeeds.
- Ruled out: A signature another party holds and has acted on before the check: the voucher is verified inside the same claim that acts on it, so the signer cannot strand a reliance by migrating.
- Ruled out: A comparison with the caller or the transaction sender: the cited claim's sender is not the stored signer, and the study's trace marks no recovery as the sender.
- Ruled out: An unused implementation: five transactions called the address in the 90 days to the block and the latest claim succeeded.

### Questions

- Who holds the voucher signer key 0x96d53ab1b4ba079fdcc29a7cd9f1fda372c432c6 is not shown on chain; the key has never sent a transaction.
- Who controls the owner contract 0xed0b7f17d27df8437253a640e904bd18e679f60b that may call setSigner is not shown on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
