---
id: depositwallet-b5896b46-rotate-signer-before-migrating
format: 2
title: Polymarket wallet owner must hand over before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can first hand the wallet to a new
  account.
category: migration-notice
pattern: PQ-17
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
action: Have the owner sign a batch naming a new owner, and complete the handover, before its account takes real
  code.
evidence_level: source
checks:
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
- id: impl
  storage: '0xb5896b4673a8755642094aabdc6d07de4e15a187'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000058ca52ebe0dadfdf531cde7062e76746de4db1eb'
  says: the address runs the verified DepositWallet implementation
  for:
  - notes
- id: execute-factory
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  line: 172
  has: function execute(Batch calldata _batch, bytes calldata _signature) external onlyFactory {
  says: only the factory can submit a batch
  for:
  - what
- id: execute-sig
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 187
  - 189
  has: isValidSignature(batchDigest, _signature) == ERC1271_MAGIC_VALUE, InvalidSignature()
  says: a batch runs only with a valid signature
  for:
  - evidence-1
  - what
- id: resolve-owner
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 407
  - 415
  has: signer = owner();
  says: the signer is the owner unless the signature names an authorized session signer
  for:
  - evidence-1
  - what
- id: erc1271-ecdsa
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 448
  - 450
  has: return (signer != address(0)) && (ECDSA.tryRecoverCalldata(hash, signature) == signer);
  says: the signature is always recovered with ECDSA and compared with the signer, whatever its code
  for:
  - evidence-1
  - justification
  - what
- id: session-self
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 195
  - 198
  has: SessionSignerSelfCallNotAllowed()
  says: a session signer's batch cannot call the wallet itself
  for:
  - what
- id: onlyself
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 69
  - 72
  has: require(msg.sender == address(this), OnlySelf());
  says: self-only functions run only from inside a batch
  for:
  - evidence-2
  - what
- id: transfer-self
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  line: 243
  has: function transferOwnership(address _newOwner) external onlySelf {
  says: only a signed batch names a pending owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: handover-ecdsa
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/libraries/Ownable.sol
  line: 151
  has: require(ECDSA.recoverCalldata(digest, _signature) == pending, InvalidSignature());
  says: the handover completes on the pending owner's ECDSA signature
  for:
  - action
  - justification
- id: pause
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  line: 282
  has: function pause() external onlyOwner {
  says: the owner pauses the wallet by a direct call
  for:
  - evidence-2
  - what
- id: withdraw20
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 307
  - 312
  has: _token.safeTransfer(_to, _amount);
  says: withdrawERC20 is a direct owner call once paused past the timelock
  for:
  - evidence-2
  - what
  - whose
- id: timelock-guard
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 76
  - 80
  has: block.timestamp > paused() + DepositWalletFactory(factory()).timelockDelay(),
  says: paused-only functions wait the factory's timelock delay after the pause
  for:
  - what
- id: factory
  call: '0xb5896b4673a8755642094aabdc6d07de4e15a187'
  fn: factory()(address)
  is: '0x00000000000fb5c9adea0298d729a0cb3823cc07'
  says: the wallet's factory
  for:
  - notes
- id: timelock
  call: '0x00000000000fb5c9adea0298d729a0cb3823cc07'
  fn: timelockDelay()(uint256)
  is: '3600'
  says: the timelock delay is one hour at the block
  for:
  - what
- id: proxy-op
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWalletFactory.sol
  line: 214
  has: function proxy(Batch[] calldata _batches, bytes[] calldata _signatures) external onlyOperator {
  says: the factory forwards batches only for an operator
  for:
  - what
- id: operator
  call: '0x00000000000fb5c9adea0298d729a0cb3823cc07'
  fn: isOperator(address)(bool)
  args:
  - '0x1f4ddcf6378378a2fdc05cda9e642ed72dddd011'
  is: 'true'
  says: the account that submitted the last batch holds the operator role at the block
  for:
  - what
- id: owner
  call: '0xb5896b4673a8755642094aabdc6d07de4e15a187'
  fn: owner()(address)
  is: '0x025f0e0d80b696451f6b03ff391d0afac449c561'
  says: the wallet's owner at the block
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x025f0e0d80b696451f6b03ff391d0afac449c561'
  is: empty
  says: the owner has no code
  for:
  - what
  - whose
- id: pending
  call: '0xb5896b4673a8755642094aabdc6d07de4e15a187'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no handover is pending at the block
  for:
  - action
- id: tx
  tx: '0x9a2bf4eb1cc277fa786aaf82f726af07da3c435a551084e685d658aa923a20bc'
  to: '0x00000000000fb5c9adea0298d729a0cb3823cc07'
  ok: true
  says: an operator submitted an owner-signed batch that transferred 1,000 USDC to the owner
  for:
  - evidence-3
  - what
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5896b46-r, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Polymarket DepositWallet: every batch is checked by plain ECDSA against the owner; live; an owner
    with real code keeps direct pause and token withdrawal (liveness). PQ-17 INFORMATIONAL. Refuter agreed. The
    sibling card depositwallet-e4aec02d overstates the lock.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Polymarket DepositWallet: batches checked by plain ECDSA against the owner; live; an owner with code keeps direct pause and token withdrawal. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "1a2eb4adf5df96d3d5d78dc1d4db3a482a2320aa1ef375163e1b0d094b06b9b3"
related: []
---

## What happens

This Polymarket wallet runs a batch only if its owner, or a session signer it named, signs with ECDSA. It is live: the owner has no code; an operator sends batches. If the owner takes real code, its batches fail and it cannot name a new owner; it can still pause, then withdraw tokens after an hour.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb#code) checks every batch signature with plain ECDSA against the owner, whatever code the owner has.
- [transferOwnership](https://etherscan.io/address/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb#code) runs only inside a signed batch; pause and the token withdrawals are direct owner calls.
- An [owner-signed batch](https://etherscan.io/tx/0x9a2bf4eb1cc277fa786aaf82f726af07da3c435a551084e685d658aa923a20bc) sent 1,000 USDC from the wallet to its owner.

## Reviewer notes

### Mechanism

The address is an ERC-1967 clone of DepositWallet 0x58ca52eb. execute (lines 172-215) is onlyFactory; the factory 0x00000000000fb5c9 forwards batches in proxy (factory line 214), onlyOperator, and 0x1f4ddcf6 holds that role at the block. execute checks nonce and deadline, then isValidSignature (lines 401-423) resolves the signer: the owner, or a session signer named in the signature whose authorization has not expired. The override _erc1271IsValidSignatureNowCalldata (lines 442-451) always compares ECDSA.tryRecoverCalldata with that signer, 'regardless of signer.code.length', so under EIP-8151 an owner with real code recovers nothing and every owner batch reverts. transferOwnership, authorizeSessionSigner and upgrade are onlySelf (lines 69-72), reachable only from a signed batch; session signers cannot call the wallet itself (lines 195-198). The handover completes on the new owner's own ECDSA signature (Ownable.sol line 151). Direct owner functions remain: pause, then after the factory's timelockDelay (3,600 s at the block, admin-settable up to 7 days) withdrawERC20, withdrawERC1155, revokeAllowance and revokeSessionSignerEmergency. There is no direct ETH withdrawal; ETH leaves only through a batch. execute has no pause guard. The recovery forwards all gas (staticcall(gas(), 1, ...)), so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 33 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the override always uses ECDSA (lines 448-450, comment line 449).
- Ruled out: a closed path: owner is an account without code, no handover is pending, the factory's batch operator holds its role, and an owner-signed batch ran at block 26,347,828.
- Ruled out: a break with nobody migrating: ECDSA.tryRecoverCalldata forwards all gas; the family's replay succeeds under EIP-8151 alone and fails only with code at the signer.
- Ruled out: a lost signed shortcut: the direct owner calls cover token withdrawals after a pause, not batches or a new owner, so the act lost is not open by a direct call.
- Ruled out: the factory owner or admin replacing the wallet's owner: the factory has no function that sets a wallet's owner, and a wallet upgrade needs a signed batch (lines 258-260, 370-375).
- Ruled out: the handover by a new owner's own signature is a separate card (depositwallet-b5896b46-entry-by-own-signature-only); a quantum-exposure card for the owner's ECDSA key would be its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
