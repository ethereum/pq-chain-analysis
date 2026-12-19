---
id: contract-7b359492-signed-shortcut-lost
format: 2
title: Signed orders of this order helper stop if either fixed key takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signed orders are lost, and only if a fixed key moves to real code; the owner's direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b#code
  copies: 2
  family: 08fde0aa87866469de2b95acfea3f2d5
  upgradeable: 'no'
value:
  usd: 3760
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep both fixed signing keys free of real code while orders need this contract's signature, or validate
  orders directly.
evidence_level: bytecode
checks:
- id: sig-fn
  selector: '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  fn: isValidSignature(bytes32,bytes)
  says: the code has ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: execute-fn
  selector: '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  fn: execute(address,uint256,bytes)
  says: the code has execute(address,uint256,bytes), gated on the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-fn
  selector: '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  fn: withdraw(uint256)
  says: the code has withdraw(uint256), gated on the owner, sending WETH
  for:
  - evidence-1
  - whose
- id: owner-const
  bytecode: '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  has: 53e3a3bc2762a5f683751de3efe1bdf9631008c41614
  says: the owner address is a constant in the code, compared with EQ
  for:
  - whose
- id: recover-allgas
  bytecode: '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to the ecrecover precompile (address 1) forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-code
  code: '0x53e3a3bc2762a5f683751de3efe1bdf9631008c4'
  is: delegation
  says: the owner account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  is: '2083543192755583111'
  says: the contract holds about 2.08 WETH
  for:
  - whose
- id: seaport-tx
  tx: '0x90e736663658933b61df8dd691c54734fed0e8d61fb95210cc87c0c8ac47e449'
  to: '0x0000000000000068f116a894984e2db1123eb395'
  ok: true
  says: a Seaport fulfilment of an order offered by this contract succeeded
  for:
  - evidence-2
  - what
- id: second-signer
  bytecode: '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  has: 7f0000000000000000000000006fb54e14163c4cb3bc09d9452b12cb53c220f256
  says: a second signer constant is pushed and compared with the recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-const-cmp
  bytecode: '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  has: 7f00000000000000000000000053e3a3bc2762a5f683751de3efe1bdf9631008c4
  says: the owner constant is the second comparison
  for:
  - action
  - evidence-1
  - justification
  - what
- id: second-signer-eoa
  code: '0x6fb54e14163c4cb3bc09d9452b12cb53c220f256'
  is: empty
  says: the second signer is an EOA
  for:
  - what
- id: second-signer-live
  nonce: '0x6fb54e14163c4cb3bc09d9452b12cb53c220f256'
  min: 45
  says: the second signer has sent transactions
  for:
  - action
- id: claimable-call
  bytecode: '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  has: 7f8ad0838d00000000000000000000000000000000000000000000000000000000
  says: isValidSignature staticcalls selector 0x8ad0838d on 0xb1911d8f… for the owner path
  for:
  - evidence-1
  - justification
  - what
- id: exec-call
  bytecode: '0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b'
  has: 457865637574696f6e206661696c6564
  says: execute makes an arbitrary call, with the revert text 'Execution failed'
  for:
  - justification
  - what
- id: seaport-validate
  selector: '0x0000000000000068f116a894984e2db1123eb395'
  fn: validate(((address,address,(uint8,address,uint256,uint256,uint256)[],(uint8,address,uint256,uint256,uint256,address)[],uint8,uint256,uint256,bytes32,uint256,bytes32,uint256),bytes)[])
  says: Seaport has validate(), which an offerer can call directly
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b359492, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-1: isValidSignature also accepts, with no condition, a second constant signer
    0x6fb54e14… (a live EOA); the owner passes only when the claimable amount from 0xb1911d8f… is below a threshold;
    what-2/action: the second signer must also stay free of real code; the card names only the owner key (the card
    was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified Seaport order helper: isValidSignature accepts ECDSA signatures (all gas, no ERC-1271
    onward) by two keys fixed in its code, 0x6fb54e14 (live EOA) always and the owner 0x53e3 (EIP-7702 delegation)
    under a limit read from 0xb1911d8f; neither can be replaced. The owner''s execute can call Seaport validate()
    directly, so only the signed shortcut is lost: moved from fixed-signer to signed-shortcut-lost, INFORMATIONAL
    PQ-19. The refuter''s objection is taken: the card now names both keys. Holds 2.08 WETH the owner withdraws
    (operator). Stays a candidate (bytecode only).'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode matches the card: isValidSignature accepts the constant 0x6fb5 signer outright and the constant owner only after an external check, the ecrecover call forwards all gas, and the owner-gated execute keeps the direct path (Seaport validate). It is an INFORMATIONAL PQ-19 migration notice with backed evidence."
  claims: "291374799072c1c26a963e62c62e51bd5018066f125293743e462d131fce8967"
related: []
---

## What happens

This contract signs Seaport orders by ECDSA against two keys in its code: 0x6fb5… always, its owner 0x53e3… under a limit. The owner can also call any contract. If a key's account takes real code, its signatures fail and nothing replaces it; the owner can still validate orders on Seaport.

## Evidence

- [Bytecode](https://etherscan.io/address/0x7b359492afcbaf46e83a3c0c79f0a44a50a4591b#code): isValidSignature recovers with ECDSA and compares with two fixed keys; execute and withdraw take the owner's direct call.
- [A Seaport order](https://etherscan.io/tx/0x90e736663658933b61df8dd691c54734fed0e8d61fb95210cc87c0c8ac47e449) offered by this contract was filled on its signature.

## Reviewer notes

### Mechanism

Unverified code (heimdall decompile). isValidSignature(bytes32,bytes) (0x1626ba7e) recovers the signer with the ecrecover precompile, forwarding all remaining gas (GAS before STATICCALL), compares it with the constant 0x53e3a3bc...08c4, also reads an external contract 0xb1911d8f..., and returns the ERC-1271 magic value or 0xffffffff. execute (0xb61d27f6) and withdraw (0x2e1a7d4d) require msg.sender == the same constant ('oo'); withdraw sends WETH to the owner. No storage holds the owner: it cannot be replaced. The owner account holds an EIP-7702 delegation at the block, which still recovers under EIP-8151. Through execute the owner can make any call itself, such as validating an order on chain as offerer, so only the signed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas: the recovery forwards all gas (GAS opcode before STATICCALL to address 1).
- Ruled out: fixed-signer as a lock: the owner keeps execute and withdraw by direct call, so nothing is locked.
- Ruled out: the copy of this code (one other address in the family) is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
