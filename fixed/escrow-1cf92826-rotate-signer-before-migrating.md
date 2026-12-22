---
id: escrow-1cf92826-rotate-signer-before-migrating
format: 2
title: Escrow operator must rotate its deposit-signing key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Deposits work until the operator's account takes real code; the admin can then move the signing role
  to another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cf92826d8ecedb30c44bfed019281d820bc918a'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0xbc0e2a88eacbf8933381bb15e04622686a698ec2#code
  proxy_of: '0xbc0e2a88eacbf8933381bb15e04622686a698ec2'
  copies: 8
  family: fa6319297e7edcec25bb314404782954
  upgradeable: 'yes'
  admin: '0xe86da93020a445f46529686a742ceb1e98faef9b'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move the operator role to a new key with setOperator before the current operator's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbc0e2a88eacbf8933381bb15e04622686a698ec2'
  file: contracts/escrow/EscrowSignature.sol
  line: 98
  has: return ecrecover(digest, signature.v, signature.r, signature.s);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xbc0e2a88eacbf8933381bb15e04622686a698ec2'
  file: contracts/escrow/Escrow.sol
  lines:
  - 323
  - 334
  has: OPERATOR_ROLE,
  says: a deposit requires the recovered signer to hold the operator role
  for:
  - evidence-1
  - what
  - whose
- id: withdraw
  source: '0xbc0e2a88eacbf8933381bb15e04622686a698ec2'
  file: contracts/escrow/Escrow.sol
  lines:
  - 450
  - 461
  has: getWithdrawalSigner(
  says: a user's withdrawal requires the recovered signer to hold the operator role
  for:
  - notes
- id: rotate
  source: '0xbc0e2a88eacbf8933381bb15e04622686a698ec2'
  file: contracts/escrow/EscrowAccessControl.sol
  lines:
  - 65
  - 69
  has: function setOperator(address _operator) public onlyAdmin {
  says: the admin moves the operator role to a new key
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x1cf92826d8ecedb30c44bfed019281d820bc918a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9fb8a85c827bda2128028ddcfed5da0355da7ea6'
  is: 'true'
  says: a live account holds the admin role
  for:
  - action
  - evidence-2
  - justification
- id: op
  call: '0x1cf92826d8ecedb30c44bfed019281d820bc918a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x44d9b8fc712b1c645ad4219b8e1d0fdc0713dae9'
  is: 'true'
  says: the stored operator holds the operator role
  for:
  - action
- id: opcode
  code: '0x44d9b8fc712b1c645ad4219b8e1d0fdc0713dae9'
  is: empty
  says: the operator has no code today, so its signatures count now
  for:
  - what
- id: paused
  call: '0x1cf92826d8ecedb30c44bfed019281d820bc918a'
  fn: isPaused()(bool)
  is: 'false'
  says: the escrow is not paused
  for:
  - what
- id: count
  call: '0x1cf92826d8ecedb30c44bfed019281d820bc918a'
  fn: getTotalTransactions()(uint256)
  is: '2'
  says: two deposits or withdrawals in all
  for:
  - what
- id: last
  call: '0x1cf92826d8ecedb30c44bfed019281d820bc918a'
  fn: getLastBlockNumber()(uint256)
  is: '24842545'
  says: the last one was at block 24,842,545
  for:
  - what
- id: batch
  source: '0xbc0e2a88eacbf8933381bb15e04622686a698ec2'
  file: contracts/escrow/Escrow.sol
  lines:
  - 410
  - 422
  has: ) external onlyAuthorized reentrancyGuard {
  says: batch_withdraw pays withdrawals with no signature, for the admin or funds manager
  for:
  - notes
- id: receive
  source: '0xbc0e2a88eacbf8933381bb15e04622686a698ec2'
  file: contracts/escrow/Escrow.sol
  lines:
  - 100
  - 105
  has: emit FundedContract(msg.sender, address(0), msg.value);
  says: plain ETH sent to the escrow is not recorded as a deposit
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
- who: r-1cf92826, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-1: user withdrawals do not need the operator''s signature; batch_withdraw by
    the admin or funds manager pays them unsigned, so the card should cover deposits only (still PQ-17: the operator
    has neither role) (the card was edited after this answer)'
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Escrow behind a proxy (verified Escrow.sol). A deposit counts only on an ECDSA signature from
    a holder of the operator role, and there is no unsigned deposit path. The admin can move that role with setOperator.
    Re-rated LOW -> INFORMATIONAL PQ-17. Withdrawals are not affected: batch_withdraw (lines 410-430) pays the same
    receiver with no signature, for the admin or funds manager. The operator 0x44d9…dae9 has no code and holds neither
    of those roles. Not paused; two transactions in all, the last at block 24,842,545; holds about $4. Reader correction
    from the refuter: the card covers deposits only (title, justification, what-1 and evidence-1 rewritten; withdrawals
    ruled out).'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit/depositErc20 need ecrecover signer with OPERATOR_ROLE (Escrow.sol 323-334, EscrowSignature.sol 98); operator codeless, setOperator admin-held; all checks re-ran ok"
  claims: "33ba8a34a2eb23f5a9dc725e9d71d3b23c0fd6586df69720b97845e39f6c65a6"
related: []
---

## What happens

This escrow accepts a deposit only with an ECDSA signature from its operator role. If the operator's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. It is unpaused but quiet: two transactions in all, the last at block 24,842,545.

## Evidence

- [deposit and depositErc20](https://etherscan.io/address/0xbc0e2a88eacbf8933381bb15e04622686a698ec2#code) require the ecrecover result to hold OPERATOR_ROLE; plain ETH credits no deposit.
- [setOperator](https://etherscan.io/address/0xbc0e2a88eacbf8933381bb15e04622686a698ec2#code) lets the admin move that role; the admin holds it at the block.

## Reviewer notes

### Mechanism

deposit and depositErc20 (Escrow.sol 312-382) build an EIP-712 digest and call getDepositSigner, which returns ecrecover of the signature (EscrowSignature.sol 98). The result must hold OPERATOR_ROLE (Escrow.sol 324-326, 358-360). The only other way in, receive() (Escrow.sol 100-105), emits FundedContract and credits no deposit. The operator stored at slot 101 is 0x44d9b8fc712b1c645ad4219b8e1d0fdc0713dae9, an account without code that holds the role. setOperator (EscrowAccessControl.sol 65-69, onlyAdmin) revokes the role from the old operator and grants it to a new one; 0x9fb8a85c827bda2128028ddcfed5da0355da7ea6, which also owns the proxy admin, holds DEFAULT_ADMIN_ROLE at the block. No ERC-1271 path exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: _getSigner calls ecrecover only (EscrowSignature.sol 98).
- Ruled out: signed withdrawals: withdraw (Escrow.sol 432-477) also needs the operator's signature, but batch_withdraw (Escrow.sol 410-430) pays the same receiver without a signature for the admin or funds manager, so withdrawals are not affected.
- Ruled out: an unsigned deposit path: none; deposit and depositErc20 are signed, and receive() (Escrow.sol 100-105) accepts ETH but records no deposit.
- Ruled out: dormant or closed: isPaused is false and the admin is a live account, so the signed path can run.
- Ruled out: copies: seven other addresses run this code with their own state; this card is this address's alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
