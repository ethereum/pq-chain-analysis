---
id: onchainliquidityprovider-ff174724-rotate-signer-before-migrating
format: 2
title: Swap contract stops if its quote signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the quote signer moves to real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff1747245bc70454596f5017fdff43e106cfaa68'
  name: OnchainLiquidityProvider
  code: verified
  code_url: https://etherscan.io/address/0xde8e0d87063bd95137711655a157188d09d3c36d#code
  proxy_of: '0xde8e0d87063bd95137711655a157188d09d3c36d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1b799d43ecd1ef707e6e76ac96936152c79807f5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new liquidity signer with setLiquidityProvider before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xde8e0d87063bd95137711655a157188d09d3c36d'
  file: contracts/OnchainLiquidityProvider.sol
  lines:
  - 183
  - 186
  has: return ECDSA.recover(hash, signature);
  says: _source recovers the quote's signer with ECDSA and has no other path
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xde8e0d87063bd95137711655a157188d09d3c36d'
  file: contracts/OnchainLiquidityProvider.sol
  line: 98
  has: 'require(signer == liquiditySigner, "Onchain: invalid signer");'
  says: swapRequest requires the recovered address to equal the stored liquidity signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xde8e0d87063bd95137711655a157188d09d3c36d'
  file: contracts/DexBase.sol
  lines:
  - 138
  - 142
  has: function setLiquidityProvider(address signer) external onlyOwner {
  says: the owner can set a new liquidity signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xff1747245bc70454596f5017fdff43e106cfaa68'
  fn: owner()(address)
  is: '0xe5b4997c78d0565fb5379f19a605600277b99933'
  says: the owner of the swap contract at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xe5b4997c78d0565fb5379f19a605600277b99933'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a multisig that needs 3 signatures
  for:
  - what
- id: owners
  call: '0xe5b4997c78d0565fb5379f19a605600277b99933'
  fn: getOwners()(address[])
  is:
  - '0xb2ed3c8159b01f387e86155957b3196e1ce3272c'
  - '0x1b8a098bd233e47da958b39ab9ff2636df80e73f'
  - '0x48ac0ae6c77f0b6f91261af2c713c17f1a9e99bb'
  - '0xaa950cf89877245b4abea18305b0f59a4ee2b7cb'
  - '0x8da8fea42b0507c0e45e12025f1ec5dd472472b9'
  - '0xaaa50d8646892e8a9381875f6f38601c183cd3c3'
  says: the multisig has 6 owners
  for:
  - what
- id: signer
  call: '0xff1747245bc70454596f5017fdff43e106cfaa68'
  fn: liquiditySigner()(address)
  is: '0x28fe321b8a80f5ccc1b10015ff92626a3a99bc33'
  says: the liquidity signer is set at the block
  for:
  - what
- id: signer-code
  code: '0x28fe321b8a80f5ccc1b10015ff92626a3a99bc33'
  is: empty
  says: the liquidity signer has no code at the block
  for:
  - what
- id: breaker
  call: '0xff1747245bc70454596f5017fdff43e106cfaa68'
  fn: circuitBreaker()(bool)
  is: false
  says: the circuit breaker is off, so swapRequest is open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ff174724, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OnChainLiquidityProvider proxy (row added by this lane; the implementation was removed as never
    used alone): swapRequest fills a swap only when the quote''s ECDSA signer equals the stored liquiditySigner,
    no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if that key''s account
    takes real code, and the owner (a 3-of-6 Safe) can replace it with setLiquidityProvider. Swaps are open at the
    block. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swapRequest needs ECDSA.recover == liquiditySigner (OnchainLiquidityProvider.sol:98,183-186), no ERC-1271; owner Safe 3/6 can call setLiquidityProvider (DexBase.sol:138)"
  claims: "c4ac9e2183e3008ceba8d77ec352fbca037a3a698d73dc59a1649183bc76ec30"
related: []
---

## What happens

This swap contract fills a user's swap only on a quote signed with ECDSA by its stored liquidity signer, and is open at the block. If that signer's account moves to real code, every swap is refused; an EIP-7702 delegation keeps working. The owner, a 3-of-6 multisig, can replace the signer.

## Evidence

- [swapRequest](https://etherscan.io/address/0xde8e0d87063bd95137711655a157188d09d3c36d#code) recovers the quote's signer with ECDSA and requires it to equal liquiditySigner.
- [setLiquidityProvider](https://etherscan.io/address/0xde8e0d87063bd95137711655a157188d09d3c36d#code) lets the owner replace the liquidity signer.

## Reviewer notes

### Mechanism

The proxy runs OnchainLiquidityProvider. swapRequest (OnchainLiquidityProvider.sol, lines 91-152) calls _source (lines 183-186), which hashes the message as an eth_sign message and calls OpenZeppelin ECDSA.recover (ecrecover, all gas forwarded). Line 98 requires the recovered address to equal liquiditySigner. The swap then checks chain id, expiry, a fresh quote id and oracle prices, settles through the vault and pays the user. setLiquidityProvider (DexBase.sol, lines 138-142) is onlyOwner and sets a new non-zero signer. At the block: liquiditySigner 0x28fe...bc33 has no code and nonce 0 (an off-chain key, presumed live); circuitBreaker is false; owner is a Safe 1.3.0 with threshold 3 of 6 owners, which also owns the ProxyAdmin. The feed registry answers latestRoundData for ETH/USD.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _source has none (lines 183-186).
- Ruled out: a gas amount fixed in the code: ECDSA.recover uses Solidity ecrecover, which forwards all gas.
- Ruled out: a path closed at the block: circuitBreaker is false and liquiditySigner is set.
- Ruled out: unused implementation: this address is the initialized proxy (owner and signer set); the implementation's own row was removed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
