---
id: originationcontroller-4c52ca29-signed-loan-offer
format: 2
title: Arcade v2 loan controller starts loans on forgeable ECDSA lender signatures
status: candidate
severity: MEDIUM
justification: A forged lender signature spends that lender's allowance to it; the admin role must upgrade the controller.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x4c52ca29388a8a854095fd2beb83191d68dc840b"
  name: "OriginationController"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4c52ca29388a8a854095fd2beb83191d68dc840b#code
  proxy_of: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the controller to ask ERC-1271 before ECDSA, or revoke its originator role.
evidence_level: source
checks:
- id: recover
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  line: 529
  has: "signer = ECDSA.recover(sighash, sig.v, sig.r, sig.s);"
  says: the signed loan terms are recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ecdsa-first
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  line: 698
  has: "if (!isSelfOrApproved(shouldBeSigner, signer) && !isApprovedForContract(shouldBeSigner, sig, sighash)) {"
  says: a recovered ECDSA signer passes before ERC-1271 is asked, so a migrated account stays forgeable
  for: [what, evidence-1, justification]
- id: pull
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  line: 719
  has: "IERC20Upgradeable(loanTerms.payableCurrency).safeTransferFrom(lender, address(this), loanTerms.principal);"
  says: the controller pulls the principal from the lender's allowance to it
  for: [what, evidence-2]
- id: upgrade
  source: "0xaef68c90057886a1d3f590d0cfee0597e4a89f35"
  file: contracts/OriginationController.sol
  line: 142
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyRole(ADMIN_ROLE) {}"
  says: the admin role can upgrade the controller
  for: [justification, action]
- id: admin
  call: "0x4c52ca29388a8a854095fd2beb83191d68dc840b"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", 0]
  is: "0x398e92c827c5fa0f33f171dc8e20570c5cff330e"
  says: the admin role holder
  for: [justification, action]
- id: admin-code
  code: "0x398e92c827c5fa0f33f171dc8e20570c5cff330e"
  is: contract
  says: the admin's account type
  for: [notes]
- id: originator
  call: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x59abfac6520ec36a6556b2a4dd949cc40007459bcd5cd2507f1e5cc77b6bc97e", "0x4c52ca29388a8a854095fd2beb83191d68dc840b"]
  is: true
  says: this controller holds the originator role on its LoanCore
  for: [what, notes]
- id: lc-live
  call: "0x81b2f8fc75bab64a6b144aa6d2faa127b4fa7fd9"
  fn: paused()(bool)
  is: false
  says: its LoanCore is not paused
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

Arcade's v2 loan controller starts a loan when the other party's signed terms check out, recovering the signer with ECDSA and accepting a match before asking the account's own code. A forged lender signature borrows the tokens that lender approved here, even after it migrated.

## Evidence

- [recoverTokenSignature](https://etherscan.io/address/0xaef68c90057886a1d3f590d0cfee0597e4a89f35#code) recovers the signer with ECDSA, accepted before ERC-1271.
- [_initialize](https://etherscan.io/address/0xaef68c90057886a1d3f590d0cfee0597e4a89f35#code) pulls the principal from the lender's allowance to the controller.

## Reviewer notes

### Mechanism

The proxy runs implementation 0xaef68c90. initializeLoan recovers the signer with ECDSA.recover (line 529); _validateCounterparties (line 698) accepts an ECDSA match before isApprovedForContract. _initialize pulls the principal from the lender (line 719). Its LoanCore is unpaused and this controller holds the originator role at the block; its last loan was in 2023 (explorer, a lead). The admin role can upgrade the controller (line 142).

### Checks

- eth_getCode at block 26,641,000: 680 bytes
- EIP-1967 implementation slot at block 26,641,000: 0xaef68c90057886a1d3f590d0cfee0597e4a89f35
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,641,000: no answer
- the verified source of 0xaef68c90057886a1d3f590d0cfee0597e4a89f35 can upgrade: _authorizeUpgrade in OriginationController does not always revert
- Sourcify/Blockscout/Routescan for 0x4c52ca29388a8a854095fd2beb83191d68dc840b: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xaef68c90057886a1d3f590d0cfee0597e4a89f35: verified, name OriginationController
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Not read: the size of lenders' standing allowances to this controller.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
