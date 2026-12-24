---
id: contract-ca167aa0-fixed-signer
format: 2
title: Signed quotes to this pool exit contract stop if the quote signer takes code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pool token holders lose the exit at the quote and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xca167aa042d9698592db0131358ba9147a20e02c"
  name:
  project:
  label:
  code: decompiled
  code_url: code/c7efdd2d096e2815c29c6a8f8b6fcf86f6383c68c557124de7b28869a0a8ae55.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdaf6cf89a02ee0d13549a6f9ab6be306d30c46bb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Before the quote signer's account takes real code, deploy a contract that names a fresh signer.
evidence_level: bytecode
checks:
- id: quote-signer-fixed
  bytecode: "0xca167aa042d9698592db0131358ba9147a20e02c"
  has: 7f0000000000000000000000005da75c2216c958986a618be00577975121d12c27
  says: the quoteSigner 0x5da75c22 is written into the runtime code, an immediate no function changes
  for:
  - what
  - justification
  - evidence-1
  - action
- id: quote-signer-getter
  call: "0xca167aa042d9698592db0131358ba9147a20e02c"
  fn: quoteSigner()(address)
  is: "0x5da75c2216c958986a618be00577975121d12c27"
  says: the contract's quoteSigner getter returns the constant 0x5da75c22
  for:
  - what
  - evidence-1
- id: recover
  bytecode: "0xca167aa042d9698592db0131358ba9147a20e02c"
  has: 6040830152606082015282805260015afa15
  says: the code calls the ecrecover precompile on the quote path
  for:
  - what
  - evidence-1
- id: signature-revert
  bytecode: "0xca167aa042d9698592db0131358ba9147a20e02c"
  has: 7f0000000000000000000000005da75c2216c958986a618be00577975121d12c278116911603610bd757
  says: the recovered address is masked and subtracted from the constant, jumping to the SIGNATURE revert at 0x0bd7 when they differ
  for:
  - what
  - evidence-1
  - notes
- id: owner-stored
  call: "0xca167aa042d9698592db0131358ba9147a20e02c"
  fn: owner()(address)
  is: "0xdaf6cf89a02ee0d13549a6f9ab6be306d30c46bb"
  says: the contract's owner, which can pause and transfer ownership but not change the quote signer
  for:
  - what
  - notes
- id: owner-pauses
  call: "0xca167aa042d9698592db0131358ba9147a20e02c"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xdaf6cf89a02ee0d13549a6f9ab6be306d30c46bb"
  is: "0x"
  says: the owner's setPaused(true) passes
  for:
  - what
- id: other-cannot-pause
  call: "0xca167aa042d9698592db0131358ba9147a20e02c"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7"
  says: setPaused from another caller reverts OwnableUnauthorizedAccount
  for:
  - what
- id: target
  call: "0xca167aa042d9698592db0131358ba9147a20e02c"
  fn: target()(address)
  is: "0xfa6de2697d59e88ed7fc4dfe5a33dac43565ea41"
  says: the pool the contract exits is the constant 0xfa6de269
  for:
  - what
  - evidence-2
- id: target-codehash
  call: "0xca167aa042d9698592db0131358ba9147a20e02c"
  fn: targetCodeHash()(bytes32)
  is: "0x87d6b2527d9ca1f6f83408df057034c07f44b470b9ae1e39c57d0df4c3dd9e1b"
  says: the code hash the quote path requires of the pool
  for:
  - evidence-2
  - notes
- id: not-paused
  call: "0xca167aa042d9698592db0131358ba9147a20e02c"
  fn: paused()(bool)
  is: false
  says: the quote path is not paused at the block
  for:
  - notes
- id: exit-pool
  selector: "0xca167aa042d9698592db0131358ba9147a20e02c"
  fn: exitPool(uint256,uint256[])
  says: the quote path calls the pool's exitPool after pulling the caller's pool tokens with transferFrom
  for:
  - justification
  - notes
  - what
- id: target-name
  call: "0xfa6de2697d59e88ed7fc4dfe5a33dac43565ea41"
  fn: name()(string)
  is: "DEFI Top 5 Tokens Index"
  says: the pool is the DEFI5 index token
  for:
  - what
  - evidence-2
- id: signer-account
  code: "0x5da75c2216c958986a618be00577975121d12c27"
  is: empty
  says: the quote signer is an account without code at the block
  for:
  - justification
  - notes
- id: signer-nonce
  nonce: "0x5da75c2216c958986a618be00577975121d12c27"
  is: 0
  says: the quote signer has never sent a transaction, so it is presumed live
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25f62-5f1b-756c-ab81-1de2596ade05 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode at 0x0411-0x0437 compares the recovered quote signer with the constant 0x5da75c22 (SIGNATURE revert); no function writes it, the owner only pauses; node checks all ok"
  claims: "2f686372875367737ae5ffc608815d8d8ee6d8ad7b1cd67dbaa026b76320160e"
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the quote requires the recovered address to equal immediate quoteSigner 0x5da75c22 (SIGNATURE revert 0x0bd7); no write, DELEGATECALL or SELFDESTRUCT changes it, so a redeploy is needed"
  claims: "082cb196554638b633f8606cd3e3d4f93a4790055c8f4b96b2c3ffb1ff8cd6d5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pool token holders hold the key's signature and lose the exit at the quote; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "20960513483f72ffc38d35543d1572e26ffe109a90b0c3ff8693f09383d27cd7"
related: []
---



## What happens

This contract exits the DEFI5 index pool for a caller only at a quote signed by one key fixed in its code. If that key's account takes real code, quotes stop and pool token holders cannot make it vouch; an EIP-7702 delegation keeps working. The owner can pause, but nothing changes the key.

## Evidence

- [The decompiled code](code/c7efdd2d096e2815c29c6a8f8b6fcf86f6383c68c557124de7b28869a0a8ae55.sol) carries the
  quoteSigner constant; the [bytecode](https://etherscan.io/address/0xca167aa042d9698592db0131358ba9147a20e02c#code)
  reverts with SIGNATURE unless the recovered address equals it.
- [The contract](https://etherscan.io/address/0xca167aa042d9698592db0131358ba9147a20e02c#readContract) is
  unverified and quotes only for its target, the DEFI5 pool 0xfa6de269, whose code hash it checks.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows the quote function checking a reentrancy flag, a
DISABLED pause, an expiry, an epoch nonce and the target's codehash, then rebuilding the EIP-712 digest with the
contract's own address and chainid 1 and recovering (OpenZeppelin-style tryRecover at 0x193c). The disassembly
compares the recovered address with the constant quoteSigner 0x5da75c22 (PUSH32 at 0x0411, SUB, JUMPI to the
SIGNATURE revert at 0x0bd7). It then pulls the caller's DEFI5 tokens with transferFrom and calls the pool's
exitPool. The owner (two-step ownable) can pause through setPaused; nothing writes the constant.
Row 233 runs other code with the same quoteSigner and the same comparison shape; its target is the DAO constant
0xaaa1f5fc. Amended text: pool token holders send the key's signature and lose the exit at the quote when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts at block 26,590,000; row 220 of the post-snapshot rows (#465, task #534), family
  `c7efdd2d09`.
- The dispatcher has 17 selectors: the quote (0xe79c4321), setPaused, the two-step ownership functions,
  renounceOwnership, and getters (owner, pendingOwner, paused, quoteSigner, target twice, targetCodeHash,
  feeRecipient 0x1805398b, epoch, used, assets, eip712Domain). The runtime has no DELEGATECALL, no SELFDESTRUCT
  and no ERC-1271 selector. It is not a proxy, keeps its own owner and epoch, and builds its digest over its own
  address, so it is used on its own.
- Guards read at the block: paused is false, epoch is 1, and the pool's code hash (eth_getCode, keccak) equals
  targetCodeHash, so the quote path is live.
- The quote signer 0x5da75c22 has no code and nonce 0: it has never sent a transaction and is presumed live.
- Row 233 runs other code with the same quoteSigner and owner; both rows never received a call.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's open question (which constant the signer
  must equal) answered from the disassembly: quoteSigner.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): called it a DEFI5 pool exit contract, not a vault;
  evidence-1 now links the bytecode for the comparison; evidence-2 backed by target, targetCodeHash and the pool's
  name instead of owner(); added checks for the quoteSigner getter, the SIGNATURE revert, setPaused, paused, exitPool
  and the signer's code and nonce (0, presumed live). Severity, pattern and category unchanged.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
