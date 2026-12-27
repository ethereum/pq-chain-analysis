---
id: smartaccount-b0cdb90e-signed-shortcut-lost
format: 2
title: Dormant signed path of this smart account refuses an owner with real code
status: candidate
severity: INFORMATIONAL
justification: The signed path is dormant; reopened, a real-code owner's signatures fail while its direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0cdb90eddbba58468fdd4152359fc488fb82eac'
  name:
  code: bytecode
  code_url: https://etherscan.io/address/0xc26040df3b03f7b1928b3aae0d699d8153c3e648#code
  proxy_of: '0xc26040df3b03f7b1928b3aae0d699d8153c3e648'
  copies: 2
  family: 79f1675b81722d6bc570d68787ca49dc
  upgradeable: 'yes'
  admin: '0x5c694c6b38ecd0de7de9e34d3a699e794ae77d82'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move ownership with transferOwnership to an account that keeps an ECDSA key before the owner's account takes
  real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc26040df3b03f7b1928b3aae0d699d8153c3e648'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-cmp
  bytecode: '0xc26040df3b03f7b1928b3aae0d699d8153c3e648'
  has: 5b81546001600160a01b03166001600160a01b03821614
  says: the recovered address is compared with the owner stored in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: ep
  bytecode: '0xc26040df3b03f7b1928b3aae0d699d8153c3e648'
  has: 7f0000000000000000000000007280875d4559ad7a07a097fe0f8a2c6c4da4cd966001600160a01b0316330361027157
  says: validateUserOp reverts unless the caller is the immutable entry point 0x7280875d
  for:
  - justification
  - what
- id: owner
  call: '0xb0cdb90eddbba58468fdd4152359fc488fb82eac'
  fn: owner()(address)
  args: []
  is: '0x5c694c6b38ecd0de7de9e34d3a699e794ae77d82'
  says: the wallet's owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x5c694c6b38ecd0de7de9e34d3a699e794ae77d82'
  is: empty
  says: the owner has no code today
  for:
  - notes
- id: owner-nonce
  nonce: '0x5c694c6b38ecd0de7de9e34d3a699e794ae77d82'
  is: 17
  says: the owner is an EOA that has sent transactions
  for:
  - notes
- id: exec-owner
  call: '0xb0cdb90eddbba58468fdd4152359fc488fb82eac'
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - '0x5c694c6b38ecd0de7de9e34d3a699e794ae77d82'
  - 0
  - 0x
  from: '0x5c694c6b38ecd0de7de9e34d3a699e794ae77d82'
  is: 0x
  says: the owner calls execute directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0xb0cdb90eddbba58468fdd4152359fc488fb82eac'
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - '0x5c694c6b38ecd0de7de9e34d3a699e794ae77d82'
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'SmartAccount: not authorized'
  says: a caller that is not the owner, the entry point or a delegate is refused
  for:
  - evidence-2
  - what
- id: xfer-owner
  call: '0xb0cdb90eddbba58468fdd4152359fc488fb82eac'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5c694c6b38ecd0de7de9e34d3a699e794ae77d82'
  is: 0x
  says: the owner can hand ownership to another address with transferOwnership
  for:
  - action
  - evidence-2
- id: xfer-other
  call: '0xb0cdb90eddbba58468fdd4152359fc488fb82eac'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'SmartAccount: not owner or EntryPoint'
  says: only the owner or the entry point can transfer ownership
  for:
  - evidence-2
- id: upg-owner
  call: '0xb0cdb90eddbba58468fdd4152359fc488fb82eac'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xc26040df3b03f7b1928b3aae0d699d8153c3e648'
  - 0x
  from: '0x5c694c6b38ecd0de7de9e34d3a699e794ae77d82'
  is: 0x
  says: the owner can upgrade the implementation
  for:
  - justification
  - what
- id: vu-owner
  call: '0xb0cdb90eddbba58468fdd4152359fc488fb82eac'
  data: '0x3a871cdd'
  from: '0x5c694c6b38ecd0de7de9e34d3a699e794ae77d82'
  reverts: true
  says: validateUserOp refuses a caller that is not the entry point 0x7280875d
  for:
  - what
- id: e-ep
  call: '0x7280875d4559ad7a07a097fe0f8a2c6c4da4cd96'
  fn: entryPoint()(address)
  args: []
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the trusted entry point is itself an account contract that names the v0.6 EntryPoint as its own
  for:
  - notes
- id: e-nohandle
  selector: '0x7280875d4559ad7a07a097fe0f8a2c6c4da4cd96'
  fn: handleOps((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes)[],address)
  absent: true
  says: the trusted entry point has no handleOps, so it is not an ERC-4337 entry point
  for:
  - justification
  - what
- id: vu-signed
  call: '0xb0cdb90eddbba58468fdd4152359fc488fb82eac'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006033333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b0cdb90eddbba58468fdd4152359fc488fb82eac00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000186a000000000000000000000000000000000000000000000000000000000000186a000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004132d493875119b3994515e2b0e843d3952c4c05c497853e62ace651b1712beddb232f8220d4f099ad0052fa21d7b688268e933bba20cf66b2acc3c3234c5552371b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7280875d4559ad7a07a097fe0f8a2c6c4da4cd96'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'a user-op signed by a non-owner key, from the entry point, recovers and returns 1: not a match'
  for:
  - what
- id: e-owner0
  call: '0x7280875d4559ad7a07a097fe0f8a2c6c4da4cd96'
  fn: owner()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: 0x7280875d has no owner
  for:
  - what
- id: e-init-locked
  storage: '0x7280875d4559ad7a07a097fe0f8a2c6c4da4cd96'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x000000000000000000000000000000000000000000000000ffffffffffffffff'
  says: 0x7280875d's initializers are disabled for good
  for:
  - what
- id: e-exec-rev
  call: '0x7280875d4559ad7a07a097fe0f8a2c6c4da4cd96'
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'SmartAccount: not authorized'
  says: 0x7280875d does not run calls for an outsider
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b0cdb90e, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title: no signed operation can reach this wallet today. Its only allowed caller of validateUserOp,
    0x7280875d, is an inert implementation (owner zero, initializer locked, no handleOps), not an EntryPoint. The
    card must say the signed path is dormant and only an owner upgrade could open it. (the card was edited after
    this answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A SmartAccount proxy (implementation 0xc26040df, verified on Sourcify and Blockscout) whose validateUserOp
    compares an ECDSA signer with the stored owner or a delegate, no ERC-1271 path; the owner, a live EOA, can execute,
    transfer ownership and upgrade by direct call. Moved from signer-upgrade-only (LOW) to signed-shortcut-lost,
    INFORMATIONAL, PQ-19. The refuter agreed with every part but showed the signed path is dormant: validateUserOp
    accepts only 0x7280875d (an inert copy of the implementation, owner zero, initializers locked, no handleOps),
    so no user operation can be submitted until the owner upgrades; I edited the title, the second and third sentences
    and the justification with the refuter''s checks. The verifier then found the implementation verified (the shipped
    dossier said unverified): I re-read the facts with read_facts at the block, corrected the wording and resubmitted.
    Kept as a notice: a live owner can reopen the path by upgrading.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers and compares with owner (SmartAccount.sol:82); owner calls execute/transferOwnership directly and can upgrade to reopen; all checks ok at block"
  claims: "1cf822374e27a7778246ea5178fb17363a0742ff388484646edf500d9fa519fd"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "c16798ebff56b8ce99ce5f9257976f5a2e8878f21662bca37ba222ba2476e3b7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts match the tools now: no verified source at this address, only a Similar Match; every other fact and check re-read at the block holds"
  claims: "a8542d5ff0e33bdb3328cadcc92a0835f147e8e1e4f13b8fc7523360ef473a9f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The admin or owner replaces the key by a direct call and others are refused, so the card is covered (#5704); the code facts match the tools"
  claims: "358555d0ea01def6c2e45674a24e5d6411bc616544f756419f1cbf5c54a26974"
related: []
---

## What happens

This smart account checks a user operation's ECDSA signature against its stored owner or an added delegate; the path is dormant until the owner upgrades. Reopened, it would refuse an owner with real code until the owner hands the account to a new key by a direct call.

## Evidence

- [Implementation code](https://etherscan.io/address/0xc26040df3b03f7b1928b3aae0d699d8153c3e648#code) recovers the signer with ECDSA and compares it with the stored owner.
- [Proxy](https://etherscan.io/address/0xb0cdb90eddbba58468fdd4152359fc488fb82eac#code): the owner can call execute and transferOwnership directly; another caller is refused.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) runs implementation 0xc26040df. Etherscan shows source for it only as a Similar Match of 0x78f683d20158520049590927b027c3e9553ea51d (SmartAccount), whose code is the same except for twelve immutable words. validateUserOp may be called only by the immutable entry point 0x7280875d (bytes at 442-489 compare CALLER with it; a call from the owner reverts 'SmartAccount: not from EntryPoint'). It hashes the user operation hash with the Ethereum signed-message prefix, recovers the signer through the precompile (PUSH1 1, GAS, STATICCALL at 5106) via OpenZeppelin ECDSA (reverts on a zero address), and returns 0 when the signer equals the owner in slot 0 or is flagged in the delegates mapping (slot 1), else 1. execute(address,uint256,bytes) accepts the account itself, the owner, the entry point or a delegate as caller, with no signature. transferOwnership and upgradeToAndCall accept the owner or the entry point. The entry point 0x7280875d runs other account code (validateUserOp present, no handleOps), names the v0.6 EntryPoint as its own entry point and has no owner, so no bundler can send user operations to this proxy today; the owner, an EOA with nonce 17, could upgrade the implementation to one with a real entry point.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: signer-upgrade-only (the row's old issue): transferOwnership replaces the owner without an upgrade (a call from the owner succeeds), and the owner can act by direct call, so this is a lost signed shortcut.
- Ruled out: an ERC-1271 path for an owner with code: the validation has none; only the recovered address is compared with the owner and delegates.
- Ruled out: path closed for good: the owner is a live EOA that can upgrade the implementation (upgradeToAndCall from the owner succeeds), so the signed path can be opened again.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (GAS before STATICCALL).
- Covered: the live owner replaces its key with transferOwnership, a direct call (`xfer-owner`, `xfer-other`, `owner-nonce`).

### Questions

- Which delegates, if any, were added (DelegateAdded-style logs of the proxy); each delegate whose account takes real code also loses its signed path but keeps direct calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: the owner replaces the key by a direct call.
