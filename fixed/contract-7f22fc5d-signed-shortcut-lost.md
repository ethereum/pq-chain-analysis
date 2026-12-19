---
id: contract-7f22fc5d-signed-shortcut-lost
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
  address: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0x7f22fc5dd4e763332c17ef0f8db90c640f20422b#code
  copies: 2
  family: 89d151c77eadcc14b882add8f0740dcf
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
  selector: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - what
- id: recover
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with STATICCALL
  for:
  - evidence-1
  - justification
  - what
- id: key-a
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 7f0000000000000000000000008e097e5e0493de033270a01b324caf31f464dc67168114
  says: the recovered address is compared with the constant 0x8e097e5e…dc67
  for:
  - action
  - evidence-1
  - what
- id: key-b
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 7f00000000000000000000000018f8940a3272351ae4ef39e4d3bc69c11f97ba4b161490
  says: the recovered address is compared with the constant 0x18f8940a…ba4b
  for:
  - action
  - evidence-1
  - what
- id: key-c
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 7f000000000000000000000000d83a76978d4efb10526d9d30aff30eb2474e84a28116821492
  says: the recovered address is compared with the constant 0xd83a7697…84a2
  for:
  - action
  - evidence-1
  - what
- id: magic
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 7f1626ba7e00000000000000000000000000000000000000000000000000000000
  says: on a match it returns the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: gate-a
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 7f0000000000000000000000008e097e5e0493de033270a01b324caf31f464dc6716331415
  says: other functions require CALLER to be 0x8e097e5e…dc67
  for:
  - what
  - whose
- id: gate-b
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 7f00000000000000000000000018f8940a3272351ae4ef39e4d3bc69c11f97ba4b
  says: the key 0x18f8940a…ba4b is a constant used in the caller checks
  for:
  - what
  - whose
- id: gate-c
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 7f000000000000000000000000d83a76978d4efb10526d9d30aff30eb2474e84a2
  says: the key 0xd83a7697…84a2 is a constant used in the caller checks
  for:
  - what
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
- id: arb-sel
  selector: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  fn: arbitraryCalls(address[],bytes[])
  says: the contract has an arbitraryCalls function
  for:
  - justification
  - what
- id: arb-gate-a
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 7f0000000000000000000000008e097e5e0493de033270a01b324caf31f464dc67163314159081612b2c57
  says: arbitraryCalls compares CALLER with key 0x8e09…dc67
  for:
  - justification
  - what
- id: arb-gate-bc
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 5b337f000000000000000000000000d83a76978d4efb10526d9d30aff30eb2474e84a2821614159150612a3456
  says: …and with key 0xd83a…84a2 (0x18f8…ba4b the same way at 0x2aff); none matching reverts
  for:
  - justification
  - what
- id: arb-call
  bytecode: '0x7f22fc5dd4e763332c17ef0f8db90c640f20422b'
  has: 519384928337810185815203925af1612a9c612b59565b50156117d157
  says: it then CALLs each target with calldata-supplied data, forwarding all gas
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-7f22fc5d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified: isValidSignature answers yes only when ECDSA recovers one of three keys written into
    the code (0x8e09…dc67, 0x18f8…ba4b, 0xd83a…84a2; none has code), and arbitraryCalls admits exactly those three
    keys as caller and calls any target. Moved signer-upgrade-only MEDIUM -> signed-shortcut-lost INFORMATIONAL
    PQ-19 (patterns.md step 3; the lead''s correction on #776). The old note named one key. Candidate on bytecode
    evidence. The reader moved the author''s PQ-17 card to PQ-19 with the direct-path checks before the refuter,
    who agreed.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover (0x1e23) result compared only with the three constant keys (0x1d03-0x1dba); arbitraryCalls gates CALLER on the same three keys and CALLs out"
  claims: "c5e98a0cd3d659f1e91b3743da4379f9e90cb9719b9888519ff2daeaa60fb977"
related: []
---

## What happens

Its isValidSignature answers yes only when an ECDSA signature recovers one of three keys written into the code. A key whose account takes real code stops signing for it; an EIP-7702 delegation keeps working. The same three keys still move its assets directly through arbitraryCalls.

## Evidence

- The [code](https://etherscan.io/address/0x7f22fc5dd4e763332c17ef0f8db90c640f20422b#code) compares the recovered address with three constants and returns the ERC-1271 magic value.
- The three [keys](https://etherscan.io/address/0x8e097e5e0493de033270a01b324caf31f464dc67) are accounts without code at the block.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. The dispatcher sends selector 0x1626ba7e (isValidSignature(bytes32,bytes)) to 0x1c70. It accepts a 65- or 64-byte signature, checks s against the half order, and STATICCALLs the ecrecover precompile (PUSH1 01, GAS, STATICCALL at byte 7712). The recovered address is compared with three PUSH32 constants: 0x8e097e5e0493de033270a01b324caf31f464dc67 (byte 7427), 0x18f8940a3272351ae4ef39e4d3bc69c11f97ba4b (7566) and 0xd83a76978d4efb10526d9d30aff30eb2474e84a2 (7610); on a match it returns 0x1626ba7e (7526). The same three constants gate the other functions through CALLER == key (e.g. bytes 9948, 785, 829). Other address constants are not keys: 0x111111125421ca6dc452d289314280a0f8842a65, 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2 and 0xa7bcb4eac8964306f9e3764f67db6a7af6ddf99a (a contract). PUSH20 holds only the address mask. Reader, 2026-12-09: the key holder keeps a direct path for the same act (arbitraryCalls(address[],bytes[]) 0x1f3177ba (dispatch 0x1c5b -> 0x29ef): CALLER must equal one of the same three constants (0x2a09, 0x2aff, 0x2b2c; else revert 0x5fc483c5), then at 0x2a94 it CALLs each calldata target with its data; transfer(address,address,uint256) 0xbeabacc8 also exists.), so the notice is PQ-19 (patterns.md step 3; the lead's correction on #776).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a setter for the keys: the runtime code has no SSTORE, no DELEGATECALL and no SELFDESTRUCT opcode (opcode scan of the 12,974 bytes), so the keys are constants that only a new deployment replaces; the tool reads it as not upgradeable.
- Ruled out: an ERC-1271 path for a key with real code: the signature path only calls the ecrecover precompile; its other STATICCALLs (bytes 9931, 10053, 12120) are not on the isValidSignature path.
- Ruled out: the old row's issue signer-upgrade-only: no upgrade path exists, so the issue is a key fixed in code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
