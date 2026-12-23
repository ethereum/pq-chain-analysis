---
id: originationcontroller-b7bfcca7-signed-loan-offer
format: 2
title: Arcade loan controller starts loans on forgeable ECDSA lender signatures
status: confirmed
severity: MEDIUM
justification: A forged lender signature spends the lender's allowance; a governance vote must move LoanCore to a new controller.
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
- id: collateral
  source: "0x89bc08ba00f135d608bc335f6b33d7a9abcc98af"
  file: contracts/LoanCore.sol
  line: 203
  has: "IERC721(terms.collateralAddress).transferFrom(borrower, address(this), terms.collateralId);"
  says: LoanCore takes the collateral NFT from the borrower's approval
  for: [notes]
- id: rollover
  source: "0xb7bfcca7d7ff0f371867b770856fac184b185878"
  file: contracts/OriginationController.sol
  line: 352
  has: "_validateCounterparties(borrower, lender, msg.sender, externalSigner, sig, sighash, neededSide);"
  says: rolloverLoan runs the same counterparty check on an ECDSA-recovered signer
  for: [notes]
- id: rollover-pull
  source: "0xb7bfcca7d7ff0f371867b770856fac184b185878"
  file: contracts/OriginationController.sol
  line: 938
  has: "payableCurrency.safeTransferFrom(lender, address(this), amounts.amountFromLender);"
  says: a rollover to a new lender pulls the principal from that lender's allowance to this controller
  for: [notes]
- id: originator
  call: "0x89bc08ba00f135d608bc335f6b33d7a9abcc98af"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0e3bd0540e03bb6bc6bbfab3c1f0a7fa58fced33dc3256731217fd01a20479b8", "0xb7bfcca7d7ff0f371867b770856fac184b185878"]
  is: true
  says: this controller holds the originator role on LoanCore
  for: [what, evidence-2, notes]
- id: only-originator
  call: "0x89bc08ba00f135d608bc335f6b33d7a9abcc98af"
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ["0x0e3bd0540e03bb6bc6bbfab3c1f0a7fa58fced33dc3256731217fd01a20479b8"]
  is: 1
  says: one address holds the originator role, so this is the controller LoanCore takes new loans from
  for: [notes]
- id: weth-allowed
  call: "0xb7bfcca7d7ff0f371867b770856fac184b185878"
  fn: allowedCurrencies(address)(bool,uint256)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: [true, 100000000000000]
  says: WETH is an allowed loan currency
  for: [notes]
- id: last-loan
  tx: "0x6b41b4437b99013e59995914de01921e94d15111e6790d2f4a29afbf1c2cba87"
  to: "0xb7bfcca7d7ff0f371867b770856fac184b185878"
  ok: true
  says: a loan was started through this controller in December 2025
  for: [notes]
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
- id: lc-role-admin
  source: "0x89bc08ba00f135d608bc335f6b33d7a9abcc98af"
  file: contracts/LoanCore.sol
  line: 127
  has: "_setRoleAdmin(ORIGINATOR_ROLE, ADMIN_ROLE);"
  says: the admin role grants and revokes the originator role
  for: [justification, action]
- id: lc-admin-name
  source: "0x54b7235db74103395dd48a2c3dd993e3b7d39856"
  file: contracts/ArcadeCoreVoting.sol
  line: 12
  has: "contract ArcadeCoreVoting is"
  says: the admin is Arcade's governance voting contract
  for: [justification, notes]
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
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lender's or signer's ECDSA check, what it moves, the pause or in-use state and who can change it all rest on passing checks of the source and the node at the block."
  claims: "f0fbc6099603fb64ff046396e9c63a289f18c00fab2d11ffe77359813366dcd8"
related: []
---

## What happens

Arcade's loan controller starts a loan when the other party's signed terms check out. It recovers the signer with ECDSA and accepts a match before asking the account's own code, so a migrated lender stays forgeable: a forged offer lends out the tokens that lender approved.

## Evidence

- [recoverTokenSignature](https://etherscan.io/address/0xb7bfcca7d7ff0f371867b770856fac184b185878#code) recovers the signer with ECDSA and _validateCounterparties accepts that match before trying ERC-1271.
- [LoanCore](https://etherscan.io/address/0x89bc08ba00f135d608bc335f6b33d7a9abcc98af#code), which this controller may originate on, pulls the principal from the lender's allowance.

## Reviewer notes

### Mechanism

initializeLoan recovers the terms' signer with ECDSA.recover (line 522) and _validateCounterparties (line 780) accepts it when it equals the counterparty or an approved signer, and only otherwise calls isApprovedForContract (ERC-1271). The borrower calls with a forged lender signature naming any principal and an allowed collateral it owns; LoanCore.startLoan collects the principal from the lender (LoanCore line 206). A forged borrower signature likewise escrows that borrower's approved NFT (LoanCore line 203) for a principal the forger picks. rolloverLoan runs the same check (line 352). A lender with real code is still forged through its old key. The controller is not a proxy and has no upgrade; LoanCore's admin, the ArcadeCoreVoting governance contract, can revoke its originator role and grant one to a new controller (LoanCore line 127). New loans pull from lenders' allowances to LoanCore; a rollover to a new lender pulls from its allowance to this controller (line 938), which passes it on, so value.usd reads none.

### Checks

- eth_getCode at block 26,641,000: 19,498 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,641,000: no answer
- Sourcify/Blockscout/Routescan for 0xb7bfcca7d7ff0f371867b770856fac184b185878: verified, name OriginationController
- value at block 26,641,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a pause on the controller (none); LoanCore is unpaused and this controller is the one originator at the block, with WETH allowed: the path is open. A successful initializeLoan in December 2025.
- Not read: the size of lenders' standing allowances to LoanCore or to this controller.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; MEDIUM kept (step 3: a governance vote and a new controller); added checks for the sole originator, an allowed currency, a 2025 loan and the governance admin.
