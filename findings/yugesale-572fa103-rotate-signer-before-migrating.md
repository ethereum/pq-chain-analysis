---
id: yugesale-572fa103-rotate-signer-before-migrating
format: 2
title: YUGE sale refuses signatures from its signer once that account has real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the administrator can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  name: YugeSale
  code: verified
  code_url: https://etherscan.io/address/0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e#code
  proxy_of: '0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbb4b5550e829e7a2d3a0cd3d4a0df85c99e8e8c5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: role-check
  source: '0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e'
  file: contracts/YugeSale.sol
  line: 337
  has: if (hasRole(SIGNER_ROLE, intermediate.signerAddress))
  says: a recovered signature counts only when that account holds the signer role
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e'
  file: contracts/YugeSale.sol
  lines:
  - 303
  - 336
  has: ECDSA.recover(
  says: the claim and the buy branch recover each signature with ECDSA
  for:
  - evidence-1
  - what
- id: min-sigs
  call: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  fn: minSignatures()(uint256)
  is: 1
  says: one signature is enough for a buy or a claim
  for:
  - what
- id: signer-role
  call: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x9225283cd170ea88142e62f2c87b833e77b02ef6'
  is: true
  says: 0x9225283cd170ea88142e62f2c87b833e77b02ef6 holds the signer role at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x9225283cd170ea88142e62f2c87b833e77b02ef6'
  is: empty
  bytes: 0
  says: the signer account has no code at the block, so its signature recovers today
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0x9225283cd170ea88142e62f2c87b833e77b02ef6'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-3
- id: admin-role
  call: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7c2d90ad0963e6a529cc876c0dbd991ec8ae373b'
  is: true
  says: the default admin role is held by 0x7c2d90ad0963e6a529cc876c0dbd991ec8ae373b
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-code
  code: '0x7c2d90ad0963e6a529cc876c0dbd991ec8ae373b'
  is: empty
  bytes: 0
  says: the administrator is an account with no code, not a contract
  for:
  - action
  - evidence-3
- id: role-admin
  call: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - action
  - justification
  - what
- id: grant-role
  source: '0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can grant the signer role to another account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: buy-path
  source: '0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e'
  file: contracts/YugeSale.sol
  lines:
  - 204
  - 254
  has: function buy(
  says: buy takes a payment token and sends YUGE to the buyer
  for:
  - what
- id: payment-tokens
  call: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  fn: paymentTokens()(address[3])
  is:
  - '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the sale takes ETH, USDC or USDT
  for:
  - what
- id: tx
  tx: '0x3ad8eb1b82fc3fe3695284e4201457e46aa3869b268839e44ac1d70a7464b725'
  to: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  ok: true
  says: a real buy went through this proxy on 2026-11-05
  for:
  - evidence-2
- id: buy-call
  call: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  data: '0x41fa3d82000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000c9e792c4ae2000000000000000000000000000000000000000000000000000000006aec82f2000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000417add5b7ac8780b11821ae6137b61a99fa677c0e61c3467b9253f547498ed96e77425670688894b313fef422b463e0156e164342ea92d402557608d39cd9252c81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x18e28c66bdb8da1a1a3293b5f65b64c5f6c47c3d'
  at: 26348875
  is: 0x
  says: the buy's own signature is accepted just before that transaction
  for:
  - evidence-2
- id: buy-call-no-role
  call: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  data: '0x41fa3d82000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000c9e792c4ae2000000000000000000000000000000000000000000000000000000006aec82f2000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000417add5b7ac8780b11821ae6137b61a99fa677c0e61c3467b9253f547498ed96e77425670688894b313fef422b463e0156e164342ea92d402557608d39cd9252c81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x18e28c66bdb8da1a1a3293b5f65b64c5f6c47c3d'
  at: 26348875
  reverts_with: '0xfeb9c08a'
  override:
    '0x572fa103beb8ec75f20565bdff17fb08508093ca':
      stateDiff:
        '0x9b9e269139b0a80741f1fb2730a2b1254dfa6baeca77ce92465816e836cc0e43': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: removing that account's signer role makes the same call fail the signature check
  for:
  - evidence-2
- id: no-1271
  selector: '0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path for an account with real code
  for:
  - notes
- id: proxy-impl
  storage: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e'
  says: the proxy runs the YugeSale implementation
  for:
  - notes
- id: sale-balance
  call: '0xf13bf93b98b6416b21a2e648be6fce146061e174'
  fn: balanceOf(address)(uint256)
  args:
  - '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  is: 449959394537185661
  says: the sale still holds 449,959,394.54 YUGE to sell at the block
  for:
  - notes
- id: logs-signer
  logs: '0x572fa103beb8ec75f20565bdff17fb08508093ca'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 26283879
  to: 26285878
  count: 1
  has: 9225283cd170ea88142e62f2c87b833e77b02ef6
  says: the proxy's creation block granted the signer role to that account
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-572fa103, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The YUGE sale behind the proxy 0x572fa103 runs YugeSale 0x1eca6b8e''s code: a buy needs an ECDSA
    signature from a holder of the signer role, today 0x9225283c... (no code, nonce 0), and the default admin 0x7c2d90ad...
    can grant the role to a new key. INFORMATIONAL, PQ-17: nothing fails unless that account takes real code, and
    the role can be moved first. The sale is open and holds YUGE, which is unpriced, so value.usd is 0. Candidate
    because it is a discovery and because the log read could not cover the whole history, so the card names the
    holder it read and does not claim it is the only one. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The sale recovers each signature and counts it only when the recovered account holds the signer role; the holder has no code and the default admin can grant the role to a new key. PQ-17 and INFORMATIONAL fit, and the card is a candidate because its row is a discovery and the log read could not cover every role holder."
  claims: "47960936af0ecbea58a992b88eb2d1999f543c063f08cc70bf08e201401360b2"
related: []
---

## What happens

The YUGE sale sells YUGE for ETH, USDC or USDT. Each buy or claim needs one ECDSA signature from a signer-role holder; that holder has no code today. If it takes real code (an EIP-7702 delegation still works), the sale refuses its signatures until the administrator grants the role to a new key.

## Evidence

- The [sale's code](https://etherscan.io/address/0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e#code) recovers each signature with ECDSA and counts it only when the recovered account holds the signer role.
- A [buy](https://etherscan.io/tx/0x3ad8eb1b82fc3fe3695284e4201457e46aa3869b268839e44ac1d70a7464b725) on 2026-11-05 took 5 USDT and sent 13,874.78 YUGE; with the signer's role removed, the same call fails the signature check.
- The signer [0x9225283cd170ea88142e62f2c87b833e77b02ef6](https://etherscan.io/address/0x9225283cd170ea88142e62f2c87b833e77b02ef6) has no code and has never sent a transaction; the [administrator](https://etherscan.io/address/0x7c2d90ad0963e6a529cc876c0dbd991ec8ae373b) can grant the role to a new key.

## Reviewer notes

### Mechanism

buy (lines 204-254) and claim (170-194) of YugeSale call _checkSignatures, which needs at least minSignatures signatures (line 294) and one is enough. Each signature is recovered with ECDSA.recover over an EIP-712 digest (lines 303-336) and counted only when hasRole(SIGNER_ROLE, recovered) is true (line 337). grantRole and revokeRole (AccessControlUpgradeable, lines 143 and 158) change that role, and only the role's admin may call them: getRoleAdmin(SIGNER_ROLE) is the default admin role, held by 0x7c2d90ad0963e6a529cc876c0dbd991ec8ae373b, which is also the payment receiver and the owner of the proxy's ProxyAdmin. The proxy's creation granted the signer role to 0x9225283cd170ea88142e62f2c87b833e77b02ef6. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and every buy or claim that account signed fails.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector, so an account with real code is never asked through it.
- Ruled out: a signature another party already holds and acted on: buy and claim check the signature in the same call that uses it, so this is a notice, not a signature re-checked at a later step.
- Ruled out: the path being closed: the signer has no code and has never sent a transaction, the sale still holds YUGE, and a real buy went through on 2026-11-05.
- Ruled out: the implementation 0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e as the address in use: it was never initialized and holds nothing, while this proxy holds the sale's state and received the buy.
- Ruled out: another setter that changes the signer without the role's admin: changeMinSignatures and changePaymentReceiver are the only other admin functions and neither writes the signer role.

### Questions

- Whether other addresses also hold the signer role is not established: the log read could not cover the whole history, so the card names the holder it read and does not claim it is the only one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
