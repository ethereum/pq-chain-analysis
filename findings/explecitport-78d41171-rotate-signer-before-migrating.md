---
id: explecitport-78d41171-rotate-signer-before-migrating
format: 2
title: NFT marketplace fills stop if its backend signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: "Fills stop only if the marketplace's own signer takes real code; the owner can set a new signer in one call."
category: migration-notice
pattern: PQ-17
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
- id: setter-works
  call: '0x78d411710160784099a6e4c5011e2fdb9dc41f90'
  fn: setBackendSigner(address)()
  args: ['0x1111111111111111111111111111111111111111']
  from: '0x6a4a40c142312994e48b3c77c54180e123e41413'
  is: []
  says: "the owner's call to set another signer passes at the block"
  for: [justification, action, evidence-2]
- id: setter-refused
  call: '0x78d411710160784099a6e4c5011e2fdb9dc41f90'
  fn: setBackendSigner(address)()
  args: ['0x1111111111111111111111111111111111111111']
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: "the same call from another account is refused"
  for: [notes]
- id: owner-plain
  code: '0x6a4a40c142312994e48b3c77c54180e123e41413'
  is: empty
  says: "the owner is an account without code"
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for an account with real code unless the account's own code vouched in that transaction"
  for: [what, justification]
sources:
- who: "skylenet:T-01a2ac77-4389-76f1-ab01-8fcd73a909a8"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17, INFORMATIONAL, not PQ-23: one stored backend key signs every order (order-ecdsa, fee-ecdsa), a buyer loses only a failed transaction, and the owner replaces the key by a direct call (setter-works, setter-refused)."
  claims: "2762ece71fc6c9526465cc102166a1e5594fc207fc5bab1cb11f760f4761658f"
related: []
---

## What happens

This NFT marketplace fills an order only if its stored backend signer signed both the order and the fee, checked with ECDSA. If that signer's account takes real code, the check fails and no order can be filled until the owner sets a new signer. Sellers' NFTs stay in their own wallets.

## Evidence

- [fillBatchOrders](https://etherscan.io/address/0x5d4d611fd8ad301c0f55e441200a129d6d0b9f28#code) recovers each order and fee signature with ECDSA and compares it with the backend signer; one failure reverts it.
- The [owner](https://etherscan.io/address/0x6a4a40c142312994e48b3c77c54180e123e41413) can set another signer with setBackendSigner by a direct call.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy of ExplecitPort 0x5d4d611f. fillOrder and fillBatchOrders (line 70) call _fillOrders, which checks each order's signature (lines 183-187) and fee signature (lines 189-193) with OpenZeppelin's ECDSA.recover against backendSigner and reverts on the first failure (lines 123-124). There is no ERC-1271 path. Under EIP-8151 a signer with real code recovers to nothing unless its own code vouches in the same transaction, and the buyer who sends the fill can't make it. The owner replaces the signer with setBackendSigner (line 219, onlyOwner) by a direct call.

Pattern: PQ-17 (patterns.md, "Choosing between patterns", step 3: a stored key), not PQ-23. One key signs every order, so nobody else's signature voids a batch, and a single fill fails the same way. The buyer checks and pays in the same call, so it relies on nothing it can't undo; only the gas of a failed transaction is lost. A seller can make a batch fail today by cancelling its order (line 118), so the signer's migration adds no new risk to batches.

Coverage: a direct call behind a plain caller check replaces the key, so the amended text covers it.

### Checks

- eth_getCode at block 26,700,000: proxy 2,227 bytes; implementation 10,941 bytes.
- EIP-1967 implementation slot 0x5d4d611f; admin slot 0x7f89be61; owner() 0x6a4a40c1; paused() false; backendSigner() 0x016d7d0f. Signer and owner have no code at the block.
- The runtime code has no 0x1626ba7e selector.
- Ruled out: money at stake here: a fill pays the seller and moves the NFT in one transaction, and the proxy holds $0.
- Sourcify verifies the proxy as TransparentUpgradeableProxy and the implementation as ExplecitPort.
- Deployed in block 26,615,245; no calls in Xatu up to block 26,707,966.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: filed from #5299 (creations and first calls after block 26,439,000) as PQ-23, LOW.
- 2026-12-25: #5335: confirmed by a second reader as PQ-17, INFORMATIONAL: one stored key signs everything and the owner replaces it by a direct call. The setter was run from the owner and from another account.
