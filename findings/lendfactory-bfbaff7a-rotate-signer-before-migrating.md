---
id: lendfactory-bfbaff7a-rotate-signer-before-migrating
format: 2
title: Lend factory's investments stop if its backend signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Investing needs the stored backend signer's signature; the diamond owner can re-key it before any migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  name: "LendFactory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Re-key the backend signer with updateBackendSigner before its account takes real code.
evidence_level: source
checks:
- id: invest-recover
  source: "0x07f1de33737d5cea52a3a6aae306f0e6468372d5"
  file: Invest.sol
  line: 192
  has: bool isValid = recovered == s.backendSigner;
  says: an investment needs a signature over the operation, buyer, amount and nonce that recovers to the stored backend signer
  for: [what, evidence-1]
- id: invest-revert
  source: "0x07f1de33737d5cea52a3a6aae306f0e6468372d5"
  file: Invest.sol
  line: 51
  has: if (!isSignatureValid) revert Events.InvalidSignature();
  says: a signature from any other key reverts the investment
  for: [what]
- id: fiat-recover
  source: "0x07f1de33737d5cea52a3a6aae306f0e6468372d5"
  file: Invest.sol
  line: 166
  has: bool isValid = recovered == s.backendSigner;
  says: fiat investments check the same backend signer
  for: [what, notes]
- id: finished-guard
  source: "0x07f1de33737d5cea52a3a6aae306f0e6468372d5"
  file: Invest.sol
  line: 29
  has: bool isOpFinished
  says: an investment reverts once its operation has sold all its shares
  for: [what, justification, notes]
- id: rekey
  source: "0x732c8f8406364d93fb76f0e2e2e0fd8fd48a4643"
  file: Admin.sol
  lines: [133, 139]
  has: s.backendSigner = newBackendSigner;
  says: the diamond owner alone replaces the backend signer
  for: [action, justification]
- id: void-recover
  source: "0x732c8f8406364d93fb76f0e2e2e0fd8fd48a4643"
  file: Admin.sol
  line: 257
  has: recovered != s.backendSigner
  says: voidNonce, open to anyone, also accepts a nonce void signed by the backend signer
  for: [notes]
- id: cut-owner
  source: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  file: DiamondProxy.sol
  lines: [75, 76]
  has: LibDiamond.enforceIsContractOwner();
  says: only the diamond owner changes the facets, which makes the diamond upgradeable
  for: [upgradeable, notes]
- id: cut-owner-live
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  data: "0x1f931c1c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
  is: "0x"
  says: an empty diamondCut from the diamond owner succeeds at the block, so the upgrade path runs
  for: [upgradeable, notes]
- id: cut-guard
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  data: "0x1f931c1c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x990034107683ee4396d8b0d21fbe6c71d4c14dd2"
  reverts_with: "LibDiamond: Must be contract owner"
  says: a diamondCut from any other account reverts with the owner guard
  for: [upgradeable, notes]
- id: admin-route
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: facetAddress(bytes4)(address)
  args: ["0x898cdb86"]
  is: "0x732c8f8406364d93fb76f0e2e2e0fd8fd48a4643"
  says: the diamond routes updateBackendSigner to the Admin facet
  for: [notes]
- id: sweep-route
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: facetAddress(bytes4)(address)
  args: ["0x7b656209"]
  is: "0x732c8f8406364d93fb76f0e2e2e0fd8fd48a4643"
  says: the diamond routes withdrawUsdc to the Admin facet
  for: [notes]
- id: sweep-owner
  source: "0x732c8f8406364d93fb76f0e2e2e0fd8fd48a4643"
  file: Admin.sol
  lines: [189, 190]
  has: function withdrawUsdc(uint256 id, address destination) external { LibDiamond.enforceIsContractOwner();
  says: only the diamond owner can call withdrawUsdc
  for: [notes]
- id: sweep-eurc
  source: "0x732c8f8406364d93fb76f0e2e2e0fd8fd48a4643"
  file: Admin.sol
  lines: [212, 216]
  has: require(s.eurc.transfer(destination, eurcAmount), Events.TransferFailed());
  says: withdrawUsdc sweeps an operation's outstanding USDC and EURC to the destination the owner picks
  for: [notes]
- id: usdc-balance
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"]
  is: "0"
  says: the diamond's USDC balance at the block
  for: [notes]
- id: oplend1-balance
  call: "0x8733d688edc07a036c1457fde2d1c7f8351aaf91"
  fn: balanceOf(address)(uint256)
  args: ["0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"]
  is: "0"
  says: the diamond's opLEND-1 balance at the block
  for: [notes]
- id: oplend2-balance
  call: "0x35aa0e6b72a57965eef2dde4025f2bc73fd3d6be"
  fn: balanceOf(address)(uint256)
  args: ["0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"]
  is: "0"
  says: the diamond's opLEND-2 balance at the block
  for: [notes]
- id: eurc-balance
  call: "0x1abaea1f7c830bd89acc67ec4af516284b1bc33c"
  fn: balanceOf(address)(uint256)
  args: ["0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"]
  is: "1000000"
  says: the diamond holds 1 EURC (6 decimals) at the block
  for: [notes]
- id: dede-balance
  call: "0x94f31ac896c9823d81cf9c2c93feceed4923218f"
  fn: balanceOf(address)(uint256)
  args: ["0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"]
  is: "10000000000000000"
  says: the diamond holds 10,000 DEDE (12 decimals) at the block
  for: [notes]
- id: eth-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"]
  is: "0"
  says: the diamond holds no ETH
  for: [notes]
- id: invest-facet
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: facetAddress(bytes4)(address)
  args: ["0x06cb655b"]
  is: "0x07f1de33737d5cea52a3a6aae306f0e6468372d5"
  says: the diamond routes its invest functions to this Invest facet
  for: [what, notes]
- id: signer
  storage: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  slot: "0x59e0e729f2834cb0c17527364da274fd4616a74109d139d3cbf722794f6d3ac4"
  is: "0x000000000000000000000000499603a70dc410c50a435d0cd40c656bef4685fd"
  says: the stored backend signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x499603a70dc410c50a435d0cd40c656bef4685fd"
  is: empty
  says: the backend signer is a plain key today, so it still signs
  for: [justification]
- id: owner
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: owner()(address)
  is: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
  says: the diamond owner at the block
  for: [admin, action]
- id: owner-safe
  call: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
  fn: getThreshold()(uint256)
  is: "2"
  says: the owner is a Safe that needs two approvals
  for: [notes]
- id: op-count
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: operationCount()(uint256)
  is: "4"
  says: four operations exist at the block
  for: [notes, evidence-2]
- id: op1-progress
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: fundingProgress(uint256)(uint256)
  args: ["1"]
  is: "500000000000"
  says: operation 1 has sold 500,000,000,000 of its 500,000,000,000 shares, all of them
  for: [notes, justification]
- id: op2-progress
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: fundingProgress(uint256)(uint256)
  args: ["2"]
  is: "364250000000"
  says: operation 2 has sold 364,250,000,000 of its 364,250,000,000 shares, all of them
  for: [notes, justification]
- id: op3-progress
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: fundingProgress(uint256)(uint256)
  args: ["3"]
  is: "744040000000"
  says: operation 3 has sold 744,040,000,000 of its 744,040,000,000 shares, all of them
  for: [notes, justification]
- id: op4-progress
  call: "0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061"
  fn: fundingProgress(uint256)(uint256)
  args: ["4"]
  is: "1250000000000"
  says: operation 4 has sold 1,250,000,000,000 of its 1,250,000,000,000 shares, all of them
  for: [notes, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L436
  says: the post-snapshot bytecode sweep found the Admin facet comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-ran ok at block 26,590,000: dormant invest path on a plain-key signer, owner-only re-key and live diamondCut, received tokens read with 0 priced held"
  claims: "96e53c12d837e4fb6e0c56a16844f3892cafae47ba139ceb02becda360d78dfd"
related: []
---

## What happens

A lending factory (a diamond) sells shares of its operations only on a signature from its stored backend signer, a plain key. All four operations are sold out at the block, so the path is dormant until the owner Safe starts a new one. A signer that takes real code would stop every investment.

## Evidence

- The [Invest facet](https://etherscan.io/address/0x07f1de33737d5cea52a3a6aae306f0e6468372d5#code) reverts an investment unless its signature recovers to the stored backend signer.
- The backend signer is 0x499603a7…85fd, a plain key, and all four operations are sold out at block 26,590,000 ([the diamond](https://etherscan.io/address/0xbfbaff7afe2bea4fd130c4965b6eb28bd1da4061)).

## Reviewer notes

### Mechanism

The diamond (LendFactory) routes invest and investEur to the Invest facet 0x07f1de33, whose _verifySignature (line 175) recovers a personal-message signature over (this diamond, chain id, operation, buyer, amount, nonce) with a bare ecrecover and requires the stored AppStorage.backendSigner (line 192). fiatInvest, open to anyone, checks the same signer (line 166) and mints to a named holder. The Admin facet 0x732c8f84 lets the diamond owner replace the signer (updateBackendSigner, line 133) and lets anyone void a nonce with the signer's signature (voidNonce, line 257). No path checks ERC-1271, and no function lets the signer or a buyer invest without the signature. Under EIP-8151 a signer account with real code stops investments until the owner re-keys.

### Checks

- The signed investment path is dormant: operations 1 to 4 have sold all their shares, so invest reverts at line 29 (isOpFinished). The diamond owner, a Safe needing two approvals, reopens it with a new operation, and can change any facet (diamondCut, owner only).
- The upgrade path runs: an empty diamondCut from the owner Safe succeeds at the block and from any other account reverts with the owner guard; the diamond routes updateBackendSigner and withdrawUsdc to the Admin facet (checked 2026-12-11).
- voidNonce stays live but only burns nonces; nothing moves through it.
- The per-operation lend tokens keep their own whitelist signers; they are other contracts.
- Holdings at block 26,590,000: 0 ETH and no priced tokens, $0. The diamond has received USDC (280 transfers), opLEND-1 (46), opLEND-2 (2), EURC (8) and DEDE (2); at the block it still holds 1 EURC and 10,000 DEDE — unpriced dust the owner's withdrawUsdc can sweep — and 0 of the rest (checked 2026-12-11).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000, moved from the Admin facet entry admin-732c8f84 (#1553).
- 2026-12-11: checked by parithosh:01a25fd0-9680 (GLM): diamondCut runs live from the owner (empty cut succeeds, non-owner reverts); routing to the Admin facet re-read; holdings enumerated from transfers and read at the block — 0 priced tokens, 1 EURC and 10,000 DEDE dust.
