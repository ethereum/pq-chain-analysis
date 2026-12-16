---
id: osmidistributionmanager-c8a9f015-rotate-signer-before-migrating
format: 2
title: 'OsmiDistributionManager: rotate a signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: A ticket signer whose account takes real code is refused, and setTicketSigner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8a9f015b3ff942cf8b99e72fb8c4e02fc6308e9'
  name: OsmiDistributionManager
  code: verified
  code_url: https://etherscan.io/address/0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5#code
  proxy_of: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the ticket signer with setTicketSigner until both slots hold other keys, before its account takes
  real code.
evidence_level: source
checks:
- id: impl
  storage: '0xc8a9f015b3ff942cf8b99e72fb8c4e02fc6308e9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  says: the EIP-1967 implementation slot at this proxy holds the OsmiDistributionManager implementation
  for:
  - notes
- id: recover
  source: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  file: OsmiDistributionManager.sol
  line: 4948
  has: address recoveredSigner = ECDSA.recover(hash, ticket.v, ticket.r, ticket.s);
  says: the ticket signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  file: OsmiDistributionManager.sol
  line: 4949
  has: if (recoveredSigner != ticket.signer) {
  says: the recovered address must equal the ticket's signer
  for:
  - evidence-1
  - justification
  - what
- id: validate-call
  source: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  file: OsmiDistributionManager.sol
  line: 4936
  has: _validateTicketSigner(ticket.signer);
  says: the ticket's signer is checked against the stored ticket signers
  for:
  - evidence-1
  - what
- id: stored
  source: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  file: OsmiDistributionManager.sol
  line: 4960
  has: if (v != $.ticketSigners[0] && v != $.ticketSigners[1]) {
  says: the ticket's signer must be one of the two stored ticket signers
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  file: OsmiDistributionManager.sol
  line: 4623
  has: function setTicketSigner(address signer) restricted external {
  says: setTicketSigner is a restricted function that sets the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: writes
  source: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  file: OsmiDistributionManager.sol
  lines:
  - 4635
  - 4636
  has: $.ticketSigners[1] = $.ticketSigners[0]; $.ticketSigners[0] = signer;
  says: the new signer goes to slot 0 and the old slot 0 moves to slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  file: OsmiDistributionManager.sol
  line: 3983
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  for:
  - justification
  - what
- id: credit
  source: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  file: OsmiDistributionManager.sol
  line: 4916
  has: wallet.allowance += ticket.amount;
  says: a redeemed ticket adds to the wallet's allowance
  for:
  - what
- id: pool
  source: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  file: OsmiDistributionManager.sol
  line: 4835
  has: tokenContract.transferFrom(nodeRewardPool, user, amount);
  says: a claim transfers tokens from the node reward pool to the user
  for:
  - what
- id: redeem-fn
  source: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  file: OsmiDistributionManager.sol
  line: 4882
  has: function redeem(Ticket calldata ticket) restricted external returns(uint256 allowance) {
  says: redeem is an external function that takes a ticket
  for:
  - what
- id: signer
  call: '0xc8a9f015b3ff942cf8b99e72fb8c4e02fc6308e9'
  fn: getTicketSigners()(address,address)
  is:
  - '0x97932ed7cec8cEdf53e498F0efF5E55a54A0BB98'
  - '0x7ba575d9dA642e7798E73e037a58a3181682914B'
  says: the stored ticket signers at the block
  for:
  - action
  - evidence-3
  - what
- id: signer0-code
  code: '0x97932ed7cec8cedf53e498f0eff5e55a54a0bb98'
  is: empty
  says: 'the first ticket signer has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer1-code
  code: '0x7ba575d9da642e7798e73e037a58a3181682914b'
  is: empty
  says: 'the second ticket signer has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: authority
  call: '0xc8a9f015b3ff942cf8b99e72fb8c4e02fc6308e9'
  fn: authority()(address)
  is: '0x8f2fe78964d20e78e39fd4087c45b5b49ead1344'
  says: the proxy's access manager authority at the block
  for:
  - notes
- id: authority-code
  code: '0x8f2fe78964d20e78e39fd4087c45b5b49ead1344'
  is: contract
  says: the authority is a contract
  for:
  - notes
- id: setter-role
  call: '0x8f2fe78964d20e78e39fd4087c45b5b49ead1344'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0xc8a9f015b3ff942cf8b99e72fb8c4e02fc6308e9'
  - '0xa35ff3bf'
  is: 0
  says: setTicketSigner is restricted to role 0, the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0x8f2fe78964d20e78e39fd4087c45b5b49ead1344'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 0
  - '0xee90252d437d471383aed0f515e766de58091e87'
  is:
  - true
  - 0
  says: the admin role holder at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-call
  call: '0x8f2fe78964d20e78e39fd4087c45b5b49ead1344'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0xee90252d437d471383aed0f515e766de58091e87'
  - '0xc8a9f015b3ff942cf8b99e72fb8c4e02fc6308e9'
  - '0xa35ff3bf'
  is:
  - true
  - 0
  says: the admin can call setTicketSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: redeem-role
  call: '0x8f2fe78964d20e78e39fd4087c45b5b49ead1344'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0xc8a9f015b3ff942cf8b99e72fb8c4e02fc6308e9'
  - '0x0ce6f6a9'
  is: 18446744073709551615
  says: redeem is open to the public role
  for:
  - justification
  - what
- id: redeem-open
  call: '0x8f2fe78964d20e78e39fd4087c45b5b49ead1344'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0xc8a9f015b3ff942cf8b99e72fb8c4e02fc6308e9'
  - '0x0ce6f6a9'
  is:
  - true
  - 0
  says: an arbitrary caller can call redeem at the block
  for:
  - justification
  - what
- id: target-open
  call: '0x8f2fe78964d20e78e39fd4087c45b5b49ead1344'
  fn: isTargetClosed(address)(bool)
  args:
  - '0xc8a9f015b3ff942cf8b99e72fb8c4e02fc6308e9'
  is: false
  says: the access manager has not closed the proxy as a target
  for:
  - justification
- id: no-1271
  bytecode: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - justification
  - what
- id: role-grant
  logs: '0x8f2fe78964d20e78e39fd4087c45b5b49ead1344'
  topic: '0xf98448b987f1428e0e230e1f3c6e2ce15b5693eaf31827fbd0b1ec4b424ae7cf'
  from: 21072699
  to: 21074698
  count: 1
  has: ee90252d437d471383aed0f515e766de58091e87
  says: the admin role was granted to the admin at the authority's deployment
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c8a9f015, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): a ticket signer whose account takes real code
    is refused, and setTicketSigner can rotate it out first. At block 26,438,999 both stored signers have no code,
    redeem is a public role and the target is open, the admin role holder can call setTicketSigner now, and both
    signer slots need replacing. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyTicketSignature recovers ECDSA against one of two stored ticket signers; setTicketSigner admin-gated; both signers code-less; no ERC-1271"
  claims: "dc4bcc566597fb0783957ff32dfc08ed33246580d93abec8eef795e239266b3c"
related: []
---

## What happens

The contract accepts a ticket signed with ECDSA by one of two stored signers. A redeemed ticket credits an allowance to move tokens from the node reward pool. If a signer takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTicketSigner can replace it first.

## Evidence

- [_verifyTicketSignature](https://etherscan.io/address/0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5#code) recovers the ticket signer with ECDSA and requires it to equal one of two stored ticket signers.
- [setTicketSigner](https://etherscan.io/address/0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5#code) updates the two-slot signer list; the admin can call it at the block.
- Both stored ticket signers at the block, [0x9793…](https://etherscan.io/address/0x97932ed7cec8cEdf53e498F0efF5E55a54A0BB98) and 0x7ba5…, have no code or delegation.

## Reviewer notes

### Mechanism

redeem (OsmiDistributionManager.sol, line 4882) calls _redeemTicket, which calls _verifyTicketSignature (line 4935). It calls _validateTicketSigner (line 4936), which requires ticket.signer to equal $.ticketSigners[0] or $.ticketSigners[1] (line 4960). It then builds the EIP-712 digest, recovers the signer with ECDSA.recover(hash, v, r, s) (line 4948), which calls ecrecover (line 3983), and requires the recovered address to equal ticket.signer (line 4949). setTicketSigner (line 4623, restricted) calls _setTicketSigner (line 4627), which moves slot 0 to slot 1 and writes the new signer to slot 0 (lines 4635-4636). The authority() is 0x8f2fe78964d20e78e39fd4087c45b5b49ead1344; setTicketSigner's target role is 0, held by 0xee90252d437d471383aed0f515e766de58091e87, whose canCall is true at the block. redeem's target role is PUBLIC_ROLE, canCall is true for an arbitrary caller, and the target is not closed. getTicketSigners at the block returns 0x97932ed7cec8cEdf53e498F0efF5E55a54A0BB98 and 0x7ba575d9dA642e7798E73e037a58a3181682914B, both accounts with no code. Neither isValidSignature selector is in the code. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and that signer's tickets are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with real code: neither isValidSignature selector is in the code, and no function that recovers asks the signer's account.
- Ruled out: a direct call that credits an allowance without a ticket: the allowance write at line 4916 is inside _redeemTicket, and the redeem entry points all take a Ticket.
- Ruled out: a fixed gas amount or another break with nobody migrating: ecrecover is called directly at line 3983, not with a constant stipend; both signers have no code at the block, and the dossier records no replay.
- Ruled out: an unused implementation: this address is the ERC-1967 proxy whose implementation slot holds 0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5; getTicketSigners and authority answer at the block.
- Ruled out: other copies: the study's copies_at_block table lists one runner for 0xb502cb0859a9ed1ba13c44166b6d91261bdc99a5, this proxy (0 wei).
- Ruled out: a fixed signer or an upgrade-only signer: setTicketSigner writes the signer slots (lines 4635-4636), and the access manager's role 0 holder can call it at the block.
- Ruled out: a closed signed path: redeem's target role is PUBLIC_ROLE, an arbitrary caller's canCall is true, and the target is not closed at the block; both signer slots hold accounts without code.
- Ruled out: activity in the 90 days before the block: the dossier's scan and use blocks are empty, so the call count is not established; the path is open at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
