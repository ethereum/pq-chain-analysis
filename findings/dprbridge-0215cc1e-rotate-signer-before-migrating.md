---
id: dprbridge-0215cc1e-rotate-signer-before-migrating
format: 2
title: "Users' DPR stays locked if the bridge's submitter key takes real code"
status: confirmed
severity: CRITICAL
justification: "Users' deposits would be locked for good: every payout needs the submitter's signature, and nobody can replace it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  name: DPRBridge
  code: verified
  code_url: https://etherscan.io/address/0x0215cc1eed633665d3cd385f7a891df616ab1706#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Sign every withdrawal owed to depositors before the submitter's account takes real code: the key can't be replaced."
evidence_level: source
checks:
- id: name
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  line: 457
  has: contract DPRBridge
  says: the contract is named DPRBridge
  for:
  - name
- id: confirm
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  lines:
  - 710
  - 716
  has: function confirmWithdrawTransfer(
  says: confirmWithdrawTransfer recovers the signature and requires recover_address == submiter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  line: 716
  has: require(recover_address == submiter
  says: the recovered address is compared with submiter
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  line: 437
  has: return ecrecover(hash, v, r, s);
  says: the library's recover ends in ecrecover
  for:
  - justification
  - what
- id: setter
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  line: 634
  has: changeSubmiter
  says: changeSubmiter is guarded by onlyOwner
  for:
  - justification
  - what
- id: guard
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  lines:
  - 532
  - 534
  has: require(msg.sender == owner
  says: onlyOwner requires the caller to be owner
  for:
  - justification
  - what
- id: owner
  call: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  fn: owner()(address)
  is: '0x0215cC1eED633665d3Cd385F7a891dF616AB1706'
  says: owner reads the contract's own address
  for:
  - action
  - justification
  - what
- id: sub
  call: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  fn: submiter()(address)
  is: '0x304f341A0dbF4aE272ee4a0dc18261DE9d7C36ec'
  says: the stored submitter
  for:
  - action
  - what
- id: scode
  code: '0x304f341a0dbf4ae272ee4a0dc18261de9d7c36ec'
  is: empty
  says: the submitter holds no code
  for:
  - what
- id: snonce
  nonce: '0x304f341a0dbf4ae272ee4a0dc18261de9d7c36ec'
  is: 0
  says: the submitter has sent no transactions
  for:
  - what
- id: open-submit
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  lines:
  - 710
  - 711
  has: 'function confirmWithdrawTransfer(bytes32 messageID, bytes memory signature) public withdrawMessage(messageID)'
  says: 'confirmWithdrawTransfer is public and has no caller check'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: users-deposit
  source: "0x0215cc1eed633665d3cd385f7a891df616ab1706"
  file: "DPRBridge.sol"
  line: 662
  has: 'token.transferFrom(msg.sender, address(this), amount);'
  says: "setTransfer moves the user's DPR into the bridge"
  for: [what, justification, notes, whose]
- id: deposit-confirmed
  source: "0x0215cc1eed633665d3cd385f7a891df616ab1706"
  file: "DPRBridge.sol"
  line: 666
  has: 'Status.CONFIRMED);'
  says: "a deposit is stored as confirmed"
  for: [what, justification, notes]
- id: refund-pending
  source: "0x0215cc1eed633665d3cd385f7a891df616ab1706"
  file: "DPRBridge.sol"
  line: 528
  has: 'require(messages[messageID].status ==  Status.PENDING'
  says: "revertTransfer refunds only a pending message"
  for: [what, justification, notes]
- id: payout
  source: "0x0215cc1eed633665d3cd385f7a891df616ab1706"
  file: "DPRBridge.sol"
  line: 721
  has: 'token.safeTransfer(message.spender, withdraw_amount);'
  says: "the confirmed withdrawal pays the user"
  for: [what, justification, notes]
- id: sweep-owner
  source: "0x0215cc1eed633665d3cd385f7a891df616ab1706"
  file: "DPRBridge.sol"
  line: 729
  has: 'function withdrawAllTokens(IERC20 _token, uint256 amount) external onlyOwner{'
  says: "only the owner, the contract itself, may take the tokens"
  for: [what, justification, notes]
- id: dpr-held
  call: '0xf3ae5d769e153ef72b4e3591ac004e89f48107a1'
  fn: balanceOf(address)(uint256)
  args: ['0x0215cc1eed633665d3cd385f7a891df616ab1706']
  is: 1083224179703382381243218
  says: "the bridge holds 1,083,224.18 DPR"
  for: [what, justification, notes, whose]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0215cc1e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Confirmations stop counting once the submitter account takes real code;
    the setter is owner-only. (candidate); the refuter was agree, with no objections.'
- who: "skylenet:T-01a2bfcb-33d5-7071-bccc-293bab2bfbad, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source and checks settle submitter-only confirmWithdrawTransfer, unreachable contract-owner setters, CONFIRMED-only deposits and 1,083,224.18 DPR held."
  claims: "2c362df1c64776f44f9ecaa5828dc97c3ee0f80d38239b0a355e31f7aa8757f3"
related: []
---

## What happens

Users deposit DPR here to use it on another chain, 1.08 million by now, and get it back only when the stored submitter signs the withdrawal with ECDSA. If the submitter's account takes real code, no withdrawal passes. Nobody can name another submitter: the contract's owner is the contract itself.

## Evidence

- [confirmWithdrawTransfer](https://etherscan.io/address/0x0215cc1eed633665d3cd385f7a891df616ab1706#code) requires the recovered address to equal the stored submitter.

## Reviewer notes

### Mechanism

confirm: the function recovers the signature and compares the result with the stored submitter. setter and guard: changeSubmiter carries onlyOwner, which compares the caller with owner; owner reads the contract's own address. Amended text: confirmWithdrawTransfer takes any caller (open-submit); the submitter's code never runs there to vouch, and only changeSubmiter (setter, guard, owner), whose owner is the contract itself, replaces the submitter. The contract makes no call that could reach its own onlyOwner functions: it calls only the token, with transfer, transferFrom, allowance and balanceOf (660-721), so changeSubmiter, transferOwnerShip and withdrawAllTokens are out of reach. setTransfer (657) stores a deposit as CONFIRMED, so revertTransfer, which needs PENDING (528), refunds nobody. No update path: CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: INFORMATIONAL to CRITICAL: depositors wait on the submitter, whom nobody can replace; the open question is answered (the census's rule on #6055, #6070).
- 2026-12-29: the DPR it holds was read, and the action names its checks (#6034).
