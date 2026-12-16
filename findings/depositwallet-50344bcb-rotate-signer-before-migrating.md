---
id: depositwallet-50344bcb-rotate-signer-before-migrating
format: 2
title: Deposit wallet owner must hand over ownership before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code, and the owner can hand ownership to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50344bcbfc7564418a6f23e129eb82a665c2fa6a'
  name: DepositWallet
  project: polymarket
  code: verified
  code_url: https://etherscan.io/address/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb#code
  proxy_of: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8908e037a19024373ace15eaf5ea90658890b488'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Hand ownership to a new key through a signed batch before the owner's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 448
  - 450
  has: return (signer != address(0)) && (ECDSA.tryRecoverCalldata(hash, signature) == signer);
  says: the signature is accepted only when an ECDSA recovery equals the resolved signer, whatever code it has
  for:
  - evidence-1
  - justification
  - what
- id: isvalid
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 407
  - 415
  has: signer = owner();
  says: the signer is the owner unless an authorised session signer is named
  for:
  - evidence-1
  - what
- id: exec
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 172
  - 189
  has: isValidSignature(batchDigest, _signature) == ERC1271_MAGIC_VALUE, InvalidSignature()
  says: execute, callable only by the factory, checks the batch signature and has no pause check
  for:
  - what
- id: factory
  call: '0x50344bcbfc7564418a6f23e129eb82a665c2fa6a'
  fn: factory()(address)
  is: '0x00000000000fb5c9adea0298d729a0cb3823cc07'
  says: the factory that relays batches to this wallet
  for:
  - what
- id: xfer
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 243
  - 245
  has: function transferOwnership(address _newOwner) external onlySelf {
  says: ownership transfer is callable only by the wallet itself
  for:
  - action
  - evidence-2
  - justification
- id: onlyself
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 195
  - 198
  has: '!isSessionSigner || _batch.calls[i].target != address(this),'
  says: a batch signed by a session signer cannot call the wallet itself, so only the owner's batch can transfer
    ownership
  for:
  - action
  - evidence-2
- id: handover
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/libraries/Ownable.sol
  line: 151
  has: require(ECDSA.recoverCalldata(digest, _signature) == pending, InvalidSignature());
  says: the new owner completes the handover with its own ECDSA signature
  for:
  - action
  - justification
- id: owner
  call: '0x50344bcbfc7564418a6f23e129eb82a665c2fa6a'
  fn: owner()(address)
  is: '0x8908e037a19024373ace15eaf5ea90658890b488'
  says: the wallet's owner at the block
  for:
  - action
- id: ownercode
  code: '0x8908e037a19024373ace15eaf5ea90658890b488'
  is: empty
  says: the owner's account has no code at the block, so it can still sign
  for:
  - notes
- id: paused
  call: '0x50344bcbfc7564418a6f23e129eb82a665c2fa6a'
  fn: paused()(uint256)
  is: '1786492019'
  says: the wallet has been paused since 2026-08-11
  for:
  - evidence-3
  - what
- id: delay
  call: '0x00000000000fb5c9adea0298d729a0cb3823cc07'
  fn: timelockDelay()(uint256)
  is: '3600'
  says: the timelock after a pause is one hour, long passed at the block
  for:
  - evidence-3
- id: nonce
  call: '0x50344bcbfc7564418a6f23e129eb82a665c2fa6a'
  fn: nonce()(uint256)
  is: '0'
  says: no batch has run on this wallet
  for:
  - what
- id: withdraw
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 307
  - 312
  has: _token.safeTransfer(_to, _amount);
  says: withdrawERC20 is onlyPaused onlyOwner and sends the tokens directly
  for:
  - evidence-3
- id: onlypaused
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  lines:
  - 75
  - 80
  has: block.timestamp > paused() + DepositWalletFactory(factory()).timelockDelay(),
  says: paused-only functions open once the factory's timelock has passed since the pause
  for:
  - evidence-3
- id: team
  source: '0x58ca52ebe0dadfdf531cde7062e76746de4db1eb'
  file: src/DepositWallet.sol
  line: 24
  has: /// @author Polymarket
  says: the verified source names Polymarket as its author
  for:
  - project
- id: operator
  call: '0x00000000000fb5c9adea0298d729a0cb3823cc07'
  fn: hasAnyRole(address,uint256)(bool)
  args:
  - '0x1f4ddcf6378378a2fdc05cda9e642ed72dddd011'
  - '2'
  is: 'true'
  says: an operator (ROLE_1) of the factory exists at the block, so signed batches can still be relayed
  for:
  - action
  - what
- id: opcode
  code: '0x1f4ddcf6378378a2fdc05cda9e642ed72dddd011'
  is: empty
  says: that operator is an account without code
  for:
  - action
- id: opnonce
  nonce: '0x1f4ddcf6378378a2fdc05cda9e642ed72dddd011'
  min: 58
  says: that operator has sent at least 58 transactions, so it is live
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-50344bcb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Polymarket deposit wallet on DepositWallet 0x58ca52eb (row added for #2841; 31 identical wallets
    are its copies, listed on #2841): batches pass only on an ECDSA signature from the owner or a session signer,
    always ECDSA regardless of the signer''s code, so the #1030 ruling does not apply. PQ-17 migration notice, re-rated
    LOW to INFORMATIONAL: the owner can hand ownership to a new key through a signed batch, relayed by a factory
    operator (role holders from RolesUpdated logs, confirmed at the block). The refuter agreed; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner rotation (transferOwnership, onlySelf, DepositWallet.sol:243) needs an owner-signed batch checked by ECDSA alone (448-450); owner direct calls only withdraw/revoke after pause"
  claims: "02352ceed2f20449dce0c8820d6c5ffc856c4da4038d8fe82c0c6fdda06d016e"
related: []
---

## What happens

This Polymarket deposit wallet runs call batches relayed by its factory and signed with ECDSA by its owner or a session signer. An owner whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. It is paused, which stops no batch, and none has run.

## Evidence

- [The signature check](https://etherscan.io/address/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb#code) compares an ECDSA recovery with the owner or session signer, whatever code that account has.
- [transferOwnership](https://etherscan.io/address/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb#code) can be called only by the wallet itself, so only through a batch the owner signs.
- [withdrawERC20](https://etherscan.io/address/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb#code) lets the owner take tokens out by a direct call once the wallet is paused past its timelock.

## Reviewer notes

### Mechanism

execute (DepositWallet.sol 172-215) is onlyFactory; the factory forwards batches from its operators. It checks isValidSignature (401-423), which picks the session signer named in a wrapped signature (if authorised) or owner(), and every route of Solady's ERC1271 ends in the override at 442-451, which compares ECDSA.tryRecoverCalldata with that signer whatever its code. Owner rotation: transferOwnership (243) and authorizeSessionSigner (225) are onlySelf, so only a batch the owner signs reaches them; session-signer batches may not call the wallet itself (195-198). The new owner completes the handover with its own ECDSA signature (Ownable.sol line 151). The owner's direct calls: pause, then after the factory's timelock withdrawERC20, withdrawERC1155, revokeAllowance, revokeApprovalForAll and revokeSessionSignerEmergency (282-361). There is no direct ETH withdrawal and no direct ownership change, so the act of rotating is not open by a direct call. At the block the owner is an account without code, the wallet has been paused since 2026-08-11 (the timelock of 3,600 seconds has passed) and its nonce is 0. Upgrades go through onlySelf upgrade (258), gated on the factory's authorizedImplementation (370-374); the current implementation is not authorized there at the block. Batches reach the wallet through the factory's proxy, open to its operators (ROLE_1); 0x1f4ddcf6378378a2fdc05cda9e642ed72dddd011 holds that role at the block, has no code and has sent 58 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with code: the override at lines 442-451 always uses ECDSA, and Solady's isValidSignature routes all end in it.
- Ruled out: Signed-shortcut-lost (a direct call for the same act): the owner's direct calls cover only token withdrawals and revocations after a pause; changing the owner or a session signer, and arbitrary calls, need a signed batch.
- Ruled out: A failure with nobody migrating: the recovery is Solady's tryRecoverCalldata with all gas forwarded, and no batch has run here (nonce 0), so there is no transaction to replay.
- Ruled out: Unused implementation: this address is the wallet proxy itself, initialised with its owner (owner() returns an address); its implementation is 0x58ca52ebe0dadfdf531cde7062e76746de4db1eb, which the factory names as LEGACY_IMPL.
- Ruled out: Copies: 31 other wallets of the same factory run the same code with their own owner (listed on #2841); each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
