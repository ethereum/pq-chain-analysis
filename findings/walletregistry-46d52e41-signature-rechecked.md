---
id: walletregistry-46d52e41-signature-rechecked
format: 2
title: tBTC wallet results fail when a signer's account takes real code
status: confirmed
severity: LOW
justification: An honest result is rejected once a signer has real code; a live timelock can upgrade the registry.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  name: WalletRegistry
  code: verified
  code_url: https://etherscan.io/address/0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6#code
  proxy_of: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7affa05f726d293eb1193807a91617318292008e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the registry to check result signatures once, at submission, and not again at challenge or approval.
evidence_level: source
checks:
- id: create
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/WalletRegistry.sol
  lines:
  - 960
  - 963
  has: emit WalletCreated(walletID, keccak256(abi.encode(dkgResult)));
  says: approval registers the new wallet and emits WalletCreated
  for:
  - what
- id: submit
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/libraries/EcdsaDkg.sol
  lines:
  - 245
  - 272
  has: self.submittedResultHash = keccak256(abi.encode(result));
  says: submission checks the submitter and stores the result hash, not signatures
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/libraries/EcdsaDkg.sol
  lines:
  - 372
  - 376
  has: (bool isValid, string memory errorMsg) = isResultValid(self, result);
  says: approval re-validates the stored result and rejects it when the check fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: challenge
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/libraries/EcdsaDkg.sol
  lines:
  - 440
  - 464
  has: self.dkgValidator.validate(result, self.seed, self.startBlock)
  says: a challenge calls the validator and succeeds unless the result is valid
  for:
  - action
  - evidence-1
  - justification
  - what
- id: isvalid
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/libraries/EcdsaDkg.sol
  lines:
  - 498
  - 509
  has: self.dkgValidator.validate(result, self.seed, self.startBlock)
  says: the approval path calls the stored validator and counts a revert as invalid
  for:
  - evidence-1
  - what
- id: reject
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/libraries/EcdsaDkg.sol
  lines:
  - 321
  - 331
  has: submittedResultCleanup(self);
  says: a rejected result is cleared and the DKG awaits a new result
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x1a5f4f753bd071c907714aefb6e0bcee32401406'
  file: contracts/EcdsaDkgValidator.sol
  lines:
  - 289
  - 297
  has: .tryRecover(current);
  says: each result signature is recovered with ECDSA and any error or mismatch fails the result
  for:
  - evidence-2
  - justification
  - what
- id: operators
  source: '0x1a5f4f753bd071c907714aefb6e0bcee32401406'
  file: contracts/EcdsaDkgValidator.sol
  lines:
  - 271
  - 273
  has: address[] memory signingMemberAddresses = sortitionPool.getIDOperators(
  says: the expected signers are the operators of the selected group members
  for:
  - evidence-2
  - what
- id: zero
  source: '0x1a5f4f753bd071c907714aefb6e0bcee32401406'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 140
  - 141
  has: if (signer == address(0)) {
  says: an empty recovery is returned as an invalid-signature error
  for:
  - evidence-2
  - justification
  - what
- id: punish
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/WalletRegistry.sol
  lines:
  - 948
  - 957
  has: _punishMaliciousDkgResultSubmitter(
  says: a rejection at approval punishes the submitter and returns without creating a wallet
  for:
  - evidence-2
- id: punish2
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/WalletRegistry.sol
  lines:
  - 1035
  - 1044
  has: _punishMaliciousDkgResultSubmitter(
  says: a successful challenge also punishes the submitter
  for:
  - evidence-2
- id: state
  call: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  fn: getWalletCreationState()(uint8)
  is: '0'
  says: no wallet creation is in progress at the block (state 0)
  for:
  - what
- id: idle
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/libraries/EcdsaDkg.sol
  line: 125
  has: IDLE,
  says: state 0 is IDLE
  for:
  - what
- id: validator
  storage: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  slot: '0x98'
  is: '0x0000000000000000000000001a5f4f753bd071c907714aefb6e0bcee32401406'
  says: slot 152 holds the DKG validator 0x1a5f4f75 at the block
  for:
  - what
- id: walletowner
  call: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  fn: walletOwner()(address)
  is: '0x5e4861a80b55f035d899f66772117f00fa0e8e7b'
  says: the wallet owner is the Bridge proxy 0x5e4861a8
  for:
  - what
- id: bridgeimpl
  storage: '0x5e4861a80b55f035d899f66772117f00fa0e8e7b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ff889b9c66c41ec7943acd362177c381995a95a7'
  says: the wallet owner runs the Bridge implementation 0xff889b9c
  for:
  - what
- id: tbtc
  source: '0xff889b9c66c41ec7943acd362177c381995a95a7'
  file: contracts/bridge/Bridge.sol
  lines:
  - 1306
  - 1308
  has: tBTC
  says: the Bridge's verified source names tBTC
  for:
  - what
- id: reqnew
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/WalletRegistry.sol
  lines:
  - 880
  - 884
  has: function requestNewWallet() external onlyWalletOwner {
  says: the wallet owner can lock the DKG and request a new wallet
  for:
  - notes
- id: owneronly
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/WalletRegistry.sol
  lines:
  - 334
  - 337
  has: if (msg.sender != address(walletOwner)) revert CallerNotWalletOwner();
  says: only the wallet owner can call requestNewWallet
  for:
  - notes
- id: newwallet
  source: '0xff889b9c66c41ec7943acd362177c381995a95a7'
  file: contracts/bridge/Wallets.sol
  lines:
  - 183
  - 187
  has: self.ecdsaWalletRegistry.requestNewWallet();
  says: the Bridge starts a new wallet by calling the registry's requestNewWallet
  for:
  - notes
- id: admin
  storage: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000007affa05f726d293eb1193807a91617318292008e'
  says: the registry proxy's admin is ProxyAdmin 0x7affa05f
  for:
  - action
  - justification
- id: paowner
  call: '0x7affa05f726d293eb1193807a91617318292008e'
  fn: owner()(address)
  is: '0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d'
  says: the ProxyAdmin is owned by timelock 0x92f2d8b7
  for:
  - action
  - justification
- id: delay
  call: '0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d'
  fn: getMinDelay()(uint256)
  is: '86400'
  says: the timelock delays upgrades by one day
  for:
  - action
  - justification
- id: proposer
  call: '0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  is: 'true'
  says: the council Safe holds the timelock's proposer role
  for:
  - action
  - justification
- id: executor
  call: '0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  is: 'true'
  says: the council Safe holds the timelock's executor role
  for:
  - action
  - justification
- id: council
  call: '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  fn: getThreshold()(uint256)
  is: '6'
  says: the council Safe needs 6 signatures
  for:
  - action
  - justification
- id: councilowners
  call: '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  fn: getOwners()(address[])
  is:
  - '0xfe45baf0f18c207152a807c1b05926583cfe2e4b'
  - '0x49848f38d31e2b150190e44a4fe056a239ea1aad'
  - '0x09ba3869189e78814659a611e7efe36bed25ce94'
  - '0x3c7832b15407d1bd8ae03c41d2a849006a0cd905'
  - '0x452db6ab19af268ae6dc981fb7cd6077c124923f'
  - '0x76c6cef8ae443fa7404dd60dabc18b9158e37a75'
  - '0x9c20993e98aa5a6bad8ad0fc42c2f4cc3008096f'
  - '0xecec507477b969fc05053fb044619b723d458e8e'
  - '0x1778f7ec9ee1d6cc72fa4e94189cfef0dad48b4a'
  says: the council Safe has nine owners
  for:
  - justification
- id: councilnonce
  call: '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  fn: nonce()(uint256)
  is: '508'
  says: the council Safe has executed 508 transactions
  for:
  - action
  - justification
- id: tx
  tx: '0xdad127784152301e0be04a5d5bd40d676ab85f4a707331f0b82bd2323d9eab28'
  to: '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  ok: true
  says: the governance batch at block 26,409,794 succeeded
  for:
  - evidence-3
- id: upgradedlog
  logs: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  from: 26409794
  to: 26409794
  count: 1
  has: 14fad0c11c83ac736e5929d5661bba7e6bb9c0d6
  says: in that block the proxy was upgraded to implementation 0x14fad0c1
  for:
  - evidence-3
- id: initlog
  logs: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  topic: '0x7f26b83ff96e1f2b6a682f133852f6798a09c465da95921460cefb3847402498'
  from: 26409794
  to: 26409794
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000003'
  says: the reinitializer ran with version 3 in that block
  for:
  - evidence-3
- id: timelocklog
  logs: '0x92f2d8b72a7f6a551be60b9aa4194248e9b4913d'
  topic: '0xc2617efa69bab66782fa219543714338489c4e9e178271560a91b82c3f612b58'
  from: 26409794
  to: 26409794
  count: 1
  has: 1a5f4f753bd071c907714aefb6e0bcee32401406
  says: the timelock executed a call installing validator 0x1a5f4f75 in that block
  for:
  - evidence-3
- id: approvedlog
  logs: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  topic: '0xe6e9d5eba171e82025efb3f3d44fd35905e7283d104284cb9f3bbc5bf1e4276f'
  from: 26409794
  to: 26409794
  count: 1
  has: 9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f
  says: in that block the registry approved a DKG result (DkgResultApproved)
  for:
  - evidence-3
- id: staking
  call: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  fn: staking()(address)
  is: '0x01b67b1194c75264d06f808a921228a95c765dd7'
  says: the registry reports punishments to staking 0x01b67b11
  for:
  - notes
- id: stimpl
  storage: '0x01b67b1194c75264d06f808a921228a95c765dd7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005a444db12705706bd7b24393f823f3a8c67d71fb'
  says: the staking proxy runs implementation 0x5a444db1
  for:
  - notes
- id: noprocess
  selector: '0x5a444db12705706bd7b24393f823f3a8c67d71fb'
  fn: processSlashing(uint256)
  absent: true
  says: the staking implementation has no processSlashing function
  for:
  - notes
- id: treasury
  call: '0x01b67b1194c75264d06f808a921228a95c765dd7'
  fn: notifiersTreasury()(uint256)
  is: '0'
  says: no notifier reward can be paid by staking
  for:
  - notes
- id: punnote
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/WalletRegistry.sol
  lines:
  - 1069
  - 1078
  has: a challenged or rejected submitter keeps its stake and its
  says: the registry's source records that the punishment takes no stake today
  for:
  - notes
- id: refund
  call: '0x8adf3f35dbe4026112bcfc078872bcb967732ea8'
  fn: isAuthorized(address)(bool)
  args:
  - '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  is: 'false'
  says: the refund pool does not authorize the registry at the block
  for:
  - notes
- id: refundrev
  call: '0x8adf3f35dbe4026112bcfc078872bcb967732ea8'
  fn: refund(uint256,address)()
  args:
  - '100000'
  - '0x049C418F942c21f5382727C6020A137675059922'
  from: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  reverts_with: Contract is not authorized for a refund
  says: a refund requested by the registry reverts at the block
  for:
  - notes
- id: poolowner
  call: '0x8adf3f35dbe4026112bcfc078872bcb967732ea8'
  fn: owner()(address)
  is: '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
  says: the refund pool is owned by the council Safe
  for:
  - notes
- id: no1271
  selector: '0x1a5f4f753bd071c907714aefb6e0bcee32401406'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the validator's bytecode has no ERC-1271 selector
  for:
  - notes
- id: poolcount
  call: '0xc2731fb2823af3efc2694c9bc86f444d5c5bb4dc'
  fn: operatorsInPool()(uint256)
  is: '20'
  says: twenty operators are in the sortition pool at the block
  for:
  - notes
- id: poolowner2
  call: '0xc2731fb2823af3efc2694c9bc86f444d5c5bb4dc'
  fn: owner()(address)
  is: '0x46d52e41c2f300bc82217ce22b920c34995204eb'
  says: the sortition pool belongs to the registry
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch and a warm signer only lowers the price
  for:
  - what
- id: unjustified
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/libraries/EcdsaDkg.sol
  lines:
  - 448
  - 450
  has: revert("unjustified challenge");
  says: a challenge against a valid result reverts
  for:
  - notes
- id: inactivity
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/libraries/EcdsaInactivity.sol
  lines:
  - 139
  - 149
  has: address recoveredAddress = signedMessageHash.recover(
  says: inactivity claims recover signers in the same call that uses them
  for:
  - notes
- id: extragas
  source: '0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6'
  file: contracts/WalletRegistry.sol
  lines:
  - 1121
  - 1123
  has: if (gasleft() < dkg.parameters.resultChallengeExtraGas) {
  says: a challenge or rejection requires the extra gas left at the end
  for:
  - notes
- id: groupthreshold
  source: '0x1a5f4f753bd071c907714aefb6e0bcee32401406'
  file: contracts/EcdsaDkgValidator.sol
  lines:
  - 189
  - 190
  has: if (signaturesCount < groupThreshold) {
  says: a result needs at least 51 signatures
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46d52e41, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-168, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: WalletRegistry (proxy 0x46d52e41, implementation 0x14fad0c1 verified): submit stores only the result
    hash; challenge and approval re-recover the DKG result signatures through the EcdsaDkgValidator 0x1a5f4f75,
    so a signer whose account takes real code makes an honest result fail and marks the submitter malicious. The
    DKG is IDLE at the block and a live timelock (ProxyAdmin 0x7affa05f through timelock 0x92f2d8b7, 1-day delay,
    6-of-9 Safe 0x9f6e831c) can upgrade the registry, so LOW PQ-15; nothing is lost today. Refuter agreed with every
    part.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: submit stores only the result hash; challenge and approval re-recover signatures and reject on failure; DKG is IDLE and a live timelock owns the ProxyAdmin."
  claims: "abc92eab8da173f092aca52b14fbb84059ec090fc65f61ad0c131cabbdd90542"
related: [ecdsadkgvalidator-1a5f4f75-signature-rechecked]
---

## What happens

This registry creates tBTC wallets from results that operators sign off chain. Submission checks no signature; challenge and approval recover each signature and reject on a mismatch. A signer whose account takes real code makes an honest result fail. No wallet creation is in progress at the block.

## Evidence

- The [implementation](https://etherscan.io/address/0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6#code) stores the result's hash at submission, re-checks it at challenge and approval, and rejects it on failure.
- The [validator](https://etherscan.io/address/0x1a5f4f753bd071c907714aefb6e0bcee32401406#code) recovers each result signature with ECDSA and fails the result on any mismatch; the registry then rejects it and marks the submitter malicious.
- A governance [batch](https://etherscan.io/tx/0xdad127784152301e0be04a5d5bd40d676ab85f4a707331f0b82bd2323d9eab28) upgraded the registry to this implementation, installed this validator and approved a result.

## Reviewer notes

### Mechanism

WalletRegistry proxy 0x46d52e41 runs implementation 0x14fad0c1; dkg.dkgValidator (slot 152) is validator 0x1a5f4f75. submitDkgResult checks the submitter and stores only keccak256(result); no signature is checked. challengeDkgResult -> challengeResult (EcdsaDkg.sol 440-464) and approveDkgResult -> approveResult -> isResultValid (372-376, 498-509) call dkgValidator.validate; validateSignatures (EcdsaDkgValidator.sol 245-301) recovers each signature with tryRecover and returns false unless it equals sortitionPool.getIDOperators(member). Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), tryRecover reports InvalidSignature, validate returns false, and the honest result is rejected: a challenge succeeds or approval rejects it, the DKG returns to AWAITING_RESULT, no wallet is created, and the submitter is marked malicious. ProxyAdmin 0x7affa05f is owned by timelock 0x92f2d8b7 (1-day delay), whose proposer and executor is the 6-of-9 Safe 0x9f6e831c, so an upgrade can stop the re-check. Neither amended rule helps: only the signer's own code can vouch, not the submitter, and warming changes only the price.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: none in validateSignatures (lines 245-301) or the validator bytecode.
- Ruled out: already failing today: none of the 39 allocated operator IDs (20 in the pool) has code at the block.
- Ruled out: closed for good: no. The DKG is IDLE; walletOwner is the Bridge 0x5e4861a8, a contract, which can call requestNewWallet (WalletRegistry.sol 880-884).
- Ruled out: taken back without migrating: no. A signer cannot cancel a submitted result; a challenge against a valid one reverts (EcdsaDkg.sol 448-450).
- Ruled out: breaks with nobody migrating: no fixed gas; the validator call forwards all gas, and the 50,000-gas floor at the end (WalletRegistry.sol 1121-1123) does not cap it. No replay in the dossier.
- Ruled out: funds lost today: staking.seize has no economic effect: staking 0x01b67b11 runs implementation 0x5a444db1 with no processSlashing, notifiersTreasury() is 0, and the source (WalletRegistry.sol 1069-1078) says the submitter keeps its stake.
- Ruled out: approvals at the block: a successful approval ends in reimbursementPool.refund (WalletRegistry.sol 982-987), which reverts because the pool does not authorize the registry; its owner, the council Safe, authorized it for the last approval and withdrew it in one batch. Rejection needs no refund.
- Ruled out: the retired validator 0x0125c897 is not used; slot 152 holds 0x1a5f4f75 and initializeV2_1 already ran (Initialized version 3), so only an upgrade moves the pointer.
- Ruled out: inactivity claims recover signatures in the same call that uses them, so not this issue.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
