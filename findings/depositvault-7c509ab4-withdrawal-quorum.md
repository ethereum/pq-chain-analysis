---
id: depositvault-7c509ab4-withdrawal-quorum
format: 2
title: "Two forged administrator keys withdraw this vault's deposits"
status: confirmed
severity: MEDIUM
justification: "Two forged keys withdraw any amount to anyone; the governance committee can install new code."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x7c509ab4ebff0377c91b373a4d165d44db660e4f"
  name: "DepositVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7c509ab4ebff0377c91b373a4d165d44db660e4f#code
  proxy_of: "0xb38b57285a31c92189fa49b714ed8f20e477836d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 57260
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to check post-quantum signatures on withdrawals and settlements."
evidence_level: executed
checks:
- id: recover
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 1129
  has: address signer = ECDSA.tryRecoverCalldata(digest, signatures[i]);
  says: withdraw recovers each signature with ECDSA only
  for:
  - evidence-1
  - what
  - justification
- id: admin-only
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 1133
  has: if (!isAdministrator(signer)) revert InvalidSignature();
  says: each recovered signer must be an administrator key
  for:
  - evidence-1
  - what
- id: quorum-check
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 1153
  has: if (numSeenAdmins < quorum) revert MissedQuorum(numSeenAdmins, quorum);
  says: and the distinct administrators must reach the withdrawal quorum
  for:
  - evidence-1
  - what
- id: set-snapshot
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  lines:
  - 540
  - 543
  has: if (msg.sender != credentialManager) revert NotCredentialManager();
  says: only the credential manager replaces the snapshot, and with it the keys
  for:
  - notes
- id: quorum
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: withdrawalQuorum()(uint256)
  is: '2'
  says: a withdrawal needs two administrators
  for:
  - what
  - evidence-1
- id: admin-0
  call: "0x7c509ab4ebff0377c91b373a4d165d44db660e4f"
  fn: administrators(uint256)(address)
  args: [0]
  is: "0x712be4dde8888f123ddccee41f6142483901fdca"
  says: "the first administrator key"
  for: [what]
- id: admin-0-code
  code: "0x712be4dde8888f123ddccee41f6142483901fdca"
  is: empty
  says: "its account has no code"
  for: [notes]
- id: admin-1
  call: "0x7c509ab4ebff0377c91b373a4d165d44db660e4f"
  fn: administrators(uint256)(address)
  args: [1]
  is: "0xb9acc2f614d3879ac6e4d0dbab934b48c79237e6"
  says: "the second administrator key"
  for: [what]
- id: admin-1-code
  code: "0xb9acc2f614d3879ac6e4d0dbab934b48c79237e6"
  is: empty
  says: "its account has no code"
  for: [notes]
- id: any-target
  source: "0xb38b57285a31c92189fa49b714ed8f20e477836d"
  file: DepositVault.sol
  line: 1165
  has: "SafeTransferLib.safeTransfer(withdrawal.tokenAddress, target, withdrawal.amount);"
  says: "the payment goes to the address the signatures name"
  for: [evidence-1, what, justification]
- id: upgrade
  source: "0xb38b57285a31c92189fa49b714ed8f20e477836d"
  file: TPlusUUPSUpgradeable.sol
  line: 73
  has: "_upgradeCommittee(),"
  says: "the committee schedules an upgrade"
  for: [evidence-3, action, justification]
- id: contract-member
  source: "0xb38b57285a31c92189fa49b714ed8f20e477836d"
  file: GovernanceCore.sol
  line: 722
  has: "if (!signer.isValidSignatureNowCalldata(digest, signatures[signerIndex])) {"
  says: "a member that is a contract can approve by ERC-1271"
  for: [evidence-3, action, justification]
- id: held
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x7c509ab4ebff0377c91b373a4d165d44db660e4f"]
  is: 14929459128527513782
  says: "the contract's WETH, 18 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000264620000775f395f5f620002645f5f737c509ab4ebff0377c91b373a4d165d44db660e4f5af16200003b573d5f5f3e3d5ffd5b62000024620002db5f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af162000072573d5f5f3e3d5ffd5b60205ff351c84123000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000cf3017fa4c9868b6000000000000000000000000000000000000000000000000000000000000000097154a62cd5641a577e092d2eee7e39fcb3333dc595371a4303417dae0c2c00600000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000412784f3fcad45cca9b4cfad055359bf3feb67f80f88b4f7d7bbfa8be5f1ce677f0dcb0ad94c49b61c27a3b07cc02c6232c8cb229ee21add4b2f7866b5f9a546271c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004132f9832bc08e60ab9826a9d75c2948d995d77fb4ad39a2c92dba84434dd7685672c76c21f18ce55d65fee9863ba1be186c2916ebaf1f6fb287b4eb12969a2fa21b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x7c509ab4ebff0377c91b373a4d165d44db660e4f":
      stateDiff:
        "0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2a9": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
        "0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2ab": "0x00000000000000000000000060873bc6f2c9333b465f60e461cf548effc7e6ea"
  is: "0x000000000000000000000000000000000000000000000000cf3017fa4c9868b6"
  says: "with two test keys as administrators, their signatures withdraw the vault's whole WETH"
  for: [what, evidence-2, justification]
- id: one-short
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000264620000775f395f5f620002645f5f737c509ab4ebff0377c91b373a4d165d44db660e4f5af16200003b573d5f5f3e3d5ffd5b62000024620002db5f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af162000072573d5f5f3e3d5ffd5b60205ff351c84123000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000cf3017fa4c9868b6000000000000000000000000000000000000000000000000000000000000000097154a62cd5641a577e092d2eee7e39fcb3333dc595371a4303417dae0c2c00600000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000412784f3fcad45cca9b4cfad055359bf3feb67f80f88b4f7d7bbfa8be5f1ce677f0dcb0ad94c49b61c27a3b07cc02c6232c8cb229ee21add4b2f7866b5f9a546271c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004188beab61739f415197bbb7afa00822503914d6f1b6fa6aed40d0f09c0701f0475820e79908789f7eae7c53df9820f03ef60ad72127c73cb537bbfa783b53a44e1c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x7c509ab4ebff0377c91b373a4d165d44db660e4f":
      stateDiff:
        "0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2a9": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
        "0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2ab": "0x00000000000000000000000060873bc6f2c9333b465f60e461cf548effc7e6ea"
  reverts: true
  says: "with one administrator the withdrawal is refused"
  for: [evidence-2]
- id: same-twice
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000264620000775f395f5f620002645f5f737c509ab4ebff0377c91b373a4d165d44db660e4f5af16200003b573d5f5f3e3d5ffd5b62000024620002db5f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af162000072573d5f5f3e3d5ffd5b60205ff351c84123000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000cf3017fa4c9868b6000000000000000000000000000000000000000000000000000000000000000097154a62cd5641a577e092d2eee7e39fcb3333dc595371a4303417dae0c2c00600000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000412784f3fcad45cca9b4cfad055359bf3feb67f80f88b4f7d7bbfa8be5f1ce677f0dcb0ad94c49b61c27a3b07cc02c6232c8cb229ee21add4b2f7866b5f9a546271c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412784f3fcad45cca9b4cfad055359bf3feb67f80f88b4f7d7bbfa8be5f1ce677f0dcb0ad94c49b61c27a3b07cc02c6232c8cb229ee21add4b2f7866b5f9a546271c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x7c509ab4ebff0377c91b373a4d165d44db660e4f":
      stateDiff:
        "0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2a9": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
        "0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2ab": "0x00000000000000000000000060873bc6f2c9333b465f60e461cf548effc7e6ea"
  reverts: true
  says: "one signature given twice does not count as two"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000264620000775f395f5f620002645f5f737c509ab4ebff0377c91b373a4d165d44db660e4f5af16200003b573d5f5f3e3d5ffd5b62000024620002db5f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af162000072573d5f5f3e3d5ffd5b60205ff351c84123000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000cf3017fa4c9868b6000000000000000000000000000000000000000000000000000000000000000097154a62cd5641a577e092d2eee7e39fcb3333dc595371a4303417dae0c2c00600000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000412784f3fcad45cca9b4cfad055359bf3feb67f80f88b4f7d7bbfa8be5f1ce677f0dcb0ad94c49b61c27a3b07cc02c6232c8cb229ee21add4b2f7866b5f9a546271c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004132f9832bc08e60ab9826a9d75c2948d995d77fb4ad39a2c92dba84434dd7685672c76c21f18ce55d65fee9863ba1be186c2916ebaf1f6fb287b4eb12969a2fa21b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test keys in the snapshot, the same call is refused"
  for: [notes]
- id: committee
  call: "0x7c509ab4ebff0377c91b373a4d165d44db660e4f"
  fn: committeeThreshold()(uint256)
  is: 2
  says: "an upgrade needs two signatures of the committee"
  for: [evidence-3, notes, action]
- id: member-0
  call: "0x7c509ab4ebff0377c91b373a4d165d44db660e4f"
  fn: isOperator(address)(bool)
  args: ["0x1473d24f3d08f27fb6ccf5e1d70990979da75ca6"]
  is: true
  says: "this account is one of the two committee members"
  for: [notes, action]
- id: member-0-code
  code: "0x1473d24f3d08f27fb6ccf5e1d70990979da75ca6"
  is: empty
  says: "it is a plain key"
  for: [notes]
- id: member-1
  call: "0x7c509ab4ebff0377c91b373a4d165d44db660e4f"
  fn: isOperator(address)(bool)
  args: ["0xde93668ef8b8d0cb1941f0a7d5f3c1b3b31f454d"]
  is: true
  says: "this account is one of the two committee members"
  for: [notes, action]
- id: member-1-code
  code: "0xde93668ef8b8d0cb1941f0a7d5f3c1b3b31f454d"
  is: empty
  says: "it is a plain key"
  for: [notes]
- id: members-count
  storage: "0x7c509ab4ebff0377c91b373a4d165d44db660e4f"
  slot: "0xa"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: "the committee has two members"
  for: [notes, action]
- id: deposit
  source: "0xb38b57285a31c92189fa49b714ed8f20e477836d"
  file: src/DepositVault.sol
  line: 626
  has: "function deposit(bytes32 user, address tokenAddress, uint256 amount) external {"
  says: "depositors pay in for a named user"
  for: [whose]
- id: member-0-live
  nonce: "0x1473d24f3d08f27fb6ccf5e1d70990979da75ca6"
  min: 256
  says: "the committee member is live, 256 transactions sent"
  for: [notes, action]
- id: member-1-live
  nonce: "0xde93668ef8b8d0cb1941f0a7d5f3c1b3b31f454d"
  min: 270
  says: "the committee member is live, 270 transactions sent"
  for: [notes, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: a 2-member committee (plain, live: 256 and 270 txs) installs new code; a member may be a contract (ERC-1271). Forgery moves all 14.93 WETH, one short or twice refused; whose=users."
  claims: "e379c9421e46c4c21317d73d15afaff028784e38197a1c53c02106a58df8f037"
related: [depositvault-7c509ab4-rotate-signer-before-migrating]
---

## What happens

This vault holds deposits for trading and pays a withdrawal that its two administrators signed with ECDSA. Anyone may submit it, to any address. A quantum attacker who recovers both keys withdraws its 14.93 WETH, then its other tokens.

## Evidence

- [withdraw](https://etherscan.io/address/0xb38b57285a31c92189fa49b714ed8f20e477836d#code) recovers each signature with ECDSA and needs two different administrators. It checks neither the caller nor the user's balance.
- In a simulation, two test keys withdraw all 14.92 WETH of [the vault](https://etherscan.io/address/0x7c509ab4ebff0377c91b373a4d165d44db660e4f); one key short, or one key twice, is refused.
- [scheduleUpgrade](https://etherscan.io/address/0xb38b57285a31c92189fa49b714ed8f20e477836d#code) lets the governance committee install new code, and a member may be a contract.

## Reviewer notes

### Mechanism

withdraw (DepositVault.sol 1077) hashes the token, the amount, a user id, a nonce and the target, recovers each signer (1129), requires administrators (1133) and counts different ones up to the quorum (1153). The user id is only a label: the vault keeps no balance for it.

The administrators come from a snapshot that the credential manager delivers, and they stay ECDSA keys. The fix is new code. The committee has two members and needs both: `0x1473d24f3d08f27fb6ccf5e1d70990979da75ca6` and `0xde93668ef8b8d0cb1941f0a7d5f3c1b3b31f454d`. It schedules and executes an upgrade with its members' signatures, which GovernanceCore checks by ERC-1271 for a member that is a contract: MEDIUM.

### Checks

- eth_getCode at block 26,732,540: 61 bytes
- EIP-1967 implementation slot at block 26,732,540: 0xb38b57285a31c92189fa49b714ed8f20e477836d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: no answer
- the verified source of 0xb38b57285a31c92189fa49b714ed8f20e477836d can upgrade: _authorizeUpgrade in TPlusUUPSUpgradeable does not always revert
- Etherscan for 0x7c509ab4ebff0377c91b373a4d165d44db660e4f: verified, name DepositVault
- Sourcify for 0xb38b57285a31c92189fa49b714ed8f20e477836d: verified, name DepositVault
- value at block 26,732,540: 0.00 ETH + 12 priced tokens = $57,260

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: the committee read from storage slot 10 and confirmed by isOperator; the question is settled.
