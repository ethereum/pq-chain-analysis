---
id: simplepaymentlinkv3-8bb99874-signed-shortcut-lost
format: 2
title: Payment link depositors lose signed claims if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor takes real code; it can already claim its own deposit, so migrating locks
  nothing.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  name: SimplePaymentLinkV3
  project: bitcoin-com
  code: verified
  code_url: https://etherscan.io/address/0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Let recipients claim open direct links, or wait for their deadline, before moving a depositor account to
  real code.
evidence_level: source
checks:
- id: author
  source: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  file: contract/SimplePaymentLinkV3.sol
  line: 13
  has: /// @author Bitcoin.com
  says: the verified source names Bitcoin.com as its author
  for:
  - project
- id: deposit-caller
  source: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  file: contract/SimplePaymentLinkV3.sol
  line: 157
  has: dep.depositor = msg.sender;
  says: a direct deposit records its caller as the depositor, whose own ETH or tokens it holds
  for:
  - what
  - whose
- id: recipient
  source: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  file: contract/SimplePaymentLinkV3.sol
  line: 230
  has: if (recipient != msg.sender) revert NotAuthorizedRecipient();
  says: claimDirect requires the caller to be the named recipient; nothing excludes the depositor
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  file: contract/SimplePaymentLinkV3.sol
  line: 242
  has: address signer = ECDSA.recover(digest, signature);
  says: the claim's signature is recovered with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  file: contract/SimplePaymentLinkV3.sol
  line: 243
  has: if (signer != dep.depositor) revert InvalidSignature();
  says: the recovered address must be the depositor, else the claim reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-caller
  source: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  file: contract/SimplePaymentLinkV3.sol
  line: 267
  has: if (dep.depositor != msg.sender) {
  says: withdrawDirect pays only a direct call from the depositor
  for:
  - action
  - evidence-2
  - what
- id: withdraw-expiry
  source: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  file: contract/SimplePaymentLinkV3.sol
  line: 275
  has: if (block.timestamp <= dep.deadline) {
  says: withdrawDirect reverts until the deadline has passed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fee
  call: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  fn: feeRateBps()(uint16)
  is: '0'
  says: no fee is taken on a claim at the block, so a self-claim returns the whole deposit
  for:
  - justification
- id: nextdirect
  call: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  fn: nextDirectId()(uint256)
  is: '0'
  says: no direct deposit has been made at the block
  for:
  - what
- id: nextanon
  call: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  fn: nextAnonId()(uint256)
  is: '0'
  says: no anonymous deposit has been made at the block
  for:
  - what
- id: no-erc1271
  bytecode: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no-proxy
  storage: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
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
- who: r-8bb99874, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-19 (signed-shortcut-lost): SimplePaymentLinkV3 claimDirect checks a claim signature
    against each deposit''s own depositor (plain ecrecover, no ERC-1271); the depositor can take a deposit back
    without migrating (a self-named claim before the deadline, withdrawDirect after). No deposit yet. Refuter agreed
    on the final text after a state-override check.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimDirect (lines 230-243) recovers the depositor by ECDSA only with no recipient!=depositor check; withdrawDirect (267-277) stays a direct exit; fee 0, no deposits yet"
  claims: "4dc3010097b756be4f8da39ef0ecbfb316345e47efda67aaf20d196a87acab0f"
related: []
---

## What happens

A depositor locks ETH or tokens until a deadline; whoever it names claims them with its ECDSA signature, and it can name itself. Once its account has real code these claims fail; it still withdraws by a direct call after the deadline. No deposit has been made here yet.

## Evidence

- [claimDirect](https://repo.sourcify.dev/1/0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029) requires the caller to be the named recipient and the signature to recover to the depositor, and never compares the two.
- [withdrawDirect](https://repo.sourcify.dev/1/0x8bb99874b59faeb0db77b7cf2e0823cc5cf1a029) pays the depositor, by its own call, only after the deadline.

## Reviewer notes

### Mechanism

depositDirectETH and depositDirectERC20 (lines 137-219) record the caller as depositor, the token, the amount and a deadline. claimDirect (lines 221-256) requires recipient == msg.sender (line 230), an unclaimed deposit and block time not past the deadline (line 238), builds an EIP-712 digest over the id, the recipient and the deadline, recovers it with ECDSA.recover (line 242) and requires the result to be the stored depositor (line 243). Nothing compares the recipient with the depositor, so the depositor can sign a claim naming itself and take the deposit back before the deadline; with feeRateBps 0 at the block the whole amount is paid (lines 800-802). withdrawDirect (lines 258-293) requires msg.sender == depositor and block time past the deadline (lines 267-277). A depositor whose account takes real code loses the signed claim path for its payees and itself; an EIP-7702 delegation keeps recovering. withdrawDirect stays open by a direct call after the deadline. Anonymous links (lines 297-596) use a commitment and a secret, not a signature. nextDirectId and nextAnonId are 0 at the block: no deposit of either kind exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old reading (a stored key replaced through grantRole or revokeRole): the recovered address is compared with each deposit's own depositor (line 243), which no function replaces; the roles guard only fee settings and the ETH rescue.
- Ruled out: a rated finding for payees (signature checked later): the depositor can already take back any direct deposit before the deadline by signing a claim naming itself (no recipient != depositor check, fee 0), so migrating adds nothing; same ruling as the filed SimplePaymentLinkV3 cards at 0xf4e361fc and 0x9439e081.
- Ruled out: an ERC-1271 path for depositors with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and upgradeTo is absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
