---
id: orderprocessorevm-e1af0aec-rotate-signer-before-migrating
format: 2
title: Order payouts stop if the validator's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator moves its account to real code; the admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  name: OrderProcessorEVM
  code: verified
  code_url: https://etherscan.io/address/0xe1af0aec1de9b08ce429b0074aab209e31220279#code
  copies: 3
  family: 85155c7a5147b9ea0a391438cdf559d6
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Grant the validator role to a new key with grantRole before the current validator's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  file: contracts/OrderProcessor.sol
  lines:
  - 126
  - 136
  has: if (hasRole(VALIDATOR_ROLE, signerAddress)) {
  says: each signature is recovered with ECDSA and counted only for a holder of the validator role
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  file: contracts/OrderProcessor.sol
  lines:
  - 152
  - 154
  has: if (signersLength < minSignatures) {
  says: an order with fewer valid validator signatures than minSignatures reverts
  for:
  - what
- id: process
  source: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  file: contracts/OrderProcessor.sol
  line: 107
  has: function processOrders(Order[] calldata orders) external virtual onlyRole(RELAYER_ROLE) whenNotPaused {
  says: only the relayer submits orders, when not paused
  for:
  - evidence-1
  - what
- id: pay
  source: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  file: contracts/OrderProcessor.sol
  lines:
  - 155
  - 163
  has: _tokenTransfer(order.token, order.receiver, order.value);
  says: a signed order pays ETH or tokens to its receiver
  for:
  - what
- id: grant
  source: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant a role
  for:
  - action
  - justification
- id: roleadmin
  call: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the validator role is administered by the default admin role
  for:
  - action
  - justification
- id: admin
  call: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x2f91D60D1438cfd2aa764293646248C834864d60'
  says: the default admin role is held at the block
  for:
  - action
  - justification
- id: validator
  call: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 0
  is: '0x250783DDD3Bd6dd064223812Ac77c6E156bB9b20'
  says: the validator at the block
  for:
  - action
- id: vcount
  call: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '1'
  says: one account holds the validator role
  for:
  - what
- id: minsig
  call: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  fn: minSignatures()(uint256)
  is: '1'
  says: one validator signature is required
  for:
  - what
- id: tx
  tx: '0xd5688e505fc4a8ecacdce94defd45188119def63b8d5f83fe7a2f49a94e3f5a9'
  to: '0xe1af0aec1de9b08ce429b0074aab209e31220279'
  ok: true
  says: a processOrders transaction to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e1af0aec-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: processOrders (OrderProcessor.sol 107-166), callable by RELAYER_ROLE when not paused, recovers
    each order signature with ECDSA.recover over the EIP-712 order hash (126-135), counts distinct signers holding
    VALIDATOR_ROLE (136-147) and reverts below minSignatures (152-154), then pays the receiver. At the block VALIDATOR_ROLE
    has one member (an account without code), minSignatures is 1, the contract is not paused. The validator role''s
    admin is DEFAULT_ADMIN_ROLE, held by one account without code, which can grantRole/revokeRole validators and
    setMinSignatures. INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check, and the node confirms that the sole validator and the admin are code-less EOAs and that the contract is not paused; PQ-17 migration notice, INFORMATIONAL, liveness impact and a grantRole rotation action fit the rules."
  claims: "e8151f88e9ad9cb01deb3788c9a5a644c89ae657adc0122e682460d3cf1d3fbc"
related: []
---

## What happens

The relayer submits orders that pay a receiver once validators sign them with ECDSA. One validator holds the role and one signature is required. If its account takes real code, its signatures stop counting and no order pays; an EIP-7702 delegation keeps working.

## Evidence

- [processOrders](https://etherscan.io/address/0xe1af0aec1de9b08ce429b0074aab209e31220279#code) recovers each signature with ECDSA and counts it only if the signer holds the validator role.
- [A recent order](https://etherscan.io/tx/0xd5688e505fc4a8ecacdce94defd45188119def63b8d5f83fe7a2f49a94e3f5a9) was processed by this contract.

## Reviewer notes

### Mechanism

processOrders (OrderProcessor.sol 107-166), callable by RELAYER_ROLE when not paused, recovers each order signature with ECDSA.recover over the EIP-712 order hash (126-135), counts distinct signers holding VALIDATOR_ROLE (136-147) and reverts below minSignatures (152-154), then pays the receiver. At the block VALIDATOR_ROLE has one member (an account without code), minSignatures is 1, the contract is not paused. The validator role's admin is DEFAULT_ADMIN_ROLE, held by one account without code, which can grantRole/revokeRole validators and setMinSignatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the recovery is ECDSA.recover only (126-135).
- Ruled out: fixed gas: OpenZeppelin ECDSA uses the ecrecover builtin with all gas.
- Ruled out: the code is not upgradeable and has no proxy; it is in use (recent processOrders transactions).
- Ruled out: direct path: the admin's getToken (176-186) can move funds out without signatures, but it does not process orders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
