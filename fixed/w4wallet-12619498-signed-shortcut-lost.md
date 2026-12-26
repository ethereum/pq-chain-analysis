---
id: w4wallet-12619498-signed-shortcut-lost
format: 2
title: Wallet owner loses signed operations after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12619498a8441610da230b03f7eaa5c856eb9099'
  name: W4Wallet
  code: verified
  code_url: https://etherscan.io/address/0x58fd6cc09c4f69a23ebb04d902c675603509d250#code
  proxy_of: '0x58fd6cc09c4f69a23ebb04d902c675603509d250'
  copies: 3
  family: ff5b3b388d0b1090292f03ec377237a8
  upgradeable: 'yes'
  admin: '0x1109c25ce74e806280d387ecb876ee8121bede1b'
value:
  usd: 50
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send calls to the wallet directly from the owner, not as signed operations, once the owner account has real
  code.
evidence_level: source
checks:
- id: validate
  source: '0x58fd6cc09c4f69a23ebb04d902c675603509d250'
  file: contracts/W4Wallet.sol
  lines:
  - 154
  - 155
  has: 'validationData = recovered == owner ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: a user operation passes only when its ECDSA recovery equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x58fd6cc09c4f69a23ebb04d902c675603509d250'
  file: contracts/W4Wallet.sol
  line: 194
  has: 'return ECDSA.recover(hash, signature) == owner ? ERC1271_MAGIC : bytes4(0xffffffff);'
  says: the wallet's own signature check is an ECDSA recovery compared with the owner
  for:
  - what
- id: direct
  source: '0x58fd6cc09c4f69a23ebb04d902c675603509d250'
  file: contracts/W4Wallet.sol
  lines:
  - 132
  - 134
  has: if (msg.sender != owner && msg.sender != address(entryPoint)) revert OnlyEntryPointOrOwner();
  says: the execution functions accept the owner calling directly
  for:
  - whose
  - action
  - evidence-2
  - justification
  - what
- id: ep
  call: '0x12619498a8441610da230b03f7eaa5c856eb9099'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the wallet's entry point is the ERC-4337 v0.7 entry point
  for:
  - what
- id: owner
  call: '0x12619498a8441610da230b03f7eaa5c856eb9099'
  fn: owner()(address)
  is: '0x1109C25CE74e806280d387ECb876Ee8121BEDE1b'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x1109c25ce74e806280d387ecb876ee8121bede1b'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x1109c25ce74e806280d387ecb876ee8121bede1b'
  min: 64
  says: the owner has sent transactions
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "entrypoint"
  call: "0x12619498a8441610da230b03f7eaa5c856eb9099"
  fn: "entryPoint()(address)"
  is: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  says: "the account trusts EntryPoint v0.7"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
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
- who: r-12619498-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The address is an ERC-1967 proxy to W4Wallet. validateUserOp (lines 147-161), callable by the entry
    point, recovers the user operation hash with ECDSA.recover and succeeds only when the result equals the stored
    owner. isValidSignature (line 193-195) also compares an ECDSA recovery with the owner and never asks the owner''s
    code. INFORMATIONAL PQ-19 under signed-shortcut-lost (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 fits: signed user-op and ERC-1271 paths recover ECDSA against the owner while the owner keeps direct execution (checked lines 132-134, 154-155, 194); INFORMATIONAL migration-notice is correct and facts re-read ok."
  claims: "813d226303fbb8a15d39b1960b15665ce5be0247c6749bcd2ac7568ade254a6d"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "8d208ec0c1a5d03de2a495500809aeb9318d69cf7d3806e66a0221dc01632f61"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the wallet's funds move by the owner's execute, so whose is users; the recovery runs before any code of the owner, so unfixed no-vouch holds"
  claims: "f4bba7e80f3dfca8c0f027f813ddf5f7de465e4a1e6ffb5f4bd43dbff6b8dd84"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "ae4c0308dca036c4a88a0dfd268a3c526844e18533a16d9df7fdf9c6c98c7bd7"
related: []
---

## What happens

This smart wallet runs operations signed by its owner with ECDSA, and also takes the owner's direct calls. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x58fd6cc09c4f69a23ebb04d902c675603509d250#code) recovers the operation's signature with ECDSA and accepts it only if it equals the owner.
- [executeCall](https://etherscan.io/address/0x58fd6cc09c4f69a23ebb04d902c675603509d250#code) and executeBatch accept a direct call from the owner as well as from the entry point.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to W4Wallet. validateUserOp (lines 147-161), callable by the entry point, recovers the user operation hash with ECDSA.recover and succeeds only when the result equals the stored owner. isValidSignature (line 193-195) also compares an ECDSA recovery with the owner and never asks the owner's code. executeCall, executeBatch and executePlan use onlyEntryPointOrOwner (line 133), so the owner reaches the same execution by a direct call; transferOwnership and upgrades are reachable the same way (onlySelf through executeCall, _authorizeUpgrade checks msg.sender == owner). At the block the owner is an account with no code and 64 sent transactions. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a stored signer to rotate as the only fix (the old root issue): the owner keeps a direct path, so this is the signed-shortcut case, not a key the wallet locks on.
- Ruled out: an ERC-1271 path for an owner with code: validateUserOp and isValidSignature only recover with ECDSA (lines 154-155, 194).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls the precompile with all gas; the scan reports no constant gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
