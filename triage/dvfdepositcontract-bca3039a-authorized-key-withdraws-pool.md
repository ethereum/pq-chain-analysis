---
id: dvfdepositcontract-bca3039a-authorized-key-withdraws-pool
format: 2
title: rhino.fi's bridge releases its pool to one authorized key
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
  project: rhino-fi
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbca3039a18c0d2f2f84ba8a028c67290bc045afa#code
  proxy_of: "0x7877b41fb0573d1ced42e995d0f79eccc1e34d48"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x70911642e4ea509735e77cba23ce1856abed87bf"
value:
  usd: 1225687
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
  min: 1
  says: the authorized key has signed on chain, so its public key is public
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
- id: project-line
  source: "0x7877b41fb0573d1ced42e995d0f79eccc1e34d48"
  file: contracts/DVFDepositContract.sol
  line: 12
  has: "* Deversifi escrow contract for other chains to allow distribution of tokens"
  says: the verified source names DeversiFi (rhino.fi's former name) as the team this escrow serves
  for:
  - project
sources:
- who: "skylenet:T-01a269d8-1fa6-74e6-9622-61b3a591c773"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This escrow holds rhino.fi's cross-chain deposits. Its release functions run only for accounts the owner lists as authorized and move any token or ETH anywhere, checking no signature. Whoever holds that key drains the pool; a quantum computer derives it from public transactions.

## Evidence

- [withdrawV2 sends any token to any address only for accounts the owner lists in authorized](https://etherscan.io/address/0x7877b41fb0573d1ced42e995d0f79eccc1e34d48#code), lines 129-132.
- [The authorized account is a plain EOA](https://etherscan.io/address/0x51497124089abdec0d3749d6db082f66ca03750a) that has sent 6,449 transactions and settles transfers through withdrawWithData, so its key is recoverable from public data.
- [authorize is owner-only](https://etherscan.io/address/0x7877b41fb0573d1ced42e995d0f79eccc1e34d48#code), line 269, and the owner is a 2-of-3 Safe of ECDSA keys that also owns the proxy admin.

## Reviewer notes

### Mechanism

Users deposit with depositWithId or depositNativeWithId (permissionless, a commitment id from rhino.fi's quote API). Every release function — withdrawV2 (129), withdrawV2WithNative (140), withdrawV2WithNativeNoEvent (153), withdrawNativeV2 (170), withdrawWithData and withdrawWithDataNoEvent (195, 205) and swapWithData (227) — requires _isAuthorized (40-44), a require on authorized[msg.sender]. No signature is verified on any path. withdrawWithData and swapWithData move tokens or ETH into the BridgeVM and execute caller-chosen calls (vm.execute, 188 and 237). authorize and authorizeMulti (269-282) are owner-only. owner() returns 0x520cf70a…, a Safe proxy over the GnosisSafe v1.3.0 singleton with threshold 2 of 3 ECDSA owners (owner-threshold, owner-members); the same Safe owns the ProxyAdmin 0x70911642… (proxyadmin-owner), so it can also upgrade the implementation. The live authorized account is a plain EOA, 0x51497124…, with 6,449 transactions sent (authorized-live, op-code, op-nonce). Earlier withdrawer keys rotate out (the account authorized in November no longer holds the flag), so the exposure follows whichever key is listed.

### Checks

- State read at block 26,610,000: authorized[0x51497124…] true (authorized-live), code empty (op-code), owner and Safe threshold and members, ProxyAdmin owner.
- Rating, quantum-exposure rubric: (1) impact — forging the authorized key moves every held token and ETH to any address; (2) who can fix — the 2-of-3 Safe can authorize a different contract or upgrade the implementation; (3) the fix is a team governance action, not one operator's setting: MEDIUM.
- The release path has no pause gate (only the BridgeVM lock), so pausing gives no protection here.
- Holdings ($1,225,687) are the scaffold's balance read, not restated by a check here.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
