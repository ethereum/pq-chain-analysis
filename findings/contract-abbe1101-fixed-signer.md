---
id: contract-abbe1101-fixed-signer
format: 2
title: Red-packet claims stop if a packet signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims need a signature from the packet's stored key; if that account takes real code, claimers cannot
  claim.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabbe1101fd8fa5847c452a6d70c8655532b03c33'
  code: bytecode
  code_url: https://etherscan.io/address/0xabbe1101fd8fa5847c452a6d70c8655532b03c33#code
  proxy_of: '0x662ecf98b9943601bca4546461dd9053567ecc68'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7aa4f9c72985da8309aa97894070dd855e63c544'
value:
  usd: 471
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to handle a migrated packet signer, or keep packet signers free of real code, before packets
  are claimed.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0xabbe1101fd8fa5847c452a6d70c8655532b03c33'
  is: contract
  bytes: 2141
  says: the proxy holds 2,141 bytes of code
  for:
  - evidence-2
- id: impl-slot
  storage: '0xabbe1101fd8fa5847c452a6d70c8655532b03c33'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000662ecf98b9943601bca4546461dd9053567ecc68'
  says: the EIP-1967 implementation slot holds 0x662ecf98
  for:
  - evidence-2
- id: admin-slot
  storage: '0xabbe1101fd8fa5847c452a6d70c8655532b03c33'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000007aa4f9c72985da8309aa97894070dd855e63c544'
  says: the EIP-1967 admin slot holds ProxyAdmin 0x7aa4f9c7
  for:
  - action
  - evidence-2
- id: admin-owner
  call: '0x7aa4f9c72985da8309aa97894070dd855e63c544'
  fn: owner()(address)
  is: '0x669eb383201ea7633c4ce956ea29539e5d1823ae'
  says: the ProxyAdmin owner is 0x669eb383
  for:
  - action
- id: admin-owner-nonce
  nonce: '0x669eb383201ea7633c4ce956ea29539e5d1823ae'
  min: 1
  says: the ProxyAdmin owner account is live
  for:
  - action
- id: upgrade-sel
  selector: '0x7aa4f9c72985da8309aa97894070dd855e63c544'
  fn: upgrade(address,address)
  says: ProxyAdmin carries upgrade(address,address) 0x99a88ec4
  for:
  - action
  - evidence-2
- id: impl-code
  code: '0x662ecf98b9943601bca4546461dd9053567ecc68'
  is: contract
  bytes: 7043
  says: the implementation holds 7,043 bytes of code
  for:
  - notes
- id: claim-sel
  selector: '0x662ecf98b9943601bca4546461dd9053567ecc68'
  fn: claim(bytes32,bytes,address)
  says: the implementation carries claim 0x7394ad93
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: stored-key
  bytecode: '0x662ecf98b9943601bca4546461dd9053567ecc68'
  has: 60038401546001600160a01b0316
  says: claim reads the packet's stored address from storage
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  bytecode: '0x662ecf98b9943601bca4546461dd9053567ecc68'
  has: 6020604051602081039080840390855afa15
  says: claim calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no-setter
  selector: '0x662ecf98b9943601bca4546461dd9053567ecc68'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner function
  for:
  - evidence-1
  - justification
- id: no-1271
  selector: '0x662ecf98b9943601bca4546461dd9053567ecc68'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xabbe1101fd8fa5847c452a6d70c8655532b03c33'
  is: '198580382076268478'
  says: the proxy holds 0.19858 ETH
  for:
  - evidence-2
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xabbe1101fd8fa5847c452a6d70c8655532b03c33'
  is: '5000101'
  says: the proxy holds 5.000101 USDC
  for:
  - evidence-2
  - what
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xabbe1101fd8fa5847c452a6d70c8655532b03c33'
  is: '108200274'
  says: the proxy holds 108.200274 USDT
  for:
  - evidence-2
  - what
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-abbe1101, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified red-packet proxy 0xabbe1101 (2,141-byte EIP-1967 TransparentUpgradeableProxy). Implementation
    slot holds 0x662ecf98 (7,043 bytes); admin slot holds ProxyAdmin 0x7aa4f9c7, whose owner 0x669Eb383 is an EOA
    (nonce 20) and whose code carries upgrade(address,address) 0x99a88ec4. The implementation''s claim 0x7394ad93
    reads the packet''s stored address from storage (SLOAD at 0x098c), recovers the signature with ecrecover (0x162a)
    and compares it with that stored key; no setSigner or ERC-1271 selector exists. The proxy holds 0.198580382076268478
    ETH, 5.000101 USDC and 108.200274 USDT (71, users'' packet funds); refund is creator-only after expiry. PQ-17
    INFORMATIONAL migration notice, unfixed: third-party: claimers or relayers submit the signature, the packet
    key is someone else''s, and they cannot make it vouch. Impact liveness: claims revert. Refuter r-abbe1101 agreed
    with no objection; no correction. Draft written by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm proxy implementation, claim reading stored key with ecrecover, $471 users funds, live ProxyAdmin upgrade path, no setter/ERC-1271; PQ-17 third-party fits."
  claims: "40bea31e2fecc38423bab315573e89c1fb969791415812d9025f6114a1bbdb9d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares the recovered address with the packet's stored key and the claimer sends it; the proxy's live admin can upgrade; the three balances match."
  claims: "5d11f9ea70c5ea7389ade5b3d816a717280c9fa1f183da0791f06fe587dd3fd9"
related: []
---

## What happens

This red-packet proxy holds $471; claim(bytes32,bytes,address) recovers the signer with ecrecover and compares it with the packet's stored key. If that key takes real code, recovery returns nothing and claims revert; claimers or relayers submit the signature and cannot make the key vouch.

## Evidence

- [The implementation](https://etherscan.io/address/0x662ecf98b9943601bca4546461dd9053567ecc68#code) carries claim 0x7394ad93, reads the packet's stored signer from storage and calls ecrecover; no signer setter exists.
- [The proxy](https://etherscan.io/address/0xabbe1101fd8fa5847c452a6d70c8655532b03c33#code) holds 0.1986 ETH, 5.000101 USDC and 108.200274 USDT; its admin 0x7aa4f9c7 can upgrade it.

## Reviewer notes

### Mechanism

The 2,141-byte proxy at this address is an EIP-1967 TransparentUpgradeableProxy: implementation slot 0x3608... holds 0x662ecf98, admin slot 0xb531... holds ProxyAdmin 0x7aa4f9c7, whose owner 0x669Eb383 is an EOA (nonce 20) and whose code carries upgrade(address,address) 0x99a88ec4. The 7,043-byte implementation has selectors claim 0x7394ad93, create_red_packet 0x5db05aba, refund 0x7249fbb6 and gasPayer 0x173e3139; its claim handler reads the packet's stored address from storage (SLOAD at 0x098c, masked to address), recovers the signature with the ecrecover precompile (0x162a) and compares the recovered address with that stored key. No setSigner or ERC-1271 selector exists. The proxy holds 198,580,382,076,268,478 wei, 5,000,101 USDC units and 108,200,274 USDT units; its value is $471 in users' packet funds. Refund is creator-only after expiry.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector and claim calls ecrecover directly.
- Ruled out: A signer setter in the implementation: the packet key is read from storage and no setSigner selector exists.
- Ruled out: A closed path: claim 0x7394ad93 is in the dispatcher and the packet funds are held at the block.
- Ruled out: Locked funds: the creator has a refund path after expiry, so the loss is the claim path (liveness).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
