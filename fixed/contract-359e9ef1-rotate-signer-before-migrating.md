---
id: contract-359e9ef1-rotate-signer-before-migrating
format: 2
title: Reward payouts stop if the withdrawal key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the withdrawal key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  code: bytecode
  code_url: https://etherscan.io/address/0x359e9ef12132ea2a49701f838b5cdfbc13771aaf#code
  proxy_of: '0x71ba14d064e625a6ca66e6d1f47e5685ab27c726'
  copies: 3
  family: 1054f6cc59192e9df7670e33fb014629
  upgradeable: 'yes'
  admin: '0x3cb28583b897c91df17eeb50213f105ca12e12c5'
value:
  usd: 39
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new withdrawal key with setPublicKey before the current key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x71ba14d064e625a6ca66e6d1f47e5685ab27c726'
  has: 60019060a0016020604051602081039080840390855afa158015611026573d6000803e3d6000fd5b5050604051601f1901516000546001600160a01b03908116911614
  says: the code calls ecrecover (address 1) with all remaining gas and compares the result with the address in
    storage slot 0
  for:
  - evidence-1
  - justification
  - what
- id: key
  call: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  fn: getPublicKey()(address)
  is: '0x8d7a742f5f94b609e061ad118e79c2a18d3295b5'
  says: the stored withdrawal key
  for:
  - what
- id: slot0
  storage: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  slot: '0x0'
  is: '0x0000000000000000000000648d7a742f5f94b609e061ad118e79c2a18d3295b5'
  says: slot 0 holds the withdrawal key (with the fee ratio, 100, above it)
  for:
  - evidence-1
- id: keycode
  code: '0x8d7a742f5f94b609e061ad118e79c2a18d3295b5'
  is: empty
  says: the withdrawal key's account has no code at the block
  for:
  - what
- id: badsig-multi
  call: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  data: '0xae2915f700000000000000000000000000000000000000000000000000000001ac6824b4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004111ff9d2350843481181ac33a6d19de271ec4e582481edc3f034c2f1c04174db705e3bd17c80f83f01a8f0f32fc91fa68cf4d276b9d680bfb7665dd942f494be10000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x1027aa0b'
  says: withdrawMultiToken with a signature from another key reverts InvalidSign
  for:
  - evidence-1
  - what
- id: badsig-single
  call: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  data: '0xd1caaa6100000000000000000000000000000000000000000000000000000001ac6824b4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004111ff9d2350843481181ac33a6d19de271ec4e582481edc3f034c2f1c04174db705e3bd17c80f83f01a8f0f32fc91fa68cf4d276b9d680bfb7665dd942f494be10000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x1027aa0b'
  says: withdrawToken with a signature from another key reverts InvalidSign
  for:
  - evidence-1
  - what
- id: setkey-owner
  call: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  data: '0x097eb759000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x719eee3ab559f24492d48dc17edd90e2e93aa076'
  is: ''
  says: the owner can call setPublicKey to replace the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setkey-other
  call: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  data: '0x097eb759000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: any other caller of setPublicKey is refused (OwnableUnauthorizedAccount)
  for:
  - evidence-2
- id: owner
  call: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  fn: owner()(address)
  is: '0x719eee3ab559f24492d48dc17edd90e2e93aa076'
  says: the owner that can replace the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x719eee3ab559f24492d48dc17edd90e2e93aa076'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x719eee3ab559f24492d48dc17edd90e2e93aa076'
  min: 4
  says: the owner has sent transactions
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  is: 20834879862019970
  says: the contract holds 0.0208 ETH
  for:
  - evidence-3
  - whose
- id: uid
  call: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  data: '0x164cbaba00000000000000000000000000000000000000000000000000000001ac6824b4'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004a05367d1d1782000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000001388'
  says: user id 7187473588 is credited 20834879862019970 wei, the whole ETH balance, and 0.005 USDT
  for:
  - evidence-3
  - what
  - whose
- id: deposit
  tx: '0x928cc912829cbff653faa61c3dfaaac234d3db6c4eda7b46ce97c8b586c69ae5'
  to: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  ok: true
  says: a user's reward payment of 0.0089 ETH to user id 7187473588
  for:
  - what
  - whose
- id: lastwd
  tx: '0x19d114f0f5b41482da7ebdf848a6611b7d33be10c8db73f9c4a30526f940f8ee'
  to: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  ok: true
  says: a signed withdrawal that paid out at block 23,181,451
  for:
  - evidence-3
- id: slotat
  storage: '0x359e9ef12132ea2a49701f838b5cdfbc13771aaf'
  slot: '0x0'
  is: '0x0000000000000000000000648d7a742f5f94b609e061ad118e79c2a18d3295b5'
  at: 23181451
  says: slot 0 held the same key at that withdrawal's block
  for:
  - evidence-3
- id: admin
  call: '0x3cb28583b897c91df17eeb50213f105ca12e12c5'
  fn: owner()(address)
  is: '0x719eee3ab559f24492d48dc17edd90e2e93aa076'
  says: the same owner owns the ProxyAdmin that can upgrade the proxy
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified reward vault (a proxy; read from the bytecode and a decompile): both withdrawal functions
    pay only against an ECDSA signature equal to one stored key (no ERC-1271, recovery with all gas, ETH sent with
    all gas); the live owner can replace the key with setPublicKey first. A migration notice (PQ-17), re-rated from
    the old LOW to INFORMATIONAL; a candidate. The refuter answered unsure on one attempt: withdrawal 0x8b24af7f
    used 125,616 of its 127,780 gas and a read-only call at its parent block reverts at 126,500, so it might fail
    under EIP-8151 on its sender''s gas limit (PQ-18), which only a fork replay can settle and the dossier has none.
    The reader named that in the card''s ruled-out notes and left the notice as it was; a PQ-18 card is a separate
    row if a replay shows it fails.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode check shows ecrecover compared with slot 0 (key 0x8d7a\u202695b5, no code); wrong-key calls revert InvalidSign; owner's setPublicKey succeeds, others get OwnableUnauthorizedAccount."
  claims: "114ac6766256c8997593dab6c67044ec5c802128577d03154c2dd9b266bbe1bb"
related: []
---

## What happens

This contract holds rewards that users pay to user ids, and pays them out against a signature from one stored withdrawal key. If that key's account moves to real code, withdrawals stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x71ba14d064e625a6ca66e6d1f47e5685ab27c726#code) recovers each withdrawal signature with ecrecover and reverts unless it is the key stored in the contract.
- [setPublicKey](https://etherscan.io/address/0x359e9ef12132ea2a49701f838b5cdfbc13771aaf#writeProxyContract) replaces that key; the owner, an account with no code, can call it and others are refused.
- [Its latest known withdrawal](https://etherscan.io/tx/0x19d114f0f5b41482da7ebdf848a6611b7d33be10c8db73f9c4a30526f940f8ee) passed with the same key; its 0.02 ETH is credited to one user id.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x71ba14d0. withdrawToken (0xd1caaa61) and withdrawMultiToken (0xae2915f7) take a user id, a recipient, the tokens and amounts, a deadline and a signature; the shared check calls the ecrecover precompile (address 1, all remaining gas) and compares the result with the address in the low 160 bits of storage slot 0 (getPublicKey), reverting with InvalidSign (0x1027aa0b) otherwise; the used signature's hash is stored (usedSignHashes). The amount is taken from the id's balance, less feeRatio (100, i.e. 1 %) sent to feeReceiver; ETH goes out by CALL with all gas. reward (0x185f755c) credits ETH or a token to a user id; anyone can pay. setPublicKey (0x097eb759) writes slot 0 and reverts OwnableUnauthorizedAccount (0x118cdaa7) for anyone but owner() (OpenZeppelin v5 namespaced slot). The owner 0x719eee3a is an account without code that has sent transactions; it also owns the ProxyAdmin 0x3cb28583, so it can upgrade. The key 0x8d7a742f has no code and nonce 0 (it signs off chain).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a key with code: the recovered address is compared directly with slot 0, and a signature from another key reverts InvalidSign in both withdraw functions.
- Ruled out: a direct path without the signature: the code's selectors are only withdrawToken, withdrawMultiToken, reward, setPublicKey, setFeeRatioAndReceiver, initialize, ownership functions and views; no owner function pays out an id's balance (an upgrade through the ProxyAdmin could).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 passes GAS. ETH payouts are CALLs with all gas, not 2,300-gas transfers.
- Ruled out: a signature another party already acted on: each withdrawal signature carries a deadline and is used in the call that pays out.
- Ruled out: a key that cannot sign today: the key's account has no code at the block, and slot 0 held the same key at the latest known withdrawal.
- Ruled out: possible sender-gas-limits lead, not settled: four past withdrawals left under 3,100 gas between their limit and their gas used (0xbbf8667d6d1083b560ce8341e1b41264dc624036486bd0bbb4cb480009d0f1b0: 927); the dossier lists no replay, so whether one fails under EIP-8151 on its sender's limit is not established.
- Ruled out: other copies: the code family has 3 addresses in the study's data; the dossier names none of the others.
- Ruled out: a sender-gas-limit failure (PQ-18), left to the reader: withdrawal 0x8b24af7f used 125,616 of its 127,780 gas and a read-only call at its parent block reverts at 126,500, so EIP-8151's 3,100 extra gas may break it as sent; only a fork replay can say, and the dossier has none. If it fails, that is a separate card; this notice holds either way.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
