---
id: contract-a14519bd-rotate-signer-before-migrating
format: 2
title: Fee-claim signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Fee claims stop if the signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  code: bytecode
  code_url: https://etherscan.io/address/0xa14519bdd011dd9621698e34c51180aa21d62a96#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe0b64251d79266840e8ba147c788f13f4891553e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new claim signer with the owner-only setter before the signer account moves to real code.
evidence_level: executed
checks:
- id: hash
  bytecode: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  has: 90516120ee928892339260049091019101613e4056
  says: the claim hashes the token, the caller (CALLER) and the token's stored text field
  for:
  - what
- id: prefix
  bytecode: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the hash gets the Ethereum signed-message prefix
  for:
  - notes
- id: compare
  bytecode: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  has: 5b6010549091506001600160a01b038083169116146121be5760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: the recovered address is compared with slot 0x10 and the claim reverts with Invalid signature otherwise
  for:
  - evidence-1
  - what
- id: allgas
  bytecode: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  has: 60019060a0016020604051602081039080840390855afa
  says: the precompile (address 1) is called with all remaining gas
  for:
  - notes
- id: pays-caller
  bytecode: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  has: 5b6109233361091e8386613738565b61264556
  says: the signed claim pays its amount to the caller
  for:
  - what
- id: signer
  storage: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  slot: '0x10'
  is: '0x000000000000000000000000e0b64251d79266840e8ba147c788f13f4891553e'
  says: the stored claim signer at the block
  for:
  - action
  - evidence-1
- id: owner
  call: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  fn: owner()(address)
  is: '0xe0b64251d79266840e8ba147c788f13f4891553e'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xe0b64251d79266840e8ba147c788f13f4891553e'
  is: delegation
  says: the owner and signer account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: owner-live
  nonce: '0xe0b64251d79266840e8ba147c788f13f4891553e'
  is: 95
  says: the owner account has sent 95 transactions
  for:
  - notes
- id: tok-pos
  storage: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  slot: '0xd06dc8876e93c9b9f0cff07d30533fcbf3d4b5b860033417d0c0302a0e085454'
  is: '0x12721d'
  says: token 0x9c5df4f8 is registered with position 1208861
  for:
  - notes
- id: tok-share
  storage: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  slot: '0xd06dc8876e93c9b9f0cff07d30533fcbf3d4b5b860033417d0c0302a0e085458'
  is: '0x3e8'
  says: token 0x9c5df4f8 has a share of 1,000
  for:
  - notes
- id: sim-ok
  call: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  data: '0x0faa936d0000000000000000000000009c5df4f88ee7db244f105a95a71980ec30745e14000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413021e27f671233b148ed08a5821c09de5ce2b73e488e901bb758e434e117b9ca1595ce9464a5c41d3e993f5cbe0d49ffc4521d133a73818b140d7b435838ae4b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa14519bdd011dd9621698e34c51180aa21d62a96':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  is: 0x
  says: with a test key put in slot 0x10, a claim for token 0x9c5df4f8 signed by that key for the caller succeeds
  for:
  - justification
  - what
- id: sim-wrong
  call: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  data: '0x0faa936d0000000000000000000000009c5df4f88ee7db244f105a95a71980ec30745e14000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413021e27f671233b148ed08a5821c09de5ce2b73e488e901bb758e434e117b9ca1595ce9464a5c41d3e993f5cbe0d49ffc4521d133a73818b140d7b435838ae4b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: the same claim reverts with Invalid signature against the real stored signer
  for:
  - evidence-1
  - what
- id: sim-zero
  call: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  data: '0x0faa936d0000000000000000000000009c5df4f88ee7db244f105a95a71980ec30745e1400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221d00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf645eedf'
  says: a signature that recovers to zero makes the claim revert with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: setter
  bytecode: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  has: 5b600e80546001600160a01b039485166001600160a01b0319918216179091556010805493851693821693909317909255
  says: the setter writes new addresses to slots 0x0e and 0x10
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  bytecode: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  has: 63b0c84fda146105c157
  says: the dispatcher sends selector 0xb0c84fda to the setter
  for:
  - action
  - evidence-2
- id: setter-owner
  call: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  data: '0xb0c84fda00000000000000000000000014791697260e4c9a71f18484c9f997b308e5932500000000000000000000000014791697260e4c9a71f18484c9f997b308e5932500000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  from: '0xe0b64251d79266840e8ba147c788f13f4891553e'
  is: 0x
  says: the owner can call the setter
  for:
  - action
  - evidence-2
- id: setter-other
  call: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  data: '0xb0c84fda00000000000000000000000014791697260e4c9a71f18484c9f997b308e5932500000000000000000000000014791697260e4c9a71f18484c9f997b308e5932500000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - action
  - evidence-2
- id: direct
  bytecode: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  has: 6002015492945090925016338114806110e557505f546001600160a01b031633145b611122
  says: the unsigned fee claim requires the caller to be the token's recorded creator or the owner
  for:
  - notes
- id: no-1271
  selector: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 call
  for:
  - notes
- id: no-1271-legacy
  selector: '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call
  for:
  - notes
- id: nfts
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  is: 4
  says: the contract holds 4 Uniswap V3 position NFTs
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  is: 0
  says: the contract holds no WETH
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa14519bdd011dd9621698e34c51180aa21d62a96'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a14519bd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token launcher at 0xa14519bd (owner 0xe0b64251, an account with an EIP-7702 delegation
    and nonce 95). Selector 0x0faa936d pays a token''s creator share of its Uniswap V3 fees to the caller. It hashes
    encodePacked(token, caller, stored handle) with the eth-sign prefix, runs OpenZeppelin ECDSA.recover with all
    remaining gas, and compares the result with slot 0x10, which at block 26438999 is also the owner. A zero recovery
    reverts with 0xf645eedf. There is no ERC-1271 path. The owner-only setter b0c84fda rewrites slots 0x0e, 0x10
    and 0x0f. The path is live: token 0x9c5df4f8 has position 1208861 and a share of 1000, and a call signed by
    a key placed by override succeeds. Unsigned 0x783b8d1b serves only the recorded creator or the owner. The contract
    holds 4 position NFTs and no ETH or WETH. Rated INFORMATIONAL, PQ-17 key-rotation notice, executed by simulation.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned bytecode and calls establish the live ECDSA fee-claim path, failure on zero recovery, and owner-controlled signer replacement; no duplicate exists."
  claims: "edf6e71b090edc231c415744c0b6702204cc81c5b1a6299ddf0dae4d9b83a477"
related: []
---

## What happens

This token launcher pays a token's creator share of its Uniswap fees to the caller when an ECDSA signature from one stored signer key approves that caller. If the signer's account moves to real code, these claims revert until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xa14519bdd011dd9621698e34c51180aa21d62a96#code) compares the recovered address with the stored signer and reverts with "Invalid signature" otherwise.
- An owner-only function of the [code](https://etherscan.io/address/0xa14519bdd011dd9621698e34c51180aa21d62a96#code) writes a new signer address.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and run in read-only calls. Selector 0x0faa936d (token, signature) hashes the token, the caller and a text field stored for the token, adds the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA (all remaining gas) and compares it with the address in slot 0x10, reverting with "Invalid signature" when they differ. A zero recovery reverts with ECDSAInvalidSignature. It then collects the token's Uniswap V3 position fees, sends the platform cut to the address in slot 0x0f and pays the token's share to the caller. Selector 0xb0c84fda checks that the caller is the owner in slot 0 and writes slots 0x0e, 0x10 and 0x0f. At the block slot 0x10 and the owner are 0xe0b64251d79266840e8ba147c788f13f4891553e, an account with an EIP-7702 delegation and nonce 95. Token 0x9c5df4f8 is registered with position 1208861 and a share of 1,000, and a call signed by a key put in slot 0x10 by override succeeds, so the path is open. The contract holds 4 position NFTs, no ETH and no WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile gets all remaining gas (GAS before STATICCALL).
- Ruled out: a direct path for the same party: selector 0x783b8d1b collects fees without a signature but only for the token's recorded creator or the owner, not for an account the signer approves.
- Ruled out: an unset or already-migrated key: slot 0x10 holds the owner account, which has an EIP-7702 delegation, not real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
