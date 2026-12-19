---
id: highperplexitytoken-761bf6ac-signed-shortcut-lost
format: 2
title: hP token holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only signed approvals and delegation, and only by moving to real code; approve and
  delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  name: highPerplexityToken
  code: bytecode
  code_url: https://etherscan.io/address/0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x82cf6543b5964da47c34946fcbb89ecc9bf1c8e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code; permit and delegateBySig
  stop working.
evidence_level: bytecode
checks:
- id: name
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: name()(string)
  is: highPerplexityToken
  says: the token calls itself highPerplexityToken
  for:
  - name
- id: symbol
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: symbol()(string)
  is: hP
  says: the token's symbol is hP
  for:
  - what
- id: code
  code: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  is: contract
  bytes: 9411
  says: the address runs 9,411 bytes of its own code
  for:
  - notes
- id: impl-slot
  storage: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: permit-sel
  selector: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
- id: dbs-sel
  selector: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed delegateBySig function
  for:
  - action
  - evidence-1
  - justification
- id: no-1271
  bytecode: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  has: 20c13b0b
  absent: true
  says: the code never calls the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: ec-call
  bytecode: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recover routine staticcalls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bf83f09e01eeff3672037144171857fc46872d1b819fd003ae812e05693c0c0473b8d50018b2cc393f5e1d12908fe83a53235d80f7864f26853ef7e889d66e149'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bf83f09e01eeff3672037144171857fc46872d1b819fd003ae812e05693c0c0473b8d50018b2cc393f5e1d12908fe83a53235d80f7864f26853ef7e889d66e149'
  reverts_with: '0x4b800e46000000000000000000000000697f885e573f9bcf65890a8e028fdf4bfcfae81a0000000000000000000000002222222222222222222222222222222222222222'
  says: 'the same signature under another owner reverts with the invalid-signer error: the recovered address must
    be the owner'
  for:
  - evidence-2
  - what
- id: dbs-ok
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bbafc53ae2407e133cf5dcff7fddb14afbabcbd05c442c02c392f0cfa7657633076e25c322226ce27583a8f03a0ea896bf8ce9817a33f7ec303a79cd28085ce47'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: a delegateBySig signed by a holder with nonce 0 is accepted at the block
  for:
  - what
- id: dbs-wrong
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bbafc53ae2407e133cf5dcff7fddb14afbabcbd05c442c02c392f0cfa7657633076e25c322226ce27583a8f03a0ea896bf8ce9817a33f7ec303a79cd28085ce47'
  reverts_with: '0x752d88c0000000000000000000000000ba3765c674a08731339ca435ee0fb43d625602710000000000000000000000000000000000000000000000000000000000000000'
  says: changing the signed nonce makes another address recover, whose nonce does not match
  for:
  - what
- id: approve-direct
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder approves a spender by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: a holder delegates by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: not-paused
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: pause-gated
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: pause()
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x118cdaa70000000000000000000000003333333333333333333333333333333333333333'
  says: 'only the owner can pause: another caller reverts with the unauthorized-account error'
  for:
  - what
- id: permit-paused
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bf83f09e01eeff3672037144171857fc46872d1b819fd003ae812e05693c0c0473b8d50018b2cc393f5e1d12908fe83a53235d80f7864f26853ef7e889d66e149'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000082cf6543b5964da47c34946fcbb89ecc9bf1c8e301'
  is: 0x
  says: with the pause flag set, the same permit is still accepted
  for:
  - what
- id: dbs-paused
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bbafc53ae2407e133cf5dcff7fddb14afbabcbd05c442c02c392f0cfa7657633076e25c322226ce27583a8f03a0ea896bf8ce9817a33f7ec303a79cd28085ce47'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000082cf6543b5964da47c34946fcbb89ecc9bf1c8e301'
  is: 0x
  says: with the pause flag set, the same delegateBySig is still accepted
  for:
  - what
- id: transfer-paused
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x82cf6543b5964da47c34946fcbb89ecc9bf1c8e3'
  override:
    '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000082cf6543b5964da47c34946fcbb89ecc9bf1c8e301'
  reverts_with: '0xd93c0665'
  says: 'with the pause flag set, a transfer reverts: the pause stops transfers only'
  for:
  - what
- id: owner
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: owner()(address)
  is: '0x82Cf6543b5964da47c34946FCBB89ecc9Bf1C8e3'
  says: the owner is 0x82cf…c8e3
  for:
  - notes
- id: owner-code
  code: '0x82cf6543b5964da47c34946fcbb89ecc9bf1c8e3'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  is: '30969883241424'
  says: the token holds 30,969,883,241,424 wei of ETH
  for:
  - notes
- id: sendeth-owner
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  data: '0x64a197f3000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000001c2abce3abd0'
  from: '0x82cf6543b5964da47c34946fcbb89ecc9bf1c8e3'
  is: 0x
  says: the owner can send all of that ETH out with sendETH
  for:
  - notes
- id: sendeth-other
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  data: '0x64a197f300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x118cdaa70000000000000000000000003333333333333333333333333333333333333333'
  says: another caller cannot use sendETH
  for:
  - notes
- id: self-bal
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  is: '500000000000000000000'
  says: the token contract holds 500 hP of its own token
  for:
  - notes
- id: supply
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: totalSupply()(uint256)
  is: '1600000000000000000000'
  says: the supply is 1,600 hP
  for:
  - notes
- id: owner-bal
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x82cf6543b5964da47c34946fcbb89ecc9bf1c8e3'
  is: '0'
  says: the owner holds no hP
  for:
  - notes
- id: holder-bal
  call: '0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaa916b793faf1c19011de1e5fdb534784ca753d7'
  is: '1100000000000000000000'
  says: 'another account holds 1,100 hP: the token is in use'
  for:
  - notes
- id: holder-code
  code: '0xaa916b793faf1c19011de1e5fdb534784ca753d7'
  is: empty
  says: that holder has no code at the block
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-761bf6ac, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified hP token, judged from bytecode and calls: permit and delegateBySig accept only ECDSA,
    no ERC-1271; a holder whose account takes real code loses both and keeps approve and delegate. INFORMATIONAL
    PQ-19 candidate; live (the pause flag does not stop either). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/delegateBySig recover via ecrecover with no 1271 selector; calls show both accepted, unpaused or paused, and approve/delegate work directly"
  claims: "106156fe878c72d0c79afc2552ef42e7a3db0d24d24aeea11959d0985d77a1b8"
related: []
---

## What happens

The hP token's permit and delegateBySig act for whoever an ECDSA signature recovers, with no ERC-1271 path. Both are live: the owner's pause stops transfers, not them. A holder whose account takes real code loses both but keeps approve and delegate; an EIP-7702 delegation still signs.

## Evidence

- [The code](https://etherscan.io/address/0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e#code) is unverified; permit and delegateBySig recover the signer with the ecrecover precompile and ask no ERC-1271.
- [At the block](https://etherscan.io/address/0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e#code) a valid permit is accepted and the same signature for another owner reverts.
- [The code](https://etherscan.io/address/0x761bf6ac0e833fcf3e7e4d74fee3f32d8aa22b8e#code) lets a holder call approve and delegate directly, with no signature.

## Reviewer notes

### Mechanism

Unverified runtime code (9,411 bytes, EIP-1967 slot empty) read from its bytecode and by calls at the block. The recover routine staticcalls the ecrecover precompile at 0x01 with all remaining gas. permit requires the recovered address to equal the owner argument, else it reverts with the invalid-signer error, and sets the allowance. delegateBySig takes the recovered address as the delegator and requires its nonce, else it reverts with the invalid-nonce error. The token is not paused; only the owner can pause, and with the pause flag set by a storage override permit and delegateBySig still succeed while transfer reverts. approve and delegate act for the caller with no signature. The owner 0x82cf...c8e3 holds an EIP-7702 delegation; it can send the token's ETH out with sendETH, which other callers cannot use. Of the 1,600 hP supply, the token contract holds 500 and one account without code 1,100; the owner holds none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount: the precompile gets all remaining gas; the dossier lists no replay for this code.
- Ruled out: a closed or dormant path: a valid permit and a valid delegateBySig are accepted at the block, and the owner's pause does not stop them.
- Ruled out: a proxy or unused implementation: the address runs its own 9,411 bytes, the EIP-1967 slot is empty, and accounts hold its supply.
- Ruled out: holdings: 500 hP of its own token and 30,969,883,241,424 wei of ETH; the ETH can leave through the owner's sendETH, with no signature.

### Questions

- No verified source exists for this address; the reading is from bytecode and calls at the block and needs a second check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
