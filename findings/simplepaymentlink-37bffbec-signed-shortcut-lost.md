---
id: simplepaymentlink-37bffbec-signed-shortcut-lost
format: 2
title: Payment link payers whose accounts take real code can no longer sign claims
status: confirmed
severity: INFORMATIONAL
justification: The payer can already take a deposit back by signing a claim to itself; moving to real code only
  ends signed claims.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  name: SimplePaymentLink
  code: verified
  code_url: https://etherscan.io/address/0x37bffbecd0cf76c9565d5c906c347e9b518dabf0#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Get pending links claimed, or withdraw them after the deadline, before the payer's account takes real code.
evidence_level: source
checks:
- id: payee
  source: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  file: SimplePaymentLink.sol
  line: 115
  has: require(recipient == msg.sender, "Not authorized recipient");
  says: the only check on the recipient is that it is the caller, so the depositor can name itself
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  file: SimplePaymentLink.sol
  lines:
  - 124
  - 125
  has: require(signer == dep.depositor, "Invalid signature");
  says: claim recovers the signature with ECDSA and reverts unless it is the deposit's depositor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: struct
  source: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  file: SimplePaymentLink.sol
  lines:
  - 27
  - 33
  has: address depositor;
  says: 'a deposit stores token, amount, depositor, deadline and claimed: no payee'
  for:
  - justification
- id: withdraw-who
  source: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  file: SimplePaymentLink.sol
  line: 151
  has: require(msg.sender == dep.depositor, "Not depositor");
  says: withdraw pays back only the depositor, by a direct call without a signature
  for:
  - action
  - evidence-2
  - what
- id: withdraw-when
  source: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  file: SimplePaymentLink.sol
  line: 153
  has: require(block.timestamp > dep.deadline, "Deadline not passed");
  says: withdraw works only after the deadline
  for:
  - action
  - evidence-2
  - what
- id: fee-setter
  source: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  file: SimplePaymentLink.sol
  lines:
  - 177
  - 178
  has: require(newRateBps <= 1000, "Max 10%");
  says: an admin can set a fee of up to 10% on claims
  for:
  - notes
- id: no-1271
  selector: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 query for depositors with real code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 query either
  for:
  - evidence-1
- id: not-paused
  call: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  fn: paused()(bool)
  is: 'false'
  says: claim and deposits are open at the block
  for:
  - justification
- id: fee-zero
  call: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  fn: feeRateBps()(uint16)
  is: '0'
  says: no fee is taken at the block, so a self-claim returns the whole deposit
  for:
  - justification
- id: count
  call: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  fn: nextDepositId()(uint256)
  is: '5'
  says: five deposits have been made, ids 0 to 4
  for:
  - what
- id: anon-amount
  source: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  file: SimplePaymentLink.sol
  lines:
  - 73
  - 79
  has: 'depositor: msg.sender,'
  says: each deposit is held for the user who made it
  for:
  - whose
- id: dep0
  call: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  fn: deposits(uint256)(address,uint256,address,uint256,bool)
  args:
  - 0
  is:
  - '0x0000000000000000000000000000000000000000'
  - '100000000000000'
  - '0x79A32744f5F844C33892a375c899395F9d71A129'
  - '1768042620'
  - true
  says: deposit 0 is already claimed or withdrawn
  for:
  - what
- id: dep1
  call: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  fn: deposits(uint256)(address,uint256,address,uint256,bool)
  args:
  - 1
  is:
  - '0x0000000000000000000000000000000000000000'
  - '110000000000000'
  - '0x79A32744f5F844C33892a375c899395F9d71A129'
  - '1768050132'
  - true
  says: deposit 1 is already claimed or withdrawn
  for:
  - what
- id: dep2
  call: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  fn: deposits(uint256)(address,uint256,address,uint256,bool)
  args:
  - 2
  is:
  - '0x0000000000000000000000000000000000000000'
  - '12000000000000'
  - '0x79A32744f5F844C33892a375c899395F9d71A129'
  - '1768050818'
  - true
  says: deposit 2 is already claimed or withdrawn
  for:
  - what
- id: dep3
  call: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  fn: deposits(uint256)(address,uint256,address,uint256,bool)
  args:
  - 3
  is:
  - '0x0000000000000000000000000000000000000000'
  - '20000000000000'
  - '0x79A32744f5F844C33892a375c899395F9d71A129'
  - '1767450908'
  - true
  says: deposit 3 is already claimed or withdrawn
  for:
  - what
- id: dep4
  call: '0x37bffbecd0cf76c9565d5c906c347e9b518dabf0'
  fn: deposits(uint256)(address,uint256,address,uint256,bool)
  args:
  - 4
  is:
  - '0x0000000000000000000000000000000000000000'
  - '200000000000000'
  - '0x79A32744f5F844C33892a375c899395F9d71A129'
  - '1767633224'
  - true
  says: deposit 4 is already claimed or withdrawn
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-37bffbec, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SimplePaymentLink: the only signature it recovers is each deposit''s depositor (lines 124-125);
    the roles set only the fee, fee recipient and pause. No payee is stored, so a depositor can already take a deposit
    back by signing a claim to itself, or by withdrawing directly after the deadline. A depositor whose account
    takes real code loses only the signed claim: a lost signed shortcut. Moved from rotate-signer-before-migrating
    (PQ-17) to signed-shortcut-lost (PQ-19), INFORMATIONAL (old LOW), as the V2 and V3 cards of this contract were
    settled. All 5 deposits are claimed and it holds 0 ETH. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: claim (SimplePaymentLink.sol:115,124-125) is ECDSA-only with no ERC-1271; withdraw (151-153) is the direct exit after the deadline; the depositor can self-claim; 5 deposits claimed, balance 0 at the block."
  claims: "52462d91a1acb79ca1e3f7e5a228652267834e8fb377ee210cd0203130124ed5"
related: []
---

## What happens

This payment link contract pays a deposit to whoever calls with the payer's ECDSA signature naming it, and refunds the payer after the deadline. A payer whose account takes real code can no longer sign claims; an EIP-7702 delegation keeps working. All five deposits made so far are settled.

## Evidence

- [claim](https://etherscan.io/address/0x37bffbecd0cf76c9565d5c906c347e9b518dabf0#code) pays the caller named in the claim if the signature recovers with ECDSA to the depositor; there is no ERC-1271 path.
- [withdraw](https://etherscan.io/address/0x37bffbecd0cf76c9565d5c906c347e9b518dabf0#code) returns an unclaimed deposit to its depositor after the deadline, without a signature.

## Reviewer notes

### Mechanism

depositETH and depositERC20 (lines 68-102) store token, amount, depositor, deadline and a claimed flag (struct, lines 27-33); no payee is stored. claim (lines 110-144) requires only that the recipient named in the call is msg.sender (line 115) and that the EIP-712 Claim(id, recipient, deadline) signature recovers with OpenZeppelin ECDSA.recover to the stored depositor (lines 124-125), then pays the caller less any fee. The depositor can therefore sign a claim naming itself and call claim before the deadline, taking the deposit back without migrating (fee 0 and not paused at the block). After the deadline withdraw (lines 149-160) returns an unclaimed deposit to the depositor by a direct call with no signature. Under EIP-8151 a depositor whose account has real code recovers to nothing, so it loses the signed claim path and keeps withdraw after the deadline. At the block nextDepositId is 5 and deposits 0 to 4 are all claimed; the contract holds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old reading, a stored key replaceable by grantRole or revokeRole: the only recovery is in claim and compares with each deposit's depositor (lines 124-125); the roles guard only the fee, fee jar and pause (lines 177-195).
- Ruled out: a signature another party relies on (rated, signature-rechecked): no payee is stored (lines 27-33) and the recipient check is only recipient == msg.sender (line 115), so the payer can already take a deposit back before the deadline by signing a claim to itself; migrating adds nothing. An admin can raise the fee to at most 10% (lines 177-178), which would then cost a self-claim that share; it is 0 at the block.
- Ruled out: an ERC-1271 path for depositors with real code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which calls the precompile through Solidity's ecrecover with all gas.
- Ruled out: an upgrade path: the source has no upgrade or delegatecall function; the contract is not a proxy.
- Ruled out: copies: the dossier lists none; the related SimplePaymentLinkV2 and V3 contracts have their own cards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
