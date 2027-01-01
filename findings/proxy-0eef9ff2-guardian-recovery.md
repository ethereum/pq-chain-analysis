---
id: proxy-0eef9ff2-guardian-recovery
format: 2
title: Argent wallet's two exposed guardians meet its 2-of-4 majority
status: confirmed
severity: MEDIUM
justification: Two of the wallet's four guardians have already signed transactions; forging those two meets the 2-of-4 majority.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-09
block: 26588000
contract:
  address: "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  name: "Proxy"
  project: "argent"
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0eef9ff29a845403dc29ed4501ccffe406a16728#code
  proxy_of: "0xb6d64221451edbac7736d4c3da7fc827457dec03"
  copies: 15335
  family: "0x0b44c9be520023d9f6091278e7e5a8853257eb9fb3d78e6951315df59679e3b2"
  upgradeable: "no"
  admin: "none"
value:
  usd: 36881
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
  source: "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  file: "Proxy.sol"
  line: 1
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
  call: "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  fn: implementation()(address)
  is: "0xb6d64221451edbac7736d4c3da7fc827457dec03"
  says: the proxy's implementation, read from the proxy itself
  for:
  - notes
  - proxy_of
- id: noupgrade
  source: "0xb6d64221451edbac7736d4c3da7fc827457dec03"
  file: BaseWallet.sol
  line: 58
  has: address public owner;
  says: BaseWallet declares no upgrade function; the proxy's implementation is fixed at deployment
  for:
  - upgradeable
  - admin
  - notes
- id: authorised
  call: "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  fn: authorised(address)(bool)
  args:
  - "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  is: true
  says: ArgentModule is an authorised module on this wallet
  for:
  - what
  - notes
- id: owner
  call: "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  fn: owner()(address)
  is: "0xc228894219a8b919988c45685292a2f4d826a0a5"
  says: the wallet's current owner
  for:
  - action
  - notes
- id: guardiancount
  call: "0x44da3a8051ba88eab0440db3779cab9d679ae76f"
  fn: guardianCount(address)(uint256)
  args:
  - "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  is: "4"
  says: the wallet has four guardians
  for:
  - evidence-2
  - what
  - justification
- id: guardians
  call: "0x44da3a8051ba88eab0440db3779cab9d679ae76f"
  fn: getGuardians(address)(address[])
  args:
  - "0x0eef9ff29a845403dc29ed4501ccffe406a16728"
  is:
  - "0x447d553ceeb35f82829f1ab9e6469379ac092aa4"
  - "0xaca1c3cd49f9579572b3917d1106cccfc37630b3"
  - "0x3084fd3ee1355405b5c59d920288244c0554b186"
  - "0x6c7bf7824fcfcb8a999ce030c8ca16dd635cd87d"
  says: the wallet's four guardians
  for:
  - what
  - justification
- id: guardian1-nonce
  nonce: "0x447d553ceeb35f82829f1ab9e6469379ac092aa4"
  is: 0
  says: the first guardian has never signed a transaction, so its key is not shown exposed
  for:
  - notes
- id: guardian2-nonce
  nonce: "0xaca1c3cd49f9579572b3917d1106cccfc37630b3"
  is: 48
  min: 1
  says: the second guardian has signed transactions, exposing its ECDSA key
  for:
  - evidence-2
  - justification
  - what
- id: guardian3-nonce
  nonce: "0x3084fd3ee1355405b5c59d920288244c0554b186"
  is: 1
  min: 1
  says: the third guardian has signed a transaction, exposing its ECDSA key
  for:
  - evidence-2
  - justification
  - what
- id: guardian4-code
  code: "0x6c7bf7824fcfcb8a999ce030c8ca16dd635cd87d"
  is: contract
  says: the fourth guardian is a contract, signing through its own owner
  for:
  - notes
  - what
- id: guardian4-owner
  call: "0x6c7bf7824fcfcb8a999ce030c8ca16dd635cd87d"
  fn: owner()(address)
  is: "0xb18469949d86c525614b41d7c39c827e02efbe8a"
  says: the contract guardian's own owner, who signs on its behalf
  for:
  - notes
  - what
- id: guardian4-owner-nonce
  nonce: "0xb18469949d86c525614b41d7c39c827e02efbe8a"
  is: 0
  says: the contract guardian's owner has never signed a transaction, so its key is not shown exposed
  for:
  - notes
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
- id: guardianowner-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/common/Utils.sol
  lines: [168, 180]
  has: function isGuardianOwner(address _guardian, address _owner) internal view returns (bool) {
  says: a contract guardian signs through whichever address its own owner() returns
  for:
  - notes
  - what
- id: revoke-src
  source: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  file: contracts/modules/SecurityManager.sol
  line: 290
  has: function revokeGuardian(address _wallet, address _guardian) external onlyWalletOwnerOrSelf(_wallet) {
  says: the owner can start revoking an exposed guardian directly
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
  data: "0xa5efb2350000000000000000000000000eef9ff29a845403dc29ed4501ccffe406a1672800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: at the block the wallet is unlocked, and multiCall (here with no calls) runs
  for:
  - action
  - notes
- id: locked-move
  call: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  data: "0xa5efb2350000000000000000000000000eef9ff29a845403dc29ed4501ccffe406a1672800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  override:
    "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1":
      stateDiff:
        "0x67d1889d7bb60a634edc56cad0ba0cc1b820a483b235910d2df363b31a7760fe": "0x0000000000000000000000000000000000000000b0ba4da0ffffffffffffffff"
  reverts_with: "BM: wallet locked"
  says: with the lock that a recovery sets, the same multiCall is refused
  for:
  - evidence-3
  - notes
- id: cancel-needs
  call: "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
  data: "0x3b73d67f0000000000000000000000000eef9ff29a845403dc29ed4501ccffe406a1672800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000024c90db4470000000000000000000000000eef9ff29a845403dc29ed4501ccffe406a1672800000000000000000000000000000000000000000000000000000000"
  override:
    "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1":
      stateDiff:
        "0xeaf3a31b47347ca8448e464fe6581017f7379f85c54c3f2894311952e1473872": "0x00000004ffffffffffffffff00000000000000000000000000000000000a77ac"
  is: "0x00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002"
  says: with a recovery under way, cancelling it takes three signatures, so the owner alone can't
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
  note: "tools/verify_card.py, another model, from --prepare: Recovery needs a guardian majority by ECDSA with the owner's signature disallowed; two of four guardians are exposed; owner can revoke them or move funds: MEDIUM."
  claims: "f588d1598afb60315425f43f347140dbfdc1c4bdab2e5af5d2d097aa533373fa"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the proxy's own verified source is copyright Argent Labs (line 1); the guardian, recovery and majority checks re-run at the block."
  claims: "49feb03da3a6ebbad7ecbb8cd10bcb584ac15d5e9e54dfafe9cb95306f61f4fe"
- who: "skylenet:T-01a2d09f-2588-7597-ac78-f2fe64b47251, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2 of 4 guardians exposed, majority 2; executeRecovery locks at once and finalizeRecovery sets a new owner after 48h; multiCall refused while locked and cancel needs 3 signatures."
  claims: "8cbd9b8e080ffebce3369e9d1fa6e92fd756b9242e08071439e5ed127587e621"
related: []
---

## What happens

In this Argent wallet, a majority of the guardians can replace the owner without his signature. Two of its four guardians have signed transactions, which shows the ECDSA keys a quantum attacker needs. Those two are enough: the wallet locks at once, and the attacker owns it after 48 hours.

## Evidence

- [executeRecovery and finalizeRecovery](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1) set a new owner from a guardian majority, recovered by ECDSA, with the owner's own signature disallowed.
- Two of the wallet's four [guardians](https://etherscan.io/address/0x44da3a8051ba88eab0440db3779cab9d679ae76f#readContract) have signed transactions (48 and 1), exposing their keys; the 2-of-4 majority needs exactly that many.
- The owner can [revoke every guardian or move the funds](https://sourcify.dev/server/repo-ui/1/0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1), each in about 36 hours. In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/9660e6eeed508b43e5f0a6a0edf79c4f9e3c08ea/argent-recovery/run.txt), once a recovery starts he alone can't move the funds or cancel it.

## Reviewer notes

### Mechanism

The proxy runs BaseWallet, which has no upgrade function, so its code is fixed. Recovery runs in ArgentModule, one of its authorised modules. executeRecovery is reachable only through the relayer, which asks for a majority of guardian signatures and refuses the owner's (SecurityManager.sol line 127, ArgentModule.sol lines 91-96). Each is recovered with ECDSA (Utils.sol line 56). A contract guardian counts only through its owner's signature (line 149), so no guardian can be post-quantum. After the recovery period anyone can finish it, and the new owner is set (SecurityManager.sol lines 140-148).

Two of the four guardians have sent transactions (48 and 1), and the majority is two. The first guardian, and the key behind the contract guardian, have sent none.

Rating: before an attack the owner can fix it alone, without a protocol change. MEDIUM.

### Checks

- Header facts: this address alone, at block 26,588,000; the family's deployer (2020-03) created this family's code.
- Not uniform: richer wallets of this deployer were skipped as parents where the guardian majority is not shown exposed, or where the wallet runs an older module (a VersionManager) instead of ArgentModule.
- This card is about the guardian path. It needs no owner signature, so it stays open after the owner alone migrates.
- Possibly undercounted: a guardian that has signed only relayed transactions shows nonce 0 and isn't counted as exposed here, though its key may be known from those.
- The fix is open today: the wallet isn't locked and no recovery is pending, so the owner can revoke guardians, or add a trusted address and pay it. Each takes about 36 hours, so it has to be done before an attack.
- Who can stop a recovery: not the owner alone. He can with two honest guardians, in this order: ask to revoke the forged, confirm after 36 hours, then cancel together before the 48 hours end. If they cancel first, the attacker starts again.

### History

- 2026-12-09: filed from the verified ArgentModule, BaseWallet and GuardianStorage reads at block 26,588,000.
- 2027-01-01: the card said the owner can revoke the guardians or move the funds out, but not that this fails once a recovery starts. Run on a fork and corrected (#7179, found by skylenet's sweep, #7165).
