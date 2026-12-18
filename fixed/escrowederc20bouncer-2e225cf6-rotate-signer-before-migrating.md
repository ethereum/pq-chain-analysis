---
id: escrowederc20bouncer-2e225cf6-rotate-signer-before-migrating
format: 2
title: Escrow's signed withdrawals stop if its bouncer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a bouncer moves its account to real code; the owner can add a new bouncer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  name: EscrowedERC20Bouncer
  code: verified
  code_url: https://etherscan.io/address/0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaa9d55355dd765f9eb56484bda7de3c11fcf547d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new bouncer key with addBouncer, and sign withdrawals with it, before moving a bouncer's account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  file: EscrowedERC20Bouncer.sol
  line: 533
  has: .recover(_sig);
  says: the signer is recovered from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  file: EscrowedERC20Bouncer.sol
  line: 534
  has: return hasRole(signer, ROLE_BOUNCER);
  says: the recovered signer must hold the bouncer role
  for:
  - evidence-1
  - justification
  - what
- id: sigdata
  source: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  file: EscrowedERC20Bouncer.sol
  line: 554
  has: require(isValidSignatureAndData(address(this), _signature), "INVALID_SIGNATURE");
  says: withdraw requires a bouncer signature over this contract and the call data, whoever sends it
  for:
  - evidence-1
  - what
- id: pay
  source: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  file: EscrowedERC20Bouncer.sol
  line: 573
  has: _token.safeTransfer(_to, _amount);
  says: a valid withdraw transfers the signed amount of the token to the recipient
  for:
  - what
- id: all
  source: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  file: EscrowedERC20Bouncer.sol
  lines:
  - 579
  - 584
  has: _token.safeTransfer(_to, _token.balanceOf(address(this)));
  says: withdrawAll, callable by a bouncer directly, sends a token's whole balance to any address
  for:
  - what
- id: addbouncer
  source: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  file: EscrowedERC20Bouncer.sol
  lines:
  - 447
  - 453
  has: addRole(_bouncer, ROLE_BOUNCER);
  says: addBouncer, onlyOwner, grants the bouncer role to a new key
  for:
  - action
  - evidence-2
  - justification
- id: removebouncer
  source: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  file: EscrowedERC20Bouncer.sol
  lines:
  - 458
  - 464
  has: removeRole(_bouncer, ROLE_BOUNCER);
  says: removeBouncer, onlyOwner, takes the role from a key
  for:
  - evidence-2
- id: owner
  call: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  fn: owner()(address)
  is: '0xaa9d55355dd765f9eb56484bda7de3c11fcf547d'
  says: the owner who can add and remove bouncers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0xaa9d55355dd765f9eb56484bda7de3c11fcf547d'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0xaa9d55355dd765f9eb56484bda7de3c11fcf547d'
  min: 1
  says: the owner key has sent transactions
  for:
  - justification
- id: isbouncer
  call: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  fn: hasRole(address,string)(bool)
  args:
  - '0xaa9d55355dd765f9eb56484bda7de3c11fcf547d'
  - bouncer
  is: true
  says: the owner holds the bouncer role
  for:
  - evidence-2
  - what
- id: nonce
  call: '0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518'
  fn: nonce()(uint256)
  is: 476
  says: the highest withdrawal nonce used so far is 476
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
- who: r-2e225cf6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: EscrowedERC20Bouncer withdraw needs a bouncer''s ECDSA signature;
    owner (a bouncer) can add a new bouncer. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "bd2b376dce11c7def27c006cdc14f9f521d2e1f56795b887ccf6845d3ca9a706"
related: []
---

## What happens

This escrow pays out tokens on a withdrawal signed with ECDSA by a bouncer key; its owner is one, and the nonce of 476 shows use. A bouncer whose account takes real code stops counting (an EIP-7702 delegation still works). It can still move a token's whole balance by a direct call.

## Evidence

- The [verified source](https://etherscan.io/address/0x2e225cf684a48f1de8eba5c56f1715c6f6c6b518#code) recovers the withdrawal signature with ECDSA and accepts it only if the signer has the bouncer role.
- The [owner](https://etherscan.io/address/0xaa9d55355dd765f9eb56484bda7de3c11fcf547d), an account without code that is itself a bouncer, can add and remove bouncers.

## Reviewer notes

### Mechanism

withdraw(nonce, token, to, amount, signature) runs validDataWithoutSender, which hashes this contract's address with the call data minus the signature, wraps it as an Ethereum signed message, recovers the signer with ecrecover (ECRecovery.recover) and requires hasRole(signer, "bouncer"). It then requires the nonce to exceed the stored one, stores it and transfers the amount of the token to the recipient. Anyone may submit the call. No pause, deadline or ERC-1271 branch is on the path. addBouncer and removeBouncer are onlyOwner, and the owner is a live account without code that also holds the bouncer role. withdrawAll is onlyBouncer, a direct call that sends a token's whole balance to any address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a bouncer with code: isValidDataHash only recovers and checks the role (lines 526-535).
- Ruled out: a pause or deadline on the signed path: withdraw has only the signature modifier and the nonce require (lines 567-574).
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the contract is not upgradeable.
- Ruled out: the direct path as the same act: withdrawAll moves only a token's whole balance, by a bouncer itself; arbitrary amounts released on a bouncer's signature by another submitter need the signed path.
- Ruled out: a rated issue with nobody migrating: the recovery is a plain ecrecover call that forwards gas, not a fixed amount; no failing transaction is known (no replays in the dossier).
- Ruled out: holdings: ETH and priced tokens are 0 at the block; unpriced token balances were not read, so the card does not say it holds nothing and whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
