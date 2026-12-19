---
id: deboxboundproxy-66f1d5c8-rotate-signer-before-migrating
format: 2
title: The mint signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: mint recovers with ECDSA and compares to _signOwner; the owner can replace that key with modifySignOwner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66f1d5c8dd7ed699f7267a4fa2ec2719cc89ca17'
  name: DeBoxBoundProxy
  code: verified
  code_url: https://etherscan.io/address/0x66f1d5c8dd7ed699f7267a4fa2ec2719cc89ca17#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf49493bfc9f6038556057f86dfba5ca83ee233e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call modifySignOwner (owner only) to replace the signer before its account takes real code.
evidence_level: source
checks:
- id: mint
  source: '0x66f1d5c8dd7ed699f7267a4fa2ec2719cc89ca17'
  file: guardians/debox_bound_proxy.sol
  lines:
  - 45
  - 51
  has: ECDSA.recover(message, signature) == _signOwner
  says: mint recovers the signature with ECDSA and compares it to _signOwner; the whole body
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x66f1d5c8dd7ed699f7267a4fa2ec2719cc89ca17'
  file: guardians/debox_bound_proxy.sol
  lines:
  - 26
  - 29
  has: function modifySignOwner(address owner) external onlyOwner
  says: modifySignOwner is owner-only and sets _signOwner
  for:
  - action
  - justification
- id: owner
  call: '0x66f1d5c8dd7ed699f7267a4fa2ec2719cc89ca17'
  fn: owner()(address)
  is: '0xdf49493bfc9f6038556057f86dfba5ca83ee233e'
  says: the owner at the block
  for:
  - action
  - justification
- id: signer
  call: '0x66f1d5c8dd7ed699f7267a4fa2ec2719cc89ca17'
  fn: _signOwner()(address)
  is: '0xa6146598e4d58a1ca49f98591f3a528fd4c695f9'
  says: the stored signer at the block
  for:
  - notes
- id: scode
  code: '0xa6146598e4d58a1ca49f98591f3a528fd4c695f9'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: snonce
  nonce: '0xa6146598e4d58a1ca49f98591f3a528fd4c695f9'
  is: 0
  says: the signer has sent no transactions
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
- who: r-0x66f1d5c8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: mint recovers with ECDSA and compares to _signOwner; the owner can replace
    that key with modifySignOwner.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (debox_bound_proxy.sol:45-51) only ECDSA.recover == _signOwner, no ERC-1271; modifySignOwner onlyOwner (26-29); signer read, no code, nonce 0"
  claims: "2ca371d0762e4f53ead57a9cb19fb04a3d4a799cca8f0d004efda0fb7b5d375f"
related: []
---

## What happens

mint recovers the signature with ECDSA and requires the result to equal _signOwner. A signer account that takes real code stops matching. The signer reads no code and no sent transactions.

## Evidence

- [mint](https://etherscan.io/address/0x66f1d5c8dd7ed699f7267a4fa2ec2719cc89ca17#code) recovers the signature with ECDSA and requires it to equal _signOwner.

## Reviewer notes

### Mechanism

mint (check mint) recovers the signature and compares it to _signOwner (check signer); modifySignOwner replaces it (check setter, guard onlyOwner); owner reads per check owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the whole body of mint is in check mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
