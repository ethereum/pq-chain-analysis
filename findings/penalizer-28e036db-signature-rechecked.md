---
id: penalizer-28e036db-signature-rechecked
format: 2
title: GSN Penalizer fraud reports fail for relay workers with real code
status: confirmed
severity: MEDIUM
justification: A cheating relay worker with real code escapes the penalty; nothing is locked and the hub cannot
  change its penalizer.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  name: Penalizer
  project: opengsn
  code: verified
  code_url: https://etherscan.io/address/0x28e036db9727a9d5ee9373dbaae14b422d83a017#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy a new Penalizer and relay hub that ask workers with real code through ERC-1271; move relays to them
  before EIP-8151 activates.
evidence_level: source
checks:
- id: ver
  source: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  file: Penalizer.sol
  line: 23
  has: 3.0.0-beta.3+opengsn.penalizer.ipenalizer
  says: the verified source identifies this contract as OpenGSN's Penalizer
  for:
  - project
  - what
- id: rec-repeated
  source: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  file: Penalizer.sol
  lines:
  - 142
  - 146
  has: require(addr1 == addr2, "Different signer");
  says: penalizeRepeatedNonce recovers the signer of both raw transactions with ECDSA and requires one signer
  for:
  - evidence-1
  - what
- id: rec-illegal
  source: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  file: Penalizer.sol
  line: 198
  has: address relay = keccak256(unsignedTx).recover(signature);
  says: penalizeIllegalTransaction recovers the signer of one raw signed transaction
  for:
  - evidence-1
  - what
- id: penalize-call
  source: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  file: Penalizer.sol
  lines:
  - 203
  - 205
  has: hub.penalize(relayWorker, payable(msg.sender));
  says: the recovered address is passed to the hub's penalize with the caller as beneficiary
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  file: ECDSA.sol
  lines:
  - 157
  - 160
  has: if (signer == address(0)) {
  says: the signature is recovered with the ecrecover precompile and a zero address is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-revert
  source: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: a recovery that gives no address reverts
  for:
  - justification
  - what
- id: zero-call
  call: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  fn: penalizeIllegalTransaction(bytes,bytes,address,uint256)()
  args:
  - '0x02f001358459682f00850b498b5fe482520894a329a183fc21ee87f1e33d3e1cfba010aee362e88814ad8b1b0b55000080c0'
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  - '0x8f812fae28a3aa634d97659091d6540fabd234f5'
  - '0'
  from: '0xffffffffffffffffffffffffffffffffffffffff'
  reverts_with: 'ECDSA: invalid signature'
  says: a signature that recovers to no address makes the report revert with ECDSA's invalid-signature error
  for:
  - what
- id: real-call
  call: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  fn: penalizeIllegalTransaction(bytes,bytes,address,uint256)()
  args:
  - '0x02f001358459682f00850b498b5fe482520894a329a183fc21ee87f1e33d3e1cfba010aee362e88814ad8b1b0b55000080c0'
  - '0xafc96e2e8541755ef2fc54886a11af1ca6278b7bdbb23f17fe2773159be2f1327db6c0143bbb97320873ce40e673210fdfd9d64db9f89b8a647e2579d48c71bf1b'
  - '0x8f812fae28a3aa634d97659091d6540fabd234f5'
  - '0'
  from: '0xffffffffffffffffffffffffffffffffffffffff'
  reverts_with: relay manager not staked
  says: with a real worker signature the recovery succeeds and the call reaches the hub, which finds the manager's
    stake already slashed
  for:
  - what
- id: reveal-sim
  call: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  fn: penalizeIllegalTransaction(bytes,bytes,address,uint256)()
  args:
  - '0x02f001358459682f00850b498b5fe482520894a329a183fc21ee87f1e33d3e1cfba010aee362e88814ad8b1b0b55000080c0'
  - '0xafc96e2e8541755ef2fc54886a11af1ca6278b7bdbb23f17fe2773159be2f1327db6c0143bbb97320873ce40e673210fdfd9d64db9f89b8a647e2579d48c71bf1b'
  - '0x8f812fae28a3aa634d97659091d6540fabd234f5'
  - '1'
  from: '0x90e3213641c66b3a59b7c40ad51bbb556017cf71'
  at: 26102274
  is: []
  says: 'the committed reveal succeeds at block 26,102,274: the recovery reaches the hub and slashes the manager''s
    stake'
  for:
  - notes
- id: worker-manager
  call: '0x8f812fae28a3aa634d97659091d6540fabd234f5'
  fn: getWorkerManager(address)(address)
  args:
  - '0x597dde40016d99e060cd252de56e9ef7b3f28301'
  is: '0x4ecfc7deadeea2d1527a3a65957e9d62825ccfb6'
  says: the signer of the revealed transaction is a worker of the manager whose stake was slashed
  for:
  - evidence-3
- id: worker-code
  code: '0x597dde40016d99e060cd252de56e9ef7b3f28301'
  is: empty
  says: the worker's account has no code at the block, so its signature recovers today
  for:
  - notes
- id: hub-penalizer
  call: '0x8f812fae28a3aa634d97659091d6540fabd234f5'
  fn: getPenalizer()(address)
  is: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  says: the GSN relay hub names this contract as its penalizer
  for:
  - evidence-2
  - what
- id: hub-immutable
  source: '0x8f812fae28a3aa634d97659091d6540fabd234f5'
  file: RelayHub.sol
  lines:
  - 46
  - 96
  has: address internal immutable penalizer;
  says: the hub stores its penalizer as an immutable set in the constructor
  for:
  - action
  - evidence-2
  - justification
- id: hub-penalize
  source: '0x8f812fae28a3aa634d97659091d6540fabd234f5'
  file: RelayHub.sol
  lines:
  - 557
  - 570
  has: stakeManager.penalizeRelayManager(relayManager, beneficiary, stakeInfo.stake);
  says: the hub's penalize accepts only this penalizer's call and slashes the worker's manager's stake
  for:
  - evidence-2
  - justification
  - what
- id: hub-withdraw
  source: '0x8f812fae28a3aa634d97659091d6540fabd234f5'
  file: RelayHub.sol
  lines:
  - 204
  - 213
  has: balances[account] = balance - amount[i];
  says: a depositor withdraws its own balance with no signature
  for:
  - justification
- id: sm-unlock
  source: '0x7a79f5f70a91d2deea263d9d1e6d33c8209fdf3b'
  file: StakeManager.sol
  lines:
  - 123
  - 128
  has: info.withdrawTime = block.timestamp + info.unstakeDelay;
  says: the relay owner schedules its stake withdrawal itself
  for:
  - justification
- id: sm-withdraw
  source: '0x7a79f5f70a91d2deea263d9d1e6d33c8209fdf3b'
  file: StakeManager.sol
  lines:
  - 131
  - 139
  has: info.token.safeTransfer(msg.sender, amount);
  says: the relay owner withdraws the stake after the unstake delay with no signature
  for:
  - justification
- id: sm-penalize
  source: '0x7a79f5f70a91d2deea263d9d1e6d33c8209fdf3b'
  file: StakeManager.sol
  lines:
  - 189
  - 204
  has: require(removalTime != 0, "hub not authorized");
  says: only an authorized hub can slash a relay manager's stake, paying half to the beneficiary
  for:
  - what
- id: no-proxy
  storage: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-owner
  selector: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - action
  - justification
- id: no-erc1271a
  bytecode: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - what
- id: no-erc1271b
  bytecode: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  has: 20c13b0b
  absent: true
  says: the code never calls the legacy ERC-1271 isValidSignature(bytes,bytes)
  for:
  - action
  - what
- id: wrapper-bytecode
  bytecode: '0x90e3213641c66b3a59b7c40ad51bbb556017cf71'
  has: 28e036db9727a9d5ee9373dbaae14b422d83a017
  says: the wrapper that received the reveal call holds this Penalizer's address in its code
  for:
  - evidence-3
- id: commit-log
  logs: '0x28e036db9727a9d5ee9373dbaae14b422d83a017'
  topic: '0xe3e71aede44b4dc2b562f1f86045529b7aadddc51e28f63a503f3b8ee937e16f'
  from: 26102266
  to: 26102266
  count: 1
  has: 00000000000000000000000090e3213641c66b3a59b7c40ad51bbb556017cf71
  says: a commit was recorded in this Penalizer at block 26,102,266 by the wrapper
  for:
  - evidence-3
- id: reveal-tx
  tx: '0x98e4a30a87720ff2db90f024e5497082cca7b620c96ba4140415678b0e8b7171'
  to: '0x90e3213641c66b3a59b7c40ad51bbb556017cf71'
  ok: true
  says: the reveal call at block 26,102,275 succeeded
  for:
  - evidence-3
- id: stake-log
  logs: '0x7a79f5f70a91d2deea263d9d1e6d33c8209fdf3b'
  topic: '0x2da6b6c9084d39eeb104d765e33a4e16c8762e01b37383b75202d17515d1b82b'
  from: 26102275
  to: 26102275
  topics:
  - '0x0000000000000000000000004ecfc7deadeea2d1527a3a65957e9d62825ccfb6'
  count: 1
  has: 00000000000000000000000090e3213641c66b3a59b7c40ad51bbb556017cf71
  says: the stake manager slashed that manager's stake to the wrapper in the reveal block
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code (a 7702 delegation recovers) and lets
    only its own code vouch
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28e036db, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: GSN Penalizer 0x28e036db: it recovers a relay worker from signed transactions and reports it to the
    hub; real code makes recovery fail, the report reverts and the manager''s stake is not slashed. No update path;
    MEDIUM liveness. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the GSN Penalizer's reveal fails for a worker with real code and the hub's penalizer cannot change; MEDIUM liveness fits."
  claims: "cd8b83d15f2f180c7cafccaa53b29554d73a54a0b2cf08d1bcdf72c220a13b8d"
related: []
---

## What happens

GSN's Penalizer recovers a relay worker from raw signed transactions and tells the hub to penalize it. Once the worker's account takes real code the recovery fails, so the report reverts and the manager's stake is not slashed; a 7702 delegation still works. Only the worker's own code could vouch.

## Evidence

- [Penalizer code](https://etherscan.io/address/0x28e036db9727a9d5ee9373dbaae14b422d83a017#code) recovers the worker from signed raw transactions with ECDSA and calls the hub's penalize for the caller.
- [The hub](https://etherscan.io/address/0x8f812fae28a3aa634d97659091d6540fabd234f5#code) names this contract as its penalizer and lets only it call the penalty that slashes a worker's manager.
- [Reveal tx](https://etherscan.io/tx/0x98e4a30a87720ff2db90f024e5497082cca7b620c96ba4140415678b0e8b7171) to a wrapper that holds this address succeeded and slashed a relay manager's stake.

## Reviewer notes

### Mechanism

penalizeIllegalTransaction (Penalizer.sol 168-201) takes a raw transaction and a signature; the commitRevealOnly modifier (104-115) requires a prior commit by the caller. It decodes the transaction, skips the relay-call check when the destination is not the hub, recovers the signer with OpenZeppelin ECDSA (ECDSA.sol 90-94, 157-160), requires a non-zero address and calls penalize(relay, hub) (203-205), which calls hub.penalize(relayWorker, payable(msg.sender)). penalizeRepeatedNonce (118-165) recovers both raw transactions, requires the same non-zero signer, the same nonce and different contents, then calls the same penalize. The GSN relay hub at 0x8f812fae names this contract as its penalizer and only this penalizer can call its penalize (RelayHub.sol 558-570), which slashes the worker's manager's stake (StakeManager.sol 189-204). Under EIP-8151, ecrecover returns empty output for an account with real code unless its own code vouches, so ECDSA.recover sees a zero address and reverts with 'ECDSA: invalid signature' before hub.penalize is called; the manager's stake is not slashed. The contract is not a proxy and has no owner or upgrade function; the hub's penalizer is immutable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the Penalizer has no ERC-1271 branch (neither 0x1626ba7e nor 0x20c13b0b appears in its code); every signature is recovered with ECDSA.
- Ruled out: unused-implementation: not a proxy (the EIP-1967 slot is empty), no upgrade or owner function; the GSN relay hub names it as penalizer, a commit was recorded in it at block 26,102,266, and a reveal call through its wrapper succeeded at block 26,102,275 and slashed a relay manager's stake.
- Ruled out: taken-back: the worker cannot undo the signed transactions; the relay manager can unlock and withdraw its stake only after the unstake delay, during which the penalty still applies, so migrating adds an escape (as on the v1 hub).
- Ruled out: fixed gas: the recovery is a Solidity ecrecover call with all remaining gas; no constant gas amount is sent, so this is not a gas finding.
- Ruled out: replays: the dossier has no replay for this address; the EIP-8151 effect is read from the code and the amended text, so evidence_level is source.
- Ruled out: amended text: PQ-15 is not a covered pattern; only the worker's own code could vouch, and the worker gains when the check fails.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
