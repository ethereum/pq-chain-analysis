---
id: contract-c39b1300-signed-shortcut-lost
format: 2
title: Three signer keys fixed in code stop signing once they take real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if a key's account takes real code; the keys still act directly through arbitraryCalls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  code: bytecode
  code_url: https://etherscan.io/address/0xc39b13009b3f682b284bd98b897e2616f4631393#code
  copies: 2
  family: 57ab0c56259f771f670215b597b7f137
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Deploy a replacement naming new signers before any of the three keys' accounts takes real code.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - what
- id: recover
  bytecode: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with STATICCALL forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: key-a
  bytecode: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  has: 7f0000000000000000000000008e097e5e0493de033270a01b324caf31f464dc67168114
  says: the recovered address is compared with the constant 0x8e097e5e…dc67
  for:
  - action
  - evidence-1
  - what
- id: key-b
  bytecode: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  has: 7f00000000000000000000000018f8940a3272351ae4ef39e4d3bc69c11f97ba4b1614
  says: the recovered address is compared with the constant 0x18f8940a…ba4b
  for:
  - action
  - evidence-1
  - what
- id: key-c
  bytecode: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  has: 7f000000000000000000000000d83a76978d4efb10526d9d30aff30eb2474e84a281168214
  says: the recovered address is compared with the constant 0xd83a7697…84a2
  for:
  - action
  - evidence-1
  - what
- id: magic
  bytecode: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  has: 7f1626ba7e00000000000000000000000000000000000000000000000000000000
  says: on a match it returns the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: arb-sel
  selector: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  fn: arbitraryCalls(address[],bytes[])
  says: the contract has an arbitraryCalls function
  for:
  - what
- id: arb-gate
  bytecode: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  has: 7f0000000000000000000000008e097e5e0493de033270a01b324caf31f464dc671633141590816118c057
  says: arbitraryCalls compares CALLER with key 0x8e09…dc67, then with the other two keys at 0x18c0 and 0x1893
  for:
  - justification
  - what
  - whose
- id: arb-call
  bytecode: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  has: 03925af161182d61255356
  says: arbitraryCalls then CALLs each target with its calldata, forwarding all gas
  for:
  - justification
  - what
- id: arb-ok
  call: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  data: '0x1f3177ba0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8e097e5e0493de033270a01b324caf31f464dc67'
  is: 0x
  says: the first key can call arbitraryCalls directly at the block
  for:
  - justification
  - what
- id: arb-deny
  call: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  data: '0x1f3177ba0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x5fc483c5'
  says: any other caller is refused
  for:
  - notes
- id: transfer-gate
  bytecode: '0xc39b13009b3f682b284bd98b897e2616f4631393'
  has: 7f0000000000000000000000008e097e5e0493de033270a01b324caf31f464dc6716331415908161082e57
  says: transfer(address,address,uint256) is gated on the same keys as caller
  for:
  - whose
- id: eoa-a
  code: '0x8e097e5e0493de033270a01b324caf31f464dc67'
  is: empty
  says: the first key's account has no code
  for:
  - evidence-2
- id: eoa-b
  code: '0x18f8940a3272351ae4ef39e4d3bc69c11f97ba4b'
  is: empty
  says: the second key's account has no code
  for:
  - evidence-2
- id: eoa-c
  code: '0xd83a76978d4efb10526d9d30aff30eb2474e84a2'
  is: empty
  says: the third key's account has no code
  for:
  - evidence-2
- id: nonce-a
  nonce: '0x8e097e5e0493de033270a01b324caf31f464dc67'
  min: 1198
  says: the first key has sent transactions
  for:
  - evidence-2
- id: nonce-b
  nonce: '0x18f8940a3272351ae4ef39e4d3bc69c11f97ba4b'
  min: 3
  says: the second key has sent transactions
  for:
  - evidence-2
- id: nonce-c
  nonce: '0xd83a76978d4efb10526d9d30aff30eb2474e84a2'
  min: 1097
  says: the third key has sent transactions
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc39b13009b3f682b284bd98b897e2616f4631393'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-c39b1300, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract whose ERC-1271 accepts only one of three keys fixed in the code (no storage
    writes, delegatecall or selfdestruct); the keys keep arbitraryCalls by direct call (eth_call from a key succeeds,
    others revert). Moved from signer-upgrade-only to signed-shortcut-lost (PQ-19), INFORMATIONAL from MEDIUM, like
    0x7f22fc5d. The old note named one key; there are three. Refuter agrees. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1271 accepts three constant keys; arbitraryCalls succeeds from a key and reverts otherwise: the direct path PQ-19 names"
  claims: "2d75c37a493f949af12354e41b50ea33514a2358d82bd1880009ab53049e0484"
related: []
---

## What happens

Its isValidSignature answers yes only when an ECDSA signature recovers one of three keys written into the code. A key whose account takes real code stops signing for it; an EIP-7702 delegation keeps working. The same three keys still move its assets directly through arbitraryCalls. It holds no ETH.

## Evidence

- The [code](https://etherscan.io/address/0xc39b13009b3f682b284bd98b897e2616f4631393#code) compares the recovered address with three constants and returns the ERC-1271 magic value.
- The three [keys](https://etherscan.io/address/0x8e097e5e0493de033270a01b324caf31f464dc67) are accounts without code that have sent transactions.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. Selector 0x1626ba7e (isValidSignature(bytes32,bytes)) dispatches to 0x18ed. When the caller is the constant 0x111111125421ca6dc452d289314280a0f8842a65 the hash is first rehashed with the contract's address (0x1a77); then 0x2b3c recovers the signer with a STATICCALL to the ecrecover precompile forwarding all gas (PUSH1 01, GAS, STATICCALL at 0x2ba6). The result is compared with three PUSH32 constants, 0x8e097e5e0493de033270a01b324caf31f464dc67 (0x1995), 0xd83a76978d4efb10526d9d30aff30eb2474e84a2 (0x1a4c) and 0x18f8940a3272351ae4ef39e4d3bc69c11f97ba4b (0x1a20); on a match it returns 0x1626ba7e (0x19f8). arbitraryCalls(address[],bytes[]) 0x1f3177ba (0x177e) requires CALLER to equal one of the same three constants (0x17a2, 0x1896, 0x18c2; else revert 0x5fc483c5), then CALLs each target with its calldata, forwarding all gas (0x1825). transfer(address,address,uint256) 0xbeabacc8 (0x073d) is gated the same way. A call of arbitraryCalls with empty arrays from the first key succeeds at the block; from another account it reverts with 0x5fc483c5.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a setter or upgrade for the keys: the runtime code has no SSTORE, DELEGATECALL or SELFDESTRUCT opcode (opcode scan of the 11,999 bytes), so the keys are constants only a new deployment replaces; the old issue signer-upgrade-only does not fit (no upgrade path), and since the keys keep a direct path the notice is a lost signed shortcut.
- Ruled out: an ERC-1271 path for a key with real code: the isValidSignature path only calls the ecrecover precompile and compares with the three constants.
- Ruled out: fixed gas: the recovery forwards GAS to the precompile, so nothing fails with nobody migrating.
- Ruled out: keys already with real code: none of the three has code at the block, and each has sent transactions.
- Ruled out: the same three keys are fixed in another contract, 0x7f22fc5dd4e763332c17ef0f8db90c640f20422b, which has its own card; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
