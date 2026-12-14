---
id: simplepaymentlinkv3-9439e081-signed-shortcut-lost
format: 2
title: Depositors whose accounts take real code can no longer sign claims
status: candidate
severity: INFORMATIONAL
justification: The depositor can already take back a payee's claim; moving to real code only ends its signed claims.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  name: SimplePaymentLinkV3
  code: verified
  code_url: https://etherscan.io/address/0x9439e0810dd55e95efd0bee6a664325b3e344adb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell depositors to settle or withdraw direct deposits before moving their account to real code.
evidence_level: source
checks:
- id: fee-zero
  call: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  fn: feeRateBps()(uint16)
  is: 0
  says: no fee is taken on a claim at the block
  for:
  - justification
- id: direct-id
  call: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  fn: nextDirectId()(uint256)
  is: 0
  says: no direct deposit exists at the block
  for:
  - what
- id: anon-id
  call: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  fn: nextAnonId()(uint256)
  is: 20
  says: 20 anonymous deposits have been made, so the address is in use
  for:
  - whose
- id: no-erc1271
  bytecode: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no-proxy
  storage: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: decl
  source: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  file: contract/SimplePaymentLinkV3.sol
  line: 20
  has: contract SimplePaymentLinkV3 is AccessControl, ReentrancyGuard, EIP712 {
  says: the verified contract is SimplePaymentLinkV3
  for:
  - name
- id: deposit-caller
  source: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  file: contract/SimplePaymentLinkV3.sol
  line: 152
  has: dep.depositor = msg.sender;
  says: a direct deposit records its caller as the depositor
  for:
  - what
  - whose
- id: deposit-eth
  source: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  file: contract/SimplePaymentLinkV3.sol
  line: 154
  has: dep.amount = msg.value;
  says: a direct ETH deposit records the ETH sent as its amount
  for:
  - what
  - whose
- id: recipient-check
  source: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  file: contract/SimplePaymentLinkV3.sol
  line: 221
  has: if (recipient != msg.sender) revert NotAuthorizedRecipient();
  says: claimDirect requires the caller to be the named recipient, whoever that is
  for:
  - evidence-1
  - justification
  - what
- id: claim-expiry
  source: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  file: contract/SimplePaymentLinkV3.sol
  line: 229
  has: if (block.timestamp > depDeadline) revert Expired();
  says: claimDirect works only until the deadline
  for:
  - notes
- id: claim-recover
  source: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  file: contract/SimplePaymentLinkV3.sol
  line: 233
  has: address signer = ECDSA.recover(digest, signature);
  says: claimDirect recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: claim-sig
  source: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  file: contract/SimplePaymentLinkV3.sol
  line: 234
  has: if (signer != dep.depositor) revert InvalidSignature();
  says: the recovered signer must be the stored depositor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-caller
  source: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  file: contract/SimplePaymentLinkV3.sol
  line: 258
  has: if (dep.depositor != msg.sender) {
  says: withdrawDirect pays only a call from the depositor
  for:
  - action
  - evidence-2
  - what
- id: withdraw-expiry
  source: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  file: contract/SimplePaymentLinkV3.sol
  line: 266
  has: if (block.timestamp <= dep.deadline) {
  says: withdrawDirect reverts until the deadline has passed
  for:
  - action
  - evidence-2
  - what
- id: fee-skip
  source: '0x9439e0810dd55e95efd0bee6a664325b3e344adb'
  file: contract/SimplePaymentLinkV3.sol
  line: 852
  has: if (_feeRateBps == 0) {
  says: with a zero fee rate the whole amount is paid out
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9439e081, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity/pattern: the depositor can already take the deposit back without migrating (self-claim
    via claimDirect before the deadline, fee 0; withdrawDirect after), so this is a migration notice, INFORMATIONAL,
    not CRITICAL PQ-15; justification: should say the depositor can revoke a payee''s claim today, so migrating
    adds nothing; action: should address depositors (settle or withdraw direct deposits before moving their account
    to code), not promise payees a protection they never had (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SimplePaymentLinkV3 (verified on Sourcify): claimDirect pays a payee only with the depositor''s
    ECDSA signature, but the depositor can already sign a claim naming itself (fee 0), so migrating adds nothing.
    The author first rated it PQ-15 CRITICAL; the refuter showed the self-claim, as on the filed simplepaymentlinkv3-f4e361fc
    card, and the reader had it rewritten as a signed-shortcut-lost PQ-19 INFORMATIONAL notice. The card check later
    found the source verified; the reader had the name and source citations added. No direct deposit exists at the
    block.'
- who: "reader-48"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimDirect (SimplePaymentLinkV3.sol:221-234) requires ECDSA.recover == depositor with no recipient/depositor check; withdrawDirect (258-266) pays depositor after deadline; nextDirectId 0"
  claims: "271a08ddf259e2b4a7a43cc939885a9397c84d8037f73f1a718677d2d4564ec9"
related: []
---

## What happens

A depositor locks ETH or tokens until a deadline. Whoever it names claims them with its ECDSA signature, and it can name itself. Once its account has real code, these claims fail; it still withdraws by a direct call after the deadline. No such deposit exists yet.

## Evidence

- [claimDirect](https://repo.sourcify.dev/1/0x9439e0810dd55e95efd0bee6a664325b3e344adb) requires the caller to be the named recipient and the signature to recover to the stored depositor, and never compares the two.
- [withdrawDirect](https://repo.sourcify.dev/1/0x9439e0810dd55e95efd0bee6a664325b3e344adb) pays the depositor, by its own call, only after the deadline.

## Reviewer notes

### Mechanism

depositDirectETH and depositDirectERC20 (lines 132-210) record the caller as depositor, the token, the amount and a deadline. claimDirect (lines 212-247) requires recipient == msg.sender (line 221), an existing unclaimed deposit and block time not past the deadline (line 229), builds an EIP-712 digest over the id, the recipient and the deadline, recovers it with ECDSA.recover (line 233) and requires the result to be the stored depositor (line 234). Nothing compares the recipient with the depositor: the depositor can sign a claim naming itself and call claimDirect before the deadline, and with feeRateBps 0 at the block _calculateFee returns the whole amount (lines 851-853). withdrawDirect (lines 249-284) requires msg.sender == depositor and block time past the deadline (lines 258-268). An offline run of the runtime code with a made-up deposit confirmed both: a claim signed by the depositor and naming the depositor pays the depositor, and withdrawDirect before the deadline reverts. So a payee never holds a claim the depositor cannot take back; once the depositor's account has real code it loses the signed claim path, and withdrawDirect stays open by a direct call after the deadline. nextDirectId is 0 at the block, so no direct deposit exists yet; the 20 anonymous deposits use a commitment and a secret, not a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated finding for payees (signature checked later): the depositor can already take back any claim before the deadline by naming itself, so migrating adds nothing for the payee.
- Ruled out: the old reading (a stored key replaced through grantRole or revokeRole): the recovered address is compared with each deposit's own depositor, which no function replaces.
- Ruled out: an ERC-1271 path for depositors with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: the anonymous deposits (nextAnonId 20) use a commitment and a secret (lines 288-635), not a signature: ECDSA.recover is called only in claimDirect.
- Ruled out: no proxy and no upgrade function: the EIP-1967 implementation slot is empty and upgradeTo is absent.

### Questions

- Which team runs this contract? The verified source names an author, but no team-owned page or on-chain record has been checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
