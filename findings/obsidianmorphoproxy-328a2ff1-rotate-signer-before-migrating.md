---
id: obsidianmorphoproxy-328a2ff1-rotate-signer-before-migrating
format: 2
title: "Obsidian loop proxy's fee discounts stop when the fee signer takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the fee signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  name: "ObsidianMorphoProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x328a2ff14d43d44d4622f530ee256d0710906168#code
  proxy_of:
  copies: 1
  family: "0x39e13a8b301f9fb97a5483a42d9918c51c40c7a86644f26ca232c1a3621b1d5c"
  upgradeable: "no"
  admin: "0x3fd228fd760f67dbc00c72e2384ac044ace4ba1a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner sets another fee signer with setFeeSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: fee-quote
  source: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  file: contracts/ObsidianProxyBase.sol
  lines: [220, 224]
  has: "if (signer == address(0) || err != ECDSA.RecoverError.NoError || got != signer) revert BadFeeQuote();"
  says: a discounted opening fee requires the stored feeSigner's signature over the quote
  for: [what, evidence-1]
- id: lower-only
  source: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  file: contracts/ObsidianProxyBase.sol
  line: 225
  has: "if (q.feeBps < bps) bps = q.feeBps; // a signed rate only ever lowers the fee"
  says: a signed rate can only lower the default rate
  for: [what, evidence-1]
- id: default-fee
  source: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  file: contracts/ObsidianProxyBase.sol
  line: 217
  has: "bps = defaultFeeBps;"
  says: an opening without a quote pays the default fee, so the loop itself keeps working
  for: [what, justification]
- id: loop-fee
  source: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  file: contracts/ObsidianMorphoProxy.sol
  line: 150
  has: "(uint256 feeBps, uint256 fee) = _openFee(id, p.initialCollateralAmount, p.borrowAmount, p.maxFeeBps, q);"
  says: loop, the opening entry, takes its fee rate from _openFee
  for: [what]
- id: no-1271
  bytecode: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [evidence-1]
- id: no-1271-legacy
  bytecode: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [evidence-1]
- id: signer-set
  source: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  file: contracts/ObsidianProxyBase.sol
  lines: [167, 169]
  has: "function setFeeSigner(address signer) external onlyOwner {"
  says: the owner rotates the fee signer
  for: [justification, action, evidence-2]
- id: owner
  call: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  fn: owner()(address)
  is: "0x3fd228fd760f67dbc00c72e2384ac044ace4ba1a"
  says: the owner that can set another fee signer
  for: [justification, action, evidence-2]
- id: owner-code
  code: "0x3fd228fd760f67dbc00c72e2384ac044ace4ba1a"
  is: empty
  says: the owner's account has no code
  for: [evidence-2]
- id: signer
  call: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  fn: feeSigner()(address)
  is: "0x0843b57dea340d698f5e06863a3bd1d3b50c64cb"
  says: the stored fee signer at the block
  for: [what, action, evidence-3]
- id: signer-code
  code: "0x0843b57dea340d698f5e06863a3bd1d3b50c64cb"
  is: empty
  says: "the fee signer's account has no code: an ECDSA key controls it"
  for: [action, evidence-3]
- id: guard-paused
  call: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  fn: paused()(bool)
  is: false
  says: "guard: loop is not paused"
  for: [what, notes]
- id: guard-default-rate
  call: "0x328a2ff14d43d44d4622f530ee256d0710906168"
  fn: defaultFeeBps()(uint16)
  is: 20
  says: "guard: the default rate is 20 basis points, so a signed quote can lower it"
  for: [what, evidence-3, notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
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
  note: "tools/verify_card.py, another model, from --prepare: _openFee (ObsidianProxyBase.sol:217-225) accepts a lower rate only via ECDSA from stored feeSigner, no ERC-1271; setFeeSigner (onlyOwner) rotates it; node reads match"
  claims: "b89613738df47d9a77baed1757a8d90e77fa762900011610ff448e6322c7a961"
related: []
---

## What happens

This proxy opens leveraged loops on Morpho Blue and charges an opening fee at the default rate, or a lower rate against a quote signed by its stored fee signer. A signer whose account takes real code is no longer recovered, so discounts stop until the owner sets another; the default fee continues.

## Evidence

- [_openFee](https://etherscan.io/address/0x328a2ff14d43d44d4622f530ee256d0710906168#code) requires the stored feeSigner's signature over the quote and only lets it lower the default rate; the code never asks that account.
- [setFeeSigner](https://etherscan.io/address/0x328a2ff14d43d44d4622f530ee256d0710906168#code) lets the owner, [0x3fd2…ba1a](https://etherscan.io/address/0x3fd228fd760f67dbc00c72e2384ac044ace4ba1a), an account without code, set another fee signer.
- The fee signer at the block, [0x0843…64cb](https://etherscan.io/address/0x0843b57dea340d698f5e06863a3bd1d3b50c64cb), is an account without code; the default rate is 0.20%.

## Reviewer notes

### Mechanism

loop() calls _openFee, which starts at defaultFeeBps; when the caller passes a FeeQuote with a non-zero deadline, it hashes the EIP-712 fee quote over the caller, market, collateral, borrow, rate and deadline and requires ECDSA.tryRecoverCalldata to return the stored feeSigner, then takes the lower of the two rates. setFeeSigner (onlyOwner) rotates the key; a zero signer disables signed quotes entirely. Under EIP-8151 a fee signer whose account has real code is not recovered, so every quote reverts BadFeeQuote until rotation, and users pay the default fee meanwhile; an EIP-7702 delegation still recovers. unloop() takes no fee. The users' own Morpho authorization signatures are checked by Morpho, not here, and are not this card's issue.

### Checks

- Block 26,590,000: feeSigner() is 0x0843…64cb, no code, nonce 0 (never sent a transaction; presumed live). owner() is 0x3fd2…ba1a, no code, nonce 420; pendingOwner() is zero.
- Guards on the signed path: paused() false; a quote needs a deadline not yet passed; defaultFeeBps() is 20, the hard cap MAX_FEE_BPS, so a quote has something to lower.
- Ruled out: an upgrade path. Not a proxy despite its name; the verified source has no delegatecall in this contract (swaps run in a separate executor contract it calls).
- Ruled out: ERC-1271; neither isValidSignature selector is in the code.
- Row 347 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x39e13a8b`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): named Morpho Blue in What happens, added signer, owner, pause, default-rate and ERC-1271 checks and two Evidence bullets; no change to the judgment.
