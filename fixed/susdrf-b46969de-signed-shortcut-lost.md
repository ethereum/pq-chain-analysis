---
id: susdrf-b46969de-signed-shortcut-lost
format: 2
title: sUSDrf holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb46969de22e8046009cc98584ed1e7b77cd35ca8'
  name: sUSDrf
  code: bytecode
  code_url: https://etherscan.io/address/0xb46969de22e8046009cc98584ed1e7b77cd35ca8#code
  proxy_of: '0x9a9a2efe1f04e548967b55947ccbb4dc5328da28'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: bytecode
checks:
- id: code-here
  code: '0xb46969de22e8046009cc98584ed1e7b77cd35ca8'
  is: contract
  bytes: 170
  says: the address runs a 170-byte proxy
  for:
  - notes
- id: impl-slot
  storage: '0xb46969de22e8046009cc98584ed1e7b77cd35ca8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x9a9a2efe1f04e548967b55947ccbb4dc5328da28'
  says: the EIP-1967 slot holds the sUSDrf implementation
  for:
  - what
- id: permit-fn
  selector: '0x9a9a2efe1f04e548967b55947ccbb4dc5328da28'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0x9a9a2efe1f04e548967b55947ccbb4dc5328da28'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - what
- id: permit-ok
  call: '0xb46969de22e8046009cc98584ed1e7b77cd35ca8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x39374c15C57d3A05aE6226F8DF76274bD1dfC436'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 4000000000
  - 27
  - '0x809212807ade865cad39e6abb69bdb9dc6c0493e6ff2f353fe91c3b4b142bfe7'
  - '0x4952a4423aa83dfef22b0000a855015c480f107221ecd5104b537f8b64432051'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0xb46969de22e8046009cc98584ed1e7b77cd35ca8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 4000000000
  - 27
  - '0x809212807ade865cad39e6abb69bdb9dc6c0493e6ff2f353fe91c3b4b142bfe7'
  - '0x4952a4423aa83dfef22b0000a855015c480f107221ecd5104b537f8b64432051'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4b800e46'
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xb46969de22e8046009cc98584ed1e7b77cd35ca8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9a9a2efe1f04e548967b55947ccbb4dc5328da28'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9a9a2efe1f04e548967b55947ccbb4dc5328da28'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: gas-forwarded
  bytecode: '0x9a9a2efe1f04e548967b55947ccbb4dc5328da28'
  has: 5afa
  says: the recovery call forwards all gas (GAS then STATICCALL)
  for:
  - notes
- id: name-call
  call: '0xb46969de22e8046009cc98584ed1e7b77cd35ca8'
  fn: name()(string)
  is: sUSDrf
  says: the token's on-chain name() is sUSDrf
  for:
  - name
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb46969de22e8046009cc98584ed1e7b77cd35ca8'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - notes
- id: supply
  call: '0xb46969de22e8046009cc98584ed1e7b77cd35ca8'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b46969de, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence_level: source is wrong for a card whose code that runs has no verified source anywhere
    and whose checks are all bytecode or calls; it should be evidence_level: bytecode, which under the study lead''s
    rule for unverified code also keeps the card a candidate until this review confirms it. (the card was edited
    after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The sUSDrf proxy delegates to an unverified implementation with an EIP-2612 permit and a direct approve:
    a fresh permit is accepted from a third party and the same signature naming another owner reverts 0x4b800e46;
    approve writes the caller''s own allowance and returned true; the recovery forwards all gas, neither ERC-1271
    selector is present, the name is sUSDrf and the supply is zero. PQ-19, INFORMATIONAL: a holder whose account
    takes real code loses permit, approve keeps working. Correction from the refuter: the implementation is unverified,
    so the evidence level is bytecode (the card stays a candidate).'
- who: "reader-91"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy 0xb46969de delegates to the sUSDrf implementation: a fresh permit is accepted from a third party and the same one naming another owner reverts ERC2612InvalidSigner, approve returns true with no signature, neither ERC-1271 selector is present, the recovery forwards all gas, name() is sUSDrf and totalSupply() is 0. The implementation is unverified, so the evidence level is bytecode and the card is a candidate. PQ-19 INFORMATIONAL with approve as the live alternative."
  claims: "cf26d6741ee7cc45c9c0df01c1a05fe85bc6ab5974b980dc8357e51107cc033c"
related: []
---

## What happens

The proxy's implementation has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted from a third party; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working. The supply is zero at this block.

## Evidence

- [permit](https://etherscan.io/address/0xb46969de22e8046009cc98584ed1e7b77cd35ca8#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0xb46969de22e8046009cc98584ed1e7b77cd35ca8#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 170-byte proxy whose EIP-1967 slot holds the sUSDrf implementation 0x9a9a2efe..., which runs here. The permit recovers the signer with the precompile and requires it to equal the owner named in the call before writing the allowance; approve writes the caller's own allowance. A fresh permit was accepted from a third party and the same signature naming another owner reverted 0x4b800e46. The implementation holds no ERC-1271 selector and the recovery forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signature another contract checks: permit recovers and writes the allowance in the same call.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the implementation.
- Ruled out: A stored signer compared with the recovered address: the comparison is with the owner argument.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
