---
id: openwithdrawing-b9938d5f-rotate-signer-before-migrating
format: 2
title: Withdrawals stop if the owner moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code, and it can transfer ownership to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c'
  name: OpenWithdrawing
  code: verified
  code_url: https://etherscan.io/address/0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b4a225774eddaf9c33f6b961db832228c770b21'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new signer with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c'
  file: contracts/OpenWithdrawing.sol
  line: 33
  has: address signer = ECDSA.recover(
  says: each withdrawal signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ownercheck
  source: '0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c'
  file: contracts/OpenWithdrawing.sol
  line: 48
  has: if (signer != owner()) {
  says: a recovered signer other than the current owner is rejected
  for:
  - evidence-1
  - what
- id: mint
  source: '0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c'
  file: contracts/OpenWithdrawing.sol
  line: 52
  has: token.mint(_withdrawer, _amount);
  says: a valid signature mints the token to the named withdrawer
  for:
  - evidence-1
  - evidence-3
  - what
- id: rotate
  source: '0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 84
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can transfer ownership, replacing the key withdraw checks
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c'
  fn: owner()(address)
  is: '0x8b4a225774eddaf9c33f6b961db832228c770b21'
  says: the owner key at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0x8b4a225774eddaf9c33f6b961db832228c770b21'
  is: empty
  says: the owner is an externally owned account with no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x8b4a225774eddaf9c33f6b961db832228c770b21'
  is: 0
  says: the owner has sent no transaction, so its key is presumed live
  for:
  - action
  - justification
- id: tokenimm
  bytecode: '0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c'
  has: 0000000000000000000000002f38ff2e31b82d0940c551a300a5b1afc9436b8c
  says: the immutable token address in the code is 0x2f38ff2e31b82d0940c551a300a5b1afc9436b8c
  for:
  - evidence-3
  - what
- id: mintrole
  call: '0x2f38ff2e31b82d0940c551a300a5b1afc9436b8c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfdf81848136595c31bb5f76217767372bc4bf906663038eb38381131ea27ecba'
  - '0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c'
  is: true
  says: this contract holds the OPEN token's MINT_ROLE
  for:
  - evidence-3
- id: symbol
  call: '0x2f38ff2e31b82d0940c551a300a5b1afc9436b8c'
  fn: symbol()(string)
  is: OPEN
  says: the token is OPEN
  for:
  - evidence-3
  - what
- id: ownernomint
  call: '0x2f38ff2e31b82d0940c551a300a5b1afc9436b8c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfdf81848136595c31bb5f76217767372bc4bf906663038eb38381131ea27ecba'
  - '0x8b4a225774eddaf9c33f6b961db832228c770b21'
  is: false
  says: the owner address does not hold the token's mint role
  for:
  - notes
- id: supply
  call: '0x2f38ff2e31b82d0940c551a300a5b1afc9436b8c'
  fn: totalSupply()(uint256)
  is: 0
  says: the OPEN token's total supply is 0 at the block
  for:
  - notes
- id: ecdsa0
  source: '0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: a recovery that returns no address reverts in the ECDSA library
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
- who: r-b9938d5f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): OpenWithdrawing''s withdraw() mints OPEN only
    when an ECDSA signature recovers to the stored owner key; no ERC-1271 path and no direct mint path. At block
    26,438,999 the owner 0x8b4a2257... is an EOA with no code and nonce 0 (presumed live), and the contract holds
    nothing with OPEN supply 0. A signer account taking real code stops recovering until the owner calls transferOwnership;
    an EIP-7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show withdraw recovers ECDSA signer and requires owner(), owner code-less EOA can transferOwnership, OPEN mint role held, no ERC-1271."
  claims: "6532bcc0d87faf447746ddafea603353a23368844a7f56d33a9e665547fad478"
related: []
---

## What happens

OpenWithdrawing mints the OPEN token to a withdrawer when an ECDSA signature recovers to the contract's owner. If the owner moves its account to real code without transferring ownership first, recovery returns nothing and withdraw reverts, so minting stops. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xb9938d5ff4e34717b0dcbe2b3a8c9e72d8cbf96c#code) recovers the signer with ECDSA, reverts unless it is the owner, and mints the token.
- The [owner](https://etherscan.io/address/0x8b4a225774eddaf9c33f6b961db832228c770b21) has no code at the block and can hand ownership to a new key with transferOwnership.
- This contract holds the mint role of the [OPEN token](https://etherscan.io/address/0x2f38ff2e31b82d0940c551a300a5b1afc9436b8c#code), and its withdraw function mints OPEN.

## Reviewer notes

### Mechanism

withdraw (OpenWithdrawing.sol, lines 26-55) hashes the withdrawer, its nonce and the amount under EIP-712, recovers the signer with ECDSA.recover (line 33) and reverts InvalidProof unless the recovered address equals owner() (line 48). On a match it calls token.mint(_withdrawer, _amount) (line 52) and increments the withdrawer's nonce. The owner is Ownable's stored _owner; transferOwnership (Ownable.sol, line 84, onlyOwner) replaces it. Under EIP-8151, once the owner's account has real code, ecrecover returns nothing, ECDSA.recover reverts with ECDSAInvalidSignature (ECDSA.sol, line 167) and withdraw reverts for every withdrawer until the owner transfers ownership to a key whose account has no real code. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: withdraw recovers with ECDSA and compares the result with owner(); it never asks the recovered account for a signature (OpenWithdrawing.sol, lines 33-50).
- Ruled out: no direct path for the owner: withdraw always requires the owner's ECDSA signature, and the owner address does not hold the token's mint role, so it cannot mint OPEN another way.
- Ruled out: not a proxy and not a clone: no EIP-1967, EIP-1822, beacon or ZeppelinOS slots and no DELEGATECALL; the verified code runs at this address directly.
- Ruled out: the contract holds no ETH and no priced tokens at the block; the OPEN token's total supply is 0 at the block, so no withdrawal has minted supply yet; the owner key is set (nonce 0, presumed live).
- Ruled out: no signature re-check by another party: the same call that recovers the signature mints the tokens, so this is a migration notice, not a rated re-check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
