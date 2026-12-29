---
id: proxy-7ed4e25a-guardian-recovery
format: 2
title: Argent wallet's exposed guardian majority can replace its owner
status: candidate
severity: MEDIUM
justification: Three of the wallet's four guardians have already signed transactions; forging two of them meets
  the 2-of-4 majority.
category: quantum-exposure
pattern: PQ-12
study: null
as_of: 2026-12-09
block: 26588000
contract:
  address: '0x7ed4e25a5b8415a41c00eada4b992ce3f9828d44'
  name: Proxy
  project: argent
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x7ed4e25a5b8415a41c00eada4b992ce3f9828d44#code
  proxy_of: '0x29b94b045a0b828d9eb99136a16d97c7ff3d2600'
  copies: 2660
  family: '0xd7a7fc77e34ab01dd6e1cbf3ac6613dcd44d6a7f91c7ffa10ba110e540fbf801'
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Revoke every guardian, since Argent guardians sign only by ECDSA and recovery needs one, or move the funds
  to post-quantum control.
evidence_level: source
checks:
- id: project-argent
  source: '0x7ed4e25a5b8415a41c00eada4b992ce3f9828d44'
  file: Proxy.sol
  line: 1
  has: Copyright (C) 2018  Argent Labs Ltd. <https://argent.xyz>
  says: the proxy's own verified source is copyright Argent Labs
  for:
  - project
- id: no-guardian-no-recovery
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/ArgentModule.sol
  line: 94
  has: 'require(numberOfSignaturesRequired > 0, "AM: no guardians set on wallet");'
  says: recovery cannot run on a wallet with no guardians
  for:
  - action
  - evidence-3
- id: contract-guardian-ecdsa
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/common/Utils.sol
  line: 149
  has: if (isContract(_guardians[i]) && isGuardianOwner(_guardians[i], _guardian)) {
  says: a contract guardian counts only through the ECDSA signature of its owner, so no guardian can be post-quantum
  for:
  - action
  - evidence-3
- id: impl
  call: '0x7ed4e25a5b8415a41c00eada4b992ce3f9828d44'
  fn: implementation()(address)
  is: '0x29b94b045a0b828d9eb99136a16d97c7ff3d2600'
  says: the proxy's implementation, read from the proxy itself
  for:
  - notes
  - proxy_of
- id: noupgrade
  source: '0x29b94b045a0b828d9eb99136a16d97c7ff3d2600'
  file: BaseWallet.sol
  line: 107
  has: address public override owner;
  says: BaseWallet declares no upgrade function; the proxy's implementation is fixed at deployment
  for:
  - upgradeable
  - admin
  - notes
- id: authorised
  call: '0x7ed4e25a5b8415a41c00eada4b992ce3f9828d44'
  fn: authorised(address)(bool)
  args:
  - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  is: 'true'
  says: ArgentModule is an authorised module on this wallet
  for:
  - what
  - notes
- id: owner
  call: '0x7ed4e25a5b8415a41c00eada4b992ce3f9828d44'
  fn: owner()(address)
  is: '0xf325f1e4eff213f9ebddcbf2fc4bc73494ef8d83'
  says: the wallet's current owner
  for:
  - action
  - notes
- id: executerecovery-src
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/SecurityManager.sol
  line: 127
  has: function executeRecovery(address _wallet, address _recovery) external onlySelf() notWhenRecovery(_wallet)
    {
  says: executeRecovery, reachable only through the relayer, sets a pending new owner
  for:
  - evidence-1
  - what
- id: finalizerecovery-src
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/SecurityManager.sol
  lines:
  - 140
  - 148
  has: IWallet(_wallet).setOwner(recoveryOwner);
  says: finalizeRecovery, callable by anyone once the recovery period is over, sets the new owner
  for:
  - evidence-1
  - what
- id: majority-src
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/ArgentModule.sol
  lines:
  - 91
  - 96
  has: uint numberOfSignaturesRequired = _majorityOfGuardians(_wallet);
  says: executeRecovery needs a majority of guardian signatures and disallows the owner's signature
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-src
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/common/Utils.sol
  line: 56
  has: address recoveredAddress = ecrecover(_signedHash, v, r, s);
  says: each guardian signature is recovered with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: revoke-src
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/SecurityManager.sol
  line: 290
  has: function revokeGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) {
  says: the owner can start revoking the exposed guardian directly
  for:
  - action
  - evidence-2
  - what
- id: confirmrevoke-src
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/SecurityManager.sol
  line: 307
  has: function confirmGuardianRevokation(address _wallet, address _guardian) external {
  says: after the security period, anyone can confirm the revocation and remove the exposed guardian
  for:
  - action
  - evidence-2
  - what
- id: multicall-src
  source: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  file: contracts/modules/TransactionManager.sol
  line: 68
  has: function multiCall(
  says: the owner's own signature alone, relayed, lets the wallet move its funds out while unlocked
  for:
  - action
  - evidence-2
  - what
- id: guardiancount
  call: '0x44da3a8051ba88eab0440db3779cab9d679ae76f'
  fn: guardianCount(address)(uint256)
  args:
  - '0x7ed4e25a5b8415a41c00eada4b992ce3f9828d44'
  is: '4'
  says: the wallet has four guardians
  for:
  - what
  - justification
- id: guardians
  call: '0x44da3a8051ba88eab0440db3779cab9d679ae76f'
  fn: getGuardians(address)(address[])
  args:
  - '0x7ed4e25a5b8415a41c00eada4b992ce3f9828d44'
  is:
  - '0x3b8a414dadfd5070110d4e6471dd4eb2f64db1b2'
  - '0x5434289767bb094dadbb8d1e5d58b47ca5729063'
  - '0x41c9fcdad663947f100f692c9ad63aa109f299de'
  - '0x54ca821f72993baa916451b96fbed6d014179191'
  says: the wallet's four guardians
  for:
  - what
  - justification
- id: guardian1-code
  code: '0x3b8a414dadfd5070110d4e6471dd4eb2f64db1b2'
  is: empty
  says: guardian 1 is an account, which signs with its own key
  for:
  - notes
- id: guardian1-nonce
  nonce: '0x3b8a414dadfd5070110d4e6471dd4eb2f64db1b2'
  is: 0
  says: guardian 1 has never sent a transaction, so its key is not shown exposed
  for:
  - notes
- id: guardian2-code
  code: '0x5434289767bb094dadbb8d1e5d58b47ca5729063'
  is: empty
  says: guardian 2 is an account, which signs with its own key
  for:
  - what
  - justification
  - evidence-2
- id: guardian2-nonce
  nonce: '0x5434289767bb094dadbb8d1e5d58b47ca5729063'
  is: 623
  min: 1
  says: guardian 2 has sent 623 transactions, exposing its ECDSA key
  for:
  - what
  - justification
  - evidence-2
- id: guardian3-code
  code: '0x41c9fcdad663947f100f692c9ad63aa109f299de'
  is: empty
  says: guardian 3 is an account, which signs with its own key
  for:
  - what
  - justification
  - evidence-2
- id: guardian3-nonce
  nonce: '0x41c9fcdad663947f100f692c9ad63aa109f299de'
  is: 54
  min: 1
  says: guardian 3 has sent 54 transactions, exposing its ECDSA key
  for:
  - what
  - justification
  - evidence-2
- id: guardian4-code
  code: '0x54ca821f72993baa916451b96fbed6d014179191'
  is: empty
  says: guardian 4 is an account, which signs with its own key
  for:
  - what
  - justification
  - evidence-2
- id: guardian4-nonce
  nonce: '0x54ca821f72993baa916451b96fbed6d014179191'
  is: 20
  min: 1
  says: guardian 4 has sent 20 transactions, exposing its ECDSA key
  for:
  - what
  - justification
  - evidence-2
- id: unlocked
  call: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  fn: isLocked(address)(bool)
  args:
  - '0x7ed4e25a5b8415a41c00eada4b992ce3f9828d44'
  is: false
  says: the wallet is not locked, so its owner can act
  for:
  - action
- id: no-recovery
  call: '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  fn: getRecovery(address)(address,uint64,uint32)
  args:
  - '0x7ed4e25a5b8415a41c00eada4b992ce3f9828d44'
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - '0'
  says: no recovery is pending on the wallet
  for:
  - action
sources:
- who: CPerezz:01a257f1
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-12
reviews: []
related:
- proxy-584eaaab-guardian-recovery
---

## What happens

This Argent wallet's recovery lets a majority of its guardians replace the owner with no owner signature. Three of its four guardians have already signed transactions, exposing the ECDSA keys a quantum computer would need to forge; that meets the majority.

## Evidence

- [executeRecovery and finalizeRecovery](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1) set a new owner from a guardian majority, recovered by ECDSA, with the owner's own signature disallowed.
- Three of the wallet's four [guardians](https://etherscan.io/address/0x44da3a8051ba88eab0440db3779cab9d679ae76f#readContract) have signed transactions (623, 54 and 20), exposing their keys; the 2-of-4 majority needs only two.
- The owner can [revoke every guardian, which stops recovery, or move the wallet's funds out](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1); a new guardian would still sign by ECDSA.

## Reviewer notes

### Mechanism

The same code family as 0x584eaaabf2e13f5542b03548021a292b8f5da423 (the same code), whose reviewed card (proxy-584eaaab-guardian-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,588,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (impl, owner) from this one, the others unchanged.
- Read here by tools/copies.py --guardians, not asked of the card: its 4 guardians, 3 with a key shown exposed, against the 2-of-4 majority; the title, justification, the guardian sentence of What happens, Evidence bullet 2 and checks guardiancount, guardians, guardian1-code, guardian1-nonce, guardian2-code, guardian2-nonce, guardian3-code, guardian3-nonce, guardian4-code, guardian4-nonce, unlocked, no-recovery are written from these reads, the rest is the card's.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-29: Written by script from the reviewed card of the same code (proxy-584eaaab-guardian-recovery), by tools/copies.py --guardians; no reader has read this address.
