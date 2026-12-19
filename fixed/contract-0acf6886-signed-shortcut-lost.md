---
id: contract-0acf6886-signed-shortcut-lost
format: 2
title: This contract's signature approvals stop if its owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner's direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0acf688664c22e2c53042c7c09ac50c107699be4'
  code: bytecode
  code_url: https://etherscan.io/address/0x0acf688664c22e2c53042c7c09ac50c107699be4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the owner account to real code, stop relying on this contract's signatures and act through
  direct owner calls.
evidence_level: bytecode
checks:
- id: code
  code: '0x0acf688664c22e2c53042c7c09ac50c107699be4'
  is: contract
  bytes: 15850
  says: the address holds 15,850 bytes of runtime code
  for:
  - notes
- id: sel-1271
  selector: '0x0acf688664c22e2c53042c7c09ac50c107699be4'
  fn: isValidSignature(bytes32,bytes)
  says: the code exposes ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x0acf688664c22e2c53042c7c09ac50c107699be4'
  has: 60805f91600435815282805260015afa
  says: isValidSignature calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x0acf688664c22e2c53042c7c09ac50c107699be4'
  has: 73ffffffffffffffffffffffffffffffffffffffff807f000000000000000000000000182a076cc5f3dbbb9fa6325cae39110dfbe0881b169116145f14611d4657
  says: the recovered address is compared with the owner 0x182a076c... pushed as a constant; a mismatch jumps to
    the failure value
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x0acf688664c22e2c53042c7c09ac50c107699be4'
  has: 7f1626ba7e00000000000000000000000000000000000000000000000000000000
  says: on a match it returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: sel-arbitrary
  selector: '0x0acf688664c22e2c53042c7c09ac50c107699be4'
  fn: arbitraryCalls(address[],bytes[])
  says: the code exposes arbitraryCalls
  for:
  - evidence-2
- id: arbitrary
  bytecode: '0x0acf688664c22e2c53042c7c09ac50c107699be4'
  has: 5b92919073ffffffffffffffffffffffffffffffffffffffff7f000000000000000000000000182a076cc5f3dbbb9fa6325cae39110dfbe0881b16330361057b578382036108a5575f5b828110611c0057005b5f80611c10610844848789612c1f565b81611c1c858a88612c7d565b9190826040519384928337810182815203925af1
  says: arbitraryCalls reverts unless the caller is the owner, then makes each given CALL with its data and all
    gas
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: rescue
  bytecode: '0x0acf688664c22e2c53042c7c09ac50c107699be4'
  has: 7f000000000000000000000000182a076cc5f3dbbb9fa6325cae39110dfbe0881b16330361057b575f80808047335af1
  says: rescueEther reverts unless the caller is the owner, then sends the whole ETH balance to the owner
  for:
  - whose
- id: owner-eoa
  code: '0x182a076cc5f3dbbb9fa6325cae39110dfbe0881b'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x182a076cc5f3dbbb9fa6325cae39110dfbe0881b'
  min: 3709
  says: the owner key has sent at least 3,709 transactions, so it is live
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0acf688664c22e2c53042c7c09ac50c107699be4'
  is: '0'
  says: the contract holds no ETH at the block
  for:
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
- who: r-0acf6886, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): the owner still calls arbitraryCalls and rescueEther directly;
    refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Every claim is settled by the node checks: isValidSignature recovers and matches the constant owner, owner-gated arbitraryCalls keeps the direct path, owner is a live code-less EOA, 0 ETH."
  claims: "b73ff6f4b0130546233c8e00d96b50d93aafe9b0836d5bbceede222e42caf2d2"
related: []
---

## What happens

The contract approves signed messages for itself (ERC-1271) only when ECDSA recovers its owner, an address fixed in its code. If the owner's account takes real code, these approvals fail; an EIP-7702 delegation keeps working. The owner can still act by calling the contract directly. It holds no ETH.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0acf688664c22e2c53042c7c09ac50c107699be4#code) recovers the signer with ecrecover and returns the ERC-1271 value only if it is the fixed owner.
- [arbitraryCalls](https://etherscan.io/address/0x0acf688664c22e2c53042c7c09ac50c107699be4#code) lets the owner alone make any call from the contract.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. isValidSignature(bytes32,bytes) (selector 0x1626ba7e, entry 0x1c46) accepts a 65-byte or 64-byte (compact) signature, rejects high s, calls the ecrecover precompile with all remaining gas (0x1d9f-0x1dae), and compares the result with the immutable 0x182a076cc5f3dbbb9fa6325cae39110dfbe0881b pushed as a constant (0x1cb8-0x1cf8). It returns 0x1626ba7e on a match, else 0xffffffff. It never asks the owner through ERC-1271. The owner is pushed as a constant in 13 places and never read from storage, so no function replaces it; the tool found no proxy slot, no DELEGATECALL and no upgrade selector. Owner-only functions gate on CALLER == owner: arbitraryCalls(address[],bytes[]) (0x1f3177ba, entry 0x1ba0) makes any CALL with any data and all gas; rescueEther (0x20969d07) sends the whole balance to the owner; approve, transfer and unwrapTo do the same check. So an owner whose account takes real code loses only the signed path, and can still approve, transfer or call anything directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the old root issue): there is no upgrade path at all; the owner is a constant in the code, so the key is fixed. The pattern is chosen by the direct path: arbitraryCalls and approve let the same owner do directly what a signature would allow, so this is a lost signed shortcut, not a lost key.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (0x1dad).
- Ruled out: an ERC-1271 path for an owner with real code: isValidSignature has none; only ecrecover is compared.
- Ruled out: the owner is unset or already code: 0x182a076cc5f3dbbb9fa6325cae39110dfbe0881b has no code and nonce 3,709 at the block.

### Questions

- Which project runs this contract, and which protocols (for example Permit2 or a limit-order protocol) ask it for ERC-1271 signatures? That needs its transactions or logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
