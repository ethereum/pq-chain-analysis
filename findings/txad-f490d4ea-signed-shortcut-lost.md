---
id: txad-f490d4ea-signed-shortcut-lost
format: 2
title: TXAD holders whose accounts take real code lose permit and signed delegation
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
  address: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  name: TXAD
  code: bytecode
  code_url: https://etherscan.io/address/0xf490d4ea1626b683413dc9f7a5449c537f709941#code
  copies: 3
  family: 6c3fd41279d2a8b6ed26ce30cd7e0528
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code; permit and delegateBySig
  stop working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
- id: dbs-sel
  selector: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed delegateBySig function
  for:
  - action
  - evidence-1
  - justification
- id: no-1271
  selector: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: no-pause
  selector: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: ec-call
  bytecode: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  has: 600060018787878760405160008152602001604052604051611dd39493929190612fb2565b6020604051602081039080840390855afa
  says: the recover routine calls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-err
  bytecode: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the code carries the ERC20Permit invalid signature error text
  for:
  - evidence-1
- id: permit-ok
  call: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bd9244a27c42046bc2fc7b84e4630cf9bcf74edf12be7d81aefc7677b1edd22475af395708ee11bdd77c45ee2726612e131c1ab74adfdcc401ac05336fe2f1c4c'
  is: 0x
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong
  call: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bd9244a27c42046bc2fc7b84e4630cf9bcf74edf12be7d81aefc7677b1edd22475af395708ee11bdd77c45ee2726612e131c1ab74adfdcc401ac05336fe2f1c4c'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature under another owner reverts: the recovered address must be the owner'
  for:
  - evidence-2
  - what
- id: dbs-ok
  call: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cf0605f38d72f7a059c2bcb6afe4376214dfffd18447e3207e799c3d052b27f2d7aaef9e027c987881ea77469109663428b66199a26e5fcfafe9ca6cff020dc42'
  is: 0x
  says: a delegateBySig signed by a holder with nonce 0 is accepted at the block
  for:
  - what
- id: dbs-wrong
  call: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cf0605f38d72f7a059c2bcb6afe4376214dfffd18447e3207e799c3d052b27f2d7aaef9e027c987881ea77469109663428b66199a26e5fcfafe9ca6cff020dc42'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: changing the signed nonce makes another address recover, whose nonce does not match
  for:
  - what
- id: approve-direct
  call: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: the holder approves the same spender by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  call: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: the holder delegates to the same address by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tx-permit
  tx: '0x4e7d6ad96799c35f6c9b74aa1d3ab1b9398e8e8970c33f1c7df78bbae1d0d62c'
  to: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  ok: true
  says: a real permit call to the token succeeded at block 20,483,161
  for:
  - evidence-2
- id: name
  call: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  fn: name()(string)
  is: TXAD
  says: the token calls itself TXAD
  for:
  - name
  - what
- id: mint-closed
  call: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  fn: mint(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xd0cd08f36b3163d5af37343cf9293acdbcb0031a'
  reverts_with: ALREADY_MINTED
  says: the manager cannot mint again at the block
  for:
  - notes
- id: code
  code: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  is: contract
  bytes: 15342
  says: the address runs 15,342 bytes of its own code
  for:
  - notes
- id: impl-slot
  storage: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  is: '0'
  says: the token holds no ETH at the block
  for:
  - notes
- id: self-bal
  call: '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  is: '0'
  says: the token holds none of its own token
  for:
  - notes
- id: spam-bal
  call: '0x19a90cabc4b46641a2724702093a9dc81db46f80'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf490d4ea1626b683413dc9f7a5449c537f709941'
  is: '1400000'
  says: it holds 1.4 units (6 decimals) of an unpriced token sent to it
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
- who: r-f490d4ea, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified TXAD token, judged from bytecode: permit and delegateBySig accept only ECDSA signatures,
    no ERC-1271; a holder whose account takes real code loses both and keeps approve and delegate. INFORMATIONAL
    PQ-19 candidate; live (only deadlines and nonces guard them). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/dbs-ok accept and permit-wrong/dbs-wrong revert at the block, no 1271 or pause selector, approve/delegate direct succeed; bytecode shows sole STATICCALL at 0x1de4"
  claims: "832e950f9c8f6e271ad2cd552df6b84d357c1e329c62095831fdacdd2ce81e9c"
related: []
---

## What happens

TXAD is a voting token whose permit and delegateBySig act for the address an ECDSA signature recovers, with no ERC-1271 path. Both are live at the block. A holder whose account takes real code loses them; approve and delegate still work, and an EIP-7702 delegation still signs.

## Evidence

- [The code](https://etherscan.io/address/0xf490d4ea1626b683413dc9f7a5449c537f709941#code) is unverified; permit and delegateBySig recover the signer with the ecrecover precompile and ask no ERC-1271.
- [A permit](https://etherscan.io/tx/0x4e7d6ad96799c35f6c9b74aa1d3ab1b9398e8e8970c33f1c7df78bbae1d0d62c) succeeded in 2024; at the block a valid permit is accepted and the same signature for another owner reverts.
- [The code](https://etherscan.io/address/0xf490d4ea1626b683413dc9f7a5449c537f709941#code) lets a holder call approve and delegate directly, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (15,342 bytes, no delegatecall; its only call is one STATICCALL). It carries the OpenZeppelin ERC20Votes and ERC20Permit error texts, the Permit typehash 0x6e71edae... at 0x0de4 and the Delegation typehash 0xe4832905... at 0x0ce6. Both digests go through one recover routine at 0x1dae that calls the precompile at 0x01 with all remaining gas (PUSH1 1 ... GAS STATICCALL at 0x1de4) and rejects a zero result. permit requires the recovered address to equal the owner argument (EQ at 0x0e8a, else 'ERC20Permit: invalid signature') and sets that owner's allowance. delegateBySig takes the recovered address as the delegator and requires its nonce (else 'ERC20Votes: invalid nonce'). Guards on both are only the per-signature deadline and the per-holder nonce; the code has no pause selector and no owner gate on either. approve and delegate act for the caller with no signature. mint(address) is gated on a constant manager and on a zero supply, and the supply is not zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with real code: neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount: the precompile gets all remaining gas, so nothing fails at activation with nobody migrating; the dossier lists no replay for this code.
- Ruled out: a closed or dormant path: a valid permit and a valid delegateBySig are accepted at the block, and no pause() selector is in the code.
- Ruled out: a missing direct path: approve and delegate from the same address succeed at the block.
- Ruled out: a proxy: the address runs 15,342 bytes of its own code and the EIP-1967 implementation slot is empty.
- Ruled out: a second mint: mint from the manager reverts with ALREADY_MINTED at the block.
- Ruled out: holdings: no ETH and none of its own token; it holds 1.4 units of an unpriced spam token (0x19a90cab..., 6 decimals), the only token Etherscan lists for it, and it has no function that moves tokens it holds. Two more addresses run this code; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
