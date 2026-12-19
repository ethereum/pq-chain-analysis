---
id: contract-90166efb-rotate-signer-before-migrating
format: 2
title: Linkdrop campaign master must add a new signer before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if a signer moves to real code; the master can add a new signer key by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90166efbb369715ba7fbaf2d23589ed0c9bf3d74'
  code: bytecode
  code_url: https://etherscan.io/address/0x90166efbb369715ba7fbaf2d23589ed0c9bf3d74#code
  proxy_of: '0xba1f12d6b65ab254f3beac03ffb205b55f6ca188'
  copies: 5
  family: 201f8d823fadbfc3326d5d2fdb744ae6
  upgradeable: 'no'
  admin: '0xdef008f43a36ba4d3523d2e26ef1a6d4c83b4df8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer key with addSigner before the master's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xba1f12d6b65ab254f3beac03ffb205b55f6ca188'
  has: 601b8160ff1614158015614f0f5750601c8160ff1614155b15614f205760009350505050614f8d565b60018682
  says: the signature routine requires v of 27 or 28 and then calls the ecrecover precompile at address 1
  for:
  - evidence-1
  - justification
  - what
- id: gas-all
  bytecode: '0xba1f12d6b65ab254f3beac03ffb205b55f6ca188'
  has: 51602081039080840390855afa15
  says: the recovery STATICCALL forwards all remaining gas
  for:
  - notes
- id: signer-msg
  bytecode: '0xba1f12d6b65ab254f3beac03ffb205b55f6ca188'
  has: 496e76616c6964206c696e6b64726f70207369676e6572207369676e6174757265
  says: the code reverts with 'Invalid linkdrop signer signature' when the recovered key is not a signer
  for:
  - evidence-1
  - what
- id: master
  call: '0x90166efbb369715ba7fbaf2d23589ed0c9bf3d74'
  fn: linkdropMaster()(address)
  args: []
  is: '0x7ee02d69d85fe82c9d1bdf6a4b109284c829f639'
  says: the campaign's master key
  for:
  - action
  - what
- id: master-signer
  call: '0x90166efbb369715ba7fbaf2d23589ed0c9bf3d74'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0x7ee02d69d85fe82c9d1bdf6a4b109284c829f639'
  is: true
  says: the master is on the signer list
  for:
  - action
  - what
- id: master-eoa
  code: '0x7ee02d69d85fe82c9d1bdf6a4b109284c829f639'
  is: empty
  says: the master is an account without code
  for:
  - what
- id: master-nonce
  nonce: '0x7ee02d69d85fe82c9d1bdf6a4b109284c829f639'
  is: 0
  says: the master has never sent a transaction
  for:
  - notes
- id: rotate
  call: '0x90166efbb369715ba7fbaf2d23589ed0c9bf3d74'
  fn: addSigner(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x7ee02d69d85fe82c9d1bdf6a4b109284c829f639'
  is: true
  says: the master can add a signer by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: rotate-guard
  call: '0x90166efbb369715ba7fbaf2d23589ed0c9bf3d74'
  fn: addSigner(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: Only linkdrop master or owner
  says: other callers cannot add a signer
  for:
  - evidence-2
  - justification
- id: remove
  selector: '0xba1f12d6b65ab254f3beac03ffb205b55f6ca188'
  fn: removeSigner(address)
  says: the code has a function to remove a signer
  for:
  - notes
- id: no1271
  selector: '0xba1f12d6b65ab254f3beac03ffb205b55f6ca188'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check for signers with code
  for:
  - what
- id: no1271-legacy
  selector: '0xba1f12d6b65ab254f3beac03ffb205b55f6ca188'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 check either
  for:
  - what
- id: not-paused
  call: '0x90166efbb369715ba7fbaf2d23589ed0c9bf3d74'
  fn: paused()(bool)
  args: []
  is: false
  says: the campaign is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x90166efbb369715ba7fbaf2d23589ed0c9bf3d74'
  is: 0
  says: the campaign holds no ETH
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
- who: r-90166efb, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): a Linkdrop campaign clone pays
    a claim link only when ecrecover returns a key on its signer list (no ERC-1271 path); the master, on the list
    and without code, adds a new signer with a direct addSigner call and can cancel links. Holds 0 ETH. Refuter
    agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: claim links need an ECDSA signature from a key on the signer list with no ERC-1271 path, the master is on the list, and the master can add a signer by a direct call. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "87359addcb3866d6185ee88f75c9992a2bbb9a3fecc721f71b82e71aa3465432"
related: []
---

## What happens

This linkdrop campaign pays out a claim link only when a key on its signer list signs the link with ECDSA. The campaign's master key, an ordinary account, is on that list. If a signer's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0xba1f12d6b65ab254f3beac03ffb205b55f6ca188#code) recovers the link signer with ecrecover and rejects others with "Invalid linkdrop signer signature".
- On [this campaign](https://etherscan.io/address/0x90166efbb369715ba7fbaf2d23589ed0c9bf3d74#readContract), addSigner succeeds when the master calls it and reverts for other callers.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of unverified code. Each claim function rebuilds the signed link parameters, recovers the linkdrop signer with an OpenZeppelin-style ECDSA routine (v must be 27 or 28, then a STATICCALL to precompile 0x01 with all remaining gas) and requires the recovered address to be in the isLinkdropSigner mapping, else it reverts with "Invalid linkdrop signer signature". A second recovery checks the receiver signature against the link id, an ephemeral link key. initialize puts linkdropMaster in the signer mapping. addSigner and removeSigner are gated on msg.sender being linkdropMaster or owner (the factory), so the master keeps that power after its account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS.
- Ruled out: a closed path: paused() is false at the block and the master, which has never sent a transaction, is presumed live.
- Ruled out: the receiver signature: it is compared with the link id, a per-link key, not a stored signer.

### Questions

- Which ERC-20 or ERC-721 tokens has this campaign received, and what does it hold at block 26,438,999? Only its ETH balance (zero) was read, so whose value it holds is left open.
- Which keys besides the master were added as signers? The signer list is a mapping that only AddSigner logs enumerate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
