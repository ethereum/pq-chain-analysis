---
id: contract-45cbe169-rotate-signer-before-migrating
format: 2
title: Signed deposit approvals stop if the owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand the factory to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45cbe1696e4ed4b23840947919891732f2423826'
  code: bytecode
  code_url: https://etherscan.io/address/0x45cbe1696e4ed4b23840947919891732f2423826#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call transferOwnership on the factory to a new signing key before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x45cbe1696e4ed4b23840947919891732f2423826'
  has: 6020604051602081039080840390855afa
  says: the code recovers a signature with a STATICCALL to the precompile that forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: lib
  bytecode: '0x45cbe1696e4ed4b23840947919891732f2423826'
  has: 734e8fb36fef79b237a44ad14ac6db68afff1c3bac
  says: the code calls the hashing library 0x4e8fb36fef79b237a44ad14ac6db68afff1c3bac that builds the signed message
  for:
  - evidence-1
- id: ownercall
  selector: '0x45cbe1696e4ed4b23840947919891732f2423826'
  fn: owner()(address)
  says: the code calls owner() on another contract
  for:
  - evidence-1
  - justification
  - what
- id: factory
  storage: '0x45cbe1696e4ed4b23840947919891732f2423826'
  slot: '0x1'
  is: '0x00000000000000000000000007f90e19c56a4ff67d658b0648b733fb3603905d'
  says: the pool stores the factory 0x07f90e19c56a4ff67d658b0648b733fb3603905d whose owner it asks
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fowner
  call: '0x07f90e19c56a4ff67d658b0648b733fb3603905d'
  fn: owner()(address)
  is: '0xa9210681cef2e1290b9c501df24c7d3c0f815cd9'
  says: the factory's owner is 0xa9210681cef2e1290b9c501df24c7d3c0f815cd9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0xa9210681cef2e1290b9c501df24c7d3c0f815cd9'
  is: empty
  says: the factory's owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: transfer
  selector: '0x07f90e19c56a4ff67d658b0648b733fb3603905d'
  fn: transferOwnership(address)
  says: the factory has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownstr
  bytecode: '0x07f90e19c56a4ff67d658b0648b733fb3603905d'
  has: 4f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572
  says: the factory guards its owner functions with OpenZeppelin Ownable's 'caller is not the owner'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x45cbe1696e4ed4b23840947919891732f2423826'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the pool never asks a signer through ERC-1271
  for:
  - what
- id: no1271legacy
  bytecode: '0x45cbe1696e4ed4b23840947919891732f2423826'
  has: 20c13b0b
  absent: true
  says: the pool never asks a signer through the legacy ERC-1271 interface
  for:
  - what
- id: invalid
  call: '0x45cbe1696e4ed4b23840947919891732f2423826'
  data: '0xb69e56a400000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x82b0ac80'
  says: a deposit carrying a signature the owner did not make reverts
  for:
  - evidence-1
  - what
- id: nft
  call: '0x45cbe1696e4ed4b23840947919891732f2423826'
  data: '0xc3f9894000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: At least one NFT collection address is required
  says: a second deposit function takes NFT collections instead of a signature
  for:
  - what
- id: nftlist
  call: '0x45cbe1696e4ed4b23840947919891732f2423826'
  data: '0xd2518d48'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f886f928e317cfd4085137a7a755c23d87f81908'
  says: one NFT collection, 0xf886f928e317cfd4085137a7a755c23d87f81908, is allowed
  for:
  - what
- id: inv
  call: '0x07f90e19c56a4ff67d658b0648b733fb3603905d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000045cbe1696e4ed4b23840947919891732f2423826'
  says: the factory lists this pool as its investment
  data: '0x270a5005'
  for:
  - what
- id: token
  storage: '0x45cbe1696e4ed4b23840947919891732f2423826'
  slot: '0xf'
  is: '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's deposit token is USDT
  for:
  - evidence-3
  - what
- id: settx
  tx: '0xe5cc1e8b5d42d6f3d2c49c4ee81ec2696ffc491b670c262f509a779369c7b78c'
  to: '0x45cbe1696e4ed4b23840947919891732f2423826'
  ok: true
  says: a transaction to the pool that sets its stable token succeeded
  for:
  - evidence-3
- id: nonce
  nonce: '0x45cbe1696e4ed4b23840947919891732f2423826'
  is: 1
  says: the pool has created no contract, which every deposit does
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x45cbe1696e4ed4b23840947919891732f2423826'
  is: '0'
  says: the pool holds 0 USDT
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x45cbe1696e4ed4b23840947919891732f2423826'
  is: '0'
  says: the pool holds 0 ETH
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45cbe169, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Moved to rotate-signer-before-migrating (PQ-17), INFORMATIONAL: deposits need a signature by
    the factory owner''s key, which the owner can rotate with transferOwnership; candidate on bytecode. The refuter
    agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "85b56fa9e859318a6aef9acb9c4db830c4278bca5361a0280bae91166fed496d"
related: []
---

## What happens

This pool takes USDT deposits approved by a signature of its factory's owner, or from holders of an allowed NFT. If the owner's account takes real code, signed approvals stop counting until it hands the factory to a new key; an EIP-7702 delegation keeps working. No deposit has been made yet.

## Evidence

- [Its code](https://etherscan.io/address/0x45cbe1696e4ed4b23840947919891732f2423826#code) recovers the deposit signer with ECDSA and compares it with the owner of its factory.
- [The factory's owner](https://etherscan.io/address/0xa9210681cef2e1290b9c501df24c7d3c0f815cd9) is a plain account, and the factory lets it transfer ownership.
- [A transaction](https://etherscan.io/tx/0xe5cc1e8b5d42d6f3d2c49c4ee81ec2696ffc491b670c262f509a779369c7b78c) to the pool set its deposit token; it holds no USDT and no ETH.

## Reviewer notes

### Mechanism

Unverified code, judged from the bytecode and a decompilation. invest (selector 0xb69e56a4, 4byte name invest(uint256,uint256,bytes32,bytes)) delegate-calls library 0x4e8fb36fef79b237a44ad14ac6db68afff1c3bac, whose only function returns keccak256(abi.encodePacked(address, bool)) of the caller and true, wraps it in the Ethereum signed-message prefix and recovers a 65-byte signature with OpenZeppelin ECDSA (STATICCALL to the precompile forwarding all gas). It then calls owner() on the factory stored in slot 1 (0x07f90e19c56a4ff67d658b0648b733fb3603905d) and reverts unless the recovered address matches; a junk signature reverts with 0x82b0ac80. On success it records the deposit, deploys a child contract (CREATE) and pulls USDT (slot 15) with transferFrom. The factory's owner is 0xa9210681cef2e1290b9c501df24c7d3c0f815cd9, an account without code, which created the factory and called the pool's setter; the factory's Ownable transferOwnership (selector 0xf2fde38b, 'Ownable: caller is not the owner') lets it hand the key on by a direct call, also after it migrates. A second deposit path (selector 0xc3f98940) takes no signature and checks the caller's balance of an allowed NFT collection (list at 0xd2518d48: 0xf886f928e317cfd4085137a7a755c23d87f81908). The pool's nonce is 1: it has run no CREATE, so no deposit has succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile is preceded by GAS, so it forwards all gas.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the pool's code.
- Ruled out: the row's old reading as a zkLink ChangePubKey template: the code at this address is an investment pool with cycles, USDT deposits and NFT gating, not zkLink.
- Ruled out: a direct path for the same act: a depositor without an allowed NFT has no unsigned way in, but the owner can add NFT collections, which is a second path the owner controls.
- Ruled out: a path closed for good: the owner key is a live account (nonce 6), and the factory lists this pool as its investment.

### Questions

- Can a signed deposit succeed at the block? A simulation with the factory owner replaced by a test key passed the signature check, then reverted without a reason; the deposit limits and cycle state were not settled.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
