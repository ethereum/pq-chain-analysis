---
id: degenbox-d96f4866-signed-shortcut-lost
format: 2
title: DegenBox users whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a user moves to real code; withdraw stays direct and the owner Safe can whitelist
  any master.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  name: DegenBox
  code: verified
  code_url: https://etherscan.io/address/0xd96f48665a1410c0cd669a88898eca36b9fc2cce#code
  copies: 1
  admin: '0xdf2c270f610dc35d8ffda5b453e74db5471e126b'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 79
impact: liveness
action: Tell users to approve or revoke non-whitelisted master contracts before taking real code; the owner can
  whitelist one to reopen direct use.
evidence_level: source
checks:
- id: recover
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  line: 588
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: a signed approval recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  line: 589
  has: 'require(recoveredAddress == user, "MasterCMgr: Invalid Signature");'
  says: the recovered address must be the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  line: 593
  has: masterContractApproved[masterContract][user] = approved;
  says: the call sets or clears the user's approval of the master contract
  for:
  - what
- id: signed-fn
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  lines:
  - 541
  - 595
  has: function setMasterContractApproval(
  says: the function's only guards are the master and user checks, the nonce and the signature; no pause or window
  for:
  - what
- id: direct-branch
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  line: 553
  has: if (r == 0 && s == 0 && v == 0) {
  says: an empty signature takes the direct branch
  for:
  - what
- id: direct-sender
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  line: 554
  has: 'require(user == msg.sender, "MasterCMgr: user not sender");'
  says: the direct branch requires the caller to be the user
  for:
  - what
- id: direct-wl
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  line: 556
  has: 'require(whitelistedMasterContracts[masterContract], "MasterCMgr: not whitelisted");'
  says: the direct branch requires a whitelisted master contract
  for:
  - action
  - what
- id: wl-setter
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  lines:
  - 522
  - 527
  has: function whitelistMasterContract(address masterContract, bool approved) public onlyOwner {
  says: the owner whitelists master contracts
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  fn: owner()(address)
  is: '0xdf2c270f610dc35d8ffda5b453e74db5471e126b'
  says: the owner is 0xdf2c270f610dc35d8ffda5b453e74db5471e126b
  for:
  - action
  - justification
- id: owner-wl-ok
  call: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  data: '0x733a9d7c00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdf2c270f610dc35d8ffda5b453e74db5471e126b'
  is: 0x
  says: whitelistMasterContract called by the owner succeeds
  for:
  - justification
- id: safe-threshold
  call: '0xdf2c270f610dc35d8ffda5b453e74db5471e126b'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe with threshold 2
  for:
  - action
- id: safe-nonce
  call: '0xdf2c270f610dc35d8ffda5b453e74db5471e126b'
  fn: nonce()(uint256)
  is: '1290'
  says: 'the owner Safe has executed 1,290 transactions: it is live'
  for:
  - action
  - justification
- id: wl-476b
  call: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  fn: whitelistedMasterContracts(address)(bool)
  args:
  - '0x476b1e35dde474cb9aa1f6b85c9cc589bfa85c1f'
  is: 'true'
  says: master contract 0x476b1e35dde474cb9aa1f6b85c9cc589bfa85c1f is whitelisted
  for:
  - what
- id: direct-ok
  call: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  data: '0xc0a47c930000000000000000000000000000000000000000000000000000000000000002000000000000000000000000476b1e35dde474cb9aa1f6b85c9cc589bfa85c1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: a plain address revokes a whitelisted master contract by direct call with no signature
  for:
  - what
- id: nwl
  call: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  fn: whitelistedMasterContracts(address)(bool)
  args:
  - '0x3aecb01be778faa795f156b9d3627c0e05f700a1'
  is: 'false'
  says: master contract 0x3aecb01be778faa795f156b9d3627c0e05f700a1 is not whitelisted
  for:
  - action
  - evidence-2
  - what
- id: nwl-approved
  call: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  fn: masterContractApproved(address,address)(bool)
  args:
  - '0x3aecb01be778faa795f156b9d3627c0e05f700a1'
  - '0x5e945fe1851a2bfc86d618e200708d6209bb9bb6'
  is: 'true'
  says: 0x5e945fe1851a2bfc86d618e200708d6209bb9bb6 has approved it
  for:
  - evidence-2
- id: nwl-log
  logs: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  topic: '0x5f6ebb64ba012a851c6f014e6cad458ddf213d1512049b31cd06365c2b059257'
  topics:
  - '0x0000000000000000000000003aecb01be778faa795f156b9d3627c0e05f700a1'
  - '0x0000000000000000000000005e945fe1851a2bfc86d618e200708d6209bb9bb6'
  from: 25852239
  to: 25852239
  count: 1
  says: that approval was set at block 25,852,239
  for:
  - evidence-2
- id: nwl-tx
  tx: '0xf9558f4c29bcbaab27c70743822ba60ef873502a7292a8c80d9a5adfe5b3cd46'
  to: '0x406b89138782851d3a8c04c743b010ceb0374352'
  ok: true
  says: the transaction that set it, through a clone, succeeded
  for:
  - evidence-2
  - what
- id: nwl-revoke
  call: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  data: '0xc0a47c930000000000000000000000005e945fe1851a2bfc86d618e200708d6209bb9bb60000000000000000000000003aecb01be778faa795f156b9d3627c0e05f700a10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5e945fe1851a2bfc86d618e200708d6209bb9bb6'
  reverts_with: 'MasterCMgr: not whitelisted'
  says: 'a direct revoke by that user reverts: only a signature can revoke it'
  for:
  - action
  - evidence-2
  - what
- id: nwl-owner-wl
  call: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  data: '0x733a9d7c0000000000000000000000003aecb01be778faa795f156b9d3627c0e05f700a10000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdf2c270f610dc35d8ffda5b453e74db5471e126b'
  is: 0x
  says: the owner can whitelist that master contract
  for:
  - action
- id: allowed-self
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  line: 746
  has: if (from != msg.sender && from != address(this)) {
  says: a caller acting on its own balance needs no approval
  for:
  - evidence-3
  - justification
  - what
- id: withdraw-sub
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  line: 887
  has: balanceOf[token][from] = balanceOf[token][from].sub(share);
  says: withdraw takes the amount from the named account's balance
  for:
  - evidence-3
  - justification
  - what
- id: balances
  source: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  file: contracts/flat/DegenBox.sol
  line: 718
  has: mapping(IERC20 => mapping(address => uint256)) public balanceOf;
  says: the vault records each account's share of each token
  for:
  - what
- id: mim-held
  call: '0x99d8a9c45b2eca8864373a26d1459e3dff1e17f3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  is: '3883102653905041686701119'
  says: the vault holds 3,883,102.65 MIM
  for:
  - what
- id: mim-totals
  call: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  fn: totals(address)(uint128,uint128)
  args:
  - '0x99d8a9c45b2eca8864373a26d1459e3dff1e17f3'
  is:
  - '3883102653905041686701119'
  - '3883068312357760804322522'
  says: all of that MIM is accounted to holders' shares
  for:
  - what
- id: no-1271
  bytecode: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd96f48665a1410c0cd669a88898eca36b9fc2cce'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d96f4866, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DegenBox: setMasterContractApproval accepts an ECDSA signature only, with no ERC-1271 path and no
    pause, live. A user whose account takes real code can still approve whitelisted masters and withdraw directly,
    but can approve or revoke an unlisted master only by signature; the live 2-of-3 owner Safe can whitelist any
    master, so nothing is locked or taken. Candidate INFORMATIONAL PQ-19: whose of the 3,883,102 MIM is an open
    question. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover==user (DegenBox.sol:588-589) with no pause in 541-595 (live); direct branch needs whitelist (556); nwl/nwl-revoke and withdraw (746, 887) back the rest"
  claims: "4e6c0c2048ef8d74035db62f4ad3ca7f4c5f702cdf3d5d6cf66f1c1d0484451f"
related: []
---

## What happens

DegenBox holds deposits and lets a user approve or revoke a master contract by ECDSA signature, or directly if the owner whitelisted it; nothing pauses the signed path. A user with real code (an EIP-7702 delegation still works) cannot approve or revoke an unlisted master; withdraw still works.

## Evidence

- [setMasterContractApproval](https://etherscan.io/address/0xd96f48665a1410c0cd669a88898eca36b9fc2cce#code) recovers the signer with ECDSA and requires it to equal the user; the code never asks the user's account.
- [A signed approval](https://etherscan.io/tx/0xf9558f4c29bcbaab27c70743822ba60ef873502a7292a8c80d9a5adfe5b3cd46) of master 0x3aecb01b…00a1 is in force; it is not whitelisted, so its user cannot revoke it by direct call.
- [withdraw](https://etherscan.io/address/0xd96f48665a1410c0cd669a88898eca36b9fc2cce#code) lets a user take its own balance out with no signature and no approval.

## Reviewer notes

### Mechanism

setMasterContractApproval (lines 541-595): with v, r and s all zero (553) it requires the caller to be the user (554), the user not to be a clone (555) and the master contract to be whitelisted (556). Otherwise it builds the EIP-712 digest with the user's nonce, recovers the signer with plain ecrecover (588), requires it to equal the user (589) and sets masterContractApproved (593). No flag, window or pause guards the signed branch. The approval lets that master's clones move the user's balance through the allowed modifier (745-753). Under EIP-8151 the recovery returns nothing for an account with real code, so its signed approvals and revocations revert; a delegated account still recovers. whitelistMasterContract (522-529) is onlyOwner; the owner is a Safe 1.3.0, 2 of 3, nonce 1,290, and an eth_call of whitelistMasterContract from it succeeds. withdraw (866-909) passes allowed when from is the caller (746), so a user's own balance leaves with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for users with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; the branch is ECDSA only, not ECDSA first.
- Ruled out: own-signature-only exit: for master 0x3aecb01be778faa795f156b9d3627c0e05f700a1 (not whitelisted) the signature is the only way to approve or revoke, but the user's balance still leaves by withdraw and the live owner Safe can whitelist it (test call succeeds), so nothing is locked.
- Ruled out: another signed path: ecrecover appears only at line 588; permitToken (641-652) forwards to the token's own permit.
- Ruled out: a fixed gas amount or a break with nobody migrating: plain Solidity ecrecover forwards all gas, and the dossier lists no replays for this code.
- Ruled out: the old LOW rating: a loss that needs the user to move its own account to real code is a migration notice, INFORMATIONAL.

### Questions

- Whose money is it: the vault holds 3,883,102 MIM accounted to shares, but how much is Abracadabra's cauldron lending supply and how much users' deposits is not read, so whose (users, operator or mixed) is left open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
