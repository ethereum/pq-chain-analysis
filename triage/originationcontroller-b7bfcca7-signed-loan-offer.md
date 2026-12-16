---
id: originationcontroller-b7bfcca7-signed-loan-offer
format: 2
title: Arcade loan controller starts loans on forgeable ECDSA lender signatures
status: candidate
severity: MEDIUM
justification: A forged lender signature spends the lender's allowance; LoanCore's admin must switch to a new controller.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xb7bfcca7d7ff0f371867b770856fac184b185878"
  name: "OriginationController"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb7bfcca7d7ff0f371867b770856fac184b185878#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a controller that asks ERC-1271 before ECDSA, grant it the originator role and revoke this one.
evidence_level: source
checks:
- id: recover
  source: "0xb7bfcca7d7ff0f371867b770856fac184b185878"
  file: contracts/OriginationController.sol
  line: 522
  has: "signer = ECDSA.recover(sighash, sig.v, sig.r, sig.s);"
  says: the signed loan terms are recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ecdsa-first
  source: "0xb7bfcca7d7ff0f371867b770856fac184b185878"
  file: contracts/OriginationController.sol
  line: 780
  has: "if (!isSelfOrApproved(signingCounterparty, signer) && !isApprovedForContract(signingCounterparty, sig, sighash)) {"
  says: a recovered ECDSA signer equal to the counterparty passes before ERC-1271 is asked, so a migrated account stays forgeable
  for: [what, evidence-1, justification]
- id: start
  source: "0xb7bfcca7d7ff0f371867b770856fac184b185878"
  file: contracts/OriginationController.sol
  line: 900
  has: "loanId = loanCore.startLoan(lender, borrower, loanTerms, amountFromLender, amountToBorrower, feeSnapshot);"
  says: the controller starts the loan in LoanCore
  for: [what]
- id: pull
  source: "0x89bc08ba00f135d608bc335f6b33d7a9abcc98af"
  file: contracts/LoanCore.sol
  line: 206
  has: "_collectIfNonzero(IERC20(terms.payableCurrency), lender, _amountFromLender);"
  says: LoanCore pulls the principal from the lender's allowance
  for: [what, evidence-2]
- id: originator
  call: "0x89bc08ba00f135d608bc335f6b33d7a9abcc98af"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0e3bd0540e03bb6bc6bbfab3c1f0a7fa58fced33dc3256731217fd01a20479b8", "0xb7bfcca7d7ff0f371867b770856fac184b185878"]
  is: true
  says: this controller holds the originator role on LoanCore
  for: [what, evidence-2, notes]
- id: lc-live
  call: "0x89bc08ba00f135d608bc335f6b33d7a9abcc98af"
  fn: paused()(bool)
  is: false
  says: LoanCore is not paused
  for: [notes]
- id: no-proxy
  storage: "0xb7bfcca7d7ff0f371867b770856fac184b185878"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the controller is not an EIP-1967 proxy
  for: [justification, notes]
- id: lc-admin
  call: "0x89bc08ba00f135d608bc335f6b33d7a9abcc98af"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42", 0]
  is: "0x54b7235db74103395dd48a2c3dd993e3b7d39856"
  says: LoanCore's admin role holder, who can revoke the originator role and grant it to a new controller
  for: [justification, action]
- id: lc-admin-code
  code: "0x54b7235db74103395dd48a2c3dd993e3b7d39856"
  is: contract
  says: the admin's account type
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Arcade's loan controller starts a loan when the other party's signed terms check out. It recovers the signer with ECDSA and accepts a match before asking the account's own code, so a migrated lender stays forgeable: a forged signature borrows that lender's approved tokens.

## Evidence

- [recoverTokenSignature](https://etherscan.io/address/0xb7bfcca7d7ff0f371867b770856fac184b185878#code) recovers the signer with ECDSA and _validateCounterparties accepts that match before trying ERC-1271.
- [LoanCore](https://etherscan.io/address/0x89bc08ba00f135d608bc335f6b33d7a9abcc98af#code), which this controller may originate on, pulls the principal from the lender's allowance.

## Reviewer notes

### Mechanism

initializeLoan recovers the terms' signer with ECDSA.recover (line 522) and _validateCounterparties (line 780) accepts it when it equals the counterparty or an approved signer, and only otherwise calls isApprovedForContract (ERC-1271). The borrower calls with a forged lender signature naming any principal and an allowed collateral it owns; LoanCore.startLoan collects the principal from the lender (LoanCore line 206). A lender with real code is still forged through its old key. The controller is not a proxy and has no upgrade; LoanCore's admin can revoke its originator role and grant one to a new controller. Lenders' allowances sit at LoanCore, not here, so value.usd reads none.

### Checks

- eth_getCode at block 26,641,000: 19,498 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,641,000: no answer
- Sourcify/Blockscout/Routescan for 0xb7bfcca7d7ff0f371867b770856fac184b185878: verified, name OriginationController
- value at block 26,641,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a pause on the controller (none); LoanCore is unpaused and this controller holds the originator role at the block.
- Not read: the size of lenders' standing allowances to LoanCore.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
