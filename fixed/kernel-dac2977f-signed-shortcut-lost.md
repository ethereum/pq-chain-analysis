---
id: kernel-dac2977f-signed-shortcut-lost
format: 2
title: Kernel account loses signed operations if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdac2977f505d38f4457a0bdbc965e6c4a6f7fa9b'
  name: Kernel
  code: verified
  code_url: https://etherscan.io/address/0x8253291a17d3beb95fadab2751d52b324d22ef2d#code
  proxy_of: '0x8253291a17d3beb95fadab2751d52b324d22ef2d'
  copies: 1907
  family: f22d6bf5a1e49ddc8f3b38ae1928a95e
  upgradeable: 'yes'
value:
  usd: 1895
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call the account directly from the owner's address once it takes real code, or name a new owner with transferOwnership
  first.
evidence_level: source
checks:
- id: impl
  storage: '0xdac2977f505d38f4457a0bdbc965e6c4a6f7fa9b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008253291a17d3beb95fadab2751d52b324d22ef2d'
  says: the account's implementation slot names the Kernel code whose source is read
  for:
  - what
- id: userop
  source: '0x8253291a17d3beb95fadab2751d52b324d22ef2d'
  file: src/Kernel.sol
  line: 139
  has: ws.owner == ECDSA.recover(userOpHash, userOp.signature)
  says: an operation is accepted when ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x8253291a17d3beb95fadab2751d52b324d22ef2d'
  file: src/Kernel.sol
  line: 176
  has: ws.owner == ECDSA.recover(_hash, _signature)
  says: isValidSignature accepts when ECDSA recovers the stored owner
  for:
  - what
- id: rotate
  source: '0x8253291a17d3beb95fadab2751d52b324d22ef2d'
  file: src/abstract/KernelStorage.sol
  lines:
  - 54
  - 56
  has: function transferOwnership(address _newOwner) external onlyFromEntryPointOrOwnerOrSelf
  says: transferOwnership replaces the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x8253291a17d3beb95fadab2751d52b324d22ef2d'
  file: src/abstract/KernelStorage.sol
  lines:
  - 19
  - 23
  has: msg.sender == address(entryPoint) || msg.sender == getKernelStorage().owner
  says: the entry point, the stored owner or the account itself may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  source: '0x8253291a17d3beb95fadab2751d52b324d22ef2d'
  file: src/Kernel.sol
  lines:
  - 59
  - 63
  has: msg.sender == address(entryPoint) || msg.sender == getKernelStorage().owner
  says: the stored owner can also execute calls directly
  for:
  - what
- id: owner
  call: '0xdac2977f505d38f4457a0bdbc965e6c4a6f7fa9b'
  fn: getOwner()(address)
  is: '0xddcf77dfed54b078ad963e5fd86c33e723c50215'
  says: the stored owner at the block
  for:
  - what
  - whose
- id: ownercode
  code: '0xddcf77dfed54b078ad963e5fd86c33e723c50215'
  is: empty
  says: the owner is a plain key account with no code at the block
  for:
  - what
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "entrypoint"
  call: "0xdac2977f505d38f4457a0bdbc965e6c4a6f7fa9b"
  fn: "entryPoint()(address)"
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: "the account trusts EntryPoint v0.6"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  data: "0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.6 takes handleOps from a caller with code"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dac2977f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the owner can do the same acts by direct call (executeAndRevert, transferOwnership,
    upgradeTo), so this is PQ-19 (signed shortcut lost), not PQ-17; severity INFORMATIONAL unchanged (the card was
    edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Kernel v0.0.1 account behind an EIP-1967 proxy: _validateUserOp and isValidSignature recover by
    ECDSA against the stored owner; the owner can still act by a direct call (executeAndRevert, transferOwnership),
    so patterns.md ''Choosing between patterns'' step 3 makes it PQ-19, not PQ-17. I moved the draft to PQ-19 (title,
    justification, action) as the refuter objected; checks unchanged; INFORMATIONAL.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source checks at Kernel.sol 139/176, transferOwnership gate and direct executeAndRevert pass; owner has no code at the block"
  claims: "c51ddb274ae5e19810608eac789ac0821d3f8e2057df88cb7c2370113cfb3463"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the root validator module recovers the stored owner; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "f572da2eff8dc8e7d13320f114dd1e92c58f40b852988da68c13db7c2e545c1d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.6 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs its own operation and can send handleOps itself on EntryPoint v0.6, so its wallet vouches first: covered."
  claims: "a6ce499e06c4210cf3145dc86d5b5ab842b3e3d5b6ca790bbc510a65418b8de9"
related: []
---

## What happens

This Kernel account accepts operations and ERC-1271 signatures only if ECDSA recovers its stored owner, who can also call it directly. An owner whose account takes real code can send its operation itself through EntryPoint v0.6, so its wallet runs first and vouches.

## Evidence

- [_validateUserOp](https://etherscan.io/address/0x8253291a17d3beb95fadab2751d52b324d22ef2d#code) accepts an operation only if ECDSA recovers the stored owner.
- [transferOwnership](https://etherscan.io/address/0x8253291a17d3beb95fadab2751d52b324d22ef2d#code) lets the owner, the entry point or the account itself replace the owner.

## Reviewer notes

### Mechanism

The account is an EIP-1967 proxy to Kernel v0.0.1. _validateUserOp (Kernel.sol 133-148) and isValidSignature (Kernel.sol 174-187) recover the signature with ECDSA and compare it with the stored owner, first on the raw hash and then on the eth-signed-message hash; there is no ERC-1271 branch for an owner with code. transferOwnership (KernelStorage.sol 54-56) is callable by the entry point, the stored owner or the account itself. executeAndRevert (Kernel.sol 59-63) is also callable by the stored owner directly, so an owner that takes real code keeps a direct path but loses signed operations and signatures. The owner signs its own operation and can send handleOps itself on EntryPoint v0.6, so its own wallet runs first and vouches.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,907 addresses run this code.
- Ruled out: erc1271: neither _validateUserOp nor isValidSignature asks the owner through ERC-1271 (Kernel.sol 139, 176).
- Ruled out: unused implementation: this address is a proxy in use; its owner slot holds a key account with no code (nonce 0, so it never sent a transaction and is presumed live).
- Ruled out: direct path: the owner's own address can call executeAndRevert and transferOwnership directly, so funds are not stuck; this is why the card is a notice and the action offers the rotation.
- Ruled out: copies: other proxies of the same Kernel code have their own owner and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
