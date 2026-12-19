---
id: strategycefi-10056707-rotate-signer-before-migrating
format: 2
title: CIAN Ethena strategy's order signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Ethena orders stop validating once the order signer has real code; the owner Safe can replace that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x100567077281235b446c81f0e2bd54c21979610d'
  name: StrategyCefi
  label: 'deployed by CIAN: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x89013705df79e74e03caa6ebe49f6b3f7db8deb0#code
  proxy_of: '0x89013705df79e74e03caa6ebe49f6b3f7db8deb0'
  copies: 2
  family: b35719ea7852e53e202cc49d7448be5e
  upgradeable: 'yes'
  admin: '0x65f5acc3361cd8957fd03af9943fb35a0ec41af4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the order signer with updateOrderSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x89013705df79e74e03caa6ebe49f6b3f7db8deb0'
  file: src/main/strategies/cefi/StrategyCefi.sol
  lines:
  - 266
  - 272
  has: if (ECDSA.recover(_hash, _signature) == orderSigner) {
  says: isValidSignature returns the ERC-1271 magic value only if the ECDSA-recovered address is the stored order
    signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x89013705df79e74e03caa6ebe49f6b3f7db8deb0'
  file: src/main/strategies/cefi/StrategyCefi.sol
  lines:
  - 119
  - 123
  has: function updateOrderSigner(address _newOrderSigner) external onlyOwner {
  says: the owner can replace the order signer with any non-zero address
  for:
  - action
  - justification
  - what
- id: ethena
  source: '0x89013705df79e74e03caa6ebe49f6b3f7db8deb0'
  file: src/main/strategies/cefi/StrategyCefi.sol
  line: 44
  has: address internal constant EthenaMinting = 0xe3490297a08d6fC8Da46Edb7B6142E4F461b62D3;
  says: the strategy is built to place orders with Ethena's minting contract
  for:
  - what
- id: signer
  call: '0x100567077281235b446c81f0e2bd54c21979610d'
  fn: orderSigner()(address)
  is: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  says: the stored order signer at the block
  for:
  - what
- id: signer-code
  code: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  is: empty
  says: the order signer has no code at the block
  for:
  - what
- id: owner
  call: '0x100567077281235b446c81f0e2bd54c21979610d'
  fn: owner()(address)
  is: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  says: the owner who can call updateOrderSigner
  for:
  - action
  - justification
  - what
- id: safe
  call: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs 3 signatures
  for:
  - action
  - justification
  - what
- id: safe-owners
  call: '0x53b36ccbf4a6c5961eb42f0f42fc91d461fd75e1'
  fn: getOwners()(address[])
  is:
  - '0xccb7778fe02bad86da729a58a6cf126e302312aa'
  - '0xdffb0db7e7f06575b99b3b8bd3e9558bcd514fbc'
  - '0xae3c283a3dfe137c0ad5dc78f9d2fbc09a2e0456'
  - '0xa1aacbaf5b4e35e809949086a3e66b54acef394f'
  - '0xcd0349248fcb810bb55a45c117d9caaf6eb4433f'
  says: the Safe has five owners
  for:
  - what
- id: tx
  tx: '0x7023f29887ce69d3088265cb5d4b4f76dd2af6fd0dd55f2bce90016feb814cbf'
  to: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  ok: true
  says: an Ethena mint transaction succeeded
  for:
  - evidence-2
- id: mint
  logs: '0xe3490297a08d6fc8da46edb7b6142e4f461b62d3'
  topic: '0x29ee92e51cda311463f5c9ef98c54824a4bebe45e689c37da35edc774585d437'
  from: 26399831
  to: 26399831
  topics:
  - null
  - '0x000000000000000000000000100567077281235b446c81f0e2bd54c21979610d'
  - '0x000000000000000000000000100567077281235b446c81f0e2bd54c21979610d'
  count: 1
  says: Ethena's minting contract emitted a Mint with this contract as benefactor and beneficiary in that block
  for:
  - evidence-2
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x100567077281235b446c81f0e2bd54c21979610d'
  is: '2000'
  says: the strategy holds 0.002 USDC
  for:
  - notes
- id: usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x100567077281235b446c81f0e2bd54c21979610d'
  is: '0'
  says: the strategy holds no USDe
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x100567077281235b446c81f0e2bd54c21979610d'
  is: '0'
  says: the strategy holds no USDT
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-10056707, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; StrategyCefi isValidSignature answers Ethena only when ECDSA recovers
    the stored orderSigner; the 3-of-5 owner Safe can replace it (updateOrderSigner). Live: Ethena mint at block
    26,399,831. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers and compares orderSigner, owner Safe updateOrderSigner (119-123); live: Ethena mint tx cited"
  claims: "2cd91598186576b7ed6d3a6f117374364f64da05d0d608c1cef95bd16ec5425f"
related: []
---

## What happens

This strategy answers Ethena's order signature check by recovering an ECDSA signature and comparing it with a stored order signer. If that signer's account takes real code, the check fails and orders are refused; an EIP-7702 delegation keeps working. The owner, a 3-of-5 Safe, can set a new signer.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x89013705df79e74e03caa6ebe49f6b3f7db8deb0#code) returns the ERC-1271 magic value only when the recovered address is the stored order signer.
- [An Ethena mint](https://etherscan.io/tx/0x7023f29887ce69d3088265cb5d4b4f76dd2af6fd0dd55f2bce90016feb814cbf) with this contract as benefactor and beneficiary succeeded.

## Reviewer notes

### Mechanism

The proxy runs StrategyCefi (implementation 0x8901...deb0). isValidSignature (lines 266-272) recovers the hash with OpenZeppelin ECDSA and returns 0x1626ba7e only if the result equals the stored orderSigner; there is no code-size branch or nested ERC-1271 call. EthenaMinting (constant, line 44) calls it for orders whose benefactor is this contract, as in the mint at block 26,399,831 (Mint event with this address as benefactor and beneficiary). orderSigner at the block is 0x994c...776b, an account with no code and nonce 7,238. updateOrderSigner (lines 119-123) is onlyOwner and accepts any non-zero address; the owner is a Safe 1.4.1 with threshold 3 of 5 owners. Under EIP-8151, ecrecover returns nothing for an orderSigner with real code, so Ethena orders for this benefactor fail until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an order signer with code: isValidSignature has none (lines 266-272).
- Ruled out: locked funds: the strategy holds 2,000 raw USDC units (0.002 USDC) and no USDe or USDT at the block; the rebalancer moves funds by sendToken, sendOFT and swap without any signature, so a failed signer stops only new Ethena orders.
- Ruled out: an unused implementation: this address is the initialized proxy itself, with a set owner, rebalancer and order signer, and a successful Ethena mint 39,168 blocks before the pinned block.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (OpenZeppelin ECDSA uses a staticcall with all gas), and no signature already held by another party is rechecked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
