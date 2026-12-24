---
id: contract-88b94086-7702-own-key-only
format: 2
title: Account's funds lock if it takes its Nexus logic as real code with no owner set
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88b9408678d66cc7045918b1f294569d242cf483'
  code: verified
  code_url: https://etherscan.io/address/0x000000004f43c49e93c970e84001853a70923b03#code
  copies: 30610
  family: '0x68555d36d7ec1d00519431b93e2278a542687964346f06386c596829e46f4b48'
value:
  usd: 722
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the EIP-7702 delegation, or name another owner with K1MeeValidator's transferOwnership, before this
  account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x88b9408678d66cc7045918b1f294569d242cf483'
  is: delegation
  target: '0x000000004f43c49e93c970e84001853a70923b03'
  says: the account's code is an EIP-7702 delegation to the verified Nexus logic
  for:
  - action
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x88b9408678d66cc7045918b1f294569d242cf483'
  is: 1
  says: the account has nonce 1
  for:
  - whose
- id: accountid
  call: '0x88b9408678d66cc7045918b1f294569d242cf483'
  fn: accountId()(string)
  is: biconomy.nexus.1.2.0
  says: the account names itself biconomy.nexus.1.2.0
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x88b9408678d66cc7045918b1f294569d242cf483'
  is: '372038650000000000'
  says: the account holds 0.372 ETH
  for:
  - evidence-3
- id: ausdc
  call: '0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88b9408678d66cc7045918b1f294569d242cf483'
  is: '800398557'
  says: the account holds 800.40 aEthUSDC
  for:
  - evidence-3
- id: getowner-call
  call: '0x00000000d12897ddadc2044614a9677b191a2d95'
  fn: getOwner(address)(address)
  args:
  - '0x88b9408678d66cc7045918b1f294569d242cf483'
  is: '0x88b9408678d66cc7045918b1f294569d242cf483'
  says: K1MeeValidator treats the account itself as its owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stored
  call: '0x00000000d12897ddadc2044614a9677b191a2d95'
  fn: smartAccountOwners(address)(address)
  args:
  - '0x88b9408678d66cc7045918b1f294569d242cf483'
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is stored for the account in K1MeeValidator
  for:
  - evidence-1
  - what
- id: validators-empty
  call: '0x88b9408678d66cc7045918b1f294569d242cf483'
  fn: getValidatorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - []
  - '0x0000000000000000000000000000000000000000'
  says: no other validator is installed on the account
  for:
  - evidence-2
  - what
- id: executors-empty
  call: '0x88b9408678d66cc7045918b1f294569d242cf483'
  fn: getExecutorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - []
  - '0x0000000000000000000000000000000000000000'
  says: no executor module is installed on the account
  for:
  - evidence-2
  - what
- id: imm
  bytecode: '0x000000004f43c49e93c970e84001853a70923b03'
  has: 7f00000000000000000000000000000000d12897ddadc2044614a9677b191a2d95
  says: the Nexus code holds K1MeeValidator 0x00000000d128...2d95 as a constant
  for:
  - what
- id: n-validate
  source: '0x000000004f43c49e93c970e84001853a70923b03'
  file: contracts/Nexus.sol
  lines:
  - 139
  - 141
  has: validationData = IValidator(validator).validateUserOp(userOp, userOpHash);
  says: Nexus hands each user operation to a validator module
  for:
  - what
- id: n-default
  source: '0x000000004f43c49e93c970e84001853a70923b03'
  file: contracts/base/ModuleManager.sol
  lines:
  - 643
  - 645
  has: return _DEFAULT_VALIDATOR;
  says: a zero validator in the nonce selects the default validator
  for:
  - what
- id: n-execute
  source: '0x000000004f43c49e93c970e84001853a70923b03'
  file: contracts/Nexus.sol
  line: 149
  has: function execute(ExecutionMode mode, bytes calldata executionCalldata) external payable onlyEntryPoint withHook
    {
  says: execute is callable only by the EntryPoint
  for:
  - evidence-2
  - what
- id: n-entrypoint
  source: '0x000000004f43c49e93c970e84001853a70923b03'
  file: contracts/base/BaseAccount.sol
  line: 44
  has: require(msg.sender == _ENTRYPOINT, AccountAccessUnauthorized());
  says: onlyEntryPoint refuses any other caller
  for:
  - evidence-2
  - what
- id: v-userop
  source: '0x00000000d12897ddadc2044614a9677b191a2d95'
  file: contracts/validators/K1MeeValidator.sol
  line: 165
  has: address owner = getOwner(userOp.sender);
  says: validateUserOp checks the operation against getOwner of the account
  for:
  - evidence-1
  - what
- id: v-getowner
  source: '0x00000000d12897ddadc2044614a9677b191a2d95'
  file: contracts/validators/K1MeeValidator.sol
  line: 231
  has: 'return owner == address(0) ? smartAccount : owner;'
  says: with no stored owner, getOwner returns the account itself
  for:
  - evidence-1
  - what
- id: v-ecdsa
  source: '0x00000000d12897ddadc2044614a9677b191a2d95'
  file: contracts/lib/util/EcdsaLib.sol
  lines:
  - 19
  - 20
  has: if (hash.tryRecover(signature) == expectedSigner) return true;
  says: the owner check compares ECDSA recoveries with the owner, with no ERC-1271 call
  for:
  - what
- id: v-transfer
  source: '0x00000000d12897ddadc2044614a9677b191a2d95'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 108
  - 112
  has: smartAccountOwners[msg.sender] = newOwner;
  says: transferOwnership, called by the account, stores a new owner
  for:
  - action
- id: v-nocontract
  source: '0x00000000d12897ddadc2044614a9677b191a2d95'
  file: contracts/validators/K1MeeValidator.sol
  line: 110
  has: require(!_isContract(newOwner), NewOwnerIsContract());
  says: the new owner must have no code
  for:
  - action
- id: tx
  tx: '0x13598bacd20014fda4147fbd765dcd6eb3c4a42680164de2c529a099295e69e7'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a bundle sent to the EntryPoint at block 26,284,554 succeeded
  for:
  - evidence-3
- id: uop-log
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x00000000000000000000000088b9408678d66cc7045918b1f294569d242cf483'
  from: 26284554
  to: 26284554
  count: 1
  says: the EntryPoint logged one user operation of this account at block 26,284,554
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-88b94086, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 delegation to Biconomy Nexus 1.2.0 (44,187 accounts; richest 0xba5f...812f). With no
    owner stored in K1MeeValidator 0x0000...2d95, getOwner returns the account itself, every validation mode ends
    in plain ECDSA against it, no ERC-1271; no modules installed; execute is EntryPoint-only. As real code the account
    could neither sign nor send: INFORMATIONAL PQ-20, funds-locked (re-rated from LOW). Accounts with a stored owner
    are a different answer (PQ-17), as nexus-86567c5c. Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (44,187 to 30,610) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "804af98e2a9a4a4a3d56c2d15453e6e619b74bb1598752c9b17c641cf221eecc"
related: []
---

## What happens

This account runs Nexus 1.2.0 through an EIP-7702 delegation, which keeps working. Its user operations go to the default K1MeeValidator, which, with no owner stored, accepts only ECDSA signatures of the account itself. As real code it could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x00000000d12897ddadc2044614a9677b191a2d95#code) checks against getOwner, which returns the account itself when no owner is stored.
- [Nexus](https://etherscan.io/address/0x000000004f43c49e93c970e84001853a70923b03#code) runs calls only for the EntryPoint here: no other validator or executor is installed.
- The account holds 0.372 ETH and 800.40 aEthUSDC; its own key signed a user operation in this [bundle](https://etherscan.io/tx/0x13598bacd20014fda4147fbd765dcd6eb3c4a42680164de2c529a099295e69e7).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to Nexus 0x000000004f43c49e93c970e84001853a70923b03 (verified, accountId biconomy.nexus.1.2.0). validateUserOp (Nexus.sol lines 107-142) takes the validator from the nonce; a zero validator selects the immutable default (ModuleManager.sol lines 643-645), which the bytecode holds as K1MeeValidator 0x00000000d12897ddadc2044614a9677b191a2d95. K1MeeValidator.validateUserOp (line 165) reads getOwner(sender), which returns the stored owner or, when none is stored, the account itself (lines 229-232); smartAccountOwners for this account is zero, so getOwner returns the account. Every signature mode ends in EcdsaLib.isValidSignature (lines 19-20), which compares Solady tryRecover results with that owner; there is no ERC-1271 call. Nexus.isValidSignature routes to the same validator. execute is EntryPoint-only (Nexus.sol line 149, BaseAccount.sol line 44); executeFromExecutor needs an installed executor, and none is installed; no hook or other validator is installed. As 7702 delegate code it keeps working (the delegation still recovers); as real code the recovery of the account returns nothing, so no user operation validates, and EIP-3607 stops the account sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 30,610 accounts delegate to this code.
- Ruled out: breaks-by-itself: Solady tryRecover forwards all gas to the precompile; the dossier lists no replay for this code.
- Ruled out: erc1271: K1MeeValidator compares ECDSA recoveries only (EcdsaLib lines 19-20) and asks no owner through ERC-1271.
- Ruled out: PREP mode: the bundle's user operation ran in validation mode with the default validator, and the account is not initialized (isInitialized false), so no owner was set at initialisation.
- Ruled out: a stored key (rotate-signer notice): smartAccountOwners is zero for this account at the block; Nexus 7702 accounts that stored an owner are a different answer.
- Ruled out: the old LOW card nexus-88b94086-7702-own-key-only described this address; this card replaces it at INFORMATIONAL. Card nexus-86567c5c-rotate-signer-before-migrating is a Nexus 1.3.1 proxy account with a stored owner, a different answer.
- Ruled out: Card k1meevalidator-00000000-ecdsa-validator covers this validator under quantum exposure, not this account's EIP-8151 notice.
- Ruled out: Copies: 30,610 accounts delegate to this code; the dossier's richest is 0xba5fffb2392148be68ad3ba8277c017e2aea812f (about $3,984), not judged here; EIP-7702 accounts get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 44,187 -> 30,610, every account on the delegate at block 26,438,999 (#3670).
