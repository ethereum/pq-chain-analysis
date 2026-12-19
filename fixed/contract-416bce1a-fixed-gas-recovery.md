---
id: contract-416bce1a-fixed-gas-recovery
format: 2
title: An unverified HEX lottery's fixed-gas proof check stops every draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the signature check is a constant in the code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  code: bytecode
  code_url: https://etherscan.io/address/0x416bce1aaeb6b46f4b67d72d3707a92c480544f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Tell players not to enter this lottery: under EIP-8151 no draw callback can pass its proof check.'
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  has: 60208160808360006001610bb8f1
  says: the CALL to precompile 0x01 is given the literal 0x0bb8 = 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
  - notes
- id: v27
  bytecode: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  has: 8b601b878761443456
  says: verifySig recovers with v = 27 through the 3,000-gas routine at 0x4434
  for:
  - evidence-1
  - what
  - notes
- id: v28
  bytecode: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  has: 8b601c878761443456
  says: and retries with v = 28 through the same routine
  for:
  - evidence-1
  - notes
- id: guard
  bytecode: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  has: 5b6107f661137d565b6001600160a01b0316336001600160a01b03161461081357600080fd5b61081e838383611550565b60ff161561083e5760405162461bcd60e51b815260040161077990615b2c56
  says: the callback requires the Provable sender, runs the proof check and reverts when it fails
  for:
  - action
  - evidence-2
  - what
  - notes
- id: msg
  bytecode: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  has: 50726f6f6620766572696669636174696f6e206661696c65642e
  says: the revert reason is 'Proof verification failed.'
  for:
  - evidence-2
  - what
  - notes
- id: cbsel
  selector: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Provable proof callback
  for:
  - evidence-2
  - notes
- id: entry
  selector: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  fn: entry(uint256,address)
  says: the contract has the ticket entry function
  for:
  - action
  - notes
- id: hex
  storage: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  slot: '0xf'
  is: '0x0000000000000000000000002b591e99afe9f32eaa6214f7b7629768c40eeb39'
  says: the stored token is HEX
  for:
  - what
  - notes
- id: conn
  storage: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the contract's stored Provable connector is 0x3dbd...fcf6
  for:
  - what
  - notes
- id: bal
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  is: '0'
  says: the contract holds no HEX
  for:
  - what
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - notes
- id: hpot
  call: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  fn: hourlyPot()(uint256)
  is: '0'
  says: the hourly pot is empty
  for:
  - what
  - notes
  - whose
- id: no-proxy
  storage: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - notes
- id: no-admin-slot
  storage: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0'
  says: the EIP-1967 admin slot is empty
  for:
  - justification
  - notes
- id: no-beacon-slot
  storage: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0'
  says: the EIP-1967 beacon slot is empty
  for:
  - justification
  - notes
- id: no-eip1822-slot
  storage: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7'
  is: '0'
  says: the EIP-1822 implementation slot is empty
  for:
  - justification
  - notes
- id: no-zos-impl-slot
  storage: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0'
  says: the ZeppelinOS implementation slot is empty
  for:
  - justification
  - notes
- id: no-zos-admin-slot
  storage: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0'
  says: the ZeppelinOS admin slot is empty
  for:
  - justification
  - notes
- id: no-upgrade
  selector: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - justification
  - action
  - notes
- id: no-upgrade-call
  selector: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgrade-and-call function
  for:
  - justification
  - action
  - notes
- id: owner
  call: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  fn: owner()(address)
  is: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  says: the contract is Ownable, with owner 0x285e...b98d
  for:
  - notes
- id: code-size
  code: '0x416bce1aaeb6b46f4b67d72d3707a92c480544f1'
  is: contract
  bytes: 23899
  says: the runtime code is 23,899 bytes at the block
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
  - notes
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's first known callback sender is not registered at the block
  for:
  - what
  - notes
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
  - notes
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
  - notes
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account without code, which can still act
  for:
  - what
  - notes
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
  - notes
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
  - notes
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
  - notes
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
  - notes
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
  - notes
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-14
reviews:
- who: r-416bce1a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified HEX lottery (matches the verified HEXLOTTO by opcode comparison). Its Provable proof
    check calls ecrecover with a literal 3,000 gas (PUSH2 0x0bb8 at 0x445d), and every draw runs only through that
    proof-checked callback, so under EIP-8151 each draw reverts. No proxy or upgrade path: PQ-14 with no update
    path is CRITICAL (was HIGH), whatever it holds; it holds no HEX or ETH now, so impact is liveness. The refuter
    agreed. A candidate on bytecode evidence; its check is left to another model family.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas, v27 and v28 show a constant 3,000 gas to precompile 1; guard and msg show draws run only through the proof-checked callback; no-proxy shows no update path"
  claims: "3ec2bc506f3d7cf413e28af57c0598c7932c596f3c04d7bf5d6db5b01d2874be"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code gives ecrecover a literal 3,000 gas at a real instruction boundary (PUSH2 0x0bb8 at 0x445d, CALL at 0x4460), and six empty proxy slots plus no upgrade or code-changing opcode leave it unchangeable."
  claims: "d6cf1210b55558e06032058dbcf20f817fb0c04b97e8de550f8b4da3c645e7f0"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the hourly pot is empty, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "a5d1207e6b7eecc41dae99ae08861d81669c34829789d24802770344151540d2"
related: []
---

## What happens

This HEX lottery runs a draw only on Provable's callback, whose proof it checks with signature recoveries given a fixed 3,000 gas. Under EIP-8151 every recovery fails, so every draw reverts. It holds nothing. Provable's senders, silent since 2022, are unregistered; Provable's admin can add one.

## Evidence

- The [code](https://etherscan.io/address/0x416bce1aaeb6b46f4b67d72d3707a92c480544f1#code) calls the signature precompile with a constant 3,000 gas, for v = 27 and then v = 28.
- The [proof callback](https://etherscan.io/address/0x416bce1aaeb6b46f4b67d72d3707a92c480544f1#code) admits only Provable's sender and reverts with "Proof verification failed." when the proof does not verify.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. __callback(bytes32,string,bytes) (selector 0x38bbfa50) runs the body at 0x07ee: it requires CALLER to equal provable_cbAddress() (0x137d), calls the randomDS proof check (0x1550) and, when that returns non-zero, reverts with 'Proof verification failed.' (helper 0x571b). The proof check's verifySig recovers the session key's signature with v = 27 and then v = 28 (0x3c44, 0x3c87), both through safer_ecrecover at 0x4434, whose CALL to address 1 has the literal gas PUSH2 0x0bb8 (3,000) at 0x445d. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails; its output buffer then still holds the input hash, the comparison with keccak(pubkey) fails, the proof check reports failure and the callback reverts. Storage: slot 1 is the Provable connector, slot 2 the resolver, slot 15 the HEX token. At the block the contract holds no HEX and no ETH and its hourly pot is zero, so nothing is locked today; anyone can still call entry, and a draw would need Provable to call back, which its known senders have not done since January 2022, though the connector's admin (an account without code) can register a sender.

### Checks

- Header facts: this address alone, at block 26,438,999; the code is byte-identical at block 26,595,336 (keccak 0x89f79f36…), so it has not been replaced.
- The gas: the disassembly puts PUSH1 0x01 PUSH2 0x0bb8 CALL at instruction boundaries (PUSH2 at 0x445d, CALL at 0x4460; address 1, value 0, 128 bytes in, 32 out); it is the only call to address 1 and the only PUSH2 0x0bb8 in the code.
- Ruled out: an update path: the EIP-1967 implementation, admin and beacon slots, the EIP-1822 slot and both ZeppelinOS slots are empty; the code has no upgradeTo or upgradeToAndCall selector and no DELEGATECALL, CALLCODE, CREATE, CREATE2 or SELFDESTRUCT (linear disassembly), so no function can change the literal; it is Ownable (owner 0x285e…, transferOwnership, renounceOwnership, setFounder 0x7a341bc7), and none of those can change the literal.
- Ruled out: a handled failure: the callback reverts on a non-zero proof code instead of continuing (0x081e-0x083e).
- Ruled out: a retired implementation: this is a plain contract called directly, not code behind a proxy; no proxy pointing here is known (dossier has no dependents).
- Ruled out: the verified sibling HEXLOTTO at 0x51a46d6f029bd7da36b16ea78baca80b2c447059 is a separate card; this address is filed on its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: confirmed at block 26,438,999 for #851: the 3,000-gas CALL at 0x4460 is at an instruction boundary, six proxy slots zero, no upgrade selector, no code-changing opcode; PQ-14 with no update path is CRITICAL whatever it holds.
- 2026-12-12: value.whose set to users and backed by the call showing the players' hourly pot (task #2225).
