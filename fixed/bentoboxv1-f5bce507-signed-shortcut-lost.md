---
id: bentoboxv1-f5bce507-signed-shortcut-lost
format: 2
title: BentoBoxV1 users whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves to real code; withdrawals stay direct and the owner can whitelist any
  master contract.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  name: BentoBoxV1
  code: verified
  code_url: https://etherscan.io/address/0xf5bce5077908a1b7370b9ae04adc565ebd643966#code
  copies: 1
  upgradeable: 'no'
  admin: '0x19b3eb3af5d93b77a5619b047de0eed7115a19e7'
value:
  usd: 297347
  whose: users
  basis: held
activity:
  txs_90d: 93
impact: liveness
action: Tell users to approve or revoke non-whitelisted master contracts before taking real code; the owner can
  whitelist one to reopen direct use.
evidence_level: source
checks:
- id: recover
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
  line: 588
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: a signed approval recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
  line: 589
  has: 'require(recoveredAddress == user, "MasterCMgr: Invalid Signature");'
  says: the recovered address must be the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
  line: 593
  has: masterContractApproved[masterContract][user] = approved;
  says: the call sets or clears the user's approval of the master contract
  for:
  - evidence-1
  - what
- id: direct-branch
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
  line: 553
  has: if (r == 0 && s == 0 && v == 0) {
  says: an empty signature takes the direct branch
  for:
  - evidence-2
  - what
- id: direct-sender
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
  line: 554
  has: 'require(user == msg.sender, "MasterCMgr: user not sender");'
  says: the direct branch requires the caller to be the user
  for:
  - evidence-2
  - what
- id: direct-wl
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
  line: 556
  has: 'require(whitelistedMasterContracts[masterContract], "MasterCMgr: not whitelisted");'
  says: the direct branch requires a whitelisted master contract
  for:
  - action
  - evidence-2
  - what
- id: wl-setter
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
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
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  fn: owner()(address)
  is: '0x19b3eb3af5d93b77a5619b047de0eed7115a19e7'
  says: the owner is 0x19b3eb3af5d93b77a5619b047de0eed7115a19e7
  for:
  - action
  - justification
- id: owner-wl-ok
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  data: '0x733a9d7c00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19b3eb3af5d93b77a5619b047de0eed7115a19e7'
  is: 0x
  says: whitelistMasterContract called by the owner succeeds
  for:
  - justification
- id: safe-threshold
  call: '0x19b3eb3af5d93b77a5619b047de0eed7115a19e7'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe with threshold 3
  for:
  - action
- id: safe-nonce
  call: '0x19b3eb3af5d93b77a5619b047de0eed7115a19e7'
  fn: nonce()(uint256)
  is: '3060'
  says: 'the owner Safe has executed 3,060 transactions: it is live'
  for:
  - action
  - justification
- id: kashi-wl
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  fn: whitelistedMasterContracts(address)(bool)
  args:
  - '0x2cba6ab6574646badc84f0544d05059e57a5dc42'
  is: 'true'
  says: the Kashi master contract 0x2cba6ab6574646badc84f0544d05059e57a5dc42 is whitelisted
  for:
  - what
- id: direct-ok
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  data: '0xc0a47c9300000000000000000000000000000000000000000000000000000000000000020000000000000000000000002cba6ab6574646badc84f0544d05059e57a5dc420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: a plain address revokes a whitelisted master contract by direct call with no signature
  for:
  - what
- id: direct-not-wl
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  data: '0xc0a47c93000000000000000000000000000000000000000000000000000000000000000200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'MasterCMgr: not whitelisted'
  says: a direct approval of a master contract that is not whitelisted reverts
  for:
  - what
- id: allowed-self
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
  line: 746
  has: if (from != msg.sender && from != address(this)) {
  says: a caller acting on its own balance needs no approval
  for:
  - evidence-3
  - justification
  - what
- id: withdraw-sub
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
  line: 887
  has: balanceOf[token][from] = balanceOf[token][from].sub(share);
  says: withdraw takes the amount from the named account's balance
  for:
  - evidence-3
  - justification
  - what
- id: balances
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
  line: 718
  has: mapping(IERC20 => mapping(address => uint256)) public balanceOf;
  says: the vault records each account's share of each token
  for:
  - what
  - whose
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  is: '61334849436737070116'
  says: the vault holds 61.33 WETH
  for:
  - what
  - whose
- id: weth-totals
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  fn: totals(address)(uint128,uint128)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is:
  - '61334849436737070116'
  - '61098308665293027536'
  says: all of that WETH is accounted to depositors' shares
  for:
  - whose
- id: no-1271
  bytecode: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: nwl
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  fn: whitelistedMasterContracts(address)(bool)
  args:
  - '0x4c56dbcc056655b8813539af9c819ae128c07e17'
  is: 'false'
  says: master contract 0x4c56dbcc056655b8813539af9c819ae128c07e17 is not whitelisted
  for:
  - action
  - evidence-2
  - what
- id: nwl-vault
  call: '0x4c56dbcc056655b8813539af9c819ae128c07e17'
  fn: bentoBox()(address)
  is: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  says: that master contract works on this vault
  for:
  - evidence-2
- id: nwl-approved
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  fn: masterContractApproved(address,address)(bool)
  args:
  - '0x4c56dbcc056655b8813539af9c819ae128c07e17'
  - '0x1025b4c30d89a88e65c13e3404c7e90d95d889e2'
  is: 'true'
  says: 0x1025b4c30d89a88e65c13e3404c7e90d95d889e2 has approved it
  for:
  - evidence-2
- id: nwl-log
  logs: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  topic: '0x5f6ebb64ba012a851c6f014e6cad458ddf213d1512049b31cd06365c2b059257'
  topics:
  - '0x0000000000000000000000004c56dbcc056655b8813539af9c819ae128c07e17'
  - '0x0000000000000000000000001025b4c30d89a88e65c13e3404c7e90d95d889e2'
  from: 26298861
  to: 26298861
  count: 1
  says: that approval was set at block 26,298,861
  for:
  - evidence-2
- id: nwl-tx
  tx: '0xc58b646c1f69ba6ccfb28dfa93a747b1db5c0ef7232f651d1e6e7c05c6099914'
  to: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  ok: true
  says: the transaction that set it succeeded
  for:
  - evidence-2
- id: nwl-revoke
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  data: '0xc0a47c930000000000000000000000001025b4c30d89a88e65c13e3404c7e90d95d889e20000000000000000000000004c56dbcc056655b8813539af9c819ae128c07e170000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1025b4c30d89a88e65c13e3404c7e90d95d889e2'
  reverts_with: 'MasterCMgr: not whitelisted'
  says: 'a direct revoke by that user reverts: only a signature can revoke it'
  for:
  - action
  - evidence-2
  - what
- id: nwl-owner-wl
  call: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  data: '0x733a9d7c0000000000000000000000004c56dbcc056655b8813539af9c819ae128c07e170000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19b3eb3af5d93b77a5619b047de0eed7115a19e7'
  is: 0x
  says: the owner can whitelist that master contract
  for:
  - action
  - justification
- id: batch-self
  source: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  file: BentoBoxV1.sol
  line: 628
  has: (bool success, bytes memory result) = address(this).delegatecall(calls[i]);
  says: the only delegatecall is batch calling this contract itself
  for:
  - upgradeable
- id: no-1967
  storage: '0xf5bce5077908a1b7370b9ae04adc565ebd643966'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a9e7ab1e1e9e6b8f3a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation slot is set
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f5bce507-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BentoBoxV1 (not upgradeable). setMasterContractApproval recovers by ECDSA (line 588) and requires
    the user (589); no ERC-1271. For whitelisted masters the direct call does the same; for a non-whitelisted master
    the signature is the only approve/revoke route (in use: 0x4c56...7e17 approved by signature in tx 0xc58b...9914;
    direct revoke reverts). Funds leave by direct withdraw; the live owner Safe 0x19b3...e7e6 (3 of 5) can whitelist
    any master. Re-rated LOW -> INFORMATIONAL PQ-19, liveness; holds 61.33 WETH of depositors. First refuter objected
    that the edge was missing; the reader redid; the same refuter agreed with the redone card.'
related: []
---

## What happens

BentoBoxV1 holds users' tokens and lets a user approve or revoke a master contract by ECDSA signature, or directly if the owner whitelisted it. With real code (an EIP-7702 delegation still works) a user cannot approve or revoke a master the owner did not whitelist; its funds still leave by withdraw.

## Evidence

- [setMasterContractApproval](https://etherscan.io/address/0xf5bce5077908a1b7370b9ae04adc565ebd643966#code) recovers the signer with ECDSA and requires it to equal the user; the code never asks the user's account.
- [A signed approval](https://etherscan.io/tx/0xc58b646c1f69ba6ccfb28dfa93a747b1db5c0ef7232f651d1e6e7c05c6099914) of master 0x4c56dbcc…7e17 is in force; it is not whitelisted, so its user cannot revoke it by direct call.
- [withdraw](https://etherscan.io/address/0xf5bce5077908a1b7370b9ae04adc565ebd643966#code) lets a user take its own balance out with no signature and no approval.

## Reviewer notes

### Mechanism

setMasterContractApproval (lines 541-595): with v, r and s all zero (553) it requires the caller to be the user (554), the user not to be a clone (555) and the master contract to be whitelisted (556). Otherwise it builds the EIP-712 digest with the user's nonce, recovers the signer with plain ecrecover (588) and requires it to equal the user (589), then sets masterContractApproved (593). That flag lets the master contract's clones move the user's balance through the allowed modifier (745-753). Under EIP-8151 the recovery returns nothing for an account with real code, so its signed approvals and revocations revert; a delegated account still recovers. whitelistMasterContract (522-529) is onlyOwner; the owner is a Safe 1.3.0 with 3 of 5 owners and nonce() 3,060, and an eth_call of whitelistMasterContract from it succeeds. The Kashi master 0x2cba6ab6574646badc84f0544d05059e57a5dc42 is whitelisted and a direct revoke of it succeeds; master 0x4c56dbcc056655b8813539af9c819ae128c07e17 is not, and its approver's direct revoke reverts 'MasterCMgr: not whitelisted'. withdraw (866-909) and transfer (919-933) pass allowed when from is the caller (746), so a user's own balance leaves with no signature; an ETH withdrawal pays with a call that forwards all gas (899).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: own-signature-only exit: master 0x4c56dbcc056655b8813539af9c819ae128c07e17 (bentoBox() is this vault) is not whitelisted and 0x1025b4c30d89a88e65c13e3404c7e90d95d889e2 approved it by signature at block 26,298,861; there the signature is the only way to approve or revoke. Its user's balance still leaves by withdraw (allowed passes for from == caller, line 746) and the live owner Safe can whitelist it (test call succeeds), so nothing is locked: kept as a signed-shortcut notice that states the edge.
- Ruled out: an ERC-1271 or code-test path for users with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and setMasterContractApproval has no such branch.
- Ruled out: another signed path here: the source calls ecrecover only at line 588; permitToken (641-652) forwards to the token's own permit, whose recovery is the token's, not this contract's.
- Ruled out: a fixed gas amount on the recovery: it is Solidity's plain ecrecover, which forwards all gas.
- Ruled out: something that breaks with nobody migrating: the dossier lists no replays for this code, and the recovery forwards all gas.
- Ruled out: the old LOW rating: a loss that needs the user to move its own account to real code is a migration notice, INFORMATIONAL.
- Ruled out: copies: the family has this one address; consistent with the filed KashiPairMediumRiskV1 (kashipairmediumriskv1-b5a98cd1) and DegenBox (degenbox-d96f4866) signed-shortcut cards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
