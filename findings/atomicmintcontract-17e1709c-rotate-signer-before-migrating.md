---
id: atomicmintcontract-17e1709c-rotate-signer-before-migrating
format: 2
title: "Merlin BTC sent to Ethereum is stuck if two of three executors take real code"
status: confirmed
severity: HIGH
justification: "If two of three executors take real code, what users sent here is never minted, unless the live admin upgrades first."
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
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Replace an executor with updateExecutors, or upgrade the contract, before a second executor's account takes real code."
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
  - whose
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
- id: setter
  source: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  file: contracts/Permissions.sol
  lines:
  - 180
  - 196
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors installs a new executor set only when the current executors' signatures pass
  for:
  - notes
- id: open-submit
  source: '0x4fa09f02d5da21b53c32fa6172c099d5d25ac822'
  file: contracts/mint/AtomicMintContract.sol
  lines:
  - 68
  - 68
  has: function executeMint(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {
  says: executeMint has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
related: []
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
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint has no caller check (AtomicMintContract.sol:68); only executor-signed updateExecutors (Permissions.sol:180-196) or the admin's upgrade replaces the 2-of-3 set; liveness"
  claims: "5c22b28ef1a0c5b344e7330aadcc31a8fe55230b3808130c348b09aae9ecf71a"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint and executeBurn need 2 of the 3 stored executors, all code-less; index 1 does not exist and the admin can upgrade the proxy."
  claims: "23ab32f6afbe1cad3729e2e6c998e24b1bd3e9aba12d578499bdb9eff32d4d38"
---

## What happens

This bridge mints Merlin BTC for users who sent theirs from another chain, on the signatures of two of its three executors. If two take real code, nothing is minted here and users can't make them vouch. Only the executors' own signatures or the live admin's upgrade can prevent that.

## Evidence

- [executeMint](https://etherscan.io/address/0x4fa09f02d5da21b53c32fa6172c099d5d25ac822#code) mints only after a threshold check of signatures from the three stored executors.
- [updateExecutors](https://etherscan.io/address/0x4fa09f02d5da21b53c32fa6172c099d5d25ac822#code) installs a new set signed by the current executors; the [admin](https://etherscan.io/address/0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1) can upgrade.
- A [real execution](https://etherscan.io/tx/0x069bb561f3a3505e34e492cbb120ef94d7511df06e29679ceb8b85db7b54bced) of this contract succeeded; the registered token is named Merlin BTC.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x4fa09f02 (UUPS, EIP-1967). The proposer registers a request (onlyProposer; a burn pulls the proposer's tokens in at line 127). executeMint (lines 68-90) and executeBurn (lines 132-146) call _checkMultiSignatures (Permissions.sol, lines 245-261): __checkExecutorsForIndex (lines 263-292) requires at least the stored threshold of distinct executors of the chosen index, each in the stored set, and the set active; __checkSignature (lines 294-301) requires each listed executor to equal ecrecover of its signature over an eth-signed text of the request. updateExecutors (lines 180-212) installs the next set, effective 1.5 to 5 days after the call, when the current executors' signatures pass the same check; once it activates, the previous set stops verifying. _authorizeUpgrade is onlyAdmin (line 27). At block 26,438,999 the only executor set is index 0: 0x0014eb4a, 0x4d9eb5be and 0xb16c8fbf, all accounts without code, threshold 2, activeSince 1; index 1 does not exist, so no rotation is pending. The one registered token is 0x2f913c82 (Merlin BTC). The path's guards: the proposer role, the request's encoding and created-time window, the executor set and threshold, and expiry windows for unsigned cancels. Amended text: executeMint takes any caller (open-submit); the executor's code never runs there to vouch, and only executor-signed updateExecutors (setter) or an admin upgrade replaces the set.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): a burn that waits here can be cancelled by its sender after 72 hours, but a mint pays for tokens the user already gave up on the other chain, and nothing here gives those back. The admin's upgrade is the update path.

### Checks

- Ruled out: The executors sign in the same call that mints or burns, so this is not the rechecked-signature root issue.
- Ruled out: the proxy's own source bundle (pumpBTC Bridge): the card follows the implementation its EIP-1967 slot names (Merlin mBTC Bridge, chain 0x00).
- Ruled out: The admin cannot write the executor set directly: only the initializer and updateExecutors write it (Permissions.sol, lines 167, 201, 208); the admin's route to the check is an upgrade.
- Activity: this address shows no transaction in its own 90 days to the block; the study's count covers two addresses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
