---
id: tunnelcontract-171ac757-rotate-signer-before-migrating
format: 2
title: 'WUSD bridge transfers stick if two of four executors take real code'
status: confirmed
severity: HIGH
justification: 'Users can''t make an executor vouch; if two of four move, mints stop until its hub''s owner and admin upgrade it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  code: bytecode
  code_url: https://etherscan.io/address/0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831#code
  proxy_of: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  copies: 12
  family: 99a120d51dfcd0aa16b215e8c332a084
  upgradeable: 'yes'
  admin: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Replace any executor with updateExecutors, or publish and install a new tunnel version, before a second one takes real code.'
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x171ac757879d9f5004992159fc9bf3344f82d5c3']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: held-token-1
  call: '0x7cd017ca5ddb86861fa983a34b5f495c6f898c41'
  fn: balanceOf(address)(uint256)
  args: ['0x171ac757879d9f5004992159fc9bf3344f82d5c3']
  is: '0'
  says: "it holds no WUSD at the block"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: 1 received"
  for: [notes]
- id: ecdsa
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/utils/SigVerifier.sol
  line: 19
  has: require(signer == ecrecover(digest, v, r, s), "Invalid signature");
  says: each signature must recover to the named executor with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sigloop
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/utils/Permissions.sol
  line: 248
  has: __checkSignature(digest, r[i], yParityAndS[i], executor);
  says: every executor given is checked by signature
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/utils/Permissions.sol
  line: 254
  has: require(executors.length >= $._exeThresholdForIndex[exeIndex], "Does not meet threshold");
  says: at least the threshold of executors must sign
  for:
  - evidence-1
  - what
- id: member
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/utils/Permissions.sol
  line: 279
  has: require(isExecutor, "Non-executor");
  says: each signer must be in the stored executor set
  for:
  - evidence-1
- id: mintsig
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/Tunnel/MintContract.sol
  lines:
  - 61
  - 67
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeMint checks the executors' signatures
  for:
  - evidence-1
  - what
- id: mintcall
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/Tunnel/MintContract.sol
  lines:
  - 78
  - 82
  has: MINT_SELECTOR,
  says: executeMint mints the token to the recipient or vault
  for:
  - what
  - whose
- id: burnsig
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/Tunnel/MintContract.sol
  lines:
  - 135
  - 141
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeBurn checks the executors' signatures
  for:
  - evidence-1
  - what
- id: burnin
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/Tunnel/MintContract.sol
  line: 130
  has: IERC20(tokenAddr).safeTransferFrom(proposer, address(this), amount);
  says: a user's burn request takes the user's tokens
  for:
  - whose
- id: rotate
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/utils/Permissions.sol
  line: 182
  has: function updateExecutors(
  says: updateExecutors installs a new executor set
  for:
  - action
  - evidence-2
  - justification
- id: rotatesig
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/utils/Permissions.sol
  line: 200
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors needs the current executors' signatures
  for:
  - action
  - evidence-2
  - what
- id: delay
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/utils/Permissions.sol
  lines:
  - 189
  - 190
  has: require(activeSince > block.timestamp + 36 hours
  says: a new set becomes active between 1.5 and 5 days later
  for:
  - action
  - evidence-2
- id: execs
  call: '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  fn: executorsForIndex(uint256)(address[])
  args:
  - 0
  is:
  - '0xfeb3f9d152088d1d2e94b0d1e4f1911b72d4f25c'
  - '0xf507c0e7298017384ec6d20f6e8365915251ebdd'
  - '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  - '0x9e498dd03c5e984c105e83221aa911dec4844db5'
  says: the stored executor set has four addresses
  for:
  - justification
  - what
- id: thr
  call: '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  fn: exeThresholdForIndex(uint256)(uint256)
  args:
  - 0
  is: 3
  says: three of them must sign
  for:
  - evidence-1
  - evidence-3
  - what
- id: nonext
  call: '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  fn: exeThresholdForIndex(uint256)(uint256)
  args:
  - 1
  reverts: true
  says: no later executor set is pending
  for:
  - evidence-3
- id: e1
  code: '0xfeb3f9d152088d1d2e94b0d1e4f1911b72d4f25c'
  is: empty
  says: executor 1 has no code
  for:
  - notes
- id: e2
  code: '0xf507c0e7298017384ec6d20f6e8365915251ebdd'
  is: empty
  says: executor 2 has no code
  for:
  - notes
- id: e3
  code: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  is: empty
  says: executor 3 has no code
  for:
  - notes
- id: e4
  code: '0x9e498dd03c5e984c105e83221aa911dec4844db5'
  is: empty
  says: executor 4 has no code
  for:
  - notes
- id: token
  call: '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  fn: tokenForIndex(uint8)(address)
  args:
  - 86
  is: '0x7cd017ca5ddb86861fa983a34b5f495c6f898c41'
  says: the bridged token
  for:
  - what
- id: tokenname
  call: '0x7cd017ca5ddb86861fa983a34b5f495c6f898c41'
  fn: name()(string)
  is: Worldwide USD
  says: the token is Worldwide USD
  for:
  - what
- id: admin
  call: '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  fn: getAdmin()(address)
  is: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  says: the tunnel's admin
  for:
  - admin
- id: upgrade
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/Tunnel/TunnelContract.sol
  line: 29
  has: function upgradeTunnel(uint64 version) public onlyProxy onlyAdmin {
  says: the admin upgrades the tunnel
  for:
  - admin
- id: mode
  call: '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  fn: IS_LOCK_MODE()(bool)
  is: false
  says: the tunnel runs in mint mode, so mints and burns are its paths
  for:
  - evidence-3
- id: active
  call: '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  fn: exeActiveSinceForIndex(uint256)(uint256)
  args:
  - 0
  is: 1
  says: executor set 0 has been active since timestamp 1
  for:
  - evidence-3
- id: proposer
  call: '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  fn: proposerIndex(address)(uint256)
  args:
  - '0x666d6b8a44d226150ca9058beebafe0e3ac065a2'
  is: 1
  says: a proposer is registered, so mints can be proposed
  for:
  - evidence-3
- id: hub
  call: '0x690357e684f7661911ced0f857a5920e983853ab'
  fn: getTunnelAddress(string,bool)(address)
  args:
  - WUSD EVM Bridge
  - false
  is: '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  says: the hub routes the WUSD EVM Bridge mint tunnel to this address
  for:
  - evidence-3
- id: tpaused
  call: '0x7cd017ca5ddb86861fa983a34b5f495c6f898c41'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - evidence-3
- id: minter
  call: '0x7cd017ca5ddb86861fa983a34b5f495c6f898c41'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x171ac757879d9f5004992159fc9bf3344f82d5c3'
  is: true
  says: the tunnel holds the token's MINTER_ROLE
  for:
  - evidence-3
- id: no1271
  selector: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - notes
- id: "x-upgrade-admin"
  call: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  fn: "upgradeTunnel(uint64)()"
  args: [20250620]
  from: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  is: "0x"
  says: "upgradeTunnel(20250620), the hub's current version, succeeds when the admin calls it"
  at: 26700000
  for:
  - what
  - justification
  - notes
  - action
- id: "x-upgrade-executor"
  call: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  fn: "upgradeTunnel(uint64)()"
  args: [20250620]
  from: "0x9e498dd03c5e984c105e83221aa911dec4844db5"
  reverts_with: "Require admin"
  says: "upgradeTunnel from another executor reverts"
  at: 26700000
  for:
  - what
  - justification
  - notes
  - action
- id: hub-supplies
  source: '0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831'
  file: contracts/Tunnel/TunnelContract.sol
  line: 30
  has: ITunnelHub(HUB_ADDRESS).upgradeTunnel(getTunnelName(), IS_LOCK_MODE, version);
  says: "the new code comes from the hub"
  for: [justification, action, notes]
- id: hub-new-version
  source: '0x2de8846a4550f6ac834d27f2a8369ae8dc0aaa40'
  file: contracts/FreeTunnelHub.sol
  line: 53
  has: function updateTunnelBoringMachine(uint64 version, bytes memory bytecode) public onlyOwner
  says: "only the hub's owner publishes a new tunnel version"
  for: [justification, action, notes]
- id: hub-code
  storage: '0x690357e684f7661911ced0f857a5920e983853ab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002de8846a4550f6ac834d27f2a8369ae8dc0aaa40'
  says: "the hub runs that code"
  for: [notes]
- id: hub-owner
  call: '0x690357e684f7661911ced0f857a5920e983853ab'
  fn: owner()(address)
  is: '0xb58f7ac2d503cea14b3582c21d72e9817839dcba'
  says: "the hub's owner is this Safe"
  for: [justification, action, notes]
- id: hub-safe-threshold
  call: '0xb58f7ac2d503cea14b3582c21d72e9817839dcba'
  fn: getThreshold()(uint256)
  is: 3
  says: "three of its owners must agree"
  for: [justification, notes]
- id: hub-safe-owners
  call: '0xb58f7ac2d503cea14b3582c21d72e9817839dcba'
  fn: getOwners()(address[])
  is: ['0x243f22fbd4c375581aaacfcfff5a43793eb8a74d', '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c', '0x666d6b8a44d226150ca9058beebafe0e3ac065a2', '0xf666baab275505bcb1ad57f22b929b2b0521b193']
  says: "it has four owners; the tunnel's admin is one of them"
  for: [justification, notes]
- id: hub-version
  call: '0x690357e684f7661911ced0f857a5920e983853ab'
  fn: currentTBMVersion()(uint64)
  is: 20250620
  says: "the version the hub offers today"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-171ac757, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, with one sentence added by its author for the rule change of #1193: the signed path (executeMint
    and executeBurn on 3 of 4 executors'' ECDSA signatures) is live at the block: mint mode, executor set active
    with none pending, a proposer registered, the hub routing here, and the WUSD token unpaused with MINTER_ROLE
    granted to this address; the notes name the setters that could close it (token pause, MINTER_ROLE revocation,
    removeProposer). PQ-17, INFORMATIONAL, as before. The refuter had agreed with no objections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint/executeBurn need 3 of 4 stored executors by ecrecover (Permissions.sol:248,254,279; SigVerifier.sol:19), updateExecutors rotates (182-200); node shows path live, no 1271"
  claims: "01ea03ceeaa184bb1fe5403be67c9710c35fe5e019df51692ed2dd289e6b7b42"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-4 executor ECDSA path verified at the block (threshold, member set, all four EOAs code-less, no pending set); no ERC-1271 selector in the implementation; updateExecutors rotates with the current threshold"
  claims: "01ea03ceeaa184bb1fe5403be67c9710c35fe5e019df51692ed2dd289e6b7b42"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execs and thr settle 3 of 4; updateExecutors needs the current threshold, and upgradeTunnel plus the hub's new version is the HIGH fix."
  claims: "334e7586f4308c02d2788465da7ec0b0bbab3cb3e555507bccca460aa3dcd5b9"
related: []
---

## What happens

This tunnel mints Worldwide USD that users bridge here, only when three of its four executors sign with ECDSA. If two take real code, no mint passes and users who paid on the other side wait for an upgrade. They can't make an executor vouch; a 7702 delegation still works.

## Evidence

- [executeMint and executeBurn](https://etherscan.io/address/0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831#code) check each executor's signature with ecrecover against the stored set and need at least three.
- [updateExecutors](https://etherscan.io/address/0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831#code) installs a new set signed by the current threshold; it takes effect 1.5 to 5 days later.
- The path is live at the block: the [tunnel](https://etherscan.io/address/0x171ac757879d9f5004992159fc9bf3344f82d5c3) is in mint mode with an active executor set, and the token is unpaused and lets it mint.

## Reviewer notes

### Mechanism

executeMint and executeBurn (MintContract.sol lines 61-67, 135-141) call _checkMultiSignatures (Permissions.sol), which requires at least the stored threshold of signers (line 254), each a member of the executor set at the given index (line 279), and checks each signature with __checkSignature (line 248), which compares the given executor with ecrecover (SigVerifier.sol line 19). There is no ERC-1271 path. At the block the set at index 0 is four EOAs with threshold 3, and no later set exists. updateExecutors (Permissions.sol line 182) installs a new set when the current threshold signs, effective 1.5 to 5 days later (line 189). If two executors take real code first, neither mints, burns nor updateExecutors work; the admin (getAdmin, an EOA that is also an executor) can then only call upgradeTunnel (TunnelContract.sol line 29), which installs the implementation the hub's current tunnel boring machine deploys. So a fix takes two: the hub's owner, a 3-of-4 Safe, publishes a new version (FreeTunnelHub.sol line 53), and the admin, one of that Safe's owners, installs it. Guards read at the block: IS_LOCK_MODE false; executor set 0 active since 1, none pending; a proposer set; the hub maps the tunnel name to this address; the token is not paused and grants this address MINTER_ROLE. The tunnel has no pause. Whoever sends executeMint brings the executors' signatures. A burn requested here is different: cancelBurn returns it after 72 hours without a signature. The one who loses can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH, like tunnelcontract-0d9fa5e2: others' funds would lock for good, and an upgrade by the live admin prevents it.

### Checks

- Holds at the block: no ETH and no WUSD, the one token ever sent to it.
- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for executors with code: the implementation has no isValidSignature selector, and __checkSignature only compares with ecrecover.
- Ruled out: a direct path: executeMint and executeBurn have no caller-based alternative; proposers only propose (msg.sender check) and cannot execute.
- Ruled out: locked funds: a pending burn is refunded by cancelBurn after 72 hours without any signature (MintContract.sol lines 159-169).
- Ruled out: a fixed gas amount: ecrecover forwards all gas.
- Ruled out: the hub's openNewTunnel checks a signature too, in another contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: #6034: a check reads what it holds.
- 2026-12-29: who supplies an upgrade is named and checked: the hub's owner, a 3-of-4 Safe (batch 36, #6034).
