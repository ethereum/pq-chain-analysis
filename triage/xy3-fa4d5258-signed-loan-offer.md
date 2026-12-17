---
id: xy3-fa4d5258-signed-loan-offer
format: 2
title: X2Y2 loan contract starts loans on forgeable ECDSA lender signatures
status: candidate
severity: MEDIUM
justification: Forged lender and broker signatures spend a lender's allowance; the code cannot change, so X2Y2 must redeploy.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  name: "XY3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfa4d5258804d7723eb6a934c11b1bd423bc31623#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a loan contract that asks ERC-1271 before ECDSA, and pause this one.
evidence_level: source
checks:
- id: ecdsa-first
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  line: 30
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: the signature checker accepts an ECDSA recovery before trying ERC-1271, so a migrated lender stays forgeable
  for: [what, evidence-1, justification]
- id: checker
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/utils/SigningUtils.sol
  line: 43
  has: "SignatureChecker.isValidSignatureNow("
  says: offer signatures go through OpenZeppelin SignatureChecker
  for: [what, evidence-1]
- id: lender-sig
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/XY3.sol
  line: 613
  has: "Lender signature is invalid"
  says: borrow requires the lender's signature on the offer
  for: [what, evidence-1]
- id: broker-sig
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/XY3.sol
  line: 631
  has: "Signer signature is invalid"
  says: borrow also requires a broker signature
  for: [what, notes]
- id: broker-role
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/XY3.sol
  line: 493
  has: "hasRole(SIGNER_ROLE, _brokerSignature.signer)"
  says: the broker must hold the signer role
  for: [notes]
- id: pull
  source: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  file: contracts/XY3.sol
  line: 130
  has: "IDelegateV3(addressProvider.getTransferDelegate()).erc20Transfer("
  says: the principal is moved from the lender's allowance to the borrower
  for: [what, evidence-2]
- id: paused
  call: "0xfa4d5258804d7723eb6a934c11b1bd423bc31623"
  fn: paused()(bool)
  is: true
  says: pause state at the block
  for: [what, notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This X2Y2 loan contract starts a loan on a lender's signed offer and an X2Y2 broker's signature, accepting an ECDSA match before the account's own code. Forging both keys borrows the lender's approved tokens, even after it migrated. It is paused; a manager can unpause it.

## Evidence

- [offerSignatureIsValid](https://etherscan.io/address/0xfa4d5258804d7723eb6a934c11b1bd423bc31623#code) uses OpenZeppelin's SignatureChecker, which accepts an ECDSA recovery first, for the lender and the broker.
- [borrow](https://etherscan.io/address/0xfa4d5258804d7723eb6a934c11b1bd423bc31623#code) moves the principal from the lender's allowance through the transfer delegate.

## Reviewer notes

### Mechanism

borrow checks the lender's signature (XY3.sol line 613) and a broker signature from a signer-role account (lines 631 and 493), each through SignatureChecker.isValidSignatureNow (SigningUtils.sol line 43), whose OpenZeppelin 4.7.1 code tries ECDSA.tryRecover first (line 30). It then moves the principal from the lender (line 130). The contract is not a proxy; the manager role can pause and unpause.

### Checks

- eth_getCode at block 26,641,000: 23,961 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,641,000: no answer
- Sourcify/Blockscout/Routescan for 0xfa4d5258804d7723eb6a934c11b1bd423bc31623: verified, name XY3
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
