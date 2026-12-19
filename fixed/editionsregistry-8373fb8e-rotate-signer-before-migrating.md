---
id: editionsregistry-8373fb8e-rotate-signer-before-migrating
format: 2
title: Wallkanda edition minting stops if its operator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting works until an operator account takes real code; the owner can add a new operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f'
  name: EditionsRegistry
  project: wallkanda
  code: verified
  code_url: https://etherscan.io/address/0x331d1793b29866659ef9ab6635028c176c58ce06#code
  proxy_of: '0x331d1793b29866659ef9ab6635028c176c58ce06'
  copies: 1
  upgradeable: 'yes'
  admin: '0x365b8b94ee9d0eaed888a7d40294525b425ea36a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new operator key with addOperators and remove the old one before an operator account moves to real
  code.
evidence_level: source
checks:
- id: mint-sig
  source: '0x331d1793b29866659ef9ab6635028c176c58ce06'
  file: contracts/EditionsRegistry.sol
  lines:
  - 104
  - 105
  has: requireOperatorSignature(message, v, r, s);
  says: mint requires an operator signature over the sender and data
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x331d1793b29866659ef9ab6635028c176c58ce06'
  file: contracts/Access/OwnerOperatorControlWithSignature.sol
  line: 16
  has: require(isOperator(recoverSigner(message, v, r, s)), 'Wrong Signature');
  says: the recovered address must be a stored operator
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x331d1793b29866659ef9ab6635028c176c58ce06'
  file: contracts/Access/OwnerOperatorControlWithSignature.sol
  lines:
  - 30
  - 39
  has: ecrecover(
  says: recoverSigner uses ecrecover on the signed-message hash
  for:
  - evidence-1
  - what
- id: add
  source: '0x331d1793b29866659ef9ab6635028c176c58ce06'
  file: contracts/Access/OwnableOperatorControl.sol
  lines:
  - 24
  - 28
  has: function addOperators(address[] calldata operators) external onlyOwner {
  says: the owner can add operators
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x331d1793b29866659ef9ab6635028c176c58ce06'
  file: contracts/Access/OwnableOperatorControl.sol
  lines:
  - 30
  - 34
  has: _operators[operators[i]] = false;
  says: the owner can remove operators
  for:
  - action
  - evidence-2
- id: owner
  call: '0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f'
  fn: owner()(address)
  is: '0x7c2fd19ae183407230f929794ce4d50ce6569b0c'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x7c2fd19ae183407230f929794ce4d50ce6569b0c'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x7c2fd19ae183407230f929794ce4d50ce6569b0c'
  min: 63
  says: the owner key has sent transactions
  for:
  - notes
- id: paused
  call: '0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: minted
  call: '0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f'
  fn: currentId()(uint256)
  is: 53
  says: 53 editions have been created
  for:
  - what
- id: minted-earlier
  call: '0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f'
  fn: currentId()(uint256)
  is: 53
  at: 24000000
  says: the count was already 53 at block 24,000,000
  for:
  - notes
- id: owner-not-op
  call: '0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f'
  fn: isOperator(address)(bool)
  args:
  - '0x7c2fd19ae183407230f929794ce4d50ce6569b0c'
  is: false
  says: the owner key is not itself an operator
  for:
  - notes
- id: team
  call: '0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f'
  fn: contractURI()(string)
  is: https://raw.githubusercontent.com/stendhal-labs/wallkanda-contracts/main/contracts-metadata/mainnet.json
  says: the contract's own metadata link names the Wallkanda contracts
  for:
  - project
- id: minted-before
  call: '0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f'
  fn: currentId()(uint256)
  is: 52
  at: 14995633
  says: 52 editions before block 14,995,634
  for:
  - what
- id: minted-since
  call: '0x8373fb8e59e63e26175279e8c27ed89aa8c5eb7f'
  fn: currentId()(uint256)
  is: 53
  at: 14995634
  says: the 53rd and last edition was created at block 14,995,634 (2022-06-20); it is still 53 at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8373fb8e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice: operator signs mints; owner (live key) can swap operators; refuter
    agreed after dormancy line added'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ecrecover of a stored operator (OwnerOperatorControlWithSignature.sol:16, 30-39) with no ERC-1271 path; owner EOA can rotate operators; not paused at block"
  claims: "7e57cbd788ea615ada2a53ddc9cea0c2a3259c0c3c3ef7d8c79140302f954752"
related: []
---

## What happens

This NFT editions contract mints a new edition when an operator key has signed the user's address and data, checked with ECDSA. If an operator account moves to real code, the mints it signs fail; an EIP-7702 delegation keeps working. Minting is not paused; no edition has been minted since June 2022.

## Evidence

- [requireOperatorSignature](https://etherscan.io/address/0x331d1793b29866659ef9ab6635028c176c58ce06#code) accepts a mint when the address ecrecover returns is a stored operator.
- [addOperators and removeOperators](https://etherscan.io/address/0x331d1793b29866659ef9ab6635028c176c58ce06#code) let the owner, a key without code, change the operators.

## Reviewer notes

### Mechanism

The proxy runs EditionsRegistry. mint (EditionsRegistry.sol lines 95-124) builds keccak256(abi.encode(msg.sender, data)) and calls requireOperatorSignature (OwnerOperatorControlWithSignature.sol line 16), which requires isOperator of the address recoverSigner returns; recoverSigner calls ecrecover on the eth_sign hash (line 31). There is no ERC-1271 branch. Operators are a mapping set by addOperators and cleared by removeOperators (OwnableOperatorControl.sol lines 24-34), both onlyOwner. At the block the owner is 0x7c2fd19ae183407230f929794ce4d50ce6569b0c, an account with no code and nonce 63, which also owns the proxy admin. The contract is not paused and currentId is 53, the same as at block 24,000,000, so no edition was minted through mint in that span.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: requireOperatorSignature and recoverSigner have none (OwnerOperatorControlWithSignature.sol lines 16-31).
- Ruled out: a rated break at activation: the recovery is a plain ecrecover with all gas forwarded, no fixed gas amount; no replay is listed for this row.
- Ruled out: a direct path for users: the owner's safeMintBatchForArtistsAndTransfer mints without a signature but is owner-only and one use per upgrade (EditionsRegistry.sol lines 185-192); users have no unsigned mint.
- Ruled out: who holds the operator keys: they are set through OperatorAdded events, which this review cannot list; the owner key is not an operator at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
