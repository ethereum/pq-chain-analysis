---
id: market-63df5e23-signed-shortcut-lost
format: 2
title: FiRM WETH market's signed borrow and withdraw stop for accounts with real code
status: candidate
severity: INFORMATIONAL
justification: Only a borrower who moves to real code loses the signed path; direct withdraw stays open, nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63df5e23db45a2066508318f172ba45b9cd37035'
  name: Market
  label: 'Inverse Finance:  FiRM WETH Market'
  code: verified
  code_url: https://etherscan.io/address/0x63df5e23db45a2066508318f172ba45b9cd37035#code
  copies: 3
  family: 289741bf75f657fe671f318883101f70
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 599
impact: liveness
action: Tell borrowers who move their accounts to real code to withdraw directly, as signed on-behalf calls stop
  working for them.
evidence_level: source
checks:
- id: recover-borrow
  source: '0x63df5e23db45a2066508318f172ba45b9cd37035'
  file: Market.sol
  line: 461
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: borrowOnBehalf accepts only a signature that recovers to the borrower
  for:
  - what
- id: recover-withdraw
  source: '0x63df5e23db45a2066508318f172ba45b9cd37035'
  file: Market.sol
  lines:
  - 526
  - 527
  has: withdrawInternal(from, msg.sender, amount);
  says: withdrawOnBehalf requires the recovered address to equal the borrower, then pays the caller from the borrower's
    escrow
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-withdraw
  source: '0x63df5e23db45a2066508318f172ba45b9cd37035'
  file: Market.sol
  lines:
  - 486
  - 488
  has: withdrawInternal(msg.sender, msg.sender, amount);
  says: withdraw lets a borrower withdraw its own collateral by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: escrow-pay
  source: '0x63df5e23db45a2066508318f172ba45b9cd37035'
  file: Market.sol
  lines:
  - 477
  - 478
  has: escrow.pay(to, amount);
  says: collateral is paid out of the borrower's own escrow
  for:
  - whose
- id: total-debt
  call: '0x63df5e23db45a2066508318f172ba45b9cd37035'
  fn: totalDebt()(uint256)
  args: []
  is: '53941934573278423314690'
  says: borrowers owe about 53,942 DOLA against collateral in this market at the block
  for:
  - whose
- id: not-paused
  call: '0x63df5e23db45a2066508318f172ba45b9cd37035'
  fn: borrowPaused()(bool)
  args: []
  is: 'false'
  says: borrowing is not paused at the block
  for:
  - notes
- id: helper-allowed
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: contractAllowlist(address)(bool)
  args:
  - '0x43fa5e63253b00d5e34f42e711d734a058142055'
  is: 'true'
  says: the borrow controller allowlists the helper that called the signed path
  for:
  - notes
- id: tx-helper
  tx: '0x66c0028d84e4a4c97530286a21f7cf5faf0dd7ee08272c823f22ce417ca7dd06'
  to: '0x43fa5e63253b00d5e34f42e711d734a058142055'
  ok: true
  says: a borrower's transaction through the helper succeeded
  for:
  - evidence-2
- id: log-withdraw
  logs: '0x63df5e23db45a2066508318f172ba45b9cd37035'
  topic: '0x9b1bfa7fa9ee420a16e124f794c35ac9f90472acc99140eb2f6447c714cad8eb'
  from: 26402933
  to: 26402933
  has: 8d8b838fce3450a99dd7722b216a2946fed905e4
  says: the market emitted Withdraw for the signing borrower to the helper in that block
  for:
  - evidence-2
- id: signer-eoa
  code: '0x8d8b838fce3450a99dd7722b216a2946fed905e4'
  is: empty
  says: the signing borrower has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63df5e23, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: FiRM WETH market''s borrowOnBehalf and withdrawOnBehalf check only an ecrecover
    signature against the borrower, no ERC-1271 path; withdraw is open as a direct call. LOW to INFORMATIONAL, candidate
    (direct borrow through the controller left open). Refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrowOnBehalf/withdrawOnBehalf recover the borrower by ecrecover, no 1271; withdraw is direct; live: borrowPaused false, withdraw has no pause"
  claims: "9364393b050ba6e75035456ea6e1cced989c3291883e57f180c6573dcf7320d6"
related: []
---

## What happens

This lending market lets another caller borrow or withdraw for a borrower holding the borrower's ECDSA signature. Under the change a borrower whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and the borrower can still withdraw directly.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0x63df5e23db45a2066508318f172ba45b9cd37035#code) accepts only an ECDSA signature that recovers to the borrower.
- A [recent transaction](https://etherscan.io/tx/0x66c0028d84e4a4c97530286a21f7cf5faf0dd7ee08272c823f22ce417ca7dd06) withdrew a borrower's WETH through a helper using that signed path.

## Reviewer notes

### Mechanism

borrowOnBehalf (lines 435-463) and withdrawOnBehalf (lines 500-528) build an EIP-712 digest over the caller, from, amount, nonces[from]++ and deadline, recover it with ecrecover and require the result to equal from; the borrowed DOLA or withdrawn collateral goes to msg.sender. There is no ERC-1271 branch. borrow (line 422) and withdraw (line 487) do the same act for msg.sender without a signature. Guards on the signed path at the block: deadline and per-user nonce (invalidateNonce lets a user burn one); borrowPaused is false (gov or pauseGuardian can pause, only gov unpause); borrowInternal also asks the borrow controller, which allowlists the helper used in the cited transaction. Withdrawals have no pause. The market has no upgrade path; gov can change settings. Collateral sits in per-user escrows, so the market itself holds nothing; totalDebt is about 53,942 DOLA at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for borrowers with code: none in either on-behalf function (lines 435-528).
- Ruled out: a failure under EIP-8151 alone: the family's replay of the cited transaction succeeds under both runs, so nothing breaks unless the borrower migrates.
- Ruled out: a closed path: borrowPaused is false and the signed withdraw has no pause flag; the signed path is open at the block.
- Ruled out: the cited recovery's signer 0x8d8b838fce3450a99dd7722b216a2946fed905e4 has no code at the block (an EOA today).
- Ruled out: other addresses with the same source are separate FiRM markets with their own state, not proxies of this one: 0x63fad99705a255fe2d500e498dbb3a9ae5aa1ee8 (CRV collateral, totalDebt 0) and 0x7cd3ab8354289bef52c84c2bf0a54e3608e66b37 (gOHM collateral, totalDebt 0), each with its own runtime code hash.

### Questions

- Does the borrow controller 0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8 accept a direct borrow from a borrower whose account has real code (not on its contract allowlist)? Its source is not in the dossier, so the card claims a direct path for withdrawals only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
