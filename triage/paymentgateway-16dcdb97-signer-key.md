---
id: paymentgateway-16dcdb97-signer-key
format: 2
title: "Payment gateway with no validator set yet"
status: candidate
severity: LOW
justification: "No validator is listed, so no withdrawal passes; the owner can list one, whose ECDSA key would then decide."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  name: "PaymentGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x16dcdb978e0c466d617af028be814be6528be4dc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Don't add a validator here; use a gateway that checks a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  file: "contracts/contractsv0.8/PaymentGateway.sol"
  lines: [40, 41]
  has: "require(validators.contains(_validator), \"PaymentGateway: !verify\");"
  says: "the signature is recovered with ECDSA and the signer must be in the validator set"
  for:
  - evidence-1
  - what
- id: "withdraw"
  source: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  file: "contracts/contractsv0.8/PaymentGateway.sol"
  lines: [102, 124]
  has: "IRefundGateway(refundAddress).transfer(_token, _to, _amount);"
  says: "a signed withdraw calls transfer on the refund contract"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  file: "contracts/contractsv0.8/PaymentGateway.sol"
  line: 164
  has: "function updateValidators(address[] memory _validators, bool _action) external onlyOwner {"
  says: "the owner adds or removes validators"
  for:
  - evidence-2
- id: "empty"
  call: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  fn: "validator()(address[])"
  is: []
  says: "the validator set is empty at the block"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "owner"
  call: "0x16dcdb978e0c466d617af028be814be6528be4dc"
  fn: "owner()(address)"
  is: "0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e"
  says: "the owner who can change the validator set"
  for:
  - evidence-2
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- paymentgateway-16dcdb97-rotate-signer-before-migrating
---

## What happens

This gateway pays withdrawals from a refund contract when a listed validator has signed them with ECDSA. The list is empty at the block. Once the owner adds a validator, a quantum attacker who derives its key can withdraw what the refund contract holds.

## Evidence

- [withdraw](https://etherscan.io/address/0x16dcdb978e0c466d617af028be814be6528be4dc#code) recovers the signature with ECDSA and requires the signer to be in the validator set.
- [updateValidators](https://etherscan.io/address/0x16dcdb978e0c466d617af028be814be6528be4dc#code) lets the owner add or remove validators; the set is empty.

## Reviewer notes

### Mechanism

withdraw (lines 122-124) runs the checkSigner modifier (lines 38-43): it hashes the recipient, the caller, this contract, the amount and the caller's nonce, recovers the signer with OpenZeppelin ECDSA and requires validators.contains(signer). It then calls transfer on the refund contract at refundAddress (lines 102-105), which pays out. updateValidators (lines 164-166, onlyOwner) adds or removes validators. At the block the validator set is empty, so every withdrawal reverts with PaymentGateway: !verify; the owner is an account without code that has sent 49 transactions, so it can add validators and reopen the path. The contract is not paused. Rated LOW (exposure rubric): no key can sign at the block, and one known operator decides whether one can.

### Checks

- eth_getCode at block 26,700,000: 8,176 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x6fe0cca7cafabaa52b49e8c9591bbd234aea4a3e
- Sourcify for 0x16dcdb978e0c466d617af028be814be6528be4dc: verified, name PaymentGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
