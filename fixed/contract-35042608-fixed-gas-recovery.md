---
id: contract-35042608-fixed-gas-recovery
format: 2
title: Signed functions of this contract will reject every signature under EIP-8151
status: candidate
severity: CRITICAL
justification: Its signature check gets a fixed 3,000 gas, below the new price, and the code cannot be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35042608a9a7b7e3973f4e028da3394cf1e7d35c'
  code: bytecode
  code_url: https://etherscan.io/address/0x35042608a9a7b7e3973f4e028da3394cf1e7d35c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x753794610a0f759f88e3f00f388ea14ac731678b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop relying on this contract's signed functions before EIP-8151 activates; its code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x35042608a9a7b7e3973f4e028da3394cf1e7d35c'
  has: 60006001610bb8f15060c051
  says: the call to the signature precompile gets a constant 3,000 gas, its success flag is dropped and its output
    buffer is read
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-today
  call: '0x35042608a9a7b7e3973f4e028da3394cf1e7d35c'
  data: '0xd241f7b3aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410cee6dc8908039deccd0bc9897ce8cfc9ab954315c91d279846ed0bb01d2c1be49d41df6d2d0fa99392a09b98e92d39b29612a35c3eaf44e5d6cd937f8d785b21b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: function 0xd241f7b3 recovers the signer of a hash and signature today
  for:
  - what
- id: verify-today
  call: '0x35042608a9a7b7e3973f4e028da3394cf1e7d35c'
  data: '0x20018b84000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410cee6dc8908039deccd0bc9897ce8cfc9ab954315c91d279846ed0bb01d2c1be49d41df6d2d0fa99392a09b98e92d39b29612a35c3eaf44e5d6cd937f8d785b21b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: function 0x20018b84 returns true when the recovered address equals the given signer
  for:
  - what
- id: revert-a
  bytecode: '0x35042608a9a7b7e3973f4e028da3394cf1e7d35c'
  has: 610b0051614981576000
  says: public function 0x0ed405f7 reverts unless the signature check at 0x0b00 returned true
  for:
  - evidence-2
  - what
- id: revert-b
  bytecode: '0x35042608a9a7b7e3973f4e028da3394cf1e7d35c'
  has: 6109a051614f0b57600080fd
  says: public function 0x7dafecd8 reverts unless the signature check at 0x09a0 returned true
  for:
  - evidence-2
  - what
- id: revert-c
  bytecode: '0x35042608a9a7b7e3973f4e028da3394cf1e7d35c'
  has: 610c405161220a57600080fd
  says: the self-called step 0x7ed1a2ff reverts unless its signature check at 0x0c40 returned true
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0x35042608a9a7b7e3973f4e028da3394cf1e7d35c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0x35042608a9a7b7e3973f4e028da3394cf1e7d35c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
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
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-35042608, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Vyper contract whose recovery calls the precompile with a fixed 3,000 gas and ignores
    the call''s success; under EIP-8151 the recovery returns no address, the check fails and public functions 0x0ed405f7
    and 0x7dafecd8 revert for every signature. PQ-14 with no update path (no proxy, the owner''s settings do not
    touch the gas): CRITICAL from MEDIUM by the fixed-gas rule. Holds 0 ETH, no calls in 90 days. Refuter agrees.
    Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recovery STATICCALLs 0x01 with a fixed 3,000 gas and the two signed functions revert on a failed check; no upgrade path; bytecode checks pass"
  claims: "76e0de50239d68db3a8fe136bcc09f9dadda2ab0b806a7fa6ce45be1ef23a4f3"
related: []
---

## What happens

The contract checks signatures with its own recovery function, which gives the signature precompile a fixed 3,000 gas. Under EIP-8151 a recovery costs more, so the call fails for every signer and the two public functions that check a signature revert. The code cannot be upgraded.

## Evidence

- The [deployed code](https://etherscan.io/address/0x35042608a9a7b7e3973f4e028da3394cf1e7d35c#code) calls the precompile at offset 0x2b0 with a constant 3,000 gas and reads its output as the signer.
- The [deployed code](https://etherscan.io/address/0x35042608a9a7b7e3973f4e028da3394cf1e7d35c#code) reverts when the check fails, at offsets 0x4979, 0x4f03 and 0x2202.

## Reviewer notes

### Mechanism

Unverified Vyper-style code. Selector 0xd241f7b3 (bytes32 hash, bytes sig) splits a 65-byte signature, normalises v to 27 or 28, then calls 0x01 with a constant 3,000 gas (offset 0x2ad: PUSH2 0x0bb8 CALL POP), ignores the success flag and returns mload(0xc0). Selector 0x20018b84 (address signer, bytes32 hash, bytes sig) self-calls 0xd241f7b3 on the hash and on the hash with the eth_sign prefix, and returns whether either result equals the signer. Public 0x0ed405f7 calls 0x20018b84 for a signer taken from its address arguments (required nonzero) and reverts on false (0x4975), then self-calls 0x7ed1a2ff (callable only by the contract itself), which checks a second signature and reverts on false (0x21fe). Public 0x7dafecd8 checks a signature by the caller and reverts on false (0x4eff). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the 3,000-gas call runs out of gas, the output buffer stays unwritten, the comparison fails, and these functions revert for every signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: gas: the amount is a literal 3,000 pushed right before the CALL to 0x01; the success flag is popped, not handled, and the callers revert when no match comes back.
- Ruled out: today's behaviour: a call to 0xd241f7b3 with a test signature returns its signer, and 0x20018b84 returns true, so the path works before the change.
- Ruled out: update path: no EIP-1967 implementation, no upgradeTo selector; the code has no DELEGATECALL opcode; nothing replaces the recovery function.
- Ruled out: a zero signer passing on a failed recovery: 0x0ed405f7 requires its first two address arguments to be nonzero, and 0x7dafecd8 uses the caller.
- Ruled out: unused implementation: the address is not a proxy target in the dossier (no proxies, copies or dependents listed).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
