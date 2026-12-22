---
id: paymentregistry-b6900522-signature-rechecked
format: 2
title: Recipients lose signed payment commits if the signer's account takes real code
status: confirmed
severity: CRITICAL
justification: A recipient who relied on a signed commit is not paid once the signer takes real code; the contract
  cannot be changed.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  name: PaymentRegistry
  code: verified
  code_url: https://etherscan.io/address/0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Tell senders to keep their signing accounts free of real code (an EIP-7702 delegation still works) until
  recipients redeem.
evidence_level: source
checks:
- id: recover
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/payments/PaymentRegistry.sol
  line: 731
  has: address signer = messageHash.recoverAddress(senderSignature);
  says: the sender signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/payments/PaymentRegistry.sol
  lines:
  - 733
  - 738
  has: personalAccountRegistry.verifyAccountOwnerAtBlock(sender, signer, blockNumber) ||
  says: the signer must be the sender or an owner of its account, or the commit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/common/libs/ECDSALib.sol
  line: 37
  has: result = ecrecover(messageHash, v, r, s);
  says: recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/common/libs/ECDSALib.sol
  line: 18
  has: address result = address(0);
  says: the recovered address defaults to the zero address
  for:
  - what
- id: owner-nonzero
  source: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  file: src/personal/PersonalAccountRegistry.sol
  lines:
  - 156
  - 159
  has: 'PersonalAccountRegistry: cannot add 0x0 owner'
  says: the personal registry refuses the zero address as an owner
  for:
  - what
- id: owner-nonzero-ext
  source: '0x502bbbcc044d2b146c310eb24e5cd8eba37edbec'
  file: src/external/ExternalAccountRegistry.sol
  lines:
  - 91
  - 94
  has: 'ExternalAccountRegistry: cannot add 0x0 owner'
  says: the external registry refuses the zero address as an owner
  for:
  - what
- id: zero-personal
  call: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  fn: verifyAccountOwnerAtBlock(address,address,uint256)(bool)
  args:
  - '0xad5f2cc550d5eeaeecf0c90ad9c32cd4b82a75e0'
  - '0x0000000000000000000000000000000000000000'
  - 18322161
  is: false
  says: the zero address is not an owner of the example sender's account
  for:
  - what
- id: zero-external
  call: '0x502bbbcc044d2b146c310eb24e5cd8eba37edbec'
  fn: verifyAccountOwnerAtBlock(address,address,uint256)(bool)
  args:
  - '0xad5f2cc550d5eeaeecf0c90ad9c32cd4b82a75e0'
  - '0x0000000000000000000000000000000000000000'
  - 0
  is: false
  says: the zero address is not an owner in the external registry either
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/bc465314a94ae1d9986c557429ba2dd45d0d3f9b/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: commit
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/payments/PaymentRegistry.sol
  lines:
  - 384
  - 406
  has: address recipient = _getContextAccount();
  says: the recipient calls commitPaymentChannelAndWithdraw with the sender's signature
  for:
  - evidence-1
  - what
- id: paid
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/payments/PaymentRegistry.sol
  lines:
  - 408
  - 413
  has: _transferFromDeposit(
  says: it pays the recipient from the sender's deposit account
  for:
  - what
- id: deposit-transfer
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/payments/PaymentRegistry.sol
  lines:
  - 780
  - 812
  has: PaymentDepositAccount(payable(depositAccount)).executeTransaction(
  says: the payment is executed by the sender's PaymentDepositAccount
  for:
  - what
- id: exit-src
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/payments/PaymentRegistry.sol
  lines:
  - 246
  - 264
  has: lockedUntil = now.add(depositExitLockPeriod);
  says: a deposit exit is locked for the exit period
  for:
  - notes
- id: exit-period
  call: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  fn: depositExitLockPeriod()(uint256)
  is: 2419200
  says: the exit lock period is 28 days
  for:
  - notes
- id: process-exit
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/payments/PaymentRegistry.sol
  lines:
  - 278
  - 300
  has: lockedUntil <= now,
  says: the exit completes only after the lock period
  for:
  - notes
- id: exit-cancel
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/payments/PaymentRegistry.sol
  lines:
  - 684
  - 698
  has: if (deposits[owner].exitLockedUntil[token] > 0) {
  says: a commit cancels a pending deposit exit
  for:
  - notes
- id: deploy-src
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/payments/PaymentRegistry.sol
  line: 675
  has: 'new PaymentDepositAccount{salt: salt}()'
  says: the registry deploys deposit accounts
  for:
  - evidence-3
- id: init-src
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/common/lifecycle/Initializable.sol
  lines:
  - 34
  - 43
  has: initializer = address(0);
  says: initialize clears the initializer and cannot run again
  for:
  - notes
- id: initialized
  call: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  fn: isInitialized()(bool)
  is: true
  says: the registry is initialized at the block
  for:
  - evidence-3
  - justification
- id: no-proxy
  storage: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so it is not a proxy
  for:
  - justification
- id: no-upgrade
  selector: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: guardian-live
  call: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  fn: isGuardian(address)(bool)
  args:
  - '0x09fd4f6088f2025427ab1e89257a44747081ed59'
  is: true
  says: the deployer account is a guardian at the block
  for:
  - action
  - evidence-3
  - justification
- id: guardian-code
  code: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
  is: delegation
  says: the guardian account holds an EIP-7702 delegation
  for:
  - evidence-3
- id: guardian-src
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/common/access/Guarded.sol
  lines:
  - 182
  - 184
  has: address guardian = messageHash.recoverAddress(signature);
  says: the guardian signature is also recovered with ECDSA
  for:
  - notes
- id: guardian-commit
  source: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  file: src/payments/PaymentRegistry.sol
  line: 743
  has: _verifyGuardianSignature(messageHash, guardianSignature),
  says: every commit also needs a guardian signature
  for:
  - notes
- id: nonce
  nonce: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  is: 52
  says: the registry has deployed 52 contracts, its deposit accounts
  for:
  - evidence-3
- id: tx
  tx: '0xc20ce2de3362d5dad84de19f946058d004f48ed83e0e05c673d815493fc71679'
  to: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  ok: true
  says: the commit transaction succeeded
  for:
  - evidence-2
- id: commit-hash
  call: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  fn: hashPaymentChannelCommit((address,address,address,bytes32,uint256,uint256))(bytes32)
  args:
  - - '0xad5f2cc550d5eeaeecf0c90ad9c32cd4b82a75e0'
    - '0x924833f17f6b5b33da60116092358da714da5fe1'
    - '0xc770eefad204b5180df6a14ee197d99d808ee52d'
    - '0xa50087f34688430362d9982523e712ca35130ba97bbb9837bd00816593905b0c'
    - 18322161
    - 1980000000000000000
  is: '0x6ea332f60bafacf0abf121d02cd146adf3af498085015eca7a447f6b146d3f82'
  says: the hash the transaction's sender and guardian signatures signed
  for:
  - evidence-2
- id: channel-amount
  call: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  fn: getPaymentChannelCommittedAmount(bytes32)(uint256)
  args:
  - '0x72ea587f928e59c574c34203801f9ec9ff3136679c761b4ca4e14f64e5f4ccf0'
  is: '1980000000000000000'
  says: the channel is committed for 1.98 FOX
  for:
  - evidence-2
- id: owner-check
  call: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  fn: verifyAccountOwnerAtBlock(address,address,uint256)(bool)
  args:
  - '0xad5f2cc550d5eeaeecf0c90ad9c32cd4b82a75e0'
  - '0x00674191eada29415ddd25ac6e80599b8fc0d36d'
  - 18322161
  is: true
  says: the recovered signer is an owner of the sender's account at the signed block
  for:
  - evidence-2
- id: compute-addr
  call: '0x7eb3a038f25b9f32f8e19a7f0de83d4916030efa'
  fn: computeAccountAddress(address)(address)
  args:
  - '0x00674191eada29415ddd25ac6e80599b8fc0d36d'
  is: '0xAd5f2Cc550D5eeAEEcF0C90ad9C32cD4B82a75E0'
  says: the sender account is the personal account computed from that owner
  for:
  - notes
- id: fox-before
  call: '0xc770eefad204b5180df6a14ee197d99d808ee52d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfd4af3f7b0846accbf238de47b7081e863253169'
  is: '2000000000000000000'
  at: 18322176
  says: the sender's deposit account held 2 FOX before the commit
  for:
  - evidence-2
- id: fox-after
  call: '0xc770eefad204b5180df6a14ee197d99d808ee52d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfd4af3f7b0846accbf238de47b7081e863253169'
  is: '20000000000000000'
  at: 18322177
  says: the sender's deposit account held 0.02 FOX after the commit
  for:
  - evidence-2
- id: rec-before
  call: '0xc770eefad204b5180df6a14ee197d99d808ee52d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x924833f17f6b5b33da60116092358da714da5fe1'
  is: '0'
  at: 18322176
  says: the recipient held no FOX before the commit
  for:
  - evidence-2
- id: rec-after
  call: '0xc770eefad204b5180df6a14ee197d99d808ee52d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x924833f17f6b5b33da60116092358da714da5fe1'
  is: '1980000000000000000'
  at: 18322177
  says: the recipient held 1.98 FOX after the commit
  for:
  - evidence-2
- id: proof-check
  call: '0x502bbbcc044d2b146c310eb24e5cd8eba37edbec'
  fn: verifyAccountProofAtBlock(address,bytes32,uint256)(bool)
  args:
  - '0xad5f2cc550d5eeaeecf0c90ad9c32cd4b82a75e0'
  - '0x6ea332f60bafacf0abf121d02cd146adf3af498085015eca7a447f6b146d3f82'
  - 18322161
  is: false
  says: the sender account has not registered the commit hash as a proof
  for:
  - notes
- id: deposit-account
  call: '0xfd4af3f7b0846accbf238de47b7081e863253169'
  fn: controller()(address)
  is: '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  says: the deposit account that paid the recipient is controlled by the registry
  for:
  - evidence-2
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312'
  is: '0'
  says: the registry holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6900522, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: PaymentRegistry 0xb6900522 pays recipients from a sender''s deposit on an off-chain commit; the commit
    rechecks the sender''s (or an owner''s) ECDSA signature, and a signer with real code makes it revert. No upgrade
    or admin changes it; recipient loses, CRITICAL funds-loss. The deposit exit is locked 28 days and a commit cancels
    it, so the signer cannot take back without migrating. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show PaymentRegistry rechecks the sender's commit signature and reverts for real code; recipients lose, no update path, CRITICAL funds-loss fits."
  claims: "7c6980089bfbb90feaa6115c3e2dc3d1dbc67268a81699e1df1e07d89993399b"
related: []
---

## What happens

A sender signs a payment-channel commit off chain; the recipient submits it later to be paid from the sender's deposit. The commit needs an ECDSA signature recovering to the sender or an owner of its account; if that signer has real code, recovery returns nothing and the recipient is not paid.

## Evidence

- [The source](https://etherscan.io/address/0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312#code) recovers the sender's commit signature with ECDSA and requires the sender or an owner of its account.
- In [this transaction](https://etherscan.io/tx/0xc20ce2de3362d5dad84de19f946058d004f48ed83e0e05c673d815493fc71679) a recipient was paid 1.98 FOX from the sender's deposit account.
- The [registry](https://etherscan.io/address/0xb6900522dc23f3cdaea61bf0ca17a672b8dbe312#code) is initialized, has 52 deposit accounts and a live guardian; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

commitPaymentChannelAndWithdraw (PaymentRegistry.sol lines 384-413) sets recipient to the caller and calls _commitPaymentChannel (lines 703-778). The hash covers chainId, this contract, sender, recipient, token, uid, blockNumber and amount (lines 895-915). The sender signature is recovered with ECDSALib.recoverAddress (line 731); unless it is the sender, it must be an owner of the sender's account at that block in either registry (lines 733-738). A guardian signature is also required (line 743). The recipient is paid from the sender's deposit account (lines 780-812), and a pending exit of the sender for that token is cancelled (lines 684-693). Under EIP-8151 ecrecover returns nothing when the recovered address has real code: recoverAddress starts at address(0) (ECDSALib.sol line 18) and the zero address is never an owner (PersonalAccountRegistry.sol line 157; ExternalAccountRegistry.sol line 92), so the require reverts. Only the signer's own code could vouch, and the signer gains from the failure.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 branch: only the ECDSA-recovered address is compared with the sender and the registries' owner records (lines 731-738); the registry's own signature check also uses ecrecover (line 389).
- Ruled out: the sender taking it back without migrating: an exit is locked 28 days (depositExitLockPeriod 2,419,200; lines 262, 293) and a commit cancels a pending exit and pays the recipient (lines 684-693); real code at the signer blocks redemption at once.
- Ruled out: the guardian path is live: isGuardian(0x09fd4f6088f2025427ab1e89257a44747081ed59) is true at the block; its account is an EIP-7702 delegation, which still recovers.
- Ruled out: the empty-signature branch: it needs the sender's account to add the hash as a proof in ExternalAccountRegistry (lines 725-730); verifyAccountProofAtBlock is false for the example commit; the sender gains by not adding it.
- Ruled out: no upgrade or admin path: EIP-1967 slot empty, no upgradeTo selector, initialize spent (Initializable.sol lines 34-43), and guardians can only add or remove guardians (Guarded.sol lines 51-109).
- Ruled out: not unused: 52 deposit accounts (nonce 52; line 675) and a recipient paid from a sender's deposit in block 18,322,177; it holds no ETH or priced tokens.
- Ruled out: the example transaction: commit hash 0x6ea332f6... (check); the sender signature recovers to 0x00674191..., an owner at the signed block (verifyAccountOwnerAtBlock true), and the guardian signature to 0x09fd... (isGuardian true).
- Ruled out: the amended EIP-8151: only the signer's own code can vouch, and the signer here gains when the commit fails; warming the signer changes only the gas price; pinned at ethereum/EIPs bc465314 (aa898f9d is 404).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
