---
id: vault-e563ccd3-allocator-signed-orders-lost
format: 2
title: Vault allocators whose accounts take real code lose signed swap orders
status: confirmed
severity: INFORMATIONAL
justification: An allocator loses only the signed order path, and only by moving its account to real code; direct
  swap stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xe563ccd3aa7be404a85b88bb03bfb177970a346f#code
  copies: 1
  admin: '0x0d216eae092199975233137894caaef08c00cd8e'
value:
  usd: 28
  basis: held
activity: {}
impact: liveness
action: Have allocators whose accounts take real code trade through the direct swap call, or sign orders from a
  key without real code.
evidence_level: source
checks:
- id: fallback
  source: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  file: src/Vault.sol
  line: 294
  has: let result := delegatecall(gas(), ext, 0, calldatasize(), 0, 0)
  says: the Vault's fallback runs unmatched selectors in the extension by delegatecall
  for:
  - evidence-1
  - what
- id: ext
  call: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  fn: EXTENSION()(address)
  is: '0x06d9f5e807EECa914482bBd8ED3F40c55ce06c79'
  says: the Vault's extension is 0x06d9f5e8
  for:
  - evidence-1
  - what
- id: no-own-1271
  bytecode: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  has: 1626ba7e
  absent: true
  says: the Vault's own code has no isValidSignature selector, so the call reaches the extension
  for:
  - notes
- id: isv
  source: '0x06d9f5e807eeca914482bbd8ed3f40c55ce06c79'
  file: src/VaultExtension.sol
  lines:
  - 350
  - 353
  has: function isValidSignature(
  says: the extension defines the ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x06d9f5e807eeca914482bbd8ed3f40c55ce06c79'
  file: src/VaultExtension.sol
  line: 392
  has: address signer = ECDSA.recover(compoundedOrderDigest, orderSig.ecdsaSig);
  says: the order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x06d9f5e807eeca914482bbd8ed3f40c55ce06c79'
  file: src/VaultExtension.sol
  lines:
  - 393
  - 397
  has: if (isAllocator(signer)) {
  says: the recovered address is accepted only if it is an allocator
  for:
  - evidence-1
  - what
- id: solady
  source: '0x06d9f5e807eeca914482bbd8ed3f40c55ce06c79'
  file: dependencies/solady-0.1.26/src/utils/ECDSA.sol
  line: 70
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: Solady 0.1.26 ECDSA.recover calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: live-call
  call: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000e563ccd3aa7be404a85b88bb03bfb177970a346f00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004154560bfcf675b42992c5ea26761285f1049d187493fc0c4057089f6bb8080d7960d84577638ee872b595e58db0f649385447bde4668be9d50469d91b7b51f0391b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a valid signature from a non-allocator key reaches the recovery and is refused, so the path runs at the
    block
  for:
  - what
- id: paused
  call: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  fn: pausedStatus()(uint256)
  is: '0'
  says: nothing is paused at the block, swaps included
  for:
  - evidence-2
  - what
- id: swap
  source: '0x06d9f5e807eeca914482bbd8ed3f40c55ce06c79'
  file: src/VaultExtension.sol
  lines:
  - 286
  - 292
  has: onlyAllocator
  says: swap is a direct call open to an allocator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapper
  call: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  fn: swapper()(address)
  is: '0x814e3b8DFDC2376b59A5ab70e8784dCb3BebF8cc'
  says: a swapper is set
  for:
  - evidence-2
  - what
- id: swapper-code
  code: '0x814e3b8dfdc2376b59a5ab70e8784dcb3bebf8cc'
  is: contract
  says: the swapper is a contract
  for:
  - evidence-2
  - what
- id: router
  call: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  fn: intentsRouter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no intents router is set
  for:
  - evidence-3
  - what
- id: approve-router
  source: '0x06d9f5e807eeca914482bbd8ed3f40c55ce06c79'
  file: src/VaultExtension.sol
  line: 318
  has: SafeTransferLib.safeApprove(address(token), vaultBaseStorage.intentsRouter, amount);
  says: the Vault approves its tokens for signed orders only to the intents router
  for:
  - what
- id: set-router
  source: '0x06d9f5e807eeca914482bbd8ed3f40c55ce06c79'
  file: src/VaultExtension.sol
  lines:
  - 212
  - 218
  has: onlyOwner timelocked
  says: only the owner sets the intents router, after a timelock
  for:
  - evidence-3
  - what
- id: set-allocator
  source: '0x06d9f5e807eeca914482bbd8ed3f40c55ce06c79'
  file: src/VaultExtension.sol
  lines:
  - 122
  - 127
  has: onlyOwner timelocked
  says: the owner grants and revokes the allocator role, after a timelock
  for:
  - action
- id: owner
  call: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  fn: owner()(address)
  is: '0x0D216eAE092199975233137894caAEF08C00cD8e'
  says: the Vault's owner
  for:
  - action
  - evidence-3
- id: owner-eoa
  code: '0x0d216eae092199975233137894caaef08c00cd8e'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0x0d216eae092199975233137894caaef08c00cd8e'
  min: 4
  says: the owner has sent transactions
  for:
  - notes
- id: owner-alloc
  call: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  fn: isAllocator(address)(bool)
  args:
  - '0x0d216eae092199975233137894caaef08c00cd8e'
  is: 'true'
  says: the owner is itself an allocator
  for:
  - notes
- id: delay
  call: '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  fn: timelockDelay(bytes4)(uint256)
  args:
  - '0x80faddeb'
  is: '1'
  says: the timelock on setAllocator is 1 second
  for:
  - notes
- id: cow-allowance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0xe563ccd3aa7be404a85b88bb03bfb177970a346f'
  - '0xc92e8bdf79f0507f65a392b0ab4667716bfe0110'
  is: '0'
  says: the Vault has no USDC allowance for that relayer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e563ccd3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Vault, second issue: its ERC-1271 isValidSignature (VaultExtension 0x06d9f5e8 by delegatecall) recovers
    allocators with Solady 0.1.26 ECDSA, never asking the signer''s account; an allocator with real code loses signed
    orders but keeps the direct swap call. Moved from PQ-17 to PQ-19, INFORMATIONAL, issue allocator-signed-orders-lost,
    beside the permit card. Dormant: no intents router set; the owner can set one. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers with Solady ECDSA against allocators (isv, recover, match, solady); direct swap stays open (swap, paused); a different issue from the permit card"
  claims: "c8f6baed7ed8825ad4973dec39e8cf3aee5287afd69e8a1e2af398a88f1881f9"
related:
- vault-e563ccd3-signed-shortcut-lost
---

## What happens

The Vault approves swap orders for ERC-1271 callers by recovering an ECDSA signature and checking that the signer is an allocator. An allocator whose account takes real code loses this signed path; a direct swap call still works. No intents router is set at the block, so signed orders are dormant.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x06d9f5e807eeca914482bbd8ed3f40c55ce06c79#code), which the Vault runs by delegatecall, recovers the signer with ECDSA and accepts it only if it is an allocator; it never asks the signer's account.
- [swap](https://etherscan.io/address/0x06d9f5e807eeca914482bbd8ed3f40c55ce06c79#code) lets an allocator trade the Vault's assets by a direct call; swaps are not paused at the block and a swapper is set.
- [intentsRouter](https://etherscan.io/address/0xe563ccd3aa7be404a85b88bb03bfb177970a346f#readContract) returns the zero address at the block; only the owner can set it.

## Reviewer notes

### Mechanism

The Vault's fallback (Vault.sol line 294) delegatecalls EXTENSION, 0x06d9f5e8, for every selector it does not define; the Vault's own code has no isValidSignature selector. VaultExtension.isValidSignature (lines 350-397) is gated only by the SWAPS_PAUSED flag (not set at the block), decodes an OrderSig, checks the tokens, receiver and loss bound, hashes the order fields into a compounded digest and calls Solady 0.1.26 ECDSA.recover (line 392), which calls the ecrecover precompile with all gas (ECDSA.sol line 70) and has no ERC-1271 branch. It returns 0x1626ba7e if isAllocator(signer), else 0xffffffff. A call with a valid signature from a non-allocator key returns 0xffffffff at the block, so the path reaches the recovery. Under EIP-8151 the recovery returns nothing for an allocator with real code and Solady reverts, so its orders are refused; an EIP-7702 delegation still recovers. The same act stays open by a direct call: swap (lines 286-311, onlyAllocator, not paused) trades through the set swapper with the same loss bound. Signed orders also need the Vault's tokens approved to intentsRouter (approveIntentsRouter, line 318); intentsRouter is zero at the block, so the path is dormant until the owner sets it (setIntentsRouter, onlyOwner and timelocked). The owner, an account without code, is itself an allocator, and setAllocator (onlyOwner, timelocked, delay 1 second) can grant the role to another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-first check of the signer: Solady ECDSA.recover (lines 50-77) only calls the precompile, and isValidSignature has no other branch (lines 392-397); this is not an OpenZeppelin 5.1+ SignatureChecker.
- Ruled out: PQ-17 (rotate the signer): the allocator keeps the same act by the direct swap call, so by the order of patterns.md step 3 this is a signed shortcut; setAllocator can also replace the key.
- Ruled out: A rated issue: nothing fails under the change with nobody migrating; the recovery forwards all gas.
- Ruled out: The holders' permit: that is a separate issue already on its own card for this Vault; this card covers only the Vault's own ERC-1271 answer.
- Ruled out: A path closed for good: the owner is an account without code (nonce 4) and can set an intents router, so the signed path can reopen.
- Ruled out: An existing allowance for CoW Protocol's vault relayer 0xc92e8bdf79f0507f65a392b0ab4667716bfe0110: USDC allowance from the Vault is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
