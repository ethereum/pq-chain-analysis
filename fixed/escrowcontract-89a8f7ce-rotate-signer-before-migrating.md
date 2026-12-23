---
id: escrowcontract-89a8f7ce-rotate-signer-before-migrating
format: 2
title: Escrow deal signer must add a new key before moving its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the deal signer's account takes real code; the owner can add another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  name: EscrowContract
  code: verified
  code_url: https://etherscan.io/address/0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f5f09ae2a1c64d3f8f0b089bd1e3ff034092498'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new deal signer with setSigner before the owner's account, the current signer, moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  file: EscrowContract.sol
  line: 1106
  has: return ECDSA.recover(digest, deal.signature);
  says: the deal signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  file: EscrowContract.sol
  line: 950
  has: require(hasRole(SIGNER_ROLE, signer)
  says: buyerDeposit requires the recovered address to hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  file: EscrowContract.sol
  lines:
  - 928
  - 930
  has: _setupRole(SIGNER_ROLE, _signer);
  says: setSigner, owner-only, grants the signer role to a new address
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  file: EscrowContract.sol
  line: 909
  has: require(msg.sender == owner, "Must be owner");
  says: onlyOwner checks the caller against the stored owner
  for:
  - action
  - evidence-2
- id: owner
  call: '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  fn: owner()(address)
  is: '0x4f5f09ae2a1c64d3f8f0b089bd1e3ff034092498'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x4f5f09ae2a1c64d3f8f0b089bd1e3ff034092498'
  is: empty
  says: the owner is an account without code at the block
  for:
  - notes
- id: owner-signer
  call: '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x4f5f09ae2a1c64d3f8f0b089bd1e3ff034092498'
  is: true
  says: the owner holds the signer role
  for:
  - action
  - what
- id: no-deals
  call: '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  fn: getDealHashes()(bytes32[])
  is: []
  says: no deal has ever been opened
  for:
  - what
- id: token
  storage: '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  slot: '0x1'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the escrow token is set to USDC
  for:
  - what
- id: usdc-zero
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  is: 0
  says: the escrow holds no USDC
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d'
  is: 0
  says: the escrow holds no ETH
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
- who: r-89a8f7ce, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: EscrowContract buyerDeposit checks the deal signature with plain ECDSA (line
    1106) against SIGNER_ROLE (line 950), no ERC-1271; the signer is the owner (no code, 11 txs), who can add a
    new signer with setSigner. No deal opened; holds no USDC or ETH. Refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyerDeposit requires an ECDSA-recovered SIGNER_ROLE holder (lines 950, 1106), held by the EOA owner; owner-only setSigner (928-930) can add a signer first"
  claims: "cde6c23b1c6d5df57c06516d109cc4f91749bc4c99534bf75d3a8a56816c7d0a"
related: []
---

## What happens

This escrow opens a deal only when the buyer brings a deal signed with ECDSA by an account holding the signer role; the owner holds it. If that account takes real code its signatures stop counting; an EIP-7702 delegation keeps working. No deal was opened; it holds no USDC or ETH.

## Evidence

- [buyerDeposit](https://etherscan.io/address/0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d#code) recovers the deal signature with ECDSA and requires the signer role.
- [setSigner](https://etherscan.io/address/0x89a8f7cee624d3b03ef9eebc041f448d2c09d85d#code) lets the owner grant the signer role to another address.

## Reviewer notes

### Mechanism

buyerDeposit (line 947) calls _verify, which hashes the deal with EIP-712 and returns ECDSA.recover(digest, deal.signature) (line 1106); line 950 requires the recovered address to hold SIGNER_ROLE, then the buyer's tokens are pulled with transferFrom (line 953). The constructor gave SIGNER_ROLE to the deployer and made it owner (lines 916-917). At the block the owner is the EOA 0x4f5f09ae2a1c64d3f8f0b089bd1e3ff034092498 (no code) and holds SIGNER_ROLE. setSigner (lines 928-930, onlyOwner, line 909) grants SIGNER_ROLE to any address; it does not revoke. The owner's own setSigner call is a direct call, so it still works after the owner's account takes real code. The token slot (slot 1) points to USDC; the contract holds 0 USDC and 0 ETH and getDealHashes is empty.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verify uses only ECDSA.recover (line 1106) and buyerDeposit has no other check (line 950).
- Ruled out: a direct path without the signature: buyerDeposit is the only function that creates a deal, and it always recovers the signature.
- Ruled out: something that breaks with nobody migrating: the recovery goes through the ecrecover precompile with all gas forwarded (line 651), no fixed gas amount.
- Ruled out: a rechecked signature: the signature is checked once when the buyer deposits; later steps (seller deposit, claims, arbitration) check no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
