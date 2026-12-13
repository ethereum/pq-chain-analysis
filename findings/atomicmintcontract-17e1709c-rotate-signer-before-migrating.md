---
id: atomicmintcontract-17e1709c-rotate-signer-before-migrating
format: 2
title: Bridge executor keys must rotate before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless an executor takes real code; the other two can rotate the set, and the admin
  can upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2'
  name: AtomicMintContract
  project: merlin
  code: verified
  code_url: https://etherscan.io/address/0x4fa09f02d5da21b53c32fa6172c099d5d25ac822#code
  proxy_of: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  copies: 2
  family: aa014dc79f8cee17caca32febac2b329
  upgradeable: 'yes'
  admin: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
value:
  usd: 90
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any executor key with updateExecutors before moving that account to real code; two of the three
  must sign.
evidence_level: source
checks:
- id: mint
  source: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  file: contracts/mint/AtomicMintContract.sol
  lines:
  - 68
  - 90
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeMint checks the executors' signatures before it mints
  for:
  - evidence-1
  - what
- id: burn
  source: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  file: contracts/mint/AtomicMintContract.sol
  lines:
  - 132
  - 146
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeBurn burns the deposited tokens only after the same signature check
  for:
  - what
- id: burnhold
  source: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  file: contracts/mint/AtomicMintContract.sol
  line: 127
  has: MintableERC20(tokenAddr).safeTransferFrom(proposer, address(this), amount);
  says: a burn proposal pulls the proposer's tokens into this contract
  for:
  - what
- id: ecdsa
  source: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  file: contracts/Permissions.sol
  line: 300
  has: require(signer == ecrecover(digest, v, r, s), "Invalid signature");
  says: each signature is recovered with ecrecover and must equal the executor named for it
  for:
  - justification
  - what
- id: member
  source: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  file: contracts/Permissions.sol
  line: 290
  has: require(isExecutor, "Non-executor");
  says: every signing address must be in the stored executor set
  for:
  - what
- id: thr
  call: '0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2'
  fn: exeThresholdForIndex(uint256)(uint256)
  args:
  - 0
  is: 2
  says: the stored threshold is two signatures
  for:
  - action
  - evidence-1
  - justification
  - what
- id: execs
  call: '0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2'
  fn: getActiveExecutors()(address[],uint256,uint256,uint256)
  is:
  - - '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
    - '0x4d9eb5be0ae58d5a6c32a816702d89af8ae7a096'
    - '0xb16c8fbf12a56b391dd248543affc0ca0c02c3a5'
  - 2
  - 1
  - 0
  says: three executors are stored with a threshold of two, active since the value 1 that only initialization writes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  file: contracts/Permissions.sol
  lines:
  - 180
  - 196
  has: function updateExecutors(
  says: updateExecutors installs a new executor set approved by the current executors' signatures, effective 1.5
    to 5 days later
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  file: contracts/mint/AtomicMintContract.sol
  line: 27
  has: function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}
  says: only the admin can authorize an implementation upgrade
  for:
  - evidence-2
  - justification
- id: admin
  call: '0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2'
  fn: getAdmin()(address)
  is: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  says: the admin that can upgrade the contract
  for:
  - admin
  - evidence-2
  - justification
- id: execeoa1
  code: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  is: empty
  says: the first executor's account has no code
  for:
  - what
- id: execeoa2
  code: '0x4d9eb5be0ae58d5a6c32a816702d89af8ae7a096'
  is: empty
  says: the second executor's account has no code
  for:
  - what
- id: execeoa3
  code: '0xb16c8fbf12a56b391dd248543affc0ca0c02c3a5'
  is: empty
  says: the third executor's account has no code
  for:
  - what
- id: admineoa
  nonce: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: 237
  says: the admin account has sent transactions and is live
  for:
  - notes
- id: nonext
  call: '0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2'
  fn: exeActiveSinceForIndex(uint256)(uint256)
  args:
  - 1
  reverts: true
  says: no second executor set exists, so no rotation is pending
  for:
  - notes
- id: tokenreg
  call: '0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2'
  fn: getSupportedTokens()(address[],uint8[],uint8[])
  is:
  - - '0x2f913c820ed3beb3a67391a6eff64e70c4b20b19'
  - - 64
  - - 18
  says: the bridge has one registered token, 0x2f913c82, with 18 decimals
  for:
  - what
- id: tokenname
  call: '0x2f913c820ed3beb3a67391a6eff64e70c4b20b19'
  fn: name()(string)
  is: Merlin BTC
  says: the registered token's name is Merlin BTC
  for:
  - evidence-3
  - what
- id: exetx
  tx: '0x069bb561f3a3505e34e492cbb120ef94d7511df06e29679ceb8b85db7b54bced'
  to: '0x17e1709cdc1f253013a1b8b75b75fa00efa7cce2'
  ok: true
  says: a real execution of this contract succeeded
  for:
  - evidence-3
- id: channel
  source: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  file: contracts/ReqHelpers.sol
  line: 43
  has: string constant BRIDGE_CHANNEL = "Merlin mBTC Bridge";
  says: the verified source names the bridge channel Merlin mBTC Bridge
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17e1709c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as candidate INFORMATIONAL PQ-17. The refuter agreed after 23 checks of its own. Mechanism,
    read on verified source: executeMint (lines 68-90) and executeBurn (lines 132-146) both pass _checkMultiSignatures
    (Permissions.sol lines 245-261), which requires at least the stored threshold of distinct executors of the chosen
    index, each in the stored active set, and each listed executor to equal ecrecover of its signature over an eth-signed
    text of the request (line 300); updateExecutors (lines 180-212) installs a new set signed by the current executors,
    effective 1.5 to 5 days later, and _authorizeUpgrade is onlyAdmin (line 27) on the UUPS implementation. At the
    block the only executor set is index 0 - three codeless accounts, threshold two, active since 1 - and index
    1 does not exist (nonext), so no rotation is pending. Migration-notice condition stated through guards: all
    three executor accounts hold no code, a real execution minted Merlin BTC (tx 0x069bb561... at block 20854657,
    the registered token''s name check tokenname), so nothing breaks until an executor''s account takes real code
    - then that signature stops counting and the other two can rotate the set; an EIP-7702 delegation still recovers.
    The refuter''s unresolvable activity-figure discrepancy (study tables count 11 transactions over the two addresses
    in 90 days; this address''s own 90-day window shows none) is recorded as the card''s open question and touches
    no claim; activity never changes a rating. verify_card accepted the card.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block, on verified source. The mechanism holds: executeMint and executeBurn both pass through _checkMultiSignatures (mint, burn), which requires at least the stored threshold of distinct executors, each in the stored set (member) and each signature's ecrecover equal to the executor named for it (ecdsa); the stored set is three accounts, threshold two, active since the initialization value 1 (execs, thr). The rotation path is open: updateExecutors installs a new set signed by the current executors, effective 1.5 to 5 days later (rotate), no second set exists so no rotation is pending (nonext), and the admin can upgrade the UUPS implementation (upgrade, admin). The migration-notice condition (step 6) is stated through guards at the block: all three executor accounts hold no code (execeoa1-3), a real execution of the bridge succeeded (exetx, tokenname pins Merlin BTC), so nothing breaks until an executor's account takes real code - then that signature stops counting and the other two can rotate the set; a delegation still recovers. whose is empty by design: the card says what the bridge does to minted and deposited tokens without attributing holdings."
  claims: "f8a0f9732a2e886b29838271f48978fb984b3e16ce792bfb2067a74bacc1e7db"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint and executeBurn recover each signature with ecrecover against the stored executor set, three codeless accounts with threshold two and no pending rotation, and updateExecutors plus the admin upgrade keep the path fixable."
  claims: "f8a0f9732a2e886b29838271f48978fb984b3e16ce792bfb2067a74bacc1e7db"
related: []
---

## What happens

This bridge mints Merlin BTC and burns deposited tokens only when two of its three stored executors sign. Its three keys are accounts without code. If an executor's account takes real code, its signature stops counting until the other two rotate the set; an EIP-7702 delegation still works.

## Evidence

- [executeMint](https://etherscan.io/address/0x4fa09f02d5da21b53c32fa6172c099d5d25ac822#code) mints only after a threshold check of signatures from the three stored executors.
- [updateExecutors](https://etherscan.io/address/0x4fa09f02d5da21b53c32fa6172c099d5d25ac822#code) installs a new set signed by the current executors; the [admin](https://etherscan.io/address/0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1) can upgrade.
- A [real execution](https://etherscan.io/tx/0x069bb561f3a3505e34e492cbb120ef94d7511df06e29679ceb8b85db7b54bced) recovered two executors' signatures and minted Merlin BTC.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x4fa09f02 (UUPS, EIP-1967). The proposer registers a request (onlyProposer; a burn pulls the proposer's tokens in at line 127). executeMint (lines 68-90) and executeBurn (lines 132-146) call _checkMultiSignatures (Permissions.sol, lines 245-261): __checkExecutorsForIndex (lines 263-292) requires at least the stored threshold of distinct executors of the chosen index, each in the stored set, and the set active; __checkSignature (lines 294-301) requires each listed executor to equal ecrecover of its signature over an eth-signed text of the request. updateExecutors (lines 180-212) installs the next set, effective 1.5 to 5 days after the call, when the current executors' signatures pass the same check; once it activates, the previous set stops verifying. _authorizeUpgrade is onlyAdmin (line 27). At block 26,438,999 the only executor set is index 0: 0x0014eb4a, 0x4d9eb5be and 0xb16c8fbf, all accounts without code, threshold 2, activeSince 1; index 1 does not exist, so no rotation is pending. The admin 0x000039dd is an account without code. The one registered token is 0x2f913c82 (Merlin BTC). The path's guards: the proposer role, the request's encoding and created-time window, the executor set and threshold, and expiry windows for unsigned cancels.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for an executor with code: __checkSignature only compares it with ecrecover (Permissions.sol, line 300); the bundle has no isValidSignature.
- Ruled out: The executors sign in the same call that mints or burns, so this is not the rechecked-signature root issue.
- Ruled out: No fixed gas amount: the recovery is Solidity's built-in ecrecover, which forwards all remaining gas; the study lists no replay for this family.
- Ruled out: The proxy's own source bundle is a different deployment (pumpBTC Bridge); the card follows the implementation the EIP-1967 slot names, whose source sets Merlin mBTC Bridge on chain 0x00 (ethereum).
- Ruled out: The old note's name (tunnel signature verifier) is not in the source; the check is as it describes: the caller names the executors, each in the stored set and signed.
- Ruled out: The admin cannot write the executor set directly: only the initializer and updateExecutors write it (Permissions.sol, lines 167, 201, 208); the admin's route to the check is an upgrade.
- Ruled out: Two addresses run this code; this card is this address's own state (set, admin, holdings, read here). The other copy holds nothing; the reader files it as its own row.

### Questions

- The row's study data counts 11 transactions in 90 days, last 2026-09-12, over the two addresses on this code; this address's own read shows none in its 90 days: which address was that activity on, and what called it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
