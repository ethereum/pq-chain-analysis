---
id: nativerfqpool-9af2f3c0-rfq-signer
format: 2
title: "Native RFQ pool would pay vault tokens on forgeable ECDSA quotes if re-enabled"
status: confirmed
severity: LOW
justification: "Dormant: its vault does not enable it and allows it nothing; only the vault's owner can re-enable it, one operator: LOW."
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  name: NativeRFQPool
  project: native
  code: verified
  code_url: https://etherscan.io/address/0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: "Keep this pool disabled on the vault, or replace it with a pool that verifies quotes with a post-quantum scheme."
evidence_level: source
checks:
- id: c1
  source: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery uses the ecrecover precompile.
  for:
  - what
- id: c2
  source: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  file: src/NativeRFQPool.sol
  line: 233
  has: require(quote.signer == ECDSA.recover(digest, quote.signature), ErrorsLib.InvalidSignature());
  says: Quote acceptance requires the ECDSA-recovered address to be the quote signer.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c5
  source: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  file: src/NativeRFQPool.sol
  line: 167
  has: function setSigner(address signer, bool isSigner) external onlyOwner {
  says: The owner can only add or remove signer addresses.
  for:
  - action
  - evidence-3
  - justification
- id: router-only
  source: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  file: src/NativeRFQPool.sol
  has: require(msg.sender == router, ErrorsLib.OnlyNativeRouter());
  line: 85
  says: Only the router can call tradeRFQT.
  for:
  - what
- id: pay
  source: '0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c'
  file: src/NativeRFQPool.sol
  has: IERC20(token).safeTransferFrom(treasury, receiver, value);
  line: 207
  says: The pool pays the recipient from the treasury.
  for:
  - evidence-2
  - what
  - whose
- id: treasury
  call: "0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c"
  fn: treasury()(address)
  is: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  says: the pool pays from CreditVault e3d41d19
  for: [what, evidence-2]
- id: is-credit
  call: "0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c"
  fn: isCreditPool()(bool)
  is: true
  says: the pool is built as a credit pool, so trades report to the vault
  for: [what, notes]
- id: not-enabled
  call: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  fn: creditPools(address)(bool)
  args: ["0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c"]
  is: false
  says: the vault does not enable this pool at the block, so its swapCallback reverts
  for: [what, justification, evidence-2]
- id: vault-gate
  source: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  file: "src/CreditVault.sol"
  line: 107
  has: "require(creditPools[msg.sender], ErrorsLib.OnlyCreditPool());"
  says: the vault accepts a trade callback only from an enabled credit pool
  for: [what, justification]
- id: vault-enable
  source: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  file: "src/CreditVault.sol"
  line: 378
  has: "function setCreditPool(address pool, bool isActive) external onlyOwner {"
  says: only the vault owner enables a pool
  for: [justification, action]
- id: vault-owner
  call: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  fn: owner()(address)
  is: "0x9b9dc7c56e18cfda57d402ca7ded491b1544dc56"
  says: the vault owner who can re-enable the pool
  for: [justification]
- id: allow-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: allowance(address,address)(uint256)
  args: ["0xe3d41d19564922c9952f692c5dd0563030f5f2ef", "0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c"]
  is: 0
  says: the vault allows this pool no WETH
  for: [justification, notes]
- id: allow-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: allowance(address,address)(uint256)
  args: ["0xe3d41d19564922c9952f692c5dd0563030f5f2ef", "0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c"]
  is: 0
  says: the vault allows this pool no USDC
  for: [justification, notes]
- id: allow-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: allowance(address,address)(uint256)
  args: ["0xe3d41d19564922c9952f692c5dd0563030f5f2ef", "0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c"]
  is: 0
  says: the vault allows this pool no USDT
  for: [justification, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review17 (Sourcify source, on-chain and Blockscout reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: The pool pays the recipient from the treasury., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "7e76c9cbcc2be16baf66fa3c09b9e61c2297a3d7b70cad0bf78997e2e3b96ef5"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: creditPools(pool) on vault e3d41d19 reads false and its WETH/USDC/USDT allowances 0, so swapCallback reverts (CreditVault line 107): dormant; only the vault owner re-enables."
  claims: "937b36a834489c24bb4a596059bc2c3559cb931f547a53f494308c9babfc6aa8"
related: []
---

## What happens

This pool pays takers from Native's CreditVault once a listed market maker's ECDSA quote checks out. The vault does not enable it and allows it no tokens, so the path is dormant. If the vault's owner re-enabled it, a forged market-maker key could move vault tokens.

## Evidence

- [_verifyPMMSignature](https://etherscan.io/address/0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c#code) requires quote.signer to equal the ECDSA-recovered address.
- [_transferFromTreasury](https://etherscan.io/address/0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c#code) sends buyer tokens from the treasury, CreditVault e3d41d19, which does not enable this pool at the block.
- [setSigner](https://etherscan.io/address/0x9af2f3c0cd35283e13f7087e2b34b1444b57a44c#code) lets the owner add or remove signer addresses, not change the scheme.

## Reviewer notes

### Mechanism

NativeRFQPool.tradeRFQT (line 84) requires msg.sender == router (line 85), marks the nonce used, then calls _verifyPMMSignature (line 101). That function checks rfqSigners[quote.signer] (line 212), builds an EIP-712 digest and requires quote.signer == ECDSA.recover(digest, quote.signature) (line 233), which calls ecrecover (ECDSA.sol line 139). _transferAndCallback then calls CreditVault.swapCallback if isCreditPool and _transferFromTreasury does safeTransferFrom(treasury, receiver, value) (line 207). The owner can only toggle signers via setSigner (line 167) or setTreasury; the contract is not upgradeable. A trade also needs the router's own ECDSA signer check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- This pool holds about $0. isCreditPool() reads true; the vault's creditPools for it reads false and its WETH, USDC and USDT allowances read zero, so a trade reverts in swapCallback (CreditVault.sol line 107). Only the vault owner can re-enable it (setCreditPool, line 378).

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-17: re-rated MEDIUM to LOW for #3362 by casparschwa's agent: the vault does not enable the pool and allows it nothing at the block (dormant); only the vault's owner can re-enable it, one known operator (AGENTS.md, step 3).
