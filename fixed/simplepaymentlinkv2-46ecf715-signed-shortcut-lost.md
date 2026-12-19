---
id: simplepaymentlinkv2-46ecf715-signed-shortcut-lost
format: 2
title: Payment link payers whose accounts take real code cannot sign direct claims
status: confirmed
severity: INFORMATIONAL
justification: 'The payee never holds a claim the payer cannot cancel: the payer can sign a claim to itself before
  the deadline.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  name: SimplePaymentLinkV2
  project: bitcoin-com
  code: verified
  code_url: https://etherscan.io/address/0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2#code
  copies: 1
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Get pending direct links claimed, or withdraw them after the deadline, before the payer's account takes
  real code.
evidence_level: source
checks:
- id: struct-start
  source: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  file: simplePaymentLinkV2.sol
  lines:
  - 35
  - 36
  has: address depositor;
  says: a direct deposit's struct starts with its depositor
  for:
  - justification
- id: struct-end
  source: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  file: simplePaymentLinkV2.sol
  lines:
  - 37
  - 41
  has: bool claimed;
  says: 'the rest of the struct is token, amount, deadline and claimed: no payee is stored'
  for:
  - justification
- id: ecdsa
  source: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  file: simplePaymentLinkV2.sol
  lines:
  - 313
  - 314
  has: if (signer != dep.depositor) revert InvalidSignature();
  says: claimDirect recovers the signature with ECDSA and reverts unless it is the deposit's depositor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: payee
  source: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  file: simplePaymentLinkV2.sol
  line: 296
  has: if (recipient != msg.sender) revert NotAuthorizedRecipient();
  says: the only check on the recipient is that it is the caller, so the depositor can name itself
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-who
  source: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  file: simplePaymentLinkV2.sol
  line: 334
  has: if (dep.depositor != msg.sender) revert NotDepositor();
  says: withdrawDirect pays back only the depositor, by a direct call
  for:
  - action
  - evidence-2
  - what
- id: withdraw-when
  source: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  file: simplePaymentLinkV2.sol
  line: 336
  has: if (block.timestamp <= dep.deadline) revert NotExpired();
  says: withdrawDirect works only after the deadline
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 query for depositors with real code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 query either
  for:
  - evidence-1
- id: no-direct
  call: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  fn: nextDirectId()(uint256)
  is: '0'
  says: no direct deposit has been made at this address
  for:
  - what
- id: not-paused
  call: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  fn: paused()(bool)
  is: 'false'
  says: claimDirect is open at the block
  for:
  - justification
- id: anon-amount
  source: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  file: simplePaymentLinkV2.sol
  line: 370
  has: dep.amount = msg.value;
  says: the ETH held is users' deposits, kept per depositor
  for:
  - whose
- id: pinata-depositor
  source: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  file: simplePaymentLinkV2.sol
  line: 671
  has: p.depositor = msg.sender;
  says: pinata funds are kept for the user who created them
  for:
  - whose
- id: fee-zero
  call: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  fn: feeRateBps()(uint16)
  is: '0'
  says: no fee is taken, so a self-claim returns the whole deposit and none of the balance is fees
  for:
  - justification
  - whose
- id: team
  source: '0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2'
  file: simplePaymentLinkV2.sol
  line: 13
  has: /// @author Bitcoin.com
  says: the verified source names Bitcoin.com as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46ecf715, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity/pattern: the depositor can sign a Claim naming itself and call claimDirect before the
    deadline (no stored payee, fee 0), so it takes the deposit back without migrating; per AGENTS.md this is a migration
    notice, INFORMATIONAL (PQ-19, the depositor keeps withdrawDirect), not CRITICAL PQ-15; title/justification:
    the payee never held a claim the payer could not void; the card should say a payer who moves to real code can
    no longer sign its pending links and must withdraw after the deadline; (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SimplePaymentLinkV2 (Bitcoin.com): claimDirect pays a payee only with the depositor''s ECDSA signature,
    but a direct deposit stores no payee and the depositor can sign a claim naming itself (fee 0), so migrating
    adds nothing. The author first rated it PQ-15 CRITICAL; the refuter showed the self-claim, as on the filed V3
    card, and the reader had it rewritten as a signed-shortcut-lost PQ-19 INFORMATIONAL notice, impact liveness.
    No direct link exists at the block.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimDirect (lines 296, 313-314) needs only an ECDSA signature by the depositor, with no ERC-1271 selector; withdrawDirect (334, 336) refunds after the deadline; nextDirectId is 0"
  claims: "2bb04a31476e9e7423e1500e6ec148dbe032994a618c5a8a24dad2163cde5dcd"
related: []
---

## What happens

Bitcoin.com's payment link contract pays a direct link to whoever calls with the payer's ECDSA signature naming it, and refunds the payer after the deadline. A payer whose account takes real code can no longer sign claims; an EIP-7702 delegation keeps working. No direct link exists yet.

## Evidence

- [claimDirect](https://etherscan.io/address/0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2#code) pays the caller named in the claim if the signature recovers with ECDSA to the depositor; there is no ERC-1271 path.
- [withdrawDirect](https://etherscan.io/address/0x46ecf7151c83948ddb9371ad869f7c8b8e83e5b2#code) returns an unclaimed direct deposit to its depositor after the deadline, without a signature.

## Reviewer notes

### Mechanism

depositDirectETH and depositDirectERC20 store the depositor, token, amount, deadline and a claimed flag (struct at lines 35-41); no payee is stored. claimDirect (lines 291-328) requires only that the recipient named in the call is msg.sender (line 296) and that the EIP-712 Claim(id, recipient, deadline) signature recovers with OpenZeppelin ECDSA.recover to the stored depositor (lines 313-314), then pays the recipient. The depositor can therefore sign a claim naming itself and call claimDirect before the deadline, taking the deposit back without migrating (fee 0 and not paused at the block); a payee holding a signed claim never holds one the payer cannot cancel. After the deadline withdrawDirect (lines 332-346) returns an unclaimed deposit to the depositor by a direct call with no signature. Under EIP-8151 a depositor whose account has real code recovers to nothing, so it loses the signed claim path (for payees and for itself) and keeps withdrawDirect after the deadline. At the block nextDirectId is 0: no direct deposit has been made here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signature another party relies on (rated): the payer can already take a direct deposit back before the deadline by signing a claim to itself, so migrating adds nothing for the payer (the lead's ruling, as for simplepaymentlinkv3-f4e361fc and contract-9439e081).
- Ruled out: the old reading, a stored key replaceable by grantRole or revokeRole: the only recovery is in claimDirect and compares with each deposit's depositor; the roles guard only fees and pause (lines 902-926), and RELAYER_ROLE is never checked.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL that forwards all gas (GAS then STATICCALL).
- Ruled out: a delegate call or proxy: the EIP-1967 implementation slot is zero, and the one 0xf4 byte in the code sits in a 32-byte constant after the INVALID opcode that ends the code, so it is not reachable.
- Ruled out: an ERC-1271 path for depositors with real code: neither isValidSignature selector is in the code.
- Ruled out: the other links (anonymous secrets, bulk batches, pinatas) use no signature; the payer's own exits (withdrawDirect, withdrawAnon, withdrawPinata) are direct calls.
- Ruled out: copies: the dossier and the copies table list no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
