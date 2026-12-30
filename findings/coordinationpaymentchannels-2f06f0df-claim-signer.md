---
id: coordinationpaymentchannels-2f06f0df-claim-signer
format: 2
title: "One forged key claims the auction earnings this contract holds"
status: confirmed
severity: MEDIUM
justification: "One forged key claims all unpaid earnings; an operator can hand control to a contract that uses one-time signers."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6"
  name: "CoordinationPaymentChannels"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 13528
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the operator role to a contract with a post-quantum check that names a fresh claim signer for each payout."
evidence_level: executed
checks:
- id: rec-claim
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  line: 488
  has: require(recoveredClaimGeneratorAddress == claimGenerator,
  says: processClaim compares the recovered signer with the stored claim generator
  for:
  - evidence-1
  - what
  - justification
- id: rot-coord
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 183
  - 188
  has: function updateCoordinatorAddress(
  says: an operator replaces the coordinator
  for:
  - notes
- id: rot-claim
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  lines:
  - 194
  - 199
  has: function updateClaimGeneratorAddress(
  says: an operator replaces the claim generator
  for:
  - evidence-3
  - action
  - justification
- id: stake
  source: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  line: 208
  has: WETH.safeTransferFrom(msg.sender, address(this), _amount);
  says: stakers deposit their own WETH
  for:
  - whose
  - what
- id: claimgen
  call: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: claimGenerator()(address)
  is: '0x3a8f4dFF08c45814d730b5f6B268aD8378BebB36'
  says: the stored claim generator is the same account
  for:
  - what
- id: operator
  call: '0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6'
  fn: isOperator(address)(bool)
  args:
  - '0x3a8f4dFF08c45814d730b5f6B268aD8378BebB36'
  is: 'true'
  says: that account is an operator
  for:
  - evidence-3
- id: eoa
  code: '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  is: empty
  says: the account has no code at the block
  for:
  - notes
- id: cap
  source: "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6"
  file: CoordinationPaymentChannels.sol
  line: 492
  has: "require(claimAmount <= totalClaimableAmount, \"claim amount exceeds balance on contract\");"
  says: "a claim is limited only by the unpaid total"
  for: [evidence-1, what]
- id: unpaid
  call: "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6"
  fn: totalClaimableAmount()(uint256)
  is: 3437741750667927269
  says: "the unpaid earnings, 18 decimals"
  for: [what, evidence-2, justification]
- id: hand-over
  call: "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6"
  data: "0x9870d7fe000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3a8f4dff08c45814d730b5f6b268ad8378bebb36"
  is: "0x"
  says: "an operator can add a contract as operator"
  for: [evidence-3, action, justification]
- id: one-time
  call: "0x3a8f4dff08c45814d730b5f6b268ad8378bebb36"
  data: "0x00000000"
  override:
    "0x3a8f4dff08c45814d730b5f6b268ad8378bebb36":
      code: "0x36600557005b62000024620000e35f395f5f620000245f5f732f06f0df5433fd9ed67845ef6bcc1f50be4117a65af16200003b573d5f5f3e3d5ffd5b620000e4620001075f395f5f620000e45f5f732f06f0df5433fd9ed67845ef6bcc1f50be4117a65af162000071573d5f5f3e3d5ffd5b62000024620001eb5f395f5f620000245f5f732f06f0df5433fd9ed67845ef6bcc1f50be4117a65af1620000a7573d5f5f3e3d5ffd5b620000246200020f5f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af1620000de573d5f5f3e3d5ffd5b60205ff30feff83c00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf38f0bc15200000000000000000000000000000000000000000000000000000000000a77b000000000000000000000000000000000000000000000000017daa7f4430baf72000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415f9d0255fc0f675a77b2132b87353f952e949b72c198c3904620b9245da590041a464bba22aef05827755deec17cff9e4f8b681aa22959e8824f950e6e2a41f51b000000000000000000000000000000000000000000000000000000000000000feff83c00000000000000000000000060873bc6f2c9333b465f60e461cf548effc7e6ea70a0823100000000000000000000000000000000000000000000000000000000000a77b0"
  is: "0x00000000000000000000000000000000000000000000000017daa7f4430baf72"
  says: "a contract as operator pays a claim on a fresh signer and swaps it out in the same call"
  for: [evidence-3, justification, action]
- id: used-key-fails
  call: "0x3a8f4dff08c45814d730b5f6b268ad8378bebb36"
  data: "0x00000000"
  override:
    "0x3a8f4dff08c45814d730b5f6b268ad8378bebb36":
      code: "0x36600557005b62000024620001195f395f5f620000245f5f732f06f0df5433fd9ed67845ef6bcc1f50be4117a65af16200003b573d5f5f3e3d5ffd5b620000e46200013d5f395f5f620000e45f5f732f06f0df5433fd9ed67845ef6bcc1f50be4117a65af162000071573d5f5f3e3d5ffd5b62000024620002215f395f5f620000245f5f732f06f0df5433fd9ed67845ef6bcc1f50be4117a65af1620000a7573d5f5f3e3d5ffd5b620000e4620002455f395f5f620000e45f5f732f06f0df5433fd9ed67845ef6bcc1f50be4117a65af1620000dd573d5f5f3e3d5ffd5b62000024620003295f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af162000114573d5f5f3e3d5ffd5b60205ff30feff83c00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf38f0bc15200000000000000000000000000000000000000000000000000000000000a77b000000000000000000000000000000000000000000000000017daa7f4430baf72000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415f9d0255fc0f675a77b2132b87353f952e949b72c198c3904620b9245da590041a464bba22aef05827755deec17cff9e4f8b681aa22959e8824f950e6e2a41f51b000000000000000000000000000000000000000000000000000000000000000feff83c00000000000000000000000060873bc6f2c9333b465f60e461cf548effc7e6ea8f0bc15200000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000017daa7f4430baf720000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004138e231f473fb65e13a6f0254323b0865f8b0da679f610673f0e7c65d7380275d72925410ba7436d0fd9c2c2d27efd69cf370a5305df3fc0e65bc592f76622b5b1b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "a second claim signed by the used key fails"
  for: [evidence-3, justification]
- id: held
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6"]
  is: 8595354470388056094
  says: "the contract's WETH, 18 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b620000e4620000775f395f5f620000e45f5f732f06f0df5433fd9ed67845ef6bcc1f50be4117a65af16200003b573d5f5f3e3d5ffd5b620000246200015b5f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af162000072573d5f5f3e3d5ffd5b60205ff38f0bc15200000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000002fb54fe886175ee50000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004159067a7b4af0437673fb9bce891d848a65c912e55ed663c4ff77266415a8733c1d876a3128239d7a0f6c828043aaf47dd70e41bf8df0c2cfab002083902a90ef1b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  is: "0x0000000000000000000000000000000000000000000000002fb54fe886175ee5"
  says: "with a test key as claim signer, its signature claims all unpaid earnings"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b620000e4620000775f395f5f620000e45f5f732f06f0df5433fd9ed67845ef6bcc1f50be4117a65af16200003b573d5f5f3e3d5ffd5b620000246200015b5f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af162000072573d5f5f3e3d5ffd5b60205ff38f0bc15200000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000002fb54fe886175ee50000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004172006c61e33f228d486de488d4a66ea431525b69a189e659c6164626561153e51c82fdb97f79bf65872f1a27246929eb37a71e924f4d69cf6ef1504795446ae81b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b620000e4620000775f395f5f620000e45f5f732f06f0df5433fd9ed67845ef6bcc1f50be4117a65af16200003b573d5f5f3e3d5ffd5b620000246200015b5f3960205f620000245f5f73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc25af162000072573d5f5f3e3d5ffd5b60205ff38f0bc15200000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000002fb54fe886175ee50000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004159067a7b4af0437673fb9bce891d848a65c912e55ed663c4ff77266415a8733c1d876a3128239d7a0f6c828043aaf47dd70e41bf8df0c2cfab002083902a90ef1b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
- id: operator-live
  nonce: "0x3a8f4dff08c45814d730b5f6b268ad8378bebb36"
  min: 312
  says: "the operator is a live account, 312 transactions sent"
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
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: the operator (plain key, 312 txs) adds a contract operator that names one-time claim signers; the run pays and the used key fails (real revert). whose=users rests on `stake` only."
  claims: "b882a54c210e7a34252f3fe64a69fc3f4b05e250a66e547695c4167245495660"
related: [coordinationpaymentchannels-2f06f0df-own-signature-only-exit, coordinationpaymentchannels-2f06f0df-rotate-signer-before-migrating, coordinationpaymentchannels-2f06f0df-signature-rechecked]
---

## What happens

This contract holds keepers' stakes and the earnings paid to users. A user's earnings are whatever one key signed with ECDSA. A quantum attacker who recovers that key claims all 3.43 WETH of unpaid earnings.

## Evidence

- [claim](https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code) pays the named amount once the recovered address equals the stored claim signer. Nothing else limits it but the unpaid total.
- In a simulation, a test key as claim signer takes all 3.43 of the 8.59 WETH in [the contract](https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6) that are unpaid earnings; another key is refused.
- In another, [the operator](https://etherscan.io/address/0x3a8f4dff08c45814d730b5f6b268ad8378bebb36) is a contract that names a fresh signer, pays a claim and swaps it out at once. The used key then fails.

## Reviewer notes

### Mechanism

processClaim (CoordinationPaymentChannels.sol 476) recovers the signer (485), compares it with claimGenerator (488) and pays the difference to what the address claimed before, up to totalClaimableAmount.

The other 5.16 WETH are keepers' stakes. Moving them takes a keeper's signature and the coordinator's, which is the same key as the claim signer today. WETH is barred from recoverTokens, so nobody can take it out by hand. An operator can add another operator (KRoles.sol 31) and replace both keys (183, 194). The run shows the one-time-signer route: MEDIUM.

### Checks

- eth_getCode at block 26,732,540: 12,353 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6: verified, name CoordinationPaymentChannels
- value at block 26,732,540: 0.00 ETH + 1 priced token = $13,528

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
