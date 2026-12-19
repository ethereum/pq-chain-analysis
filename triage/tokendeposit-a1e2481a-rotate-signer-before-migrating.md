---
id: tokendeposit-a1e2481a-rotate-signer-before-migrating
format: 2
title: Sonic Gateway claims stall if enough validators' accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit the validator signatures; signers with code cannot vouch there and only a signed update
  replaces keys.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"
  name: "TokenDeposit"
  project: sonic
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20#code
  proxy_of: "0xade2ef0101278fe11490f2ee2aad7915a094ade9"
  copies: 1
  family: null
  upgradeable: "yes"
  admin: "0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0"
value:
  usd: 2783785
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
unfixed: third-party
action: Rotate any validator key through a signed update before that validator's account takes real code.
evidence_level: source
checks:
- id: claim-proof
  source: '0xade2ef0101278fe11490f2ee2aad7915a094ade9'
  file: contracts/TokenDeposit.sol
  line: 96
  has: IProofVerifier(proofVerifier).verifyProof(bridge, getWithdrawalSlotIndex(id), expectedHash, lastValidState(), proof);
  says: a claim pays out only after a proof verifies against the last state the oracle recorded
  for:
  - what
  - evidence-1
- id: state-from-oracle
  source: '0xade2ef0101278fe11490f2ee2aad7915a094ade9'
  file: contracts/TokenDeposit.sol
  line: 177
  has: return IStateOracle(stateOracle).lastState();
  says: that state comes from the state oracle
  for:
  - evidence-1
  - what
- id: oracle-owner
  call: '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f'
  fn: owner()(address)
  is: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  says: only the update manager can write the oracle's state root
  for:
  - evidence-2
  - notes
- id: update-relay
  source: '0x50c42deacd8fc9773493ed674b675be577f2634b'
  file: contracts/UpdateManager.sol
  line: 66
  has: external onlyRole(RELAY_ROLE)
  says: gateway relayers holding the relay role submit the state updates
  for:
  - justification
  - what
- id: update-verify
  source: '0x50c42deacd8fc9773493ed674b675be577f2634b'
  file: contracts/UpdateManager.sol
  line: 69
  has: updateVerifier.verifyUpdate(blockNum, stateRoot, _chainId, newValidators, _proofVerifier, _updateVerifier, _exitAdmin, signatures);
  says: an update passes only when the validators registry verifies its signature bundle
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0x72965045a6691e5a74299d1e878f303264d4d910'
  file: contracts/ValidatorsRegistry.sol
  line: 82
  has: address signer = ECDSA.recover(messageHash, signatures[i]);
  says: the registry recovers each update signature with ecrecover and weights it against the stored validators
  for:
  - what
  - justification
- id: quorum
  call: '0x72965045a6691e5a74299d1e878f303264d4d910'
  fn: getQuorum()(uint256)
  is: '533'
  says: an update needs weight above 533 of the validators' total
  for:
  - what
  - justification
- id: weight
  call: '0x72965045a6691e5a74299d1e878f303264d4d910'
  fn: totalWeight()(uint256)
  is: '800'
  says: the validator set's total weight is 800
  for:
  - what
  - justification
- id: set-only-by-update
  source: '0x72965045a6691e5a74299d1e878f303264d4d910'
  file: contracts/ValidatorsRegistry.sol
  line: 29
  has: function setValidators(bytes calldata newValidatorsBytes) onlyOwner external {
  says: a new validator set is installed only by the registry's owner, the update manager, from a verified update
  for:
  - justification
  - action
  - evidence-2
- id: dead-window
  source: '0xade2ef0101278fe11490f2ee2aad7915a094ade9'
  file: contracts/TokenDeposit.sol
  lines:
  - 149
  - 158
  has: lastUpdateTime < block.timestamp - TIME_UNTIL_DEAD
  says: after 200 days without an update the deposit marks itself dead from the oracle's last state
  for:
  - evidence-3
  - notes
- id: fail-safe
  source: '0x7390251bf35aa7ea7c196fc4750bd5d6c5918329'
  file: contracts/DirectExitAdministrator.sol
  lines:
  - 22
  - 39
  has: deposit.withdrawWhileDead(msg.sender, token, amount);
  says: once the bridge is dead, users prove their balances and withdraw from the deposit through the exit administrator
  for:
  - evidence-3
  - notes
- id: project
  ref: https://github.com/DefiLlama/DefiLlama-Adapters/blob/4a7894cb9dbb9d1705b16320395167cf29b63422/projects/sonic-gateway/index.js
  says: DefiLlama's sonic-gateway adapter tracks this address as the Sonic Gateway escrow on Ethereum
  for:
  - project
sources:
- who: "skylenet:T-01a28ecd-1e7d-72b2-8e14-d26f5abdcc63, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- validatorsregistry-72965045-rotate-signer-before-migrating
- updatemanager-b0becf0f-sender-gas-limits
---

## What happens

The Sonic Gateway's Ethereum deposit releases bridged tokens only against a state root recorded by a validator-signed
update, which relayers submit. Enough validators' accounts taking real code stops those updates, so claims stall until
the decayed quorum accepts or the 200-day fail-safe opens.

## Evidence

- [Claims](https://etherscan.io/address/0xade2ef0101278fe11490f2ee2aad7915a094ade9#code) pay out only after a proof
  verifies against the state oracle's last root.
- An [update](https://etherscan.io/address/0x50c42deacd8fc9773493ed674b675be577f2634b#code) of that state needs a
  recovered weight above two thirds of the validators' 800, and only such an update installs new validators.
- After 200 days without an update the deposit marks itself dead, and an
  [exit administrator](https://etherscan.io/address/0x7390251bf35aa7ea7c196fc4750bd5d6c5918329#code) pays users out
  with proofs.

## Reviewer notes

### Mechanism

claim and claimFor (TokenDeposit.sol 87-103) verify a merkle proof through the MPTProofVerifier against lastValidState
(177), which reads the state oracle 0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f. The oracle writes only from its owner,
the update manager proxy 0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4 (StateOracle.sol 22). The update manager's update
(UpdateManager.sol 66, implementation 0x50c42deacd8fc9773493ed674b675be577f2634b) is gated to relay-role relayers and
passes the signature bundle to the validators registry 0x72965045a6691e5a74299d1e878f303264d4d910 (69), which recovers
each signature (ValidatorsRegistry.sol 82) against its stored weights and needs weight above two thirds (91; getQuorum
decays to 55% after 5 days without an update and 33% after 189). setValidators (29) writes a new set only from the
registry's owner, that is only from a verified update, so the set replaces itself the way the Wormhole guardians do.
A validator whose account has real code recovers nothing there, so its weight stops counting; when enough weight
stops, updates revert until the decayed quorum accepts the survivors, and if updates never resume, fetchDeadStatus
(TokenDeposit.sol 149-158) sets the dead state 200 days after the last update and the DirectExitAdministrator
(DirectExitAdministrator.sol 22-39) pays withdrawals with proofs against it.

### Checks

- The claim path takes no signature of its own: the MPTProofVerifier 0x921b147a90ef738bbb7c2c89d88ea9d8af3e9306 checks
  merkle proofs only.
- The quorum and weight reads above are at block 26,660,000; the registry's set held 8 validators.
- The deposit's owner 0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0 upgrades the deposit; it cannot write the validators
  registry, which is not a proxy and takes sets only from the update manager.
- The escrow holds deposits of users bridging between Ethereum and Sonic; the fail-safe pays them back, so the value
  stays theirs.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover
  (relayers submit).

