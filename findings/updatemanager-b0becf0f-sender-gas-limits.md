---
id: updatemanager-b0becf0f-sender-gas-limits
format: 2
title: Bridge state updates fail when the relayer's gas limit is too tight
status: candidate
severity: LOW
justification: 'Only the relayer''s own gas limit can fail: the signature checks get all the gas the relayer sends.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  name: UpdateManager
  project: fantom-foundation
  code: verified
  code_url: https://etherscan.io/address/0x50c42deacd8fc9773493ed674b675be577f2634b#code
  proxy_of: '0x50c42deacd8fc9773493ed674b675be577f2634b'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of update transactions for EIP-8151 instead of keeping it close to today's use.
evidence_level: source
checks:
- id: um-update
  source: '0x50c42deacd8fc9773493ed674b675be577f2634b'
  file: contracts/UpdateManager.sol
  lines:
  - 66
  - 72
  has: external onlyRole(RELAY_ROLE) {
  says: update is open only to holders of RELAY_ROLE and writes the state oracle after verification
  for:
  - evidence-1
  - what
- id: um-verify
  source: '0x50c42deacd8fc9773493ed674b675be577f2634b'
  file: contracts/UpdateManager.sol
  line: 69
  has: updateVerifier.verifyUpdate(blockNum, stateRoot, _chainId, newValidators, _proofVerifier, _updateVerifier,
    _exitAdmin, signatures);
  says: every update goes through the verifier's signature check, with no gas amount given
  for:
  - evidence-1
  - justification
  - what
- id: verifier
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: updateVerifier()(address)
  is: '0x72965045a6691e5a74299d1e878f303264d4d910'
  says: the manager checks updates with registry 0x7296
  for:
  - evidence-1
  - what
- id: recover
  source: '0x72965045a6691e5a74299d1e878f303264d4d910'
  file: contracts/ValidatorsRegistry.sol
  lines:
  - 81
  - 84
  has: address signer = ECDSA.recover(messageHash, signatures[i]);
  says: the registry recovers every signature of the update with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allgas
  source: '0x72965045a6691e5a74299d1e878f303264d4d910'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, which forwards all remaining gas
  for:
  - justification
  - what
- id: chain
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: chainId()(uint256)
  is: '146'
  says: the watched chain is chain 146
  for:
  - what
- id: oracle
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: stateOracle()(address)
  is: '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f'
  says: the manager writes state oracle 0xb7e8
  for:
  - notes
- id: oracle-owner
  call: '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f'
  fn: owner()(address)
  is: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  says: only this manager can update the oracle
  for:
  - what
- id: oracle-guard
  source: '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f'
  file: contracts/StateOracle.sol
  lines:
  - 22
  - 26
  has: require(blockNum > lastBlockNum, "Unable to revert to older state");
  says: the oracle accepts only a newer block from its owner
  for:
  - notes
- id: oracle-time
  call: '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f'
  fn: lastUpdateTime()(uint256)
  is: '1794964883'
  says: the oracle was last updated at 2026-11-18 01:21 UTC, 4,596 seconds before the block
  for:
  - evidence-2
  - what
- id: relay-role
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: RELAY_ROLE()(bytes32)
  is: '0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7'
  says: the relay role's id
  for:
  - notes
- id: relayer
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7'
  - '0x11b0e7bef4046dd43b09489926f30514584b1161'
  is: true
  says: 0x11b0 holds RELAY_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relayer-code
  code: '0x11b0e7bef4046dd43b09489926f30514584b1161'
  is: empty
  says: the relayer is an account without code, which sets its own gas limit
  for:
  - notes
- id: relayer-nonce
  nonce: '0x11b0e7bef4046dd43b09489926f30514584b1161'
  is: 16655
  says: the relayer has sent 16,655 transactions by the block
  for:
  - action
  - what
- id: role-admin
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7'
  is: '0xf332bf0a3b0e0c7961f2ab179184e8d3d849d12d0319ce7cf34b95605336f897'
  says: RELAY_ADMIN_ROLE grants and revokes the relay role
  for:
  - notes
- id: init-version
  storage: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 2
  says: the manager is initialized at version 2, so initializeRelayRole has run
  for:
  - notes
- id: monitor
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: activityMonitor()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no activity monitor is set, so update skips markActivity
  for:
  - notes
- id: fastlane
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: fastLaneInUse()(bool)
  is: false
  says: no fast-lane reward is pending at the block
  for:
  - notes
- id: quorum
  call: '0x72965045a6691e5a74299d1e878f303264d4d910'
  fn: getQuorum()(uint256)
  is: '533'
  says: the registry's quorum is 533 of a total weight of 800
  for:
  - notes
- id: total
  call: '0x72965045a6691e5a74299d1e878f303264d4d910'
  fn: totalWeight()(uint256)
  is: '800'
  says: the validators' total weight is 800
  for:
  - notes
- id: reg-owner
  call: '0x72965045a6691e5a74299d1e878f303264d4d910'
  fn: owner()(address)
  is: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  says: the registry is owned by this manager, so only signed updates change validators
  for:
  - notes
- id: tx-update
  tx: '0x5f44386be2b31571c78a17cd70f2e57ca2ccf2812a49e1b351e27a5cbb3e56ce'
  to: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  ok: true
  says: a relayer update to this manager succeeded at block 26,369,588
  for:
  - action
  - evidence-2
  - what
- id: bridge-oracle
  call: '0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20'
  fn: stateOracle()(address)
  is: '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f'
  says: the bridge reads the oracle this manager writes
  for:
  - evidence-3
  - what
  - whose
- id: bridge-dead
  call: '0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20'
  fn: deadState()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the bridge has not been declared dead at the block
  for:
  - notes
- id: bridge-deposit
  source: '0xade2ef0101278fe11490f2ee2aad7915a094ade9'
  file: contracts/TokenDeposit.sol
  lines:
  - 71
  - 83
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: users deposit their tokens into the bridge
  for:
  - whose
- id: bridge-claim
  source: '0xade2ef0101278fe11490f2ee2aad7915a094ade9'
  file: contracts/TokenDeposit.sol
  lines:
  - 92
  - 100
  has: IERC20(token).safeTransfer(user, amount);
  says: the bridge pays a claim proven against the oracle's last valid state
  for:
  - evidence-3
  - what
  - whose
- id: bridge-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20'
  is: '1701547563623946026291'
  says: the bridge holds 1,701 WETH
  for:
  - evidence-3
  - whose
- id: team
  source: '0x50c42deacd8fc9773493ed674b675be577f2634b'
  file: contracts/UpdateManager.sol
  line: 13
  has: /// @custom:security-contact security@fantom.foundation
  says: the source names the Fantom Foundation as its security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b0becf0f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW PQ-18, candidate: the bridge update manager''s validator recoveries get all remaining gas;
    update 0x5f44386b used 154,690 of 157,085 with 8 recoveries, so tight relayer limits run out under EIP-8151.
    Live at the block. No more-gas replay on record, so the card does not claim one. Refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: um-verify recovers every validator signature with all gas; relayer active; step 6: live, last update 4,596 s before the block"
  claims: "c3e9cbc30994b72a5bcd11fe8eae0b73cd18567eca1f0ccc68e7270661416693"
related: []
---

## What happens

This manager writes the state root of chain 146 into the oracle a bridge pays claims from, after recovering every validator signature on the update with ECDSA. Its relayer is active at the block; a gas limit close to today's use runs out once each recovery costs more.

## Evidence

- [update](https://etherscan.io/address/0x50c42deacd8fc9773493ed674b675be577f2634b#code) is open to relayers only and has the registry recover each signature with ECDSA.
- [An update](https://etherscan.io/tx/0x5f44386be2b31571c78a17cd70f2e57ca2ccf2812a49e1b351e27a5cbb3e56ce) by the relay role's holder; the oracle was last updated on 2026-11-18.
- [The bridge](https://etherscan.io/address/0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20#code) pays users' claims proven against this oracle and holds 1,701 WETH.

## Reviewer notes

### Mechanism

update (UpdateManager lines 66-95, implementation 0x50c4) is onlyRole(RELAY_ROLE); it calls updateVerifier.verifyUpdate (line 69) on registry 0x7296 (updateVerifier() at the block), which recovers every signature with OpenZeppelin ECDSA.recover (ValidatorsRegistry line 82; ECDSA line 148 uses the ecrecover builtin, which forwards all remaining gas), needs a stored weight, ascending signers and weight above two thirds of 800 or getQuorum (533 at the block). Then it calls StateOracle 0xb7e8 update (onlyOwner, owner is this manager; blockNum must grow), may set the bridge's proof verifier and exit administrator, the verifier and validators. No gas amount is fixed in this path, so the only gas that can fall short is the relayer's limit. Tx 0x5f44386b (block 26,369,588, nonce 16,577 of relayer 0x11b0) carried 8 signatures and used 154,690 of a 157,085 limit (receipt), 2,395 to spare; under EIP-8151 each cold recovery costs up to 3,100 more. Guards at the block: RELAY_ROLE held by 0x11b0 (an account without code, nonce 16,655); its role admin is RELAY_ADMIN_ROLE (initializer version 2); activityMonitor is zero, so markActivity is skipped; fastLaneInUse is false, so no reward transfer; the oracle was last updated at 1794964883, 4,596 seconds before the block. The path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: verifyUpdate uses ECDSA.recover, whose ecrecover call forwards all gas (ECDSA line 148); this is not a fixed-gas card.
- Ruled out: a closed path: the relayer holds RELAY_ROLE, the oracle was updated 4,596 seconds before the block and the bridge's deadState is zero; nothing on the path is paused.
- Ruled out: the registry's own migration notice: the validators' keys are a separate issue of registry 0x72965045, a row of its own; the older registry 0xbcba1f21 has its own card.
- Ruled out: a reward transfer that could fail: fastLaneInUse is false at the block; it becomes true only when someone pays fastLaneFee (6.5e15 wei) through payFastLane.

### Questions

- This row's dossier lists no replay of 0x5f44386be2b31571c78a17cd70f2e57ca2ccf2812a49e1b351e27a5cbb3e56ce; the older registry's card says it fails under EIP-8151 alone. Please add its today and eip8151_more_gas runs so the card can state that more gas fixes it and how much more it uses.
- Who holds DEFAULT_ADMIN_ROLE (upgrade, grant roles) and RELAY_ADMIN_ROLE (grant RELAY_ROLE) on this manager, and does any address other than 0x11b0e7bef4046dd43b09489926f30514584b1161 hold RELAY_ROLE? Only RoleGranted logs show it.
- The full hash of the second failing transaction noted as 0x26e85d46... was not available to this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
