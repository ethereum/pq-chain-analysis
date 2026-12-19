---
id: strategyaavev3coreusde-9ffe7714-rotate-signer-before-migrating
format: 2
title: Strategy's Ethena order signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the order signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ffe77146cc1da3edb87af163c6c32bab474b464'
  name: StrategyAAVEV3CoreUSDe
  project: naturelab
  code: verified
  code_url: https://etherscan.io/address/0x454b18644bf8d65ee5d3cf1c530f17b3e833d637#code
  proxy_of: '0x454b18644bf8d65ee5d3cf1c530f17b3e833d637'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb99372e6eba27aafe05e231330460f383639ebb6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the order signer with updateOrderSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: erc1271
  source: '0x454b18644bf8d65ee5d3cf1c530f17b3e833d637'
  file: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol
  lines:
  - 318
  - 324
  has: if (ECDSA.recover(_hash, _signature) == orderSigner) {
  says: isValidSignature returns the ERC-1271 magic value only when ECDSA recovers the stored orderSigner
  for:
  - evidence-1
  - justification
  - what
- id: ethena
  source: '0x454b18644bf8d65ee5d3cf1c530f17b3e833d637'
  file: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol
  lines:
  - 81
  - 82
  has: // For ethena order.
  says: the order signer is the key for Ethena orders
  for:
  - what
- id: zero
  source: '0x454b18644bf8d65ee5d3cf1c530f17b3e833d637'
  file: dependencies/@openzeppelin-contracts-5.0.2/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, which ECDSA.recover turns into a revert
  for:
  - what
- id: rotate
  source: '0x454b18644bf8d65ee5d3cf1c530f17b3e833d637'
  file: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol
  lines:
  - 214
  - 218
  has: function updateOrderSigner(address _newOrderSigner) external onlyOwner {
  says: the owner can replace the order signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9ffe77146cc1da3edb87af163c6c32bab474b464'
  fn: owner()(address)
  is: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  says: the owner that can call updateOrderSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs 3 signatures
  for:
  - evidence-2
  - what
- id: signer
  call: '0x9ffe77146cc1da3edb87af163c6c32bab474b464'
  fn: orderSigner()(address)
  is: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  says: the order signer is set at the block
  for:
  - notes
- id: signer-code
  code: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  is: empty
  says: the order signer has no code at the block
  for:
  - notes
- id: init
  storage: '0x9ffe77146cc1da3edb87af163c6c32bab474b464'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ffe77146cc1da3edb87af163c6c32bab474b464'
  is: '422887575646944'
  says: the strategy holds about 0.0004 USDe
  for:
  - what
- id: ausde
  call: '0x4f5923fc5fd4a93352581b38b7cd26943012decf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ffe77146cc1da3edb87af163c6c32bab474b464'
  is: '0'
  says: no USDe deposited on Aave
  for:
  - what
- id: asusde
  call: '0x4579a27af00a62c0eb156349f31b345c08386419'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ffe77146cc1da3edb87af163c6c32bab474b464'
  is: '0'
  says: no sUSDe deposited on Aave
  for:
  - what
- id: team
  source: '0x454b18644bf8d65ee5d3cf1c530f17b3e833d637'
  file: src/main/strategies/aave/StrategyAAVEV3CoreUSDe.sol
  line: 21
  has: '@author Naturelab'
  says: the verified source names Naturelab as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9ffe7714, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Naturelab''s StrategyAaveV3CoreUSDe proxy (verified, row added for the uninitialized implementation
    0x454b1864): its isValidSignature, which EthenaMinting asks through ERC-1271 for the strategy''s orders, accepts
    a signature only when ECDSA recovers the stored orderSigner (an account with no code, 7,238 transactions). The
    owner, a live 3-of-5 Safe, can replace it with updateOrderSigner. Migration notice under PQ-17, INFORMATIONAL
    (re-rated from the study''s LOW). The strategy holds only dust; whose stays empty. The project rests on the
    @author Naturelab source line. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (StrategyAAVEV3CoreUSDe.sol:318-324) needs ECDSA.recover==orderSigner, which reverts on zero; updateOrderSigner (214-218) is onlyOwner, the 3-of-5 Safe 1.4.1 that also owns ProxyAdmin"
  claims: "bb716f19d5aa731b8fdb2e1986c087160b179df267f04c02e718318813d9430a"
related: []
---

## What happens

This strategy approves its Ethena orders by checking an ECDSA signature against its stored order signer. If that signer's account takes real code, orders fail until the owner Safe sets a new signer; an EIP-7702 delegation keeps working. It holds only dust at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x454b18644bf8d65ee5d3cf1c530f17b3e833d637#code) accepts a signature only when ECDSA recovers the stored orderSigner.
- [updateOrderSigner](https://etherscan.io/address/0x454b18644bf8d65ee5d3cf1c530f17b3e833d637#code) lets the [owner Safe](https://etherscan.io/address/0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1) set a new order signer.

## Reviewer notes

### Mechanism

The proxy runs StrategyAAVEV3CoreUSDe (EIP-1967 slot, initialized version 1). The storage variable orderSigner is commented 'For ethena order'. isValidSignature(bytes32,bytes) (lines 318-324) calls OpenZeppelin ECDSA.recover and returns the ERC-1271 magic value only when the result equals orderSigner; ECDSA.recover reverts when ecrecover returns zero, which is what EIP-8151 returns for an account with real code. So orders signed on the strategy's behalf stop validating once the signer's account takes real code. updateOrderSigner (lines 214-218, onlyOwner) replaces the signer with any non-zero address; unlike initialize it does not refuse an address with code. At the block orderSigner is 0x994c...776b, an account with no code and nonce 7,238; the owner is a Safe 1.4.1 with threshold 3 of 5 owners, which also owns the ProxyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the order signer itself: isValidSignature (lines 318-324) only compares the ECDSA result with orderSigner.
- Ruled out: a direct path: an order on the strategy's behalf can only be authorised through isValidSignature; the contract has no on-chain order approval.
- Ruled out: an unused implementation: this proxy is initialized (slot of Initializable is 1) and has its own owner, signer and rebalancer.
- Ruled out: an unset key: orderSigner is set and holds no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
