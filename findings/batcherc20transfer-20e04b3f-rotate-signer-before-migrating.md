---
id: batcherc20transfer-20e04b3f-rotate-signer-before-migrating
format: 2
title: Batch transfer owner must rotate its key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code, and the owner can hand ownership to another key
  first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  name: BatchERC20Transfer
  code: verified
  code_url: https://etherscan.io/address/0x20e04b3f17913495400b13e05e69d58818076e0c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x075d5e90885c9e53caf2e9cf6152fe138c650e80'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Hand ownership to a new key with transferOwnership and acceptOwnership before the owner's account takes
  real code.
evidence_level: source
checks:
- id: owner-sig-1
  source: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  file: BatchERC20Transfer.sol
  line: 1514
  has: require(ECDSA.recover(hash, ownerSignature) == owner(), "invalid owner-signature");
  says: the first batchTransfer requires a signature that recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: owner-sig-2
  source: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  file: BatchERC20Transfer.sol
  line: 1539
  has: require(ECDSA.recover(hash, ownerSignature) == owner(), "invalid owner-signature");
  says: the second batchTransfer requires a signature that recovers to the owner
  for:
  - evidence-1
  - what
- id: owner-sig-3
  source: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  file: BatchERC20Transfer.sol
  line: 1579
  has: require(ECDSA.recover(hash, ownerSignature) == owner(), "invalid owner-signature");
  says: the third batchTransfer requires a signature that recovers to the owner
  for:
  - evidence-1
  - what
- id: pull-1
  source: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  file: BatchERC20Transfer.sol
  line: 1557
  has: SafeERC20.safeTransferFrom(_token, from, dests[i], values[i]);
  says: the first two versions move tokens from the user's own balance under its approval
  for:
  - what
  - whose
- id: pull-3
  source: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  file: BatchERC20Transfer.sol
  line: 1590
  has: SafeERC20.safeTransferFrom(_token, addr, dest, value);
  says: the third version moves tokens from each signing user's balance
  for:
  - what
  - whose
- id: rotate-start
  source: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  file: BatchERC20Transfer.sol
  lines:
  - 173
  - 174
  has: _pendingOwner = newOwner;
  says: the owner names a new owner with transferOwnership
  for:
  - action
  - justification
  - what
- id: accept
  source: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  file: BatchERC20Transfer.sol
  lines:
  - 190
  - 195
  has: _transferOwnership(sender);
  says: the named key becomes owner by calling acceptOwnership itself
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  fn: owner()(address)
  is: '0x075d5e90885c9e53caf2e9cf6152fe138c650e80'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: pending
  call: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending at the block
  for:
  - notes
- id: owner-eoa
  code: '0x075d5e90885c9e53caf2e9cf6152fe138c650e80'
  is: empty
  says: the owner account holds no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x075d5e90885c9e53caf2e9cf6152fe138c650e80'
  min: 1
  says: the owner key has sent transactions
  for:
  - evidence-2
- id: rotate-guard
  call: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: transferOwnership refuses a caller other than the owner
  for:
  - evidence-2
- id: rotate-ok
  call: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x075d5e90885c9e53caf2e9cf6152fe138c650e80'
  reverts: false
  says: the same call from the owner passes at the block
  for:
  - action
  - evidence-2
  - justification
- id: probe
  call: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  data: '0x4c9ef234000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000413554c8f98f2419e398cbfa1236647c0d8f5f9dbfa72a723ac44100cd3ebf60ce5b678a0f40e55ea9fabd619f8a3086cc8ba7e147b23afbc0052a4b32cf8ac4591b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: invalid owner-signature
  says: a batch transfer whose owner signature recovers to another address reverts at the block
  for:
  - evidence-1
  - what
- id: erc1271
  bytecode: '0x20e04b3f17913495400b13e05e69d58818076e0c'
  has: '0x1626ba7e'
  absent: true
  says: the code has no ERC-1271 entry for a signer with code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20e04b3f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-182, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BatchERC20Transfer: all three batchTransfer overloads need a signature recovering to the stored
    owner() (lines 1514, 1539, 1579); nothing registers or admits an account, so the issue is rotate-signer-before-migrating
    (PQ-17), not entry-by-own-signature-only. The owner is a live account without code (nonce 101) and rotates by
    Ownable2Step transferOwnership then acceptOwnership; overload 1 lets a user call directly. INFORMATIONAL migration
    notice, no unfixed: goes to fixed/. Users'' own signatures in overloads 2 and 3 are a smaller signed-shortcut
    notice left out of this card. Refuter agrees; no corrections.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. BatchERC20Transfer: all three batchTransfer overloads need a signature recovering to the stored owner() (lines 1514, 1539, 1579); nothing registers or admits an account, so the issue is rotate-signer-before-migrating (PQ-17), not entry-by-own-signature-only. The owner is a live account without code (nonce 101) and rotates by Ownable2Step transferOwnership then acceptOwnership; overload 1 lets a user call directly. INFORMATIONAL migration notice, no unfixed: goes to fixed/. Users' own signatures in overloads 2 and 3 are a smaller signed-shortcut notice left out of this card. Refuter agrees; no corrections."
  claims: "599be0472b1eff17899661eb4d0aca35f4971bf772657efd396d77b9c992554a"
related: []
---

## What happens

Every batch transfer here needs a signature that recovers to the owner; it moves users' tokens under their approvals. If the owner's account takes real code, every batch transfer reverts until ownership moves to another key; an EIP-7702 delegation keeps working.

## Evidence

- [batchTransfer](https://etherscan.io/address/0x20e04b3f17913495400b13e05e69d58818076e0c#code) compares the recovered signer with owner() in all three versions and reverts otherwise.
- [The owner](https://etherscan.io/address/0x075d5e90885c9e53caf2e9cf6152fe138c650e80) is an account without code that has sent transactions, and only it can start an ownership transfer.

## Reviewer notes

### Mechanism

All three batchTransfer functions hash their arguments with the chain id and this contract, apply the eth_sign prefix and require that ECDSA.recover of ownerSignature equals owner() (lines 1514, 1539, 1579), reverting with 'invalid owner-signature' otherwise (probe at the block). The first version then moves the caller's approved tokens to the listed recipients; the second and third also require each user's own signature over the same hash and a per-user nonce, then call transferFrom on the user's tokens (lines 1541, 1557, 1584-1590). OpenZeppelin's ECDSA calls the precompile through Solidity's ecrecover, which passes all remaining gas. Under the studied change a recovery that returns an account with real code returns nothing, so once the owner's account takes real code no batch transfer passes. Ownable2Step lets the owner start a transfer (transferOwnership, owner only, lines 173-174) and the new key finish it (acceptOwnership, lines 190-195); neither needs a signature from the old key, so the rotation keeps working after a migration too. At the block the owner is an account with no code that has sent transactions, and no transfer is pending.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Entry by one's own signature (the row's old root issue): nothing here registers or admits an account. The user signatures in the second and third versions authorise a relayed transfer of that user's tokens, and a user can do the same by calling the first version itself; that user-side signed shortcut is a separate, smaller notice the reader may want to add as its own row.
- Ruled out: An ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector (0x1626ba7e absent), and its function selectors are only the three batchTransfer versions, nonce, and the Ownable2Step functions.
- Ruled out: A direct path that skips the owner signature: no function moves tokens without it; the other functions only read state or manage ownership.
- Ruled out: A fixed-gas recovery: recovery uses Solidity's ecrecover, which forwards all gas; nothing fails under the change with nobody migrating.
- Ruled out: A signature re-checked after another party relied on it: every signature is checked in the same call that uses it.
- Ruled out: Copies: the dossier lists none. Use: the dossier holds no activity data for this address, so the card states none.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
