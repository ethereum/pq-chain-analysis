---
id: accesstoken-82c4b40b-signed-shortcut-lost
format: 2
title: Hinkal access token owner loses signed approvals if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner still adds tokens by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82c4b40bfb0ed6af3675adf3fba655f01c132d33'
  name: AccessToken
  project: hinkal
  code: verified
  code_url: https://etherscan.io/address/0x82c4b40bfb0ed6af3675adf3fba655f01c132d33#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2212d2033f3bf0fdb9f11fa13fe6a260aa76d5d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner account takes real code, add access tokens with approveTokens or hand ownership to a new
  signing key.
evidence_level: source
checks:
- id: recover
  source: '0x82c4b40bfb0ed6af3675adf3fba655f01c132d33'
  file: contracts/Signer.sol
  lines:
  - 43
  - 48
  has: ECDSA.tryRecover(
  says: the signature is recovered with ECDSA over (v, r, s)
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x82c4b40bfb0ed6af3675adf3fba655f01c132d33'
  file: contracts/AccessToken/AccessToken.sol
  lines:
  - 98
  - 106
  has: signer == owner()
  says: addToken requires the recovered address to equal the owner, then inserts the access token
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x82c4b40bfb0ed6af3675adf3fba655f01c132d33'
  file: contracts/AccessToken/AccessToken.sol
  lines:
  - 183
  - 192
  has: function approveTokens(
  says: the owner inserts access tokens directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x82c4b40bfb0ed6af3675adf3fba655f01c132d33'
  file: '@openzeppelin/contracts/access/Ownable2Step.sol'
  lines:
  - 35
  - 38
  has: function transferOwnership(address newOwner) public virtual override onlyOwner {
  says: the owner can hand ownership to a new account
  for:
  - action
- id: owner
  call: '0x82c4b40bfb0ed6af3675adf3fba655f01c132d33'
  fn: owner()(address)
  is: '0xc2212d2033f3bf0fdb9f11fa13fe6a260aa76d5d'
  says: the owner whose signature addToken requires
  for:
  - action
  - what
- id: owner-code
  code: '0xc2212d2033f3bf0fdb9f11fa13fe6a260aa76d5d'
  is: delegation
  says: the owner account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: owner-nonce
  nonce: '0xc2212d2033f3bf0fdb9f11fa13fe6a260aa76d5d'
  min: 739
  says: the owner account is live and has sent transactions
  for:
  - what
- id: storage-link
  call: '0x92a60b638618e472e1474ff60871a9fb09827bc4'
  fn: accessTokenContract()(address)
  is: '0x82c4b40bfb0ed6af3675adf3fba655f01c132d33'
  says: the access token storage names this address as its access token contract
  for:
  - what
- id: no-1271
  selector: '0x82c4b40bfb0ed6af3675adf3fba655f01c132d33'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x82c4b40bfb0ed6af3675adf3fba655f01c132d33'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
- id: team
  source: '0x82c4b40bfb0ed6af3675adf3fba655f01c132d33'
  file: contracts/OwnerHinkal.sol
  line: 6
  has: contract OwnerHinkal is Ownable2Step {
  says: the verified source names Hinkal as the owner of this contract's code
  for:
  - project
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
- who: r-82c4b40b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-19: Hinkal AccessToken accepts an addToken signature only if ECDSA recovers
    to owner() (no ERC-1271); the owner can add tokens directly with approveTokens, so a migration loses only the
    signed shortcut. Owner is a live EOA with an EIP-7702 delegation. Refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: internalAddToken (AccessToken.sol:98-102) requires ECDSA signer == owner(); onlyOwner approveTokens (183-192) does the same insert directly; storage link and owner delegation read at block"
  claims: "3f0bc226c442adc9caccffd5adeed0c63e2263c2ba522ae1f88d85a89caf081e"
related: []
---

## What happens

Hinkal's AccessToken lets a user add an access token with a signature that ECDSA must recover to the owner. If the owner's account takes real code, those signatures stop counting; the owner can still add tokens directly. The owner today holds an EIP-7702 delegation, which keeps working.

## Evidence

- [addToken](https://etherscan.io/address/0x82c4b40bfb0ed6af3675adf3fba655f01c132d33#code) recovers the signer with ECDSA and requires it to equal owner().
- [approveTokens](https://etherscan.io/address/0x82c4b40bfb0ed6af3675adf3fba655f01c132d33#code) lets the owner add access tokens directly, with no signature.

## Reviewer notes

### Mechanism

addToken (AccessToken.sol, lines 76-111) checks the blacklist and the nonce in the storage contract, builds an eth_sign hash of (accessKey, chainid, this, nonce, ethereumAddress), recovers it with ECDSA.tryRecover over (v, r, s) (Signer.sol, lines 39-55) and requires the result to equal owner() (lines 98-102), then inserts the access token. There is no ERC-1271 branch. approveTokens (lines 183-192) is onlyOwner and inserts access tokens directly. The owner is an Ownable2Step owner (transferOwnership, acceptOwnership); renounceOwnership reverts. The storage contract 0x92a6...7bc4 names this address its accessTokenContract at the block, so the path is live. The owner 0xc221...6d5d has sent 739 transactions and holds an EIP-7702 delegation indicator, which still recovers under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-17 (rotate the signer): the key holder is the owner, who can do the same act, inserting an access token, by approveTokens without a signature, so the choosing rules make this a signed shortcut.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the runtime code.
- Ruled out: A gas amount fixed in code: recovery goes through OpenZeppelin ECDSA.tryRecover, which calls ecrecover with all gas.
- Ruled out: A closed path: the storage contract's accessTokenContract() is this address at the block, and the owner is a live account with 739 transactions.
- Ruled out: A signature another party holds and relies on later: the signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
