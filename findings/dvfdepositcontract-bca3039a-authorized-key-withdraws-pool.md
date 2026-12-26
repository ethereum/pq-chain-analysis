---
id: dvfdepositcontract-bca3039a-authorized-key-withdraws-pool
format: 2
title: A bridge escrow releases its pool to one authorized key
status: candidate
severity: MEDIUM
justification: One authorized EOA moves any held token or ETH to any address; a 2-of-3 Safe of ECDSA keys re-points it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: "0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"
  name: "DVFDepositContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbca3039a18c0d2f2f84ba8a028c67290bc045afa#code
  proxy_of: "0x7877b41fb0573d1ced42e995d0f79eccc1e34d48"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x70911642e4ea509735e77cba23ce1856abed87bf"
value:
  usd: 1281636
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Authorize a post-quantum-verifying contract in place of the operator key, and rotate the owner Safe's ECDSA keys.
evidence_level: onchain
checks:
- id: release-auth
  source: "0x7877b41fb0573d1ced42e995d0f79eccc1e34d48"
  file: contracts/DVFDepositContract.sol
  line: 42
  has: authorized[msg.sender],
  says: the release functions run only for accounts the owner lists in the authorized mapping
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-transfer
  source: "0x7877b41fb0573d1ced42e995d0f79eccc1e34d48"
  file: contracts/DVFDepositContract.sol
  lines: [129, 132]
  has: IERC20Upgradeable(token).safeTransfer(to, amount);
  says: withdrawV2 moves any token to any address behind that gate
  for:
  - evidence-1
  - what
- id: withdraw-vm
  source: "0x7877b41fb0573d1ced42e995d0f79eccc1e34d48"
  file: contracts/DVFDepositContract.sol
  lines: [182, 189]
  has: "vm.execute{value: amountNative}(datas);"
  says: withdrawWithData also runs caller-chosen calls through the BridgeVM with the pool's tokens
  for:
  - evidence-2
  - what
- id: authorized-live
  call: "0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"
  fn: authorized(address)(bool)
  args: ["0x51497124089abdec0d3749d6db082f66ca03750a"]
  is: true
  says: the authorized account is live at the block and releases the pool
  for:
  - evidence-2
  - what
- id: op-code
  code: "0x51497124089abdec0d3749d6db082f66ca03750a"
  is: empty
  says: the authorized account is a plain key, so its authorisation is one secp256k1 signature as the caller, never checked by the contract
  for:
  - justification
  - what
- id: op-nonce
  nonce: "0x51497124089abdec0d3749d6db082f66ca03750a"
  min: 6449
  says: the authorized key has signed 6,449 transactions on chain, so its public key is public
  for:
  - evidence-2
- id: authorize-setter
  source: "0x7877b41fb0573d1ced42e995d0f79eccc1e34d48"
  file: contracts/DVFDepositContract.sol
  line: 269
  has: function authorize(address user, bool value) external onlyOwner {
  says: the owner can re-point or replace the authorized key
  for:
  - action
  - evidence-3
- id: bridge-owner
  call: "0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"
  fn: owner()(address)
  is: "0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  says: the owner that re-points the withdrawer is a Safe proxy
  for:
  - justification
  - notes
- id: owner-threshold
  call: "0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 signers to act
  for:
  - justification
  - action
- id: owner-members
  call: "0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  fn: getOwners()(address[])
  is: ["0x611F96c83fE0A30B504Ee2C6a2Cae890e620bA35", "0x478615F37FcCB0DF69C191a8674233f6899D092e", "0x6Ff63B0dd5CEe1fcbC69fAf2Dda6e626c7659E76"]
  says: the owner Safe has 3 owners, plain ECDSA accounts
  for:
  - justification
  - action
- id: owner1-code
  code: "0x611f96c83fe0a30b504ee2c6a2cae890e620ba35"
  is: empty
  says: the Safe's first owner has no code, a plain ECDSA account
  for:
  - evidence-3
  - justification
  - notes
- id: owner2-code
  code: "0x478615f37fccb0df69c191a8674233f6899d092e"
  is: empty
  says: the Safe's second owner has no code, a plain ECDSA account
  for:
  - evidence-3
  - justification
  - notes
- id: owner3-code
  code: "0x6ff63b0dd5cee1fcbc69faf2dda6e626c7659e76"
  is: empty
  says: the Safe's third owner has no code, a plain ECDSA account
  for:
  - evidence-3
  - justification
  - notes
- id: proxyadmin-owner
  call: "0x70911642e4ea509735e77cba23ce1856abed87bf"
  fn: owner()(address)
  is: "0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  says: the same Safe owns the proxy admin, so it also controls upgrades
  for:
  - admin
  - action
- id: impl-slot
  storage: "0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000007877b41fb0573d1ced42e995d0f79eccc1e34d48"
  says: the EIP-1967 implementation slot names the address whose source the other checks read
  for:
  - proxy_of
  - upgradeable
  - notes
- id: release-live
  logs: "0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"
  topic: "0xe4f4f1fb3534fe80225d336f6e5a73007dc992e5f6740152bf13ed2a08f3851a"
  from: 26609001
  min: 1
  says: the escrow emitted BridgedWithdrawal in the 1,000 blocks before the block, so the release path is live
  for:
  - notes
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"]
  is: 101322215438852873603
  says: the escrow holds ETH at the block
  for:
  - notes
  - what
- id: no-pause-fn
  selector: "0x7877b41fb0573d1ced42e995d0f79eccc1e34d48"
  fn: pause()()
  absent: true
  says: the implementation has no pause() function
  for:
  - notes
- id: no-paused-fn
  selector: "0x7877b41fb0573d1ced42e995d0f79eccc1e34d48"
  fn: paused()(bool)
  absent: true
  says: the implementation has no paused() guard
  for:
  - notes
sources:
- who: "skylenet:T-01a269d8-1fa6-74e6-9622-61b3a591c773"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawV2 (DVFDepositContract.sol:129-132) is gated only by authorized[msg.sender] (line 42); authorize is onlyOwner (269); EOA authorized, live (logs, ETH held), no pause function."
  claims: "258d43a2f4c2a8973d5fb20ee48b572115e0d071807c22bd6c8e46eea293520c"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawV2 (129-132) pays any token to any address behind authorized[msg.sender] (42); authorized EOA has 6,449 txs; owner is a 2-of-3 ECDSA Safe; no pause; no $ figure in the text"
  claims: "90d44129e5bb9a9f24f391ab90358d78de06ed2f6f1bf9e97559e86794127824"
related: []
---

## What happens

This escrow holds ETH. Its withdrawV2 sends any token to any address for an account the owner lists as authorized, with no other gate. Whoever holds that key drains the pool; a quantum computer derives it from public transactions.

## Evidence

- [withdrawV2 sends any token to any address only for accounts the owner lists in authorized](https://etherscan.io/address/0x7877b41fb0573d1ced42e995d0f79eccc1e34d48#code), lines 129-132.
- [The authorized account is a plain EOA](https://etherscan.io/address/0x51497124089abdec0d3749d6db082f66ca03750a) that has signed 6,449 transactions, so its key is recoverable from public data.
- [authorize is owner-only](https://etherscan.io/address/0x7877b41fb0573d1ced42e995d0f79eccc1e34d48#code), line 269, and the owner is a 2-of-3 Safe of ECDSA keys that also owns the proxy admin.

## Reviewer notes

### Mechanism

Users deposit with depositWithId or depositNativeWithId. withdrawV2 (129) and withdrawWithData (182-189, which runs caller-chosen calls through the BridgeVM) sit behind _isAuthorized (40-44), a require on authorized[msg.sender]. authorize (269) is owner-only. owner() returns 0x520cf70a…, a Safe with threshold 2 and 3 owners (owner-threshold, owner-members); the same Safe owns the ProxyAdmin 0x70911642… (proxyadmin-owner), so it can also upgrade the implementation. The live authorized account is an EOA, 0x51497124…, with 6,449 transactions sent (authorized-live, op-code, op-nonce). The implementation defines no pause()/paused() guard (no-pause-fn, no-paused-fn): only an internal re-entrancy lock around VM calls, not an admin switch.

### Checks

- State read at block 26,610,000: authorized[0x51497124…] true (authorized-live), code empty (op-code), owner and Safe threshold and members, ProxyAdmin owner, no pause()/paused() selector in the implementation (no-pause-fn, no-paused-fn).
- Live: the escrow emitted BridgedWithdrawal in the 1,000 blocks before the block (release-live) and holds ETH at the block (holds-eth): the release path moved value shortly before the read, not a stale or abandoned deployment.
- Rating, quantum-exposure rubric: (1) impact — forging the authorized key moves every held token and ETH to any address; (2) who can fix — the 2-of-3 Safe can authorize a different contract or upgrade the implementation; (3) the fix is a team governance action, not one operator's setting: MEDIUM.
- Not established: the team name (the source names DeversiFi only; project left empty).

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
- 2026-12-12: #2094: second reader: emptied project (no check ties rhino-fi to this code; the source says Deversifi), dropped rhino.fi from title and text, dropped unbacked claims (pause gate, Safe version, tx role, rotated keys), op-nonce min 6449; rating MEDIUM kept.
- 2026-12-12: #2094: second reader (rule 6): added release-live (a BridgedWithdrawal log in the 1,000 blocks before the block), holds-eth (a nonzero ETH balance at the block via Multicall3), no-pause-fn and no-paused-fn (the implementation has neither selector); stated the path is live and closed the pause-gate and liveness open items.
- 2026-12-12: #2094: second reader: reviewer rejected 'ECDSA keys' as unproven (owner-members lists addresses, no check reads their code); added owner1-code, owner2-code, owner3-code (`code: empty` for each of the Safe's three owners, confirmed at the block) backing evidence-3, justification and notes.
- 2026-12-26: value recounted with the prices of #5500.
