---
id: tokendeposit-a1e2481a-rotate-signer-before-migrating
format: 2
title: Sonic Gateway claims stall if enough validators' accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Users can still leave on a proof after 200 days without an update; only signers replace signers, or an upgrade."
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
action: Rotate each validator key through a signed update before its account takes real code, or upgrade the update
  manager to install new keys.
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
- id: relay-holder
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7'
  - '0x11b0e7bef4046dd43b09489926f30514584b1161'
  is: true
  says: the relayer that sends the updates holds the relay role
  for:
  - what
  - notes
- id: registry-owner
  call: '0x72965045a6691e5a74299d1e878f303264d4d910'
  fn: owner()(address)
  is: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  says: the update manager owns the validators registry, so only it calls setValidators
  for:
  - evidence-2
  - justification
- id: manager-upgrade
  source: '0x50c42deacd8fc9773493ed674b675be577f2634b'
  file: contracts/UpdateManager.sol
  line: 63
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: the update manager's admin role upgrades it
  for:
  - what
  - justification
  - action
  - evidence-2
- id: manager-admin
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0'
  is: true
  says: the team's Safe, the deposit's admin, holds the update manager's admin role
  for:
  - what
  - justification
  - action
  - evidence-2
- id: safe-threshold
  call: '0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe acts on 3 of its owners' signatures
  for:
  - notes
- id: exit-admin
  call: '0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20'
  fn: exitAdministrator()(address)
  is: '0x7390251bf35aa7ea7c196fc4750bd5d6c5918329'
  says: the fail-safe is armed, since the dead state is fetched only when an exit administrator is set
  for:
  - evidence-3
  - notes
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
- id: pv
  call: "0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"
  fn: "proofVerifier()(address)"
  is: "0x921b147a90ef738bbb7c2c89d88ea9d8af3e9306"
  says: "the deposit checks proofs with this verifier"
  for:
  - notes
- id: dead-201
  call: "0x7390251bf35aa7ea7c196fc4750bd5d6c5918329"
  data: "0x31f09265000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override:
    '0x921b147a90ef738bbb7c2c89d88ea9d8af3e9306':
      code: '0x00'
    '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000000000000000000000000000000000006a1cab87'
  is: "0x"
  says: "with the last update set 201 days back and the proof taken as valid, a user withdraws 1 WETH through the exit administrator"
  for:
  - evidence-3
  - justification
  - what
  - notes
- id: dead-199
  call: "0x7390251bf35aa7ea7c196fc4750bd5d6c5918329"
  data: "0x31f09265000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override:
    '0x921b147a90ef738bbb7c2c89d88ea9d8af3e9306':
      code: '0x00'
    '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000000000000000000000000000000000006a1f4e87'
  reverts_with: "Bridge is not dead"
  says: "with the last update set 199 days back the same withdrawal is refused"
  for:
  - evidence-3
  - notes
- id: proof-needed
  call: "0x7390251bf35aa7ea7c196fc4750bd5d6c5918329"
  data: "0x31f09265000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override:
    '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000000000000000000000000000000000006a1cab87'
  reverts: true
  says: "with the real verifier an empty proof is refused, so the exit needs a proof of the user's balance"
  for:
  - evidence-3
  - notes
- id: safe-cannot-set
  call: "0x72965045a6691e5a74299d1e878f303264d4d910"
  data: "0x87bdb56d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0"
  reverts: true
  says: "the team's Safe can't set validators by a direct call"
  for:
  - evidence-2
  - justification
sources:
- who: "skylenet:T-01a28ecd-1e7d-72b2-8e14-d26f5abdcc63, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "fixed: only RELAY_ROLE holders send UpdateManager.update (line 66; relayer 0x11b0e7be holds the role, check relay-holder), the gateway operator's own relayers, so the validators' wallets vouch in the operator's transaction (owner's ruling 3 on #3442, applied by the lead on #3915, 2026-12-20). No user submits a validator signature; claims carry merkle proofs only."
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Updates need over 533 of 800 weight by ecrecover; quorum decays to 55% then 33% (read in source); Safe 3-of-4 can upgrade; 200-day exit run. Users lose delay, not funds: INFORMATIONAL holds."
  claims: "fe2a2e8bbffda10bfaf1d52ee55e2f98f4d3bda2b1a6d5d5645399f639cb5082"
related:
- validatorsregistry-72965045-rotate-signer-before-migrating
- updatemanager-b0becf0f-sender-gas-limits
---

## What happens

The Sonic Gateway's Ethereum deposit pays claims only against a state root from a validator-signed update that relayers
submit. If enough validators' accounts take real code, updates stop and claims stall until the quorum decays, the team's
Safe upgrades the updater, or the fail-safe opens.

## Evidence

- [Claims](https://etherscan.io/address/0xade2ef0101278fe11490f2ee2aad7915a094ade9#code) pay out only after a proof
  verifies against the state oracle's last root.
- An [update](https://etherscan.io/address/0x50c42deacd8fc9773493ed674b675be577f2634b#code) needs a recovered weight
  above two thirds of the validators' 800; only such an update, or an upgrade of it by the team's Safe, installs new
  validators.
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
- The Safe 0x9fe65a54 (3 of 4) owns the deposit and holds the manager's DEFAULT_ADMIN_ROLE, which upgrades it (63):
  the way to install keys without the validators' signatures, since the registry is no proxy.
- Relayers: RELAY_ROLE holders 0x11b0e7be (796 manager transactions, blocks 26.0M to 26.66M, XATU) and 0xa55e557a.
  The 8 validators have no code and nonce 0. The fail-safe needs the exit administrator, set.
- The escrow holds the deposits of users who bridge.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover
  (relayers submit).
- 2026-12-20: #3915: read again; named the update manager's upgrade by the team's Safe, added the relay, admin and
  fail-safe checks, and asked whether the amended text covers it.
- 2026-12-20: #3915: the lead ruled it covered (ruling 3 on #3442: only the operator's relay-role holders send
  updates); moved to fixed/ with its own card, as the deposit holds funds the registry's notice does not.
- 2026-12-28: #6046: no direct call replaces a validator, and users, who neither sign nor send updates, lose the claims. Moved from fixed/ to triage/ as unfixed third-party, as validatorsregistry-72965045 in #6042. The 200-day exit was run.
