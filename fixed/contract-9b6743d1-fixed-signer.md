---
id: contract-9b6743d1-fixed-signer
format: 2
title: Signed calls stop if this contract's fixed signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; no function is known to replace it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9b6743d128055182c09ae5230d94dae9f79eaa6e#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep SIGNER's account on an EIP-7702 delegation, or deploy a new contract before it takes real code.
evidence_level: onchain
checks:
- id: recover
  bytecode: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-tx
  tx: "0x5f3f8bb71e3498a911863b3c4b3107256fcb2beee57bdc258102ebc13629d9fd"
  to: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  ok: true
  says: a real call of 0xfe463611 succeeded; in its trace the precompile returned the signer
  for: [what, evidence-1]
- id: signer
  call: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  fn: "SIGNER()(address)"
  is: "0x05208eb95846a6c32f4e9e89a137ee5317f3e52c"
  says: the signer is 0x0520...e52c
  for: [evidence-2]
- id: signer-code
  code: "0x05208eb95846a6c32f4e9e89a137ee5317f3e52c"
  is: "delegation"
  says: the signer has an EIP-7702 delegation, so it still signs with its key
  for: [justification, action]
- id: no-1271
  bytecode: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: run-outsider
  call: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  data: "0xfe46361100000000000000000000000000000000000000000000000000000000019582b500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000047800017a430000000000000003121789b9e9404000fffffffffffffffffffffffffffffffe1188e6a0c2ddd26feeb64f039a2c41296fcb3f564000000000000000000000000000000000000000000001f400000a0aa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48dac17f958d2ee523a2206206994597c13d831ec7000008000001000000000000000000000000000000000000000000000000000000000000000000000000000000001111b815efb8f581194ae79006d24e0d814b7697f600000000000000000000000000000000000000000001f400000a0000000100000000000000000000000000000000000000000000000000034c840000000000000000000000000000000000000000000000000000000000000000ff00000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffff251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffffffffa51cc000017a430000000000000005414725912e08c000fffffffffffffffffffffffffffffffe194e68ccd3e89f51c3074ca5072bbac773960dfa360000000000000000000000000000000000000000000bb800003c02a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48dac17f958d2ee523a2206206994597c13d831ec700000700000100000000000000000000000000000000000000000000000000000000000000000000000000000000198ad599c3a0ff1de082011efddc58f1908eb6e6d80000000000000000000000000000000000000000000bb800003c0000000100000000000000000000000000000000000000000000000000030c100000000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000002a3bb05d1875cc00251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffffffffa51cc000017d430000000000000002e2cfbf1441040000fffffffffffffffffffffffffffffffe1188e6a0c2ddd26feeb64f039a2c41296fcb3f564000000000000000000000000000000000000000000001f400000a1aa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48dac17f958d2ee523a2206206994597c13d831ec78000000000010000113dcf4add69999fad8f20f2b63f979bfcc00000000000000000000000000000000000000000000037114e68ccd3e89f51c3074ca5072bbac773960dfa360000000000000000000000000000000000000000000bb800003c00000001000000000000000000000000000000000000000000000000000403220000000000000000000000000000000000000000000000000000000000000000ff00000000000000000000000000000000000000000000000000000000000000000000000000152aae32afc78200251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffffffffa51cc000000000000000000000000000000000000000000000000000000000000000000000000000000000412e5dda1186c51d2dcaa6d74f889dd386e124cf1cebe9c8b494de8542fc04110d61fddc27ece956d4a6db0c47e73a01eac2573655ea8f1860778dff3f6a5699341c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x05208eb95846a6c32f4e9e89a137ee5317f3e52c"
  reverts_with: "0x7c214f04"
  says: the cited call, sent by SIGNER's own account instead of OPERATOR, is refused (NotOperator), so the signer has no direct path
  for: [what, notes]
- id: run-operator
  call: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  data: "0xfe46361100000000000000000000000000000000000000000000000000000000019582b500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000047800017a430000000000000003121789b9e9404000fffffffffffffffffffffffffffffffe1188e6a0c2ddd26feeb64f039a2c41296fcb3f564000000000000000000000000000000000000000000001f400000a0aa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48dac17f958d2ee523a2206206994597c13d831ec7000008000001000000000000000000000000000000000000000000000000000000000000000000000000000000001111b815efb8f581194ae79006d24e0d814b7697f600000000000000000000000000000000000000000001f400000a0000000100000000000000000000000000000000000000000000000000034c840000000000000000000000000000000000000000000000000000000000000000ff00000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffff251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffffffffa51cc000017a430000000000000005414725912e08c000fffffffffffffffffffffffffffffffe194e68ccd3e89f51c3074ca5072bbac773960dfa360000000000000000000000000000000000000000000bb800003c02a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48dac17f958d2ee523a2206206994597c13d831ec700000700000100000000000000000000000000000000000000000000000000000000000000000000000000000000198ad599c3a0ff1de082011efddc58f1908eb6e6d80000000000000000000000000000000000000000000bb800003c0000000100000000000000000000000000000000000000000000000000030c100000000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000002a3bb05d1875cc00251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffffffffa51cc000017d430000000000000002e2cfbf1441040000fffffffffffffffffffffffffffffffe1188e6a0c2ddd26feeb64f039a2c41296fcb3f564000000000000000000000000000000000000000000001f400000a1aa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48dac17f958d2ee523a2206206994597c13d831ec78000000000010000113dcf4add69999fad8f20f2b63f979bfcc00000000000000000000000000000000000000000000037114e68ccd3e89f51c3074ca5072bbac773960dfa360000000000000000000000000000000000000000000bb800003c00000001000000000000000000000000000000000000000000000000000403220000000000000000000000000000000000000000000000000000000000000000ff00000000000000000000000000000000000000000000000000000000000000000000000000152aae32afc78200251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffff251cffffffffffffffffffffffffffffffffa51cc000000000000000000000000000000000000000000000000000000000000000000000000000000000412e5dda1186c51d2dcaa6d74f889dd386e124cf1cebe9c8b494de8542fc04110d61fddc27ece956d4a6db0c47e73a01eac2573655ea8f1860778dff3f6a5699341c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa"
  reverts_with: "0xf1219cb2"
  says: sent by OPERATOR in another block, the same call is refused (WrongBlock), so a run is valid only in the block its first argument names
  for: [notes]
- id: run-swap
  logs: "0x11b815efb8f581194ae79006d24e0d814b7697f6"
  topic: "0xc42079f94a6350d7e6235f29174924f928cc2ac818eb64fed8004e115fbcca67"
  topics:
  - "0x0000000000000000000000009b6743d128055182c09ae5230d94dae9f79eaa6e"
  - "0x0000000000000000000000009b6743d128055182c09ae5230d94dae9f79eaa6e"
  from: 26575541
  to: 26575541
  count: 1
  says: in the cited call's block a Uniswap v3 pool logged one swap made by and paid to this contract
  for: [what, evidence-1]
- id: run-profit
  logs: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x0000000000000000000000009b6743d128055182c09ae5230d94dae9f79eaa6e"
  - "0x00000000000000000000000005208eb95846a6c32f4e9e89a137ee5317f3e52c"
  from: 26575541
  to: 26575541
  count: 1
  has: "8c8250c2fdb6bf"
  says: in that block the contract sent WETH (0.0395 WETH) to SIGNER once
  for: [what, evidence-1]
- id: run-event
  logs: "0x9b6743d128055182c09ae5230d94dae9f79eaa6e"
  topic: "0x87f2900e4642c1733a521aa66916254223b3ce6e3c237d27246fff5b93805ec6"
  topics:
  - "0x00000000000000000000000000000000000000000000000000000000019582b5"
  from: 26575541
  to: 26575541
  count: 1
  has: "8c8250c2fdb6bf"
  says: the contract logged one Ran event for target block 26,575,541, with the same WETH amount as its first value
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth_call of the cited run from OPERATOR at block 26575541 passes but reverts 0x5cd5d233 once a signature byte changes; SIGNER is a code constant and the code has no SSTORE, so it cannot be replaced"
  claims: "5fe849244ef5df136a060aaab348287513a533db38ff92a770d7cb9c3d2fab97"
related: []
---

## What happens

This unverified contract runs swaps through Uniswap pools when its operator sends a run signed by its SIGNER, an
EIP-7702 delegated account recovered with ECDSA, and pays the WETH gained to SIGNER. SIGNER is fixed in the code, so
if that account takes real code, runs stop for good.

## Evidence

- [A real run](https://etherscan.io/tx/0x5f3f8bb71e3498a911863b3c4b3107256fcb2beee57bdc258102ebc13629d9fd) swapped
  through Uniswap pools, paid 0.0395 WETH to SIGNER and recovered SIGNER with the ecrecover precompile.
- [The contract](https://etherscan.io/address/0x9b6743d128055182c09ae5230d94dae9f79eaa6e#readContract) names its signer, an EIP-7702 delegated key.

## Reviewer notes

### Mechanism

The code is unverified; SIGNER, PRIMARY, EXECUTOR and OPERATOR are constants. 0xfe463611 takes a target block, a
packed list of swap steps and SIGNER's signature. It is refused to anyone but OPERATOR `0xa18fd8b6` (NotOperator, also
for SIGNER's own account) and outside the block it names (WrongBlock). The cited run swapped through Uniswap v3 and v4
pools, sent 0.0395 WETH to SIGNER `0x05208eb9` (also PRIMARY) and logged Ran with that amount. Under EIP-8151 a
signer whose account has real code is not recovered; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 230 of the post-snapshot rows (#465, task #534), family `0xe009e2b6`.
- SIGNER has an EIP-7702 delegation and nonce 1,176. The contract holds nothing; sweepToken empties it.
- The run's effects were read from the cited transaction's logs (one pool's swap, the WETH transfer to SIGNER, Ran);
  the two refusals re-run the cited calldata from SIGNER and from OPERATOR at the block.
- Ruled out: a direct path for SIGNER (refused as not the operator) and an ERC-1271 path (no selector).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): a run swaps through Uniswap pools and pays
  the WETH gained to SIGNER, only from OPERATOR and in the block it names; no open question remains.
