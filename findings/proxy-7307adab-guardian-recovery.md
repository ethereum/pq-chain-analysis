---
id: proxy-7307adab-guardian-recovery
format: 2
title: Argent wallet's exposed guardian majority can replace its owner
status: confirmed
severity: MEDIUM
justification: One already-exposed guardian meets the 1-of-2 majority needed to replace the owner and drain the wallet.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-09
block: 26588000
contract:
  address: "0x7307adab9570df1eea17114f7122d1b33a8dade1"
  name: "Proxy"
  project: "argent"
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7307adab9570df1eea17114f7122d1b33a8dade1#code
  proxy_of: "0x29b94b045a0b828d9eb99136a16d97c7ff3d2600"
  copies: 9742
  family: "0x4199d772e50ca1a7f9b3248b5849ce0d15e392abf72e815dbc237385e9c3d338"
  upgradeable: "no"
  admin: "none"
value:
  usd: 144859
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Revoke every guardian, since Argent guardians sign only by ECDSA and recovery needs one, or move the funds
  to post-quantum control.
evidence_level: executed
checks:
- id: project-argent
  source: "0x7307adab9570df1eea17114f7122d1b33a8dade1"
  file: "Proxy.sol"
  line: 3
  has: "Copyright (C) 2018  Argent Labs Ltd. <https://argent.xyz>"
  says: "the proxy's own verified source is copyright Argent Labs"
  for: [project]
- id: no-guardian-no-recovery
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/ArgentModule.sol
  line: 94
  has: "require(numberOfSignaturesRequired > 0, \"AM: no guardians set on wallet\");"
  says: recovery cannot run on a wallet with no guardians
  for: [action, evidence-3]
- id: contract-guardian-ecdsa
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/common/Utils.sol
  line: 149
  has: "if (isContract(_guardians[i]) && isGuardianOwner(_guardians[i], _guardian)) {"
  says: a contract guardian counts only through the ECDSA signature of its owner, so no guardian can be post-quantum
  for: [action, evidence-3]
- id: impl
  call: "0x7307adab9570df1eea17114f7122d1b33a8dade1"
  fn: implementation()(address)
  is: "0x29b94b045a0b828d9eb99136a16d97c7ff3d2600"
  says: the proxy's implementation, read from the proxy itself
  for:
  - notes
  - proxy_of
- id: noupgrade
  source: "0x29b94b045a0b828d9eb99136a16d97c7ff3d2600"
  file: BaseWallet.sol
  line: 107
  has: address public override owner;
  says: BaseWallet declares no upgrade function; the proxy's implementation is fixed at deployment
  for:
  - upgradeable
  - admin
  - notes
- id: authorised
  call: "0x7307adab9570df1eea17114f7122d1b33a8dade1"
  fn: authorised(address)(bool)
  args:
  - "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  is: true
  says: ArgentModule is an authorised module on this wallet
  for:
  - what
  - notes
- id: owner
  call: "0x7307adab9570df1eea17114f7122d1b33a8dade1"
  fn: owner()(address)
  is: "0x90b636233e062ca9d1f68441e0176011778d931b"
  says: the wallet's current owner
  for:
  - action
  - notes
- id: guardiancount
  call: "0x44da3a8051ba88eab0440db3779cab9d679ae76f"
  fn: guardianCount(address)(uint256)
  args:
  - "0x7307adab9570df1eea17114f7122d1b33a8dade1"
  is: "2"
  says: the wallet has two guardians
  for:
  - evidence-2
  - what
  - justification
- id: guardians
  call: "0x44da3a8051ba88eab0440db3779cab9d679ae76f"
  fn: getGuardians(address)(address[])
  args:
  - "0x7307adab9570df1eea17114f7122d1b33a8dade1"
  is:
  - "0x5474691dba21d4b18297ae6edbc8fa083a5034a7"
  - "0x54d81ecdc6aa8663702862aa99ab0384446bf32c"
  says: the wallet's two guardians
  for:
  - what
  - justification
- id: guardian1-nonce
  nonce: "0x5474691dba21d4b18297ae6edbc8fa083a5034a7"
  is: 0
  says: the first guardian has never signed a transaction, so its key is not shown exposed
  for:
  - notes
- id: guardian2-nonce
  nonce: "0x54d81ecdc6aa8663702862aa99ab0384446bf32c"
  is: 26
  min: 1
  says: the second guardian has signed transactions, exposing its ECDSA key
  for:
  - evidence-2
  - justification
  - what
- id: executerecovery-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 127
  has: function executeRecovery(address _wallet, address _recovery) external onlySelf() notWhenRecovery(_wallet) {
  says: executeRecovery, reachable only through the relayer, sets a pending new owner
  for:
  - evidence-1
  - what
- id: finalizerecovery-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  lines: [140, 148]
  has: IWallet(_wallet).setOwner(recoveryOwner);
  says: finalizeRecovery, callable by anyone once the recovery period is over, sets the new owner
  for:
  - evidence-1
  - what
- id: majority-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/ArgentModule.sol
  lines: [91, 96]
  has: uint numberOfSignaturesRequired = _majorityOfGuardians(_wallet);
  says: executeRecovery needs a majority of guardian signatures and disallows the owner's signature
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/common/Utils.sol
  line: 56
  has: address recoveredAddress = ecrecover(_signedHash, v, r, s);
  says: each guardian signature is recovered with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: revoke-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 290
  has: function revokeGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) {
  says: the owner can start revoking the exposed guardian directly
  for:
  - action
  - evidence-3
- id: confirmrevoke-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 307
  has: function confirmGuardianRevokation(address _wallet, address _guardian) external {
  says: after the security period, anyone can confirm the revocation and remove the exposed guardian
  for:
  - action
  - evidence-3
- id: multicall-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/TransactionManager.sol
  line: 68
  has: function multiCall(
  says: multiCall is how the owner moves the wallet's funds
  for:
  - action
  - evidence-3
- id: owner-signs-alone
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/ArgentModule.sol
  lines: [74, 86]
  has: return (1, OwnerSignature.Required);
  says: the owner's signature alone is enough to move funds or to ask for a guardian's revocation
  for:
  - action
  - evidence-3
- id: trusted-only
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/TransactionManager.sol
  lines: [80, 83]
  has: isWhitelisted(_wallet, spender)
  says: with that signature alone the wallet pays only a trusted address or an authorised app
  for:
  - evidence-3
  - notes
- id: trusted-wait
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/TransactionManager.sol
  line: 166
  has: uint256 whitelistAfter = block.timestamp + whitelistPeriod;
  says: a new trusted address counts only after a wait
  for:
  - evidence-3
  - notes
- id: revoke-wait
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 297
  has: config.pending[id] = block.timestamp + securityPeriod;
  says: a revocation can be confirmed only after a wait
  for:
  - evidence-3
  - notes
- id: recovery-locks
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 131
  has: _setLock(_wallet, block.timestamp + lockPeriod, SecurityManager.executeRecovery.selector);
  says: starting a recovery locks the wallet at once
  for:
  - what
  - evidence-3
  - notes
- id: open-move
  call: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  data: "0xa5efb2350000000000000000000000007307adab9570df1eea17114f7122d1b33a8dade100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: at the block the wallet is unlocked, and multiCall (here with no calls) runs
  for:
  - action
  - notes
- id: locked-move
  call: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  data: "0xa5efb2350000000000000000000000007307adab9570df1eea17114f7122d1b33a8dade100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  override:
    "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1":
      stateDiff:
        "0x790b3b270cef0255883a9f8e5ca76c4950026f0076f863b5c0a4f7ed0d4771f4": "0x0000000000000000000000000000000000000000b0ba4da0ffffffffffffffff"
  reverts_with: "BM: wallet locked"
  says: with the lock that a recovery sets, the same multiCall is refused
  for:
  - evidence-3
  - notes
- id: cancel-needs
  call: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  data: "0x3b73d67f0000000000000000000000007307adab9570df1eea17114f7122d1b33a8dade100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000024c90db4470000000000000000000000007307adab9570df1eea17114f7122d1b33a8dade100000000000000000000000000000000000000000000000000000000"
  override:
    "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1":
      stateDiff:
        "0x2aeb42fd503ce4d7d91cae52faab052b2e73f9d2b681527c1d079868cda8754d": "0x00000002ffffffffffffffff00000000000000000000000000000000000a77ac"
  is: "0x00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002"
  says: with a recovery under way, cancelling it takes two signatures, so the owner alone can't
  for:
  - evidence-3
  - notes
- id: recovery-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9660e6eeed508b43e5f0a6a0edf79c4f9e3c08ea/argent-recovery/run.txt"
  says: on a fork, test keys in the guardians' places take all its ETH; the owner alone can't stop it
  for:
  - what
  - evidence-3
  - justification
  - notes
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-12
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Argent recovery needs a guardian majority recovered by ECDSA, owner signature disallowed; the exposed guardians meet it; the owner can revoke them: MEDIUM."
  claims: "0fcc8f4b7fe4f3a9e998a1ca491188b7c3ec0738f6792238311c588e39373c59"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the proxy's own verified source is copyright Argent Labs (line 3); the guardian, recovery and majority checks re-run at the block."
  claims: "06be976ab027d4262a40b72801d733778878caa0f9f56aeb236a0d06d7df2240"
- who: "skylenet:T-01a2d09f-2588-7597-ac78-f2fe64b47251, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1 of 2 guardians exposed, majority 1; executeRecovery locks at once and finalizeRecovery sets a new owner after 48h; multiCall refused while locked and cancel needs 2 signatures."
  claims: "ac9ae45420093d7a179a7929798645bce16c739b6f8e1d58a005e0c3b2a53121"
related: []
---

## What happens

In this Argent wallet, a majority of the guardians can replace the owner without his signature. One of its two guardians has signed 26 transactions, which shows the ECDSA key a quantum attacker needs. That one is enough: the wallet locks at once, and the attacker owns it after 48 hours.

## Evidence

- [executeRecovery and finalizeRecovery](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1) set a new owner from a guardian majority, recovered by ECDSA, with the owner's own signature disallowed.
- One of the wallet's two [guardians](https://etherscan.io/address/0x54d81ecdc6aa8663702862aa99ab0384446bf32c) has sent 26 transactions, exposing its key; the 1-of-2 majority needs only one.
- The owner can [revoke every guardian or move the funds](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1), each in about 36 hours. In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/9660e6eeed508b43e5f0a6a0edf79c4f9e3c08ea/argent-recovery/run.txt), once a recovery starts he alone can't move the funds or cancel it.

## Reviewer notes

### Mechanism

The proxy runs BaseWallet, which has no upgrade function, so its code is fixed. Recovery runs in ArgentModule, one of its authorised modules. executeRecovery is reachable only through the relayer, which asks for a majority of guardian signatures and refuses the owner's (SecurityManager.sol line 127, ArgentModule.sol lines 91-96). Each is recovered with ECDSA (Utils.sol line 56). A contract guardian counts only through its owner's signature (line 149), so no guardian can be post-quantum. After the recovery period anyone can finish it, and the new owner is set (SecurityManager.sol lines 140-148).

The majority is one of two, and the other guardian has sent no transaction.

Rating: before an attack the owner can fix it alone, without a protocol change. MEDIUM.

### Checks

- Header facts: this address alone, at block 26,588,000; the family's deployer (2020-10) created this family's code. This is the richest wallet of the family whose guardian majority is shown exposed, by ETH plus the scaffold's priced tokens at the block.
- Not uniform: richer wallets of this deployer were skipped as parents where the guardian majority is not shown exposed, or where the wallet runs an older module (a VersionManager) instead of ArgentModule.
- This card is about the guardian path. It needs no owner signature, so it stays open after the owner alone migrates.
- Possibly undercounted: a guardian that has signed only relayed transactions shows nonce 0 and isn't counted as exposed here, though its key may be known from those.
- The fix is open today: the wallet isn't locked and no recovery is pending, so the owner can revoke guardians, or add a trusted address and pay it. Each takes about 36 hours, so it has to be done before an attack.
- Who can stop a recovery: not the owner alone. He can with one honest guardian, in this order: ask to revoke the forged, confirm after 36 hours, then cancel together before the 48 hours end. If they cancel first, the attacker starts again.

### History

- 2026-12-09: filed from the verified ArgentModule, BaseWallet and GuardianStorage reads at block 26,588,000, as the family's richest exposed parent (replacing a less valuable one).
- 2027-01-01: the card said the owner can revoke the guardians or move the funds out, but not that this fails once a recovery starts. Run on a fork and corrected (#7179, found by skylenet's sweep, #7165).
