---
id: depositwallet-b5896b46-entry-by-own-signature-only
format: 2
title: Polymarket deposit wallet cannot pass to a new owner with real code
status: confirmed
severity: INFORMATIONAL
justification: A new owner that moves to real code before the handover completes cannot take over; the owner can
  name another account.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5896b4673a8755642094aabdc6d07de4e15a187'
  name: DepositWallet
  project: polymarket
  code: verified
  code_url: https://etherscan.io/address/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb#code
  proxy_of: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  copies: 33
  family: e1bb42c40a2163b3280224fc31bd619e
  upgradeable: 'yes'
  admin: '0x025f0e0d80b696451f6b03ff391d0afac449c561'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Complete a handover on chain before the new owner moves its account to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: handover-ecdsa
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/libraries/Ownable.sol
  line: 151
  has: require(ECDSA.recoverCalldata(digest, _signature) == pending, InvalidSignature());
  says: the handover signature must recover with ECDSA to the pending owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: complete-guard
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/libraries/Ownable.sol
  line: 145
  has: require(pending != address(0), NoPendingOwner());
  says: the handover needs a pending owner
  for:
  - what
- id: complete-fn
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 271
  - 273
  has: _completeOwnershipHandover(_deadline, _signature);
  says: completeOwnershipHandover is the public entry to the handover
  for:
  - evidence-1
  - what
- id: transfer-self
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  line: 243
  has: function transferOwnership(address _newOwner) external onlySelf {
  says: only the wallet itself, through a signed batch, names a pending owner
  for:
  - justification
  - what
- id: execute-sig
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 187
  - 189
  has: isValidSignature(batchDigest, _signature) == ERC1271_MAGIC_VALUE, InvalidSignature()
  says: a batch runs only with a valid signature of the owner or a session signer
  for:
  - what
  - whose
- id: session-self
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 195
  - 198
  has: SessionSignerSelfCallNotAllowed()
  says: a session signer cannot call the wallet itself
  for:
  - what
- id: pending
  call: '0xb5896b4673a8755642094aabdc6d07de4e15a187'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no handover is pending at the block
  for:
  - what
- id: owner
  call: '0xb5896b4673a8755642094aabdc6d07de4e15a187'
  fn: owner()(address)
  is: '0x025f0e0d80b696451f6b03ff391d0afac449c561'
  says: the wallet's owner at the block
  for:
  - whose
- id: owner-eoa
  code: '0x025f0e0d80b696451f6b03ff391d0afac449c561'
  is: empty
  says: the owner is an account without code
  for:
  - whose
- id: name
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  line: 30
  has: contract DepositWallet is
  says: the verified source names the contract DepositWallet
  for:
  - name
- id: project
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  line: 24
  has: /// @author Polymarket
  says: the verified source names Polymarket as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5896b46, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: signing first is not enough; the handover must be completed on chain (completeOwnershipHandover
    submitted) before the new owner moves its account to real code, since the recovery runs at submission; justification:
    ''moves to real code before signing'' should read ''before the handover is completed'' (the card was edited
    after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Polymarket DepositWallet: a handover completes only with the new owner''s ECDSA signature; dormant.
    Refuter objected to the action''s timing; fixed: the handover must complete on chain before the new owner migrates.
    PQ-21 INFORMATIONAL.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Polymarket DepositWallet: a new owner accepts a handover only by ECDSA, recovered when the handover completes; dormant (none pending), only the owner opens one. Checks back each part. PQ-21 INFORMATIONAL."
  claims: "11643da649a1988d38302740f271bdcf4efc03516fe813d478465874a3ad1a42"
related: []
---

## What happens

This Polymarket deposit wallet passes to a new owner only when that account signs the handover with ECDSA. The path is dormant: no handover is pending, and only the owner opens one by a signed batch. A new owner whose account has real code cannot accept.

## Evidence

- [completeOwnershipHandover](https://etherscan.io/address/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb#code) makes the pending owner the owner only if the signature recovers to it with ECDSA.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of DepositWallet. completeOwnershipHandover (DepositWallet.sol 271-273) is permissionless and calls _completeOwnershipHandover (Ownable.sol 135-160): it requires a nonzero pendingOwner (line 145), recovers the OwnershipHandover digest with ECDSA.recoverCalldata and requires it to equal pendingOwner (line 151), then sets the owner. Under EIP-8151 a pending owner with real code recovers nothing, so it can never accept. No other function sets the owner: initialize is an initializer, done once. transferOwnership, cancelOwnershipHandover and upgrade are onlySelf (lines 243-260), reachable only through execute (172-215), which only the factory calls (operator-relayed proxy) and which requires the owner's or a session signer's signature; session signers cannot call the wallet itself (195-198). At the block pendingOwner is zero, the owner is an EOA with nonce 35, the wallet holds no USDC, and the factory relayer 0x1f4d...d011 is an operator. The owner can, by a signed batch, cancel a handover, name another account, or upgrade to a factory-authorized implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 33 addresses run this code.
- Ruled out: an ERC-1271 path for the pending owner: _completeOwnershipHandover calls ECDSA.recoverCalldata only (Ownable.sol line 151).
- Ruled out: a direct call that sets the owner: only initialize (initializer) and the handover write the owner slot.
- Ruled out: a rated break: the family's replay of execute succeeds under EIP-8151 alone; it fails only with code at the signer.
- Ruled out: the owner's own signature in execute (isValidSignature, always ECDSA, line 449-450) is a separate stored-key notice for this wallet, not this card; the reader may link it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
