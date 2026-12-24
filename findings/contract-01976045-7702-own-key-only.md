---
id: contract-01976045-7702-own-key-only
format: 2
title: Account can no longer change its factory if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; as real code the account's own signature is refused, so it cannot
  change its factory.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x019760458a3f203157b41731d12a732daae2984a'
  code: bytecode
  code_url: https://etherscan.io/address/0x019760458a3f203157b41731d12a732daae2984a#code
  copies: 50
  family: '0xca3c7131d29dfd7d8f281d67905670fd53e7881ac1b0d917d638c75054488a26'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x019760458a3f203157b41731d12a732daae2984a'
  is: delegation
  target: '0x5e0e959a1a1975a41ad2a7a47a86138408e52020'
  bytes: 23
  says: the account's code is an EIP-7702 delegation to 0x5e0e959a
  for:
  - action
  - evidence-1
  - justification
  - what
- id: implcode
  code: '0x5e0e959a1a1975a41ad2a7a47a86138408e52020'
  is: contract
  bytes: 2977
  says: the delegate runs 2,977 bytes of code
  for:
  - evidence-1
  - what
- id: nonce
  nonce: '0x019760458a3f203157b41731d12a732daae2984a'
  is: 2
  says: the account is an EOA with nonce 2
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x019760458a3f203157b41731d12a732daae2984a'
  is: '1055065793460'
  says: the account holds 0.000001055 ETH
  for:
  - notes
- id: factory
  call: '0x019760458a3f203157b41731d12a732daae2984a'
  fn: authorizedFactory()(address)
  is: '0x0265abb4be4e1c4ffb527e0221f7a3deb43f2d94'
  says: the account's stored factory is 0x0265abb4
  for:
  - notes
- id: fnonce
  call: '0x019760458a3f203157b41731d12a732daae2984a'
  fn: factoryNonce()(uint256)
  is: '7'
  says: the account's own signature has set its factory seven times
  for:
  - evidence-3
- id: factoryslot
  storage: '0x019760458a3f203157b41731d12a732daae2984a'
  slot: '0x4c3932ea859169f0ef910ea71ac1e3cc19516fc86d47ccd9f9b8487330656742'
  is: '0x0265abb4be4e1c4ffb527e0221f7a3deb43f2d94'
  says: the factory sits in the slot the code writes it to
  for:
  - notes
- id: ownsig
  bytecode: '0x5e0e959a1a1975a41ad2a7a47a86138408e52020'
  has: 60015afa156103bd575f516001600160a01b031680156103ae5730036103ae57
  says: the code calls ecrecover, masks the answer to an address, rejects zero and requires it to equal the address
    the code runs at
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ercreject
  call: '0x019760458a3f203157b41731d12a732daae2984a'
  fn: authorizeFactory(address,uint256,uint256,bytes)
  args:
  - '0x0265abb4be4e1c4ffb527e0221f7a3deb43f2d94'
  - 7
  - 1795969479
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  reverts_with: '0x8baa579f'
  says: a factory change at the current nonce and a future deadline, signed by another key, is refused as an invalid
    signature
  for:
  - evidence-2
  - what
- id: erc1271
  selector: '0x5e0e959a1a1975a41ad2a7a47a86138408e52020'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point, so a signer with code is not asked another way
  for:
  - what
- id: execgate
  call: '0x019760458a3f203157b41731d12a732daae2984a'
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0x
  from: '0x0265abb4be4e1c4ffb527e0221f7a3deb43f2d94'
  is: 0x
  says: the stored factory can make the account execute without any signature from the account
  for:
  - evidence-3
  - what
- id: notauth
  call: '0x019760458a3f203157b41731d12a732daae2984a'
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0x
  reverts_with: '0xea8e4eb5'
  says: a caller other than the stored factory is refused
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01976045, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Account 0x01976045: a PQ-20 migration notice, kept (candidate, unverified delegate). The account''s
    code is a 23-byte EIP-7702 delegation to 0x5e0e959a; its authorizeFactory recovers the signer and requires it
    to equal ADDRESS, with no ERC-1271 entry point, so as real code the account could not change its factory. execute
    stays gated on the stored factory, so the impact is liveness, not funds-locked. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the account's 23-byte delegation runs logic whose authorizeFactory recovers the signer and requires it to equal ADDRESS, with no ERC-1271 entry point, and execute stays gated on the stored factory; the card states that the factory keeps its power."
  claims: "40471a3397ce24e4774a6d00659546f572f8c8f45a54d038e4bfa0544ba1c31d"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: the account is an EOA (nonce 2) with a 23-byte EIP-7702 delegation to the 2,977-byte logic, whose authorizeFactory recovers with ecrecover, rejects a zero answer and requires the result to equal the account itself (a foreign signature at the current nonce reverts), only the stored factory can execute for it, and no ERC-1271 entry point exists."
  claims: "40471a3397ce24e4774a6d00659546f572f8c8f45a54d038e4bfa0544ba1c31d"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account is an EIP-7702 delegation to 0x5e0e959a1a1975a41ad2a7a47a86138408e52020. All 14 checks re-ran ok on the node at block 26,438,999."
  claims: "c07452fcc5eebc0c099948f25fb746237db1e6a8facdd0cc0fe632578926656b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ownsig bytes require the recovered address to equal ADDRESS; ercreject (foreign signature, nonce 7) reverts 0x8baa579f; execgate and notauth show only the stored factory executes."
  claims: "3b10e39c83a440aac0b691dbffcc377058d53ac1438d185b9fd0d79a16ade2fa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The account's 7702 delegate requires the recovered signer to equal ADDRESS (ownsig), a foreign signature reverts (ercreject), no 1271 path; only the stored factory executes"
  claims: "6e17a8849518fadc8efda281f2dc4fc5ca73efab29829e3643478756a8a81c36"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 30 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "25e596bb4527d03c92d151b88632595c64d84e2e70c692fd67f9ad4143d5032a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 50, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "38a81378ca7bac8506a8c5d0d36cbf6868b80c257de59575fb375e9569143b98"
related: []
---

## What happens

The account runs its logic through an EIP-7702 delegation, which keeps working. It accepts a new factory, the contract allowed to execute for it, only on a signature that recovers to the account. As real code it cannot change its factory; the factory it already has stays allowed to execute for it.

## Evidence

- The [account](https://etherscan.io/address/0x019760458a3f203157b41731d12a732daae2984a) is an EIP-7702 delegation to 0x5e0e959a1a1975a41ad2a7a47a86138408e52020.
- The [logic](https://etherscan.io/address/0x5e0e959a1a1975a41ad2a7a47a86138408e52020#code) recovers the signer and requires it to be the account itself, so a factory change from another key fails.
- Only the [stored factory](https://etherscan.io/address/0x019760458a3f203157b41731d12a732daae2984a) can execute for it, and its own key has authorised a factory seven times.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 2) whose code is the EIP-7702 delegation indicator to 0x5e0e959a1a1975a41ad2a7a47a86138408e52020, 2,977 bytes of unverified code. Its dispatcher has nine selectors: version, authorizedFactory, factoryNonce, execute, executeBatch, authorizeFactory and three token receiver hooks. Only authorizeFactory(address,uint256,uint256,bytes) (0xe63b0202) takes a signature: it checks the deadline, requires the factory to have code, requires the nonce to equal factoryNonce, builds an EIP-712 digest whose domain binds chain 1 and the account's own address, calls ecrecover with all gas, rejects a zero answer and requires the recovered address to equal ADDRESS; it then writes the factory to slot 0x4c3932ea859169f0ef910ea71ac1e3cc19516fc86d47ccd9f9b8487330656742 and increments the counter at slot ...6743. execute(address,uint256,bytes) and executeBatch require msg.sender to equal that stored factory and forward its calls; anyone else gets NotAuthorized. No ERC-1271 entry point exists. As a delegation the account keeps recovering under EIP-8151; with real code, ecrecover would return nothing for it and EIP-3607 would stop it sending.

### Checks

- Header facts: this address alone, at block 26,438,999; 50 accounts delegate to this code (its copies list).
- Ruled out: another key or an ERC-1271 path: the code has no isValidSignature selector and no stored signer; a factory change at the current nonce (7) with a future deadline and a foreign signature reverts InvalidSignature.
- Ruled out: funds-locked: not claimed. execute is open to the stored factory with no signature from the account (a call from 0x0265abb4be4e1c4ffb527e0221f7a3deb43f2d94 succeeds), so this logic does not lock what the account holds.
- Ruled out: fixed-gas-recovery: the precompile gets all gas (GAS then STATICCALL), so EIP-8151's higher price cannot make the call fail; the dossier holds no replay of this account's transactions.
- Ruled out: breaks-by-itself: the account's code is a delegation, which EIP-8151 still recovers, and the dossier replays no real transaction of it, so nothing fails on activation.
- Ruled out: unused-implementation: this address is the account in use (nonce 2, factory counter 7), not the delegate 0x5e0e959a; the delegate and the other addresses that run its code are their own rows.
- Ruled out: the factory's own code: not read for this card beyond the gate on execute; what the factory does with the power the account gave it belongs to its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 51 -> 50, all accounts on the delegate at the block; keyed by it (#3670).
