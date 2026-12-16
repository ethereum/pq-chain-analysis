---
id: governance-0ba593c1-entry-by-own-signature-only
format: 2
title: Creator registration works only with the creator's own ECDSA signature
status: confirmed
severity: INFORMATIONAL
justification: Registration needs the creator's own signature; a creator account that takes real code cannot give
  one.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ba593c1044872847862ebe46334ea6012cc8960'
  name: Governance
  code: verified
  code_url: https://etherscan.io/address/0x9afea808ba97b1eea981dee729d1e6acd6fe2977#code
  proxy_of: '0x9afea808ba97b1eea981dee729d1e6acd6fe2977'
  copies: 5
  family: 1103250f252da532fd0ffdf7983236c6
  upgradeable: 'yes'
  admin: '0xa7813e1c2ae7f24cfc8fdb3ae1639ef64a28c05b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register the creator's factory before moving the creator's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x9afea808ba97b1eea981dee729d1e6acd6fe2977'
  file: cache/solpp-generated-contracts/Governance.sol
  line: 15
  has: contract Governance is Config
  says: the contract is named Governance
  for:
  - name
- id: impl
  storage: '0x0ba593c1044872847862ebe46334ea6012cc8960'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x9afea808ba97b1eea981dee729d1e6acd6fe2977'
  says: the EIP-1967 implementation slot names the code address
  for:
  - proxy_of
- id: adm
  storage: '0x0ba593c1044872847862ebe46334ea6012cc8960'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xa7813e1c2ae7f24cfc8fdb3ae1639ef64a28c05b'
  says: the EIP-1967 admin slot names the admin
  for:
  - admin
  - upgradeable
- id: fn
  source: '0x9afea808ba97b1eea981dee729d1e6acd6fe2977'
  file: cache/solpp-generated-contracts/Governance.sol
  line: 189
  has: function registerNFTFactoryCreator(
  says: the registration function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9afea808ba97b1eea981dee729d1e6acd6fe2977'
  file: cache/solpp-generated-contracts/Governance.sol
  line: 197
  has: address recoveredAddress = Utils.recoverAddressFromEthSignature(_signature, messageHash);
  says: the signature is recovered
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x9afea808ba97b1eea981dee729d1e6acd6fe2977'
  file: cache/solpp-generated-contracts/Utils.sol
  line: 47
  has: ecrecover(_messageHash, signV, signR, signS)
  says: the recovery is ecrecover
  for:
  - notes
- id: own
  call: '0x0ba593c1044872847862ebe46334ea6012cc8960'
  data: '0xc4dcb92c000000000000000000000000000000000000000000000000000000000000000700000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041eb7877f2db2748c7af6551737e0d8774910b41069ef0e51c6f20e1be37b5d32c576fc2dc0da6aedb9c2802574ef4648d86ffaa57effb087636d0d5d33af136521c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xfafafafafafafafafafafafafafafafafafafafa'
  is: ''
  says: a throwaway key's own signature registers it
  for:
  - action
  - justification
  - what
- id: other
  call: '0x0ba593c1044872847862ebe46334ea6012cc8960'
  data: '0xc4dcb92c000000000000000000000000000000000000000000000000000000000000000700000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004147d35a443ec3504e28df62ee0716cef635db74d040c6d1a37268cfd5c2cd5ccb0c2a09f86c45513ce44d8503053a4fb886a766c1e16fbbc3cc0e9c58d1874a231b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xfafafafafafafafafafafafafafafafafafafafa'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000027773'
  says: another key's signature is refused
  for:
  - justification
  - what
- id: stub
  call: '0x0ba593c1044872847862ebe46334ea6012cc8960'
  data: '0xc4dcb92c000000000000000000000000000000000000000000000000000000000000000700000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004147d35a443ec3504e28df62ee0716cef635db74d040c6d1a37268cfd5c2cd5ccb0c2a09f86c45513ce44d8503053a4fb886a766c1e16fbbc3cc0e9c58d1874a231b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xfafafafafafafafafafafafafafafafafafafafa'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000027773'
  says: the same refusal when the creator address holds ERC-1271-answering code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0x0ba593c1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: the entry recovers the signer with ECDSA and the ERC-1271 stub differential
    shows no ERC-1271 branch for a signer with code; refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerNFTFactoryCreator (Governance.sol:189-200) requires the ecrecover result to equal _creatorAddress (\"ws\"); own succeeds, other and the ERC-1271 stub revert with 0x7773"
  claims: "9ee67bb86d3d18ed6530518a747ad0f9a12fce430cd6c4ee4320e4e62532274e"
related: []
---

## What happens

registerNFTFactoryCreator records the caller as an NFT creator's factory only if the signature recovers to the creator's address. A creator whose account takes real code can no longer produce such a signature, and no ERC-1271 check runs.

## Evidence

- [registerNFTFactoryCreator](https://etherscan.io/address/0x9afea808ba97b1eea981dee729d1e6acd6fe2977#code) requires the recovered address to equal the creator.

## Reviewer notes

### Mechanism

fn and recover show the function requiring the recovered address to equal the creator; ecrec shows the recovery is ecrecover; own shows the creator's own signature is accepted and other shows another key's is refused; stub shows an owner address that holds code gains nothing.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: stub: the same refusal as other when the creator address holds code that answers the ERC-1271 magic value, so no ERC-1271 branch is asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
