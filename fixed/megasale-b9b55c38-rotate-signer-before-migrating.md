---
id: megasale-b9b55c38-rotate-signer-before-migrating
format: 2
title: 'MegaSale: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  name: MegaSale
  code: verified
  code_url: https://etherscan.io/address/0xb9b55c3870c98ed1da1dd598e32a0fa28462e938#code
  copies: 3
  family: 24c0b9042f724009221d75c2542559ca
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before reopening bids, use grantRole to replace any purchase-permit signer whose account will move to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  file: src/MegaSale.sol
  line: 456
  has: address recoveredSigner = PurchasePermitWithAllocationLib.recoverSigner(permit, signature);
  says: _validatePurchasePermit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  file: src/MegaSale.sol
  line: 457
  has: if (!hasRole(PURCHASE_PERMIT_SIGNER_ROLE, recoveredSigner)) {
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bid-stage
  source: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  file: src/MegaSale.sol
  lines: [358, 365]
  has: ') external onlyStage(Stage.Auction) onlyUnpaused {'
  says: The signed bid requires the Auction stage.
  for: [what, evidence-1, notes]
- id: stage
  call: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  fn: stage()(uint8)
  is: 5
  says: The sale is Done, so signed bids are shut.
  for: [what, evidence-1, notes, action]
- id: deadline
  call: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  fn: closeAuctionAtTimestamp()(uint64)
  is: 1766628155
  says: The automatic closing deadline has also passed.
  for: [notes]
- id: inactivity
  call: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  fn: auctionInactivityDuration()(uint64)
  is: 1800
  says: Automatic closing after inactivity is enabled.
  for: [notes]
- id: stage-logic
  source: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  file: src/MegaSale.sol
  lines: [290, 306]
  has: 'block.timestamp >= lastBidTimestamp + auctionInactivityDuration'
  says: Auction mode also checks the deadline and inactivity settings.
  for: [notes]
- id: stage-setters
  source: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  file: src/MegaSale.sol
  lines: [663, 676]
  has: 'function setManualStage(Stage s) external onlyRole(DEFAULT_ADMIN_ROLE)'
  says: The admin sets the stage and sale managers can disable automatic closing.
  for: [what, evidence-2, action, notes]
- id: admin
  call: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  fn: getRoleMember(bytes32,uint256)(address)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', 0]
  is: '0xe46a884cff5653f9ebfc58eee431a036f95fac0d'
  says: A nonzero default admin remains.
  for: [what, evidence-2, action, notes]
- id: manager
  call: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  fn: getRoleMember(bytes32,uint256)(address)
  args: ['0x988301af8238f779281a300de031815cd01b48e9f1ae47a0f91ed6584213624a', 0]
  is: '0xe46a884cff5653f9ebfc58eee431a036f95fac0d'
  says: The same admin holds the sale-manager role.
  for: [what, evidence-2, action, notes]
- id: grant-source
  source: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  lines: [120, 122]
  has: '_grantRole(role, account);'
  says: A role's admin can grant it to a replacement signer.
  for: [action, evidence-2, justification]
- id: signer-role-admin
  call: '0xb9b55c3870c98ed1da1dd598e32a0fa28462e938'
  fn: getRoleAdmin(bytes32)(bytes32)
  args: ['0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386']
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: The default admin can grant the purchase-permit signer role.
  for: [action, evidence-2, justification]
- id: admin-code
  code: '0xe46a884cff5653f9ebfc58eee431a036f95fac0d'
  is: empty
  says: The admin has no code restricting its ability to call these setters.
  for: [action, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MegaSale.sol:440-459 requires ECDSA permits; stage=5 closes bidding, but live admin/manager roles can reopen it and grant replacement signers before migration."
  claims: "9ee7ab1e458ef4ef7dd747382c73c34c5c51295204bb271fbe9a3ccea99b9c41"
related: []
---

## What happens

MegaSale has finished its auction, so signed bids are shut. Its admin can reopen bidding by changing the stage and closing settings. If reopened after a signer moves to real code, EIP-8151 refuses that signer's permits; an EIP-7702 delegation still works. The admin can replace signers first.

## Evidence

- [replaceBidWithApproval](https://etherscan.io/address/0xb9b55c3870c98ed1da1dd598e32a0fa28462e938#code) requires Auction; the current stage is Done.
- [Stage setters and grantRole](https://etherscan.io/address/0xb9b55c3870c98ed1da1dd598e32a0fa28462e938#code) let the live admin, also a sale manager, reopen bidding and replace signers.

## Reviewer notes

### Mechanism

_validatePurchasePermit (src/MegaSale.sol, line 440) recovers a signer on line 456 and tests it on line 457 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- replaceBidWithApproval is the external entry to _processBid and _validatePurchasePermit. Its Auction guard fails because stage=5 (Done). The deadline is 1766628155 and the inactivity window is 1800 seconds. Reopening also needs those automatic closing guards reset or disabled.
- Default admin 0xe46a884cff5653f9ebfc58eee431a036f95fac0d has no code and holds SALE_MANAGER_ROLE. It can setManualStage, setCloseAuctionAtTimestamp and setAuctionInactivityWindow. The same admin can grant replacement purchase-permit signers.
- Reopened bids still need a fresh permit, eligible entity state, a positive bid within signed limits, and USDT balance and approval. There is no collection-wide cap or irreversible end latch on bids. Refunded entities remain excluded; new entity IDs are not excluded by that guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: guard review identifies the completed auction and live stage and closing-setting controls.
