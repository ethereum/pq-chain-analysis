---
id: projectflute-16adf760-rotate-signer-before-migrating
format: 2
title: Signed mint trusts an owner key that must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Mint access is checked with ecrecover against the owner; a replaceable owner can be rotated first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16adf76031a3ba3b4e84d17ad4ce6c3a0fb28b7a'
  name: ProjectFlute
  code: verified
  code_url: https://etherscan.io/address/0x16adf76031a3ba3b4e84d17ad4ce6c3a0fb28b7a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0a5c4e9473f22a9fd6439c73a50f637e7ac5c38d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Hand ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x16adf76031a3ba3b4e84d17ad4ce6c3a0fb28b7a'
  file: ProjectFlute.sol
  line: 13
  has: contract ProjectFlute is
  says: the contract is named ProjectFlute
  for:
  - name
- id: mintguard
  source: '0x16adf76031a3ba3b4e84d17ad4ce6c3a0fb28b7a'
  file: ProjectFlute.sol
  line: 45
  has: onlyValidAccess(_v,_r,_s, _tokenId)
  says: mint requires the access signature
  for:
  - what
- id: ecdsa
  source: '0x16adf76031a3ba3b4e84d17ad4ce6c3a0fb28b7a'
  file: Whitelist.sol
  line: 38
  has: return owner == ecrecover(
  says: the access check compares the owner with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x16adf76031a3ba3b4e84d17ad4ce6c3a0fb28b7a'
  file: https://github.com/nibbstack/erc721/src/contracts/ownership/ownable.sol
  lines:
  - 54
  - 63
  has: owner = _newOwner;
  says: transferOwnership sets a new owner and only the owner can call it
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x16adf76031a3ba3b4e84d17ad4ce6c3a0fb28b7a'
  fn: owner()(address)
  is: '0x0a5c4e9473F22a9fd6439C73A50F637e7Ac5C38D'
  says: the current owner
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x0a5c4e9473f22a9fd6439c73a50f637e7ac5c38d'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: ownernonce
  nonce: '0x0a5c4e9473f22a9fd6439c73a50f637e7ac5c38d'
  is: 1108
  says: the owner account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x16adf760, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that only
    the owner can replace; the signer''s account state and the live/dormant state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (ProjectFlute.sol:45) needs onlyValidAccess, which returns owner == ecrecover(...) (Whitelist.sol:38) with no ERC-1271 branch; transferOwnership is onlyOwner; owner is an empty-code EOA"
  claims: "2d56725c1b34e0368f4828f04f162392c748ab0e95bc6e6233d47ed6ec0d7a2b"
related: []
---

## What happens

Minting needs a signature that recovers to the stored owner, checked with ecrecover and no ERC-1271 branch. If the owner's account takes real code, its signatures stop recovering and minting stops; the owner can pass ownership to another key first.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x16adf76031a3ba3b4e84d17ad4ce6c3a0fb28b7a#code) compares the owner with the ecrecover result.

## Reviewer notes

### Mechanism

mintguard shows mint runs the access modifier; ecdsa shows it returns owner == ecrecover(...); setter shows transferOwnership changes owner, guarded by onlyOwner; owner shows who owns it; ownercode and ownernonce show the owner account has no code and has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: ecdsa shows the only comparison is owner == ecrecover(...).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
