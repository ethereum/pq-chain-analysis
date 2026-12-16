---
id: xy3-2855b04c-signed-loan-offer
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
  address: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  name: "XY3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9#code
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
action: Deploy a loan contract that asks ERC-1271 before ECDSA, and pause this one.
evidence_level: source
checks:
- id: ecdsa-first
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  line: 30
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: the signature checker accepts an ECDSA recovery before trying ERC-1271, so a migrated lender stays forgeable
  for: [what, evidence-1, justification]
- id: checker
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/utils/SigningUtils.sol
  line: 32
  has: "SignatureChecker.isValidSignatureNow("
  says: offer signatures go through OpenZeppelin SignatureChecker
  for: [what, evidence-1]
- id: lender-sig
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/XY3.sol
  line: 252
  has: "Lender signature is invalid"
  says: borrow requires the lender's signature on the offer
  for: [what, evidence-1]
- id: broker-sig
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/XY3.sol
  line: 256
  has: "Signer signature is invalid"
  says: borrow also requires a broker signature
  for: [what, notes]
- id: broker-role
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/XY3.sol
  line: 229
  has: "hasRole(SIGNER_ROLE, _brokerSignature.signer)"
  says: the broker must hold the signer role
  for: [notes]
- id: pull
  source: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  file: contracts/XY3.sol
  line: 238
  has: "IDelegate(delegate).erc20Transfer(_lender, msg.sender, _loanDetail.borrowAsset, _loanDetail.borrowAmount);"
  says: the principal is moved from the lender's allowance to the borrower
  for: [what, evidence-2]
- id: paused
  call: "0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9"
  fn: paused()(bool)
  is: false
  says: pause state at the block
  for: [what, notes]
- id: copy-paused
  call: "0xc28f7ee92cd6619e8eec6a70923079fbafb86196"
  fn: paused()(bool)
  is: true
  says: the copy with the same code is paused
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

This X2Y2 loan contract starts a loan on a lender's signed offer and an X2Y2 broker's signature, accepting an ECDSA match before the account's own code. Forging both keys borrows the lender's approved tokens, even after it migrated. It is not paused at the block.

## Evidence

- [offerSignatureIsValid](https://etherscan.io/address/0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9#code) uses OpenZeppelin's SignatureChecker, which accepts an ECDSA recovery first, for the lender and the broker.
- [borrow](https://etherscan.io/address/0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9#code) moves the principal from the lender's allowance through the transfer delegate.

## Reviewer notes

### Mechanism

borrow checks the lender's signature (XY3.sol line 252) and a broker signature from a signer-role account (lines 256 and 229), each through SignatureChecker.isValidSignatureNow (SigningUtils.sol line 32), whose OpenZeppelin 4.7.1 code tries ECDSA.tryRecover first (line 30). It then moves the principal from the lender (line 238). The contract is not a proxy; the manager role can pause and unpause. The copy 0xc28f7ee9 runs the same code and is paused.

### Checks

- eth_getCode at block 26,641,000: 15,478 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,641,000: no answer
- Sourcify/Blockscout/Routescan for 0x2855b04c740f39652a8a9fc3fba6d4a1edc64cc9: verified, name XY3
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
