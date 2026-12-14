---
id: contract-4a1af4fb-rotate-signer-before-migrating
format: 2
title: Batch sender's signed sends stop if its signer's account moves to code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the same key owns and can rotate the signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4a1af4fbc20270c89e81e08008872e0e94a51c75"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4a1af4fbc20270c89e81e08008872e0e94a51c75#code
  proxy_of:
  copies: 3
  family: "0x5b03b7c071675231158f1b4979152b2986cffc64ca9f3d943e53d640e6e7f103"
  upgradeable: "no"
  admin: "0x271d6947ca39cc7f05f8273eb8f34850deb59986"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer with setSigner before replacing the signer account's delegation with real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x4a1af4fbc20270c89e81e08008872e0e94a51c75"
  has: 60015afa
  says: the code calls the ecrecover precompile, and the recovered value is compared with the address read from slot 2
  for: [what, evidence-1]
- id: signer
  call: "0x4a1af4fbc20270c89e81e08008872e0e94a51c75"
  fn: signer()(address)
  is: "0x271d6947ca39cc7f05f8273eb8f34850deb59986"
  says: the stored signer at the block (slot 2)
  for: [what, evidence-1]
- id: signer-code
  code: "0x271d6947ca39cc7f05f8273eb8f34850deb59986"
  is: delegation
  says: the signer's account is an EIP-7702 delegation, which still recovers under EIP-8151
  for: [what, justification, evidence-2]
- id: owner
  call: "0x4a1af4fbc20270c89e81e08008872e0e94a51c75"
  fn: owner()(address)
  is: "0x271d6947ca39cc7f05f8273eb8f34850deb59986"
  says: the signer is also the owner, so both the signed path and the rotation die with one migration
  for: [notes, evidence-2]
- id: set-signer
  selector: "0x4a1af4fbc20270c89e81e08008872e0e94a51c75"
  fn: setSigner(address)
  says: the code has a function that sets the signer
  for: [action]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L12
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: caller-funds
  bytecode: "0x4a1af4fbc20270c89e81e08008872e0e94a51c75"
  has: 63d505accf60e01b86523390860152306024860152
  says: the send path calls permit with the caller as owner and this contract as spender, so the caller's tokens fund the send
  for: [what, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers a personal-sign hash against signer (slot 2); permit(CALLER, this) shows sends are caller-funded; signer and owner one EIP-7702 key; no twin"
  claims: "800ef020233b252144f0741967a87210ab62e7b3ed2dba135021339c1c45a5d7"
related: []
---

## What happens

This unverified batch sender lets a caller send its own tokens or ETH to a list of recipients only with a nonce-bound signature that must recover to the stored signer. If the signer's account takes real code, sends stop; the signer is also the owner, so it must set a new signer first.

## Evidence

- The [code](https://etherscan.io/address/0x4a1af4fbc20270c89e81e08008872e0e94a51c75#code) calls the ecrecover
  precompile and compares the result with the value read from storage; `signer()` reads that slot.
- `signer()` and `owner()` are the same account at the block, an EIP-7702 delegation today. ([the account](https://etherscan.io/address/0x4a1af4fbc20270c89e81e08008872e0e94a51c75))

## Reviewer notes

### Mechanism

The dispatch decodes to `signer()`, `setSigner(address)`, `owner()`, `transferOwnership(address)`, `renounceOwnership()`, `isNonceUsed(uint256)`, `usedNonces(uint256)`, `recoverTokens(address,address,uint256)`, `recoverNative(address,uint256)` and `MAX_RECIPIENTS()`, plus unnamed selectors. The send function optionally calls the token's permit with the caller as owner and this contract as spender, hashes a personal-sign message over the send, recovers it with ecrecover and requires the signer read from slot 2, consumes a nonce, then pulls each amount from the caller with transferFrom (or forwards the ETH sent) to the recipients, at most MAX_RECIPIENTS. The contract holds nothing between sends. The signer has no function that makes a send for a caller, and recoverTokens and recoverNative only rescue the contract's own balance, a different act, so there is no direct twin. Under EIP-8151 the signer's EIP-7702 delegation still recovers; real code would stop sends and, with the owner the same key, setSigner.

### Checks

- eth_getCode at block 26,590,000: 3,500 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x271d6947ca39cc7f05f8273eb8f34850deb59986
- Sourcify/Blockscout for 0x4a1af4fbc20270c89e81e08008872e0e94a51c75: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- signer() and owner() at block 26,590,000: the same 0x271d6947…, whose code is the 23-byte EIP-7702 designator for
  delegate 0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b
- storage slot 1 (the reentrancy guard) is 1; slot 2 is the signer

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500). This is the family's card: 0x56d190ba and 0x7561b285
  run the same code with the same owner and signer, both read at the block.
- 2026-12-11: second reading from source and bytecode (task #1637).
