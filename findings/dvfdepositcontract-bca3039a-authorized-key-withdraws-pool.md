---
id: dvfdepositcontract-bca3039a-authorized-key-withdraws-pool
format: 2
title: A bridge escrow releases its pool to any of four authorized keys
status: confirmed
severity: MEDIUM
justification: Four authorized EOAs each move any held token or ETH to any address; a 2-of-3 Safe of ECDSA keys re-points them.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26737400
contract:
  address: "0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"
  name: "DVFDepositContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbca3039a18c0d2f2f84ba8a028c67290bc045afa#code
  proxy_of: "0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x70911642e4ea509735e77cba23ce1856abed87bf"
value:
  usd: 1036385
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
  source: "0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7"
  file: contracts/DVFDepositContract.sol
  line: 124
  has: _s().authorizedUsers.contains(msg.sender),
  says: the release functions run only for accounts the owner lists as authorized users
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-transfer
  source: "0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7"
  file: contracts/DVFDepositContract.sol
  lines: [270, 275]
  has: IERC20Upgradeable(token).safeTransfer(to, amount);
  says: withdrawV2 moves any token to any address behind that gate
  for:
  - evidence-1
  - what
- id: withdraw-vm
  source: "0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7"
  file: contracts/DVFDepositContract.sol
  line: 345
  has: "activeVm.execute{value: amountNative}(datas);"
  says: withdrawWithData also runs caller-chosen calls through the BridgeVM with the pool's tokens
  for:
  - what
  - notes
- id: authorized-users
  call: "0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"
  fn: getAuthorizedUsers()(address[])
  is: ["0x51497124089abdec0d3749d6db082f66ca03750a", "0x7401e624f0e74d041f2d8a6f1429d8eaa51e208f", "0xbdeb408391750c755cebc5bd89ce2f5b577d1d49", "0xc451b0191351ce308fdfd779d73814c910fc5ecb"]
  says: four accounts are authorized at the block
  for:
  - evidence-2
  - what
  - justification
- id: op1-code
  code: "0x51497124089abdec0d3749d6db082f66ca03750a"
  is: empty
  says: authorized account 1 is a plain key, so its authorisation is one secp256k1 signature as the caller
  for:
  - evidence-2
  - justification
  - what
- id: op1-nonce
  nonce: "0x51497124089abdec0d3749d6db082f66ca03750a"
  min: 7706
  says: authorized account 1 has signed 7,706 transactions on chain, so its public key is public
  for:
  - evidence-2
- id: op2-code
  code: "0x7401e624f0e74d041f2d8a6f1429d8eaa51e208f"
  is: empty
  says: authorized account 2 is a plain key, so its authorisation is one secp256k1 signature as the caller
  for:
  - evidence-2
  - justification
  - what
- id: op2-nonce
  nonce: "0x7401e624f0e74d041f2d8a6f1429d8eaa51e208f"
  min: 30569
  says: authorized account 2 has signed 30,569 transactions on chain, so its public key is public
  for:
  - evidence-2
- id: op3-code
  code: "0xbdeb408391750c755cebc5bd89ce2f5b577d1d49"
  is: empty
  says: authorized account 3 is a plain key, so its authorisation is one secp256k1 signature as the caller
  for:
  - evidence-2
  - justification
  - what
- id: op3-nonce
  nonce: "0xbdeb408391750c755cebc5bd89ce2f5b577d1d49"
  min: 855
  says: authorized account 3 has signed 855 transactions on chain, so its public key is public
  for:
  - evidence-2
- id: op4-code
  code: "0xc451b0191351ce308fdfd779d73814c910fc5ecb"
  is: empty
  says: authorized account 4 is a plain key, so its authorisation is one secp256k1 signature as the caller
  for:
  - evidence-2
  - justification
  - what
- id: op4-nonce
  nonce: "0xc451b0191351ce308fdfd779d73814c910fc5ecb"
  min: 9446
  says: authorized account 4 has signed 9,446 transactions on chain, so its public key is public
  for:
  - evidence-2
- id: authorize-setter
  source: "0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7"
  file: contracts/DVFDepositContract.sol
  line: 617
  has: function authorize(address user, bool value) external onlyOwner {
  says: the owner can re-point or replace the authorized keys
  for:
  - action
  - evidence-3
- id: bridge-owner
  call: "0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"
  fn: owner()(address)
  is: "0x520cf70a2d0b3dfb7386a2bc9f800321f62a5c3a"
  says: the owner that re-points the withdrawers is a Safe proxy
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
  is: "0x000000000000000000000000ec62213d6fcd1b21a46f083308a5ba6b6f4472b7"
  says: the EIP-1967 implementation slot names the address whose source the other checks read
  for:
  - proxy_of
  - upgradeable
  - notes
- id: release-live
  logs: "0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"
  topic: "0xe4f4f1fb3534fe80225d336f6e5a73007dc992e5f6740152bf13ed2a08f3851a"
  from: 26736401
  min: 1
  says: the escrow emitted BridgedWithdrawal in the 1,000 blocks before the block, so the release path is live
  for:
  - notes
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"]
  is: 101625100567234497837
  says: the escrow holds ETH at the block
  for:
  - notes
  - what
- id: pause-gate
  source: "0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7"
  file: contracts/DVFDepositContract.sol
  lines: [649, 651]
  has: require(_s().pausers.contains(_msgSender()), "UNAUTHORIZED_PAUSER");
  says: a listed pauser can pause the payouts
  for:
  - notes
- id: unpause-owner
  source: "0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7"
  file: contracts/DVFDepositContract.sol
  line: 654
  has: function unpause() external onlyOwner {
  says: only the owner lifts a pause
  for:
  - notes
- id: paused-owner-only
  source: "0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7"
  file: contracts/DVFDepositContract.sol
  lines: [554, 556]
  has: require(msg.sender == owner(), "ONLY_OWNER_WHEN_PAUSED");
  says: while paused, only the owner can move funds out with removeFunds
  for:
  - notes
- id: not-paused
  call: "0xbca3039a18c0d2f2f84ba8a028c67290bc045afa"
  fn: paused()(bool)
  is: false
  says: the escrow is not paused at the block
  for:
  - notes
  - what
- id: payout-pause
  source: "0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7"
  file: contracts/DVFDepositContract.sol
  lines: [270, 272]
  has: whenNotPaused
  says: withdrawV2 pays out only while the escrow isn't paused, then only for an authorized account
  for:
  - what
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
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card describes the current implementation 0xec62213d (impl-slot): payouts sit behind _isAuthorized (lines 122-128, 270-275), four plain keys listed, owner Safe 2-of-3; MEDIUM holds."
  claims: "314e278d1e33edbc68cfb4672cf45cd60fe6ce7998c63fe703a5b5c4502165b7"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Rewrite holds: payouts run only while not paused (withdrawV2 whenNotPaused, `payout-pause`; not paused at the block). 28 checks ok; text is 294 chars. Four plain keys, 2-of-3 Safe, MEDIUM stand."
  claims: "cba41d64e00a6aebfebb87382b63c3d54e9c8f748a06d369a227079ea18d7a89"
related: []
---
## What happens

This escrow holds ETH and tokens. While it isn't paused, its withdrawV2 and the other payouts send any token to any address for an account the owner lists as authorized. Four plain keys are listed; whoever holds one drains the pool, and a quantum computer derives each from public transactions.

## Evidence

- [withdrawV2 sends any token to any address only for accounts the owner lists as authorized](https://etherscan.io/address/0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7#code), lines 270-275 and 122-128.
- [The four authorized accounts](https://etherscan.io/address/0xbca3039a18c0d2f2f84ba8a028c67290bc045afa#readProxyContract) are plain keys that have signed from 855 to 30,569 transactions, so each key is recoverable from public data.
- [authorize is owner-only](https://etherscan.io/address/0xec62213d6fcd1b21a46f083308a5ba6b6f4472b7#code), line 617, and the owner is a 2-of-3 Safe of ECDSA keys that also owns the proxy admin.

## Reviewer notes

### Mechanism

Users deposit with depositWithId or depositNativeWithId. withdrawV2 (270-275), the native, data, swap and vault payouts sit behind _isAuthorized (122-128), a require on the authorizedUsers set; withdrawWithData runs caller-chosen calls through the BridgeVM (345). authorize (617) is owner-only. owner() returns 0x520cf70a…, a Safe with threshold 2 and 3 owners (owner-threshold, owner-members); the same Safe owns the ProxyAdmin 0x70911642… (proxyadmin-owner), so it can also upgrade the implementation. Four authorized accounts are EOAs with long histories (op1 to op4). A listed pauser can pause (649-651) and only the owner unpauses (654); while paused, only the owner moves funds (554-556). A pause halts the drain but ends no forgery.

### Checks

- State read at block 26,737,400: getAuthorizedUsers lists four accounts, each with no code and a nonce of 855 to 30,569; owner, Safe threshold and members, ProxyAdmin owner; not paused.
- Live: 22 BridgedWithdrawal logs in the 1,000 blocks before the block (release-live), and the escrow holds 101.63 ETH (holds-eth).
- Rating, quantum-exposure rubric: (1) impact: forging any authorized key moves every held token and ETH to any address; (2) who can fix: the 2-of-3 Safe can authorize a different contract or upgrade the implementation; (3) the fix is a team governance action, not one operator's setting: MEDIUM.
- Not established: the team name (the source names DeversiFi only; project left empty).

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
- 2026-12-12: #2094: second reader: emptied project (no check ties rhino-fi to this code; the source says Deversifi), dropped rhino.fi from title and text, dropped unbacked claims (pause gate, Safe version, tx role, rotated keys), op-nonce min 6449; rating MEDIUM kept.
- 2026-12-12: #2094: second reader (rule 6): added release-live (a BridgedWithdrawal log in the 1,000 blocks before the block), holds-eth (a nonzero ETH balance at the block via Multicall3), no-pause-fn and no-paused-fn (the implementation has neither selector); stated the path is live and closed the pause-gate and liveness open items.
- 2026-12-12: #2094: second reader: reviewer rejected 'ECDSA keys' as unproven (owner-members lists addresses, no check reads their code); added owner1-code, owner2-code, owner3-code (`code: empty` for each of the Safe's three owners, confirmed at the block) backing evidence-3, justification and notes.
- 2026-12-26: value recounted with the prices of #5500.
- 2026-12-29: #6492: the proxy was upgraded at block 26,650,910 to 0xec62213d; re-read at block 26,737,400: four authorized keys, a pause that only the owner lifts, vault payouts. Rating MEDIUM kept; the claims changed, so it needs a new check.
- 2026-12-31: in confirming, What happens says the payouts run only while the escrow is not paused (it isn't at the block), in place of "with no other gate"; payout-pause added (#6506).
