---
id: contract-dfd96154-fixed-signer
format: 2
title: Presale purchase stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases need the slot-13 signer's signature; if that account takes real code, recovery fails and
  purchases revert.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  code: bytecode
  code_url: https://etherscan.io/address/0xdfd961547e64a68ad6bfa140435238b629f82958#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc1949c977e00cbf13508b6e681b41d83561a75f4'
value:
  usd: 49
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new presale with a new signer, before the signer
  migrates.
evidence_level: bytecode
checks:
- id: code
  code: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  is: contract
  bytes: 10863
  says: the presale is 10,863 bytes of code
  for:
  - notes
- id: purchase-sel
  bytecode: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  has: 63510d767a14
  says: the dispatcher carries purchase 0x510d767a
  for:
  - evidence-1
  - justification
  - what
- id: slot-read
  bytecode: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  has: 600d60009054906101000a900473
  says: the purchase path reads the signer from slot 13
  for:
  - evidence-1
  - justification
  - what
- id: helper-const
  bytecode: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  has: 7396c49bdf64923c1e2e12630fa9bbbaaf70849213
  says: the presale embeds helper 0x96c49bdf
  for:
  - evidence-1
  - what
- id: helper-sel
  bytecode: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  has: '6301751998'
  says: the presale calls verifySignature(address,bytes32,bytes) 0x01751998
  for:
  - evidence-1
  - justification
  - what
- id: helper-code
  code: '0x96c49bdf64923c1e2e12630fa9bbbaaf70849213'
  is: contract
  bytes: 1893
  says: the helper is 1,893 bytes of code
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0x96c49bdf64923c1e2e12630fa9bbbaaf70849213'
  has: 6020604051602081039080840390855afa15
  says: the helper calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  slot: '0xd'
  is: '0x0000000000000000000000003e183755588189801575461d3fd503b93b17b990'
  says: slot 13 holds signer 0x3e183755
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x3e183755588189801575461d3fd503b93b17b990'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
- id: owner-getter
  call: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  fn: owner()(address)
  is: '0xc1949c977e00cbf13508b6e681b41d83561a75f4'
  says: owner() is 0xc1949c97
  for:
  - evidence-2
  - whose
- id: owner-nonce
  nonce: '0xc1949c977e00cbf13508b6e681b41d83561a75f4'
  min: 1
  says: the owner account is live
  for:
  - notes
- id: no-setter
  selector: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  fn: setSigner(address)
  absent: true
  says: the presale has no setSigner function
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the presale has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  fn: upgradeTo(address)
  absent: true
  says: the presale has no upgradeTo function
  for:
  - upgradeable
- id: withdraw-sel
  bytecode: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  has: 6368742da614
  says: the presale carries withdrawFunds(address) 0x68742da6
  for:
  - evidence-2
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdfd961547e64a68ad6bfa140435238b629f82958'
  is: '27000000000000000'
  says: the presale holds 0.027 ETH
  for:
  - evidence-2
  - whose
- id: slot8
  storage: '0xdfd961547e64a68ad6bfa140435238b629f82958'
  slot: '0x8'
  is: '0x1'
  says: slot 8 is 1 at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dfd96154, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified presale contract 0xdfd96154 (10,863 bytes). owner() is 0xc1949c97 (EOA, nonce 17); slot
    13 holds signer 0x3e183755 (EOA, nonce 0, no code); slot 8 is 1 and the contract holds 0.027 ETH (9, sale proceeds).
    Selector 0x510d767a is in the dispatcher; the code reads slot 13, embeds helper 0x96c49bdf and delegatecalls
    verifySignature(address,bytes32,bytes) 0x01751998. The helper (1,893 bytes) calls ecrecover; no setSigner, upgradeTo
    or ERC-1271 selector exists; withdrawFunds 0x68742da6 is present. PQ-17 INFORMATIONAL migration notice, unfixed:
    third-party: buyers submit the signature, the signer is fixed in slot 13 with no setter, and buyers cannot make
    it vouch. Impact liveness: purchases revert. Refuter r-dfd96154 agreed with no objection; no correction. Draft
    written by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm slot-13 signer, purchase selector, helper ecrecover, 0.027 ETH operator proceeds, no setter/ERC-1271; PQ-17 third-party fits."
  claims: "2f762b6ef1c7856641d524e54ba82a81f9b3791c50e07b9dc8b261cf717cc9e5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the helper recovers the address and the presale compares it with slot 13; no setter or upgrade; the live owner can take the money out; the balance is as stated."
  claims: "c83e77dff54d0e26215a5f14acd4305357d607e60ac8ddf011e06cde8f96191f"
related: []
---

## What happens

This presale's purchase 0x510d767a delegatecalls helper 0x96c49bdf, which recovers the signature with ecrecover and compares it with slot-13 signer 0x3e183755. If that signer takes real code, recovery returns nothing and purchases revert; buyers submit the signature and cannot make the signer vouch.

## Evidence

- [The presale](https://etherscan.io/address/0xdfd961547e64a68ad6bfa140435238b629f82958#code) carries purchase 0x510d767a, reads slot 13 and delegatecalls helper 0x96c49bdf's verifySignature; the helper calls ecrecover.
- [The presale](https://etherscan.io/address/0xdfd961547e64a68ad6bfa140435238b629f82958#code) holds 0.027 ETH of sale proceeds; signer 0x3e183755 has no code and no setter or ERC-1271 path exists.

## Reviewer notes

### Mechanism

The presale contract 0xdfd96154 is 10,863 bytes. owner() returns 0xc1949c97 (EOA, nonce 17); slot 13 holds signer 0x3e183755 (EOA, nonce 0, no code); slot 8 is 1 and the contract holds 0.027 ETH. Selector 0x510d767a is in the dispatcher; the code reads slot 13 (600d60009054906101000a900473), pushes helper 0x96c49bdf with selector 0x01751998 verifySignature(address,bytes32,bytes) and delegatecalls it. The helper (1,893 bytes) calls the ecrecover precompile at 0x1e9. No setSigner, upgradeTo or ERC-1271 selector exists; withdrawFunds 0x68742da6 is present.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector exists and the helper calls ecrecover directly.
- Ruled out: A signer setter or upgrade: slot 13 is read only by the purchase paths and no setSigner or upgradeTo selector exists.
- Ruled out: A closed path: slot 8 is 1, the purchase selector is in the dispatcher and the contract holds 0.027 ETH.
- Ruled out: Locked funds: the presale holds sale proceeds and withdrawFunds 0x68742da6 is present.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
