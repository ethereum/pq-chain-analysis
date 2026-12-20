---
id: contract-8cbd4a19-rotate-signer-before-migrating
format: 2
title: "Paymaster accepts only its stored signer's signature"
status: candidate
severity: INFORMATIONAL
justification: "A stored signer key validates sponsorship; if that account takes real code, sponsorship stops until it is rotated."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8cbd4a19f3a538d4ba85b6899263586a214ddc0a"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/178915d5d6a0b54db3e869c121b0cfbb844ba5899197e47366d124846b2f4866.sol
  proxy_of:
  copies: 6
  family: b8537f4487ffd2b5bed78832fe9276d3
  upgradeable: "no"
  admin: "0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Replace the verifying signer with the owner's setter before the signer's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x8cbd4a19f3a538d4ba85b6899263586a214ddc0a"
  fn: "validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(bytes,uint256)"
  says: "the code has validatePaymasterUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x8cbd4a19f3a538d4ba85b6899263586a214ddc0a"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000067575ef3737dd3e4921297ba04b4ee281e4b10be"
  says: "the signer stored at slot 1 is 0x67575ef3737dd3e4921297ba04b4ee281e4b10be at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x8cbd4a19f3a538d4ba85b6899263586a214ddc0a"
  data: "0x23d9ac9b"
  is: "0x00000000000000000000000067575ef3737dd3e4921297ba04b4ee281e4b10be"
  says: "verifyingSigner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x67575ef3737dd3e4921297ba04b4ee281e4b10be"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: setter-owner
  call: "0x8cbd4a19f3a538d4ba85b6899263586a214ddc0a"
  data: "0x05b1737e0000000000000000000000001111111111111111111111111111111111111111"
  from: "0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85"
  is: "0x"
  says: "the owner's direct call to setter 0x05b1737e succeeds"
  for: [what, evidence-2, justification, notes]
- id: setter-stranger
  call: "0x8cbd4a19f3a538d4ba85b6899263586a214ddc0a"
  data: "0x05b1737e0000000000000000000000001111111111111111111111111111111111111111"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Ownable: caller is not the owner"
  says: "the setter refuses a caller other than the owner"
  for: [what, justification, notes]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a290bd-68f2-707a-8053-21221faa0d4a, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner calls setter 0x05b1737e directly (owner-only) and replaces the verifying signer; no vouch is needed."
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the verifying signer it stores. If that signer's account takes real code, sponsorship stops until the owner replaces the signer.

## Evidence

- [validatePaymasterUserOp](code/178915d5d6a0b54db3e869c121b0cfbb844ba5899197e47366d124846b2f4866.sol) recovers the signature with ecrecover and compares it with the stored verifyingSigner.
- verifyingSigner() returns [0x6757…10be](https://etherscan.io/address/0x67575ef3737dd3e4921297ba04b4ee281e4b10be) at the block; the owner-only setter 0x05b1737e replaces it.
- [The signer account](https://etherscan.io/address/0x67575ef3737dd3e4921297ba04b4ee281e4b10be) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validatePaymasterUserOp at selector 0xf465c77e reaches the ecrecover precompile and compares the recovered address with the stored verifyingSigner at slot 1; verifyingSigner() returns 0x67575ef3737dd3e4921297ba04b4ee281e4b10be. The owner-only setter at selector 0x05b1737e lets the owner replace that key. Under EIP-8151 the recovery returns no address once the signer's account has real code, so sponsorship stops until the owner replaces the signer. The owner can call the owner-only setter 0x05b1737e directly to replace the signer, so the key is not lost for good; a vouch is not needed.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the signer slot or getter and the setter were read at the block.
- The owner's direct setter call and a stranger's refusal were checked at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-20: #3777: moved to fixed/; the owner replaces the signer with setter 0x05b1737e directly.
