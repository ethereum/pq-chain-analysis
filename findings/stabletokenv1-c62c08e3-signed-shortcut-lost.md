---
id: stabletokenv1-c62c08e3-signed-shortcut-lost
format: 2
title: Permit of a paused token fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for owners whose accounts take real code; approve by the owner still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc62c08e33040fd2aca62f8c255258b3a4bf66222'
  name: StableTokenV1
  code: verified
  code_url: https://etherscan.io/address/0x427074950c5ddbdb3cb8c6170e370c365201b178#code
  proxy_of: '0x427074950c5ddbdb3cb8c6170e370c365201b178'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve from the account before it takes real code, instead of signing a permit.
evidence_level: source
checks:
- id: permitsrc
  source: '0x427074950c5ddbdb3cb8c6170e370c365201b178'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {
  says: permit recovers with ECDSA and compares with the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitok
  call: '0xc62c08e33040fd2aca62f8c255258b3a4bf66222'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7BdB423052537bcb56F2a09F879AF3cCC6507371'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 4102444800
  - 28
  - '0x749f0ff2a1c442a5242fec037333d3a8ae188f39b4a9ca3d874379ddd56a8ba7'
  - '0x03ec8f3e3b38a0f854f7b8965502e44f7a5fecb84da7b5f153138ab6ee1b8430'
  is: []
  says: a permit signed by the owner key passes
  for:
  - what
- id: permitstub
  call: '0xc62c08e33040fd2aca62f8c255258b3a4bf66222'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0de1'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 4102444800
  - 28
  - '0x749f0ff2a1c442a5242fec037333d3a8ae188f39b4a9ca3d874379ddd56a8ba7'
  - '0x03ec8f3e3b38a0f854f7b8965502e44f7a5fecb84da7b5f153138ab6ee1b8430'
  reverts_with: '0x4b800e46'
  override:
    '0x00000000000000000000000000000000000c0de1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same signature for an owner with a stub answering ERC-1271 reverts as an invalid signer
  for:
  - evidence-2
  - justification
  - what
- id: stub1271
  call: '0x00000000000000000000000000000000000c0de1'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  is: '0x1626ba7e'
  override:
    '0x00000000000000000000000000000000000c0de1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub answers the ERC-1271 magic value
  for:
  - evidence-2
- id: approve
  call: '0xc62c08e33040fd2aca62f8c255258b3a4bf66222'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x7BdB423052537bcb56F2a09F879AF3cCC6507371'
  is: true
  says: approve from the owner works
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xc62c08e33040fd2aca62f8c255258b3a4bf66222'
  fn: paused()(bool)
  is: true
  says: the token is paused
  for:
  - what
- id: supply
  call: '0xc62c08e33040fd2aca62f8c255258b3a4bf66222'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c62c08e3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: ''so it is dormant'' omits that PAUSER/MINTER roles could restart; wording only'
- who: reader-84, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the proxy''s permit is ECDSA-only (an ERC-1271 stub
    is refused); dormant as read (paused, supply 0); a direct approve works.'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and compares with owner (ERC20PermitUpgradeable.sol:64-66); ERC-1271 stub owner reverts 0x4b800e46, approve works; paused and totalSupply 0 stated as dormant."
  claims: "810340c8ddabae2c042dd197837c3b4f9803ef23a1d41d920d390e4f5307ad1e"
related: []
---

## What happens

Permit recovers the signer with plain ECDSA and compares it with the owner; it never asks the owner account. An owner whose account takes real code is not accepted by permit, while approve from that account still works. The token is paused and has no supply, so it is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x427074950c5ddbdb3cb8c6170e370c365201b178#code) recovers the signer with ECDSA and reverts if it is not the owner.
- A permit for an owner with a stub that answers the ERC-1271 magic value [reverts](https://etherscan.io/address/0xc62c08e33040fd2aca62f8c255258b3a4bf66222#readProxyContract).

## Reviewer notes

### Mechanism

permitsrc: permit recovers with ECDSA.recover and reverts unless the result is the owner. permitok: a valid owner signature passes. permitstub: the same signature for an owner address that holds a stub answering the ERC-1271 magic value (stub1271) reverts, so no ERC-1271 branch exists. approve: approve from an owner works. paused and supply: dormant state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: permitstub shows none.
- Ruled out: Direct path: approve shows approve works.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
