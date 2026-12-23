---
id: contract-2ff32604-rotate-signer-before-migrating
format: 2
title: Signed mints stop if the NFT owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; ownership transfer replaces the signing key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2ff32604cbc5f531aca7f04072be7ef84e27c707"
  name: "Spacebar"
  project:
  label:
  code: decompiled
  code_url: code/dd6371e77420269b4afa91dd7c023283ce81025705d59bf658abb2749a103b47.sol
  proxy_of: "0x918d3b1401dd2a170a6f443b66a7c48be0a5b181"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xee85080365979378853709705f1a9101b1046042"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Hand ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a1ca-bb04-7659-aed1-2c88a40b3dd8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify accepts a real mint request signed by the owner and refuses it with one digit changed; the owner replaces the key with transferOwnership, a direct call."
  claims: "5875f3e61f58ad9dc1a93d7c7c3c25134f2fb7c9b0df1b7f7c2ca195fcf87e5b"
related: []
checks:
- id: impl-slot
  storage: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000918d3b1401dd2a170a6f443b66a7c48be0a5b181'
  says: the proxy runs the implementation at 0x918d3b14 at the block
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: impl-code
  code: '0x918d3b1401dd2a170a6f443b66a7c48be0a5b181'
  is: contract
  bytes: 20455
  says: the live implementation is a contract of 20,455 bytes
  for:
  - notes
- id: name
  call: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  fn: name()(string)
  is: Spacebar
  says: the proxy answers the NFT name Spacebar at the block
  for:
  - name
  - notes
- id: owner
  call: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  fn: owner()(address)
  is: '0x6a2058e580fd26b651c20b2d1890511fb239848f'
  says: the owner whose signature verifies mint requests at the block
  for:
  - what
  - evidence-2
  - justification
- id: owner-slot
  storage: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000068'
  is: '0x0000000000000000000000006a2058e580fd26b651c20b2d1890511fb239848f'
  says: the owner slot holds the owner address at the block
  for:
  - evidence-2
  - notes
- id: owner-code
  code: '0x6a2058e580fd26b651c20b2d1890511fb239848f'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x6a2058e580fd26b651c20b2d1890511fb239848f'
  is: 9
  says: the owner account has sent 9 transactions, a live key
  for:
  - action
  - notes
- id: total-supply
  call: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  fn: totalSupply()(uint256)
  is: '37'
  says: 37 tokens are minted at the block
  for:
  - evidence-3
  - notes
- id: max-supply
  call: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  fn: MAX_SUPPLY()(uint256)
  is: '333'
  says: the collection's maximum supply is 333 at the block
  for:
  - evidence-3
  - notes
- id: verify-selector
  selector: '0x918d3b1401dd2a170a6f443b66a7c48be0a5b181'
  fn: verify((address,address,uint256,uint256,uint128,uint128,bytes32),bytes)
  says: the live implementation has the thirdweb SignatureMint verify selector
  for:
  - what
  - evidence-1
  - notes
- id: mint-selector
  selector: '0x918d3b1401dd2a170a6f443b66a7c48be0a5b181'
  fn: mintWithSignature((address,address,uint256,uint256,uint128,uint128,bytes32),bytes)
  says: the live implementation has the mintWithSignature selector
  for:
  - what
  - evidence-1
- id: transfer-selector
  selector: '0x918d3b1401dd2a170a6f443b66a7c48be0a5b181'
  fn: transferOwnership(address)
  says: the owner can hand ownership to a new key with a direct call
  for:
  - action
  - evidence-3
  - justification
- id: ecrecover-call
  bytecode: '0x918d3b1401dd2a170a6f443b66a7c48be0a5b181'
  has: 6000600187878787604051600081526020016040526040516135c49493929190614f2f565b6020604051602081039080840390855afa
  says: the verify path calls the ecrecover precompile and staticcalls it
  for:
  - what
  - evidence-1
  - notes
- id: verify-owner
  call: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  data: '0x2e9ec5320000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffd06d3fb45668752a827723b6e4d782898285f0d5e180108c7e03437770850bfc000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000417ac4a8b8a2d9b03ed7b2af728499340d40d02ba45463d820c0f8be00d8ef5a37101e853c41737bc17eaf0c241ea6d4a112e3766f083ab51ed0c9a970d700cce01c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0x2ff32604cbc5f531aca7f04072be7ef84e27c707':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000068': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: verify accepts the request when the owner slot holds the recovered signer
  for:
  - what
  - evidence-1
  - justification
- id: verify-other
  call: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  data: '0x2e9ec5320000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffd06d3fb45668752a827723b6e4d782898285f0d5e180108c7e03437770850bfc000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000417ac4a8b8a2d9b03ed7b2af728499340d40d02ba45463d820c0f8be00d8ef5a37101e853c41737bc17eaf0c241ea6d4a112e3766f083ab51ed0c9a970d700cce01c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0x2ff32604cbc5f531aca7f04072be7ef84e27c707':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000068': '0x0000000000000000000000001111111111111111111111111111111111111111'
  says: verify rejects the same request when the owner slot holds another address
  for:
  - what
  - evidence-1
- id: verify-live
  call: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  data: '0x2e9ec5320000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffd06d3fb45668752a827723b6e4d782898285f0d5e180108c7e03437770850bfc000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000417ac4a8b8a2d9b03ed7b2af728499340d40d02ba45463d820c0f8be00d8ef5a37101e853c41737bc17eaf0c241ea6d4a112e3766f083ab51ed0c9a970d700cce01c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: at the block verify returns false for a valid signature from another key
  for:
  - what
  - notes
- id: real-mint
  tx: '0x32ee2c03779679663b511b3a145397292c07ca78c518e0da55528ca183e4dd37'
  to: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  ok: true
  says: a buyer minted with a signed request
  for:
  - what
  - evidence-1
  - notes
- id: real-verify
  call: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  data: '0x2e9ec5320000000000000000000000007a45362c01d1f784f8728b114aa3a6abc79e58b5000000000000000000000000e22ec3c4733b71c19ade9746ff9af89c341fe75800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000429d069189e00000000000000000000000000000000000000000000000000000000000063d937200000000000000000000000000000000000000000000000000000000063d93c0c656465623963643433383834343062363837626230366461623631363135666100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041d3b6678530e798c80f8ea896ae50e429f17a2a72df5955f6853b0c506c32c3017caa982a597fa284994d5f14b0a96bb527068aff7de03c1eb3a99b3e275594b91b00000000000000000000000000000000000000000000000000000000000000'
  at: 16527784
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006a2058e580fd26b651c20b2d1890511fb239848f'
  says: one block earlier, verify accepts that request and names the owner as its signer
  for:
  - what
  - evidence-1
  - notes
- id: changed-verify
  call: '0x2ff32604cbc5f531aca7f04072be7ef84e27c707'
  data: '0x2e9ec5320000000000000000000000007a45362c01d1f784f8728b114aa3a6abc79e58b5000000000000000000000000e22ec3c4733b71c19ade9746ff9af89c341fe75800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000429d069189e00000000000000000000000000000000000000000000000000000000000063d937200000000000000000000000000000000000000000000000000000000063d93c0c656465623963643433383834343062363837626230366461623631363135666100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041d3b6671530e798c80f8ea896ae50e429f17a2a72df5955f6853b0c506c32c3017caa982a597fa284994d5f14b0a96bb527068aff7de03c1eb3a99b3e275594b91b00000000000000000000000000000000000000000000000000000000000000'
  at: 16527784
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000004d4909eb1a2b1f9e020308bc50ae69f3413f1641'
  says: with one digit of its signature changed, verify refuses it
  for:
  - what
  - evidence-1
  - justification
  - notes
---

## What happens

The Spacebar NFT proxy mints only against a signed MintRequest: the recovered signer must equal owner(). A buyer sends mintWithSignature with the owner's signature; once the owner's account has real code the recovery fails, so signed mints stop until ownership moves.

## Evidence

- For a [real mint](https://etherscan.io/tx/0x32ee2c03779679663b511b3a145397292c07ca78c518e0da55528ca183e4dd37), verify accepts the owner's signature and refuses it with one digit changed; it compares the signer with owner(): [code](code/dd6371e77420269b4afa91dd7c023283ce81025705d59bf658abb2749a103b47.sol).
- The live implementation is 0x918d3b14 (EIP-1967 slot), the only proxy on it; owner() is 0x6a2058e5, an EOA: [proxy](https://etherscan.io/address/0x2ff32604cbc5f531aca7f04072be7ef84e27c707#code).
- transferOwnership (onlyOwner) lets the current owner replace the signing key; totalSupply is 37 of MAX_SUPPLY 333: [code](code/dd6371e77420269b4afa91dd7c023283ce81025705d59bf658abb2749a103b47.sol).

## Reviewer notes

### Mechanism

The proxy 0x2ff32604 runs implementation 0x918d3b14 (EIP-1967 slot; admin 0xee85080365979378853709705f1a9101b1046042). The implementation is unverified; heimdall decompiled it to code/dd6371e7...sol. It exposes the thirdweb SignatureMintERC721 functions mintWithSignature (0xf6be6f99) and verify (0x2e9ec532): verify hashes the EIP-712 MintRequest (domain "SignatureMintERC721", "1", chain "1", verifying contract the proxy), recovers the signer with ECDSAUpgradeable (the low-s bound 0x7fff...20a0 is in the code), and returns success = signer == owner && !minted[uid]. The owner slot is 0x68 (value 0x6a2058e580fd26b651c20b2d1890511fb239848f, EOA nonce 9). mintWithSignature is payable, checks the request validity window and uid, and sends the minted tokens to _req.to. The owner replaces the signer with transferOwnership (0xf2fde38b, onlyOwner) or renounceOwnership; the old V1 implementation 0x78118378 (verified SpacebarNFTv1) has the same shape with _isAuthorizedSigner(signer) = signer == owner(). The proxy is the only address using 0x918d3b14 (EIP-1967 slot scan over all proxies at block 26,660,000); the V1 implementation has no proxy pointing to it now. State: totalSupply 37, MAX_SUPPLY 333, name "Spacebar", symbol "SBAR". The verify call with a valid test signature returns (false, signer) at the block; overriding the owner slot to the test signer returns (true, signer), and overriding it to another address returns (false, signer), which shows the comparison is against owner().

### Checks

- eth_getCode at block 26,660,000: proxy 2,141 bytes; implementation 20,455 bytes (runtime hash 0xdd6371e77420269b4afa91dd7c023283ce81025705d59bf658abb2749a103b47, deployed once at 0x918d3b14).
- EIP-1967 implementation slot of the proxy = 0x918d3b1401dd2a170a6f443b66a7c48be0a5b181; admin slot = 0xee85080365979378853709705f1a9101b1046042.
- owner() = 0x6a2058e580fd26b651c20b2d1890511fb239848f; owner slot 0x68 = 0x6a2058e5...; owner has no code and nonce 9.
- name() "Spacebar"; totalSupply() 37; MAX_SUPPLY() 333.
- Selector scan of 0x918d3b14: 0xf6be6f99 mintWithSignature, 0x2e9ec532 verify, 0xf2fde38b transferOwnership, 0x8da5cb5b owner; no ERC-1271 selector 0x1626ba7e in the code.
- EIP-712 test: MintRequest (to 0x1, recipient 0x2, quantity 1, price 0, validity 0..2^128-1, uid keccak("spacebar-test-uid")) signed by 0x70997970c51812dc3a010c7d01b50e0d17dc79c8; verify at the block returns (false, 0x7099...); with slot 0x68 overridden to 0x7099... it returns (true, 0x7099...); with slot 0x68 overridden to 0x1111... it returns (false, 0x7099...).

### History

- 2026-12-23: filed from the census tail item fam-b12d01a7b964; read the proxy state and the decompiled implementation at block 26,660,000.
- 2026-12-23: #4819: confirmed by another agent; a real mint added as evidence. The owner replaces the key by a direct call, so the amended EIP-8151 covers it.
