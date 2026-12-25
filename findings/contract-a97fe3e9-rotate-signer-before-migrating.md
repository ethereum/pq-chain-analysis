---
id: contract-a97fe3e9-rotate-signer-before-migrating
format: 2
title: Bridge lock executors must be replaced before their accounts take real code
status: candidate
severity: HIGH
justification: "If the signers' accounts take real code, users' money stays locked unless a new set or an upgrade comes first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  code: bytecode
  code_url: https://etherscan.io/address/0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba#code
  proxy_of: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
value:
  usd: 48
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Have 2 of 3 executors sign updateExecutors to install a new set 1.5-5 days before an executor moves to real
  code, or have the admin upgrade.
evidence_level: bytecode
checks:
- id: execs
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: getActiveExecutors()(address[],uint256,uint256,uint256)
  is:
  - - '0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153'
    - '0x8f3c6735152074e4ce2b31bba8b48f128998d76d'
    - '0xc7f261b3660ce3d052f27a55f8c81dc67d841ed2'
  - 2
  - 1
  - 0
  says: the active executor set holds three addresses with threshold 2, active since 1
  for:
  - evidence-1
  - evidence-3
  - what
- id: execs0
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: executorsForIndex(uint256)(address[])
  args:
  - 0
  is:
  - '0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153'
  - '0x8f3c6735152074e4ce2b31bba8b48f128998d76d'
  - '0xc7f261b3660ce3d052f27a55f8c81dc67d841ed2'
  says: executor set 0 is the three listed executor accounts
  for:
  - evidence-3
- id: thr
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: exeThresholdForIndex(uint256)(uint256)
  args:
  - 0
  is: 2
  says: the stored threshold for executor set 0 is 2
  for:
  - evidence-1
  - what
- id: noset1
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: exeActiveSinceForIndex(uint256)(uint256)
  args:
  - 1
  reverts: true
  says: no second executor set exists, so no rotation is pending
  for:
  - notes
- id: sel-lock
  selector: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  fn: executeLock(bytes32,bytes32[],bytes32[],address[],uint256)
  says: the code has executeLock, which runs a lock request's signatures
  for:
  - evidence-1
  - what
- id: sel-unlock
  selector: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  fn: executeUnlock(bytes32,bytes32[],bytes32[],address[],uint256)
  says: the code has executeUnlock, which runs an unlock request's signatures
  for:
  - evidence-1
  - what
- id: sel-update
  selector: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)
  says: the code has updateExecutors, which replaces the executor set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-upgrade
  selector: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  fn: upgradeToAndCall(address,bytes)
  says: the code has the UUPS upgradeToAndCall entry point
  for:
  - evidence-2
  - what
- id: ecrec
  bytecode: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a060809411156133b5565b6040958651928b845260209616868401528683015260608201528280528a5afa1561314257509161313661313b9287959460005116146133b5
  says: the code checks the secp256k1 s bound, calls ecrecover with all gas and compares the result with the signer
  for:
  - evidence-1
  - justification
  - what
- id: sigmsg
  bytecode: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  has: 496e76616c6964207369676e6174757265
  says: the code carries the text Invalid signature
  for:
  - what
- id: lockmsg
  bytecode: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  has: 5369676e20746f20657865637574652061206c6f636b2d6d696e743a
  says: 'the code carries the text Sign to execute a lock-mint:'
  for:
  - what
- id: unlockmsg
  bytecode: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  has: 5369676e20746f20657865637574652061206275726e2d756e6c6f636b3a
  says: 'the code carries the text Sign to execute a burn-unlock:'
  for:
  - what
- id: updatemsg
  bytecode: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  has: 5369676e20746f20757064617465206578656375746f727320746f3a
  says: 'the code carries the text Sign to update executors to:'
  for:
  - notes
- id: indexmsg
  bytecode: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  has: 43757272656e74206578656375746f727320696e6465783a20
  says: 'the code carries the text Current executors index:'
  for:
  - notes
- id: channel
  bytecode: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  has: 4232204e6574776f726b2045564d20427269646765
  says: the code carries the text B2 Network EVM Bridge
  for:
  - notes
- id: open-lock
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: executeLock(bytes32,bytes32[],bytes32[],address[],uint256)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  - []
  - []
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid reqId
  says: executeLock has no caller check before the request lookup
  for:
  - evidence-3
  - justification
  - what
- id: open-unlock
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: executeUnlock(bytes32,bytes32[],bytes32[],address[],uint256)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  - []
  - []
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid reqId
  says: executeUnlock has no caller check before the request lookup
  for:
  - evidence-3
  - justification
  - what
- id: update-sig
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)()
  args:
  - - '0x000000000000000000000000000000000000dead'
  - 1
  - 1795142279
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153'
    - '0x8f3c6735152074e4ce2b31bba8b48f128998d76d'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: updateExecutors requires the current executors' valid signatures
  for:
  - action
  - evidence-2
  - what
- id: update-thr
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)()
  args:
  - - '0x000000000000000000000000000000000000dead'
  - 1
  - 1795142279
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Does not meet threshold
  says: updateExecutors requires at least the threshold of 2 executors
  for:
  - action
  - evidence-2
  - what
- id: update-non
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)()
  args:
  - - '0x000000000000000000000000000000000000dead'
  - 1
  - 1795142279
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x000000000000000000000000000000000000dead'
    - '0x000000000000000000000000000000000000beef'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Non-executor
  says: updateExecutors accepts signatures only from the stored executor set
  for:
  - action
  - evidence-2
  - what
- id: update-early
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)()
  args:
  - - '0x000000000000000000000000000000000000dead'
  - 1
  - 1794973079
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153'
    - '0x8f3c6735152074e4ce2b31bba8b48f128998d76d'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: The activeSince should be after 1.5 days from now
  says: a new executor set cannot take effect before 1.5 days
  for:
  - notes
- id: update-late
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: updateExecutors(address[],uint256,uint256,bytes32[],bytes32[],address[],uint256)()
  args:
  - - '0x000000000000000000000000000000000000dead'
  - 1
  - 1795487879
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - '0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153'
    - '0x8f3c6735152074e4ce2b31bba8b48f128998d76d'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: The activeSince should be within 5 days from now
  says: a new executor set must take effect within 5 days
  for:
  - notes
- id: admin
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: getAdmin()(address)
  is: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  says: the admin that can upgrade the proxy is 0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1
  for:
  - action
  - admin
  - evidence-2
  - what
- id: admin-nonce
  nonce: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: 237
  says: the admin account has sent transactions, so it is live
  for:
  - notes
- id: nonadmin-upg
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Require admin
  says: a non-admin cannot call upgradeToAndCall
  for:
  - evidence-2
  - justification
  - what
- id: admin-upg
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  - 0x
  from: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: []
  says: the admin can call upgradeToAndCall to replace the implementation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: initialize(address,address,address,address[],uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000dead'
  - - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: the proxy is already initialized (InvalidInitialization), so initialize cannot reset the set
  for:
  - what
- id: locked-usdt
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: lockedBalanceOf(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 53872487541
  says: the contract records 53,872.487541 USDT of locked balances
  for:
  - whose
- id: locked-eth
  call: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  fn: lockedBalanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: 11850684000000000000
  says: the contract records 11.850684 ETH of locked balances
  for:
  - whose
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  is: 3000000
  says: the contract holds 3 USDT
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  is: 25000000000000000
  says: the contract holds 0.025 ETH
  for:
  - whose
- id: ex-e1
  code: '0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153'
  is: empty
  says: the first executor account has no code
  for:
  - evidence-3
- id: ex-e2
  code: '0x8f3c6735152074e4ce2b31bba8b48f128998d76d'
  is: empty
  says: the second executor account has no code
  for:
  - evidence-3
- id: ex-e3
  code: '0xc7f261b3660ce3d052f27a55f8c81dc67d841ed2'
  is: empty
  says: the third executor account has no code
  for:
  - evidence-3
- id: impl-slot
  storage: '0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000389b8bccf541c4f130239ac78fa693642bbb2ad1'
  says: the proxy's EIP-1967 slot names implementation 0x389b8bccf541c4f130239ac78fa693642bbb2ad1
  for:
  - notes
- id: mint-absent
  selector: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  fn: executeMint(bytes32,bytes32[],bytes32[],address[],uint256)
  absent: true
  says: the code has no executeMint selector, so it is the lock contract
  for:
  - notes
- id: burn-absent
  selector: '0x389b8bccf541c4f130239ac78fa693642bbb2ad1'
  fn: executeBurn(bytes32,bytes32[],bytes32[],address[],uint256)
  absent: true
  says: the code has no executeBurn selector, so it is the lock contract
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a97fe3e9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: updateExecutors replaces the whole executor set and needs at least 2 of the 3 current
    executor signatures (one signature reverts ''Does not meet threshold''), and the new set takes effect only 1.5
    to 5 days later, so one executor cannot replace its own key alone; the action should say the current executors
    (2 of 3) sign updateExecutors to install a new set at least 1.5 days before any executor moves to real code,
    or the admin upgrades.; root issue: the row is signer-upgrade-only (''Trusts a (the card was edited after this
    answer)'
- who: reader-179, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: B2 Network EVM Bridge AtomicLockContract proxy (92 bytes, EIP-1967 impl 0x389b8bcc unverified, 15,588
    bytes, admin 0x000039dd... nonce 237 can upgrade): executeLock and executeUnlock are open to any caller and
    require ECDSA signatures of 2 of 3 stored executors (set index 0, threshold 2; the three are EOAs). An executor
    whose account takes real code stops counting and the caller cannot make it vouch; users'' lock/unlock requests
    carrying its signature fail. updateExecutors replaces the whole set on 2 current executor signatures with a
    1.5-5 day delay (update-early/update-late checks), or the admin upgrades. Moved from signer-upgrade-only to
    rotate-signer-before-migrating, PQ-17 INFORMATIONAL, impact funds-locked, unfixed: third-party; candidate (bytecode
    evidence; implementation unverified). Refuter agreed on the finding but objected to the action saying one executor
    can replace its own key: reader rewrote the action to 2-of-3 updateExecutors with the 1.5-5 day delay or an
    admin upgrade; resubmitted ACCEPTED.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeLock/executeUnlock recover 2-of-3 stored executors and anyone may call them, so a migrated executor cannot vouch; updateExecutors needs 2 current signatures with 1.5-5 day delay; admin upgrade exists."
  claims: "e8655cf1ccac85780dab4e0edaa6f8dcdf2ae05fdb3571cb0e415cb758b86a34"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; the live admin's upgrade, or a new signer set signed in time, prevents it. The checks were re-read at the card's block."
  claims: "cbc6f41fb6bb16e6c95ada8810b89f75b1e3ae797bdf9c715714871b0b34976b"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' locked balances are at stake; the live admin can upgrade and 2 of 3 executors can rotate; checks re-ran at the block."
  claims: "cbc6f41fb6bb16e6c95ada8810b89f75b1e3ae797bdf9c715714871b0b34976b"
related: []
---

## What happens

This bridge lock executes lock and unlock requests when 2 of 3 executors sign with ECDSA. Anyone sends executeLock or executeUnlock, so an executor with real code cannot vouch there; users' requests carrying its signature fail. The set changes by 2 current executor signatures or an admin upgrade.

## Evidence

- [executeUnlock](https://etherscan.io/address/0x389b8bccf541c4f130239ac78fa693642bbb2ad1#code) pays only after 2 of the 3 stored executors' ECDSA signatures pass.
- [updateExecutors](https://etherscan.io/address/0x389b8bccf541c4f130239ac78fa693642bbb2ad1#code) needs 2 current executor signatures; the admin can upgrade the code.
- [The proxy](https://etherscan.io/address/0xa97fe3e9c1d3be7289030684ed32a6710d2d02ba) holds three executor EOAs at threshold 2; anyone can call executeLock and executeUnlock.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (92 bytes) whose implementation slot holds 0x389b8bccf541c4f130239ac78fa693642bbb2ad1 (15,588 bytes, unverified). The proxy's verified bundle is another AtomicLockContract build ("pumpBTC Bridge"); this code carries "B2 Network EVM Bridge" and its updateExecutors digest includes the executors index, so the card reads the implementation bytecode. Its selectors match AtomicLockContract: executeLock (0x835454d9) and executeUnlock (0xaf05a1e3) read proposedLock/proposedUnlock, build the request digest and call the multi-signature check: at least the stored threshold of distinct executors from the set at exeIndex, each in the stored set, each equal to ecrecover(digest, v, r, s) (the staticcall forwards GAS, no fixed gas), else "Invalid signature". updateExecutors (0x9c20c97c) signs "Sign to update executors to:" with the new set, threshold and current executors index, runs the same check and stores the new set 1.5 to 5 days later. _authorizeUpgrade is onlyAdmin; getAdmin() is 0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1 (nonce 237). At block 26,438,999 the only set is index 0: three executor EOAs, threshold 2, activeSince 1; index 1 does not exist. Amended text: executeLock and executeUnlock take any caller, so the executor's code never runs to vouch; only executor-signed updateExecutors or an admin upgrade replaces the set (unfixed: third-party).

### Checks

- Ruled out: an ERC-1271 or code-size path for an executor with code: the check compares the named executor directly with ecrecover's result (bytes 8a5afa15...14146133b5 at 0x3119).
- Ruled out: an EIP-7702 delegation at an executor still recovers under EIP-8151; only real code stops counting.
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards GAS (5afa), so nothing breaks with nobody migrating.
- Ruled out: the proxy's verified source bundle: it is a different AtomicLockContract build (channel "pumpBTC Bridge") whose updateExecutors digest lacks the current executors index; the card follows the implementation in the EIP-1967 slot (channel "B2 Network EVM Bridge").
- Ruled out: the executors' accounts: all three have no code at the block; no second set is pending (exeActiveSinceForIndex(1) reverts).
- Ruled out: an uninitialized proxy: initialize reverts InvalidInitialization.
- Ruled out: a path without the executor signatures: executeLock and executeUnlock are open to any caller but still run the multi-signature check (update-thr, update-non, update-sig); executeMint and executeBurn are absent.
- Ruled out: the admin upgrade is the named upgrade path, not a way for the executor to avoid rotating: a non-admin call reverts Require admin and the admin's upgradeToAndCall succeeds.

### History

- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25).
