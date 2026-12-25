---
id: explecitport-78d41171-batch-signer-code
format: 2
title: Batch order fills revert whole when the backend signer takes code
status: candidate
severity: LOW
justification: One failed ECDSA recovery reverts the whole batch; the owner can set a new backend signer.
category: voided-by-migration
pattern: PQ-23
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x78d411710160784099a6e4c5011e2fdb9dc41f90"
  name: "ExplecitPort"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x78d411710160784099a6e4c5011e2fdb9dc41f90#code
  proxy_of: "0x5d4d611fd8ad301c0f55e441200a129d6d0b9f28"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7f89be61226ee6a75dd624fd423a3bee3c41ff4b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new backend signer before the current signer's account takes real code.
evidence_level: source
checks:
- id: batch-entry
  source: '0x5d4d611fd8ad301c0f55e441200a129d6d0b9f28'
  file: contracts/ExplecitPort.sol
  line: 70
  has: "function fillBatchOrders(Order[] calldata orders, bytes[] calldata orderSignatures, FeeData[] calldata feeDatas) external payable nonReentrant whenNotPaused {"
  says: "fillBatchOrders is the external batch fill entry point"
  for: [what, evidence-1]
- id: order-revert
  source: '0x5d4d611fd8ad301c0f55e441200a129d6d0b9f28'
  file: contracts/ExplecitPort.sol
  line: 123
  has: "if (!verifyOrderSignature(order, orderSignatures[i])) revert InvalidSignature();"
  says: "one failed order signature reverts the whole call"
  for: [what, evidence-1]
- id: fee-revert
  source: '0x5d4d611fd8ad301c0f55e441200a129d6d0b9f28'
  file: contracts/ExplecitPort.sol
  line: 124
  has: "if (!verifyFeeSignature(order.maker, feeData.packageId, feeData.feeBps, feeData.signature)) revert InvalidFeeSignature();"
  says: "one failed fee signature reverts the whole call"
  for: [what, evidence-1]
- id: order-ecdsa
  source: '0x5d4d611fd8ad301c0f55e441200a129d6d0b9f28'
  file: contracts/ExplecitPort.sol
  line: 186
  has: "return ECDSA.recover(ethHash, signature) == backendSigner;"
  says: "the order signer is recovered with ECDSA and compared with the stored backend signer"
  for: [what, evidence-1, justification]
- id: fee-ecdsa
  source: '0x5d4d611fd8ad301c0f55e441200a129d6d0b9f28'
  file: contracts/ExplecitPort.sol
  line: 192
  has: "return ECDSA.recover(ethHash, signature) == backendSigner;"
  says: "the fee signer is recovered the same way"
  for: [what, evidence-1]
- id: no-1271
  bytecode: '0x5d4d611fd8ad301c0f55e441200a129d6d0b9f28'
  has: "1626ba7e"
  absent: true
  says: "the runtime code has no ERC-1271 entry point, plain or shifted"
  for: [what, notes]
- id: signer
  call: '0x78d411710160784099a6e4c5011e2fdb9dc41f90'
  fn: backendSigner()(address)
  is: '0x016d7D0f1308c8691FAF9B478d62c954c83d5b02'
  says: "the stored backend signer is 0x016d7d0f"
  for: [what, evidence-2]
- id: signer-code
  code: '0x016d7d0f1308c8691faf9b478d62c954c83d5b02'
  is: empty
  says: "the signer's account has no code at the block"
  for: [justification, notes]
- id: owner
  call: '0x78d411710160784099a6e4c5011e2fdb9dc41f90'
  fn: owner()(address)
  is: '0x6a4a40C142312994e48b3c77C54180e123E41413'
  says: "the owner is 0x6a4a40c1"
  for: [evidence-2, action]
- id: setter
  source: '0x5d4d611fd8ad301c0f55e441200a129d6d0b9f28'
  file: contracts/ExplecitPort.sol
  line: 219
  has: "function setBackendSigner(address _backendSigner) external onlyOwner {"
  says: "the owner can replace the backend signer in one call"
  for: [justification, action, evidence-2]
- id: paused
  call: '0x78d411710160784099a6e4c5011e2fdb9dc41f90'
  fn: paused()(bool)
  is: false
  says: "the contract is not paused at the block"
  for: [what]
- id: impl-slot
  storage: '0x78d411710160784099a6e4c5011e2fdb9dc41f90'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005d4d611fd8ad301c0f55e441200a129d6d0b9f28'
  says: "the proxy runs ExplecitPort 0x5d4d611f"
  for: [what, evidence-1]
- id: admin-owner
  call: '0x7f89be61226ee6a75dd624fd423a3bee3c41ff4b'
  fn: owner()(address)
  is: '0x6a4a40C142312994e48b3c77C54180e123E41413'
  says: "the proxy admin 0x7f89be61 is controlled by the same owner"
  for: [notes, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for an account with real code unless the account's own code vouched in that transaction"
  for: [what, justification]
sources:
- who: "skylenet:T-01a2ac77-4389-76f1-ab01-8fcd73a909a8"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This NFT marketplace fills signed orders in batches. For each order it recovers the order and fee signatures with ECDSA against the stored backend signer; the first failure reverts the whole call. Once the signer's account has real code, every batch reverts and the filler pays.

## Evidence

- [fillBatchOrders](https://etherscan.io/address/0x78d411710160784099a6e4c5011e2fdb9dc41f90#code) recovers each order and fee signature with ECDSA against the backend signer; one failure reverts it.
- [setBackendSigner](https://etherscan.io/address/0x5d4d611fd8ad301c0f55e441200a129d6d0b9f28#code) is owner-only, and the implementation has no ERC-1271 path.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy of ExplecitPort 0x5d4d611f. fillBatchOrders (line 70) calls
_fillOrders; its loop checks each order's signature (verifyOrderSignature, lines 183-187) and fee signature
(verifyFeeSignature, lines 189-193) with OpenZeppelin ECDSA.recover against backendSigner, and reverts
InvalidSignature or InvalidFeeSignature on the first failure (lines 123-124). There is no ERC-1271 branch and no
skip; single fillOrder uses the same path. Under EIP-8151, a signer account with real code returns nothing from
ecrecover unless its own code vouches in the transaction; the filler (msg.sender) sends the batch and pays the failed
transaction. The owner can replace the signer with setBackendSigner (lines 219-223, onlyOwner), a setting that fixes
the path, and the proxy admin 0x7f89be61 is controlled by the same owner. Rated LOW (protocol-change rubric: a simple
setting fixes it). The proxy holds $0 at the block.

### Checks

- eth_getCode at block 26,700,000: proxy 2,227 bytes; implementation 10,941 bytes.
- EIP-1967 implementation slot: 0x5d4d611f; admin slot: 0x7f89be61; owner() 0x6a4a40c1; paused() false;
  backendSigner() 0x016d7D0f.
- backendSigner and owner accounts have no code at the block.
- The runtime code has no 0x1626ba7e or shifted 0x630b135d3f60e11b selector; verifyOrderSignature and
  verifyFeeSignature use ECDSA.recover only.
- Ruled out: an ERC-1271 path and a skip-on-failure path (both checks revert, no try/catch).
- Sourcify verifies the proxy as TransparentUpgradeableProxy and the implementation as ExplecitPort.
- The proxy was deployed at block 26,615,245 and has no calls in Xatu; filed because the code is deployed and the
  batch path is open when unpaused.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: filed from #5299 (creations and first calls after block 26,439,000).
