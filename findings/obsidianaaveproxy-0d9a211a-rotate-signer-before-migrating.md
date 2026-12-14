---
id: obsidianaaveproxy-0d9a211a-rotate-signer-before-migrating
format: 2
title: ObsidianAaveProxy's signed fee discounts stop if its fee signer moves to code
status: confirmed
severity: INFORMATIONAL
justification: A migrated fee signer's quotes stop recovering and users pay the default fee; the owner can rotate the signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  name: "ObsidianAaveProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0d9a211aba11d3cd025dfbd88ec37ec944d50087#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3fd228fd760f67dbc00c72e2384ac044ace4ba1a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new fee signer with setFeeSigner before moving the fee signer's account to code.
evidence_level: source
checks:
- id: recover
  source: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  file: contracts/ObsidianProxyBase.sol
  line: 224
  has: "got != signer"
  says: a signed fee quote is recovered with ECDSA and must match the stored feeSigner
  for: [what, evidence-1, justification]
- id: signer
  call: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  fn: feeSigner()(address)
  is: "0x0843b57dea340d698f5e06863a3bd1d3b50c64cb"
  says: the stored fee signer at the block
  for: [what, evidence-1]
- id: signer-code
  code: "0x0843b57dea340d698f5e06863a3bd1d3b50c64cb"
  is: empty
  says: the fee signer's account has no code today, so it still signs
  for: [justification]
- id: rotate
  source: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  file: contracts/ObsidianProxyBase.sol
  line: 167
  has: "function setFeeSigner(address signer) external onlyOwner"
  says: the proxy's owner replaces the fee signer at once
  for: [action, justification, evidence-2]
- id: default
  call: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  fn: defaultFeeBps()(uint256)
  is: 20
  says: the default fee the user pays when no valid quote is presented, so opening stays possible
  for: [notes, evidence-2]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L18
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: any-user
  source: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  file: contracts/ObsidianAaveProxy.sol
  line: 144
  has: function loop(LoopParams calldata p, FeeQuote calldata q) external nonReentrant whenNotPaused
  says: any caller opens a loop, with or without a fee quote
  for: [what, notes]
- id: deployer-owner
  source: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  file: contracts/ObsidianProxyBase.sol
  line: 98
  has: owner = msg.sender;
  says: the owner is the deployer, set in the constructor
  for: [notes]
- id: open
  call: "0x0d9a211aba11d3cd025dfbd88ec37ec944d50087"
  fn: paused()(bool)
  is: false
  says: the proxy is not paused at the block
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
  note: "tools/verify_card.py, another model, from --prepare: _openFee requires recovered == feeSigner for a quote (ObsidianProxyBase.sol:224); loop open to any caller (line 144), default fee 20 bps, not paused"
  claims: "a1bd96b2484bf028a69b0a0a523da00b62c7ab7f74ef79d9d108350aabea4004"
related: []
---

## What happens

This proxy opens Aave loop positions for any user. Without a quote a user pays the default fee; a quote signed by the stored fee signer lowers it. If the fee signer's account takes real code, quotes stop recovering and users pay the default fee until the owner sets another signer.

## Evidence

- The [verified source](https://etherscan.io/address/0x0d9a211aba11d3cd025dfbd88ec37ec944d50087#code) recovers each fee quote with ECDSA and requires the stored `feeSigner`.
- [`setFeeSigner`](https://etherscan.io/address/0x0d9a211aba11d3cd025dfbd88ec37ec944d50087#code) is `onlyOwner`; the default fee is 20 bps, so an opening never needs a quote.

## Reviewer notes

### Mechanism

`loop` (ObsidianAaveProxy.sol line 144) is open to any caller while not paused and calls `_openFee` (ObsidianProxyBase.sol lines 212-229): the default `defaultFeeBps` unless the caller presents a `FeeQuote`, which must recover with `ECDSA.tryRecoverCalldata` to `feeSigner` and only ever lowers the fee. `setFeeSigner` (line 167) and `setDefaultFeeBps` are owner-only; the owner is the deployer (line 98). Lowering the default for everyone is a setting, not the per-user discount, and opening at the default fee is the same act on other terms, so the signed discount has no direct twin. Nothing is locked.

### Checks

- eth_getCode at block 26,590,000: 11,010 bytes; not a proxy; Sourcify exact match
- owner() 0x3fd228fd760f67dbc00c72e2384ac044ace4ba1a; feeSigner() 0x0843b57d…, a plain key; defaultFeeBps() 20; paused() false
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 401 to 500).
- 2026-12-11: second reading from source and bytecode (task #1637).
