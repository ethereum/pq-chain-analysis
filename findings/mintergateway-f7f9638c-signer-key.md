---
id: mintergateway-f7f9638c-signer-key
format: 2
title: "M^0's minter gateway accepts forgeable validator signatures"
status: confirmed
severity: MEDIUM
justification: "Forged keys mint unbacked tokens; validators can be contracts, so governance can approve post-quantum ones."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e"
  name: "MinterGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e#code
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
action: "Approve only validators whose contracts check a post-quantum signature (ERC-1271)."
evidence_level: source
checks:
- id: "approved"
  source: "0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e"
  file: "lib/protocol/src/MinterGateway.sol"
  line: 1163
  has: "if (!isValidatorApproved(validator_)) return false;"
  says: "a signature counts only from a validator approved in the registrar"
  for: [evidence-1, what, justification, action, notes]
- id: "threshold"
  source: "0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e"
  file: "lib/protocol/src/MinterGateway.sol"
  lines: [1123, 1125]
  has: "if (validCount_ < requiredThreshold_) revert NotEnoughValidSignatures(validCount_, requiredThreshold_);"
  says: "the update reverts when fewer valid signatures than the threshold are given"
  for: [what, justification, action, notes]
- id: "thr-val"
  call: "0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e"
  fn: "updateCollateralValidatorThreshold()(uint256)"
  is: "1"
  says: "one valid validator signature is needed at the block"
  for: [what, justification, action, notes]
- id: "val1"
  call: "0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e"
  fn: "isValidatorApproved(address)(bool)"
  args: ["0xee4d4938296e3bd4cd166b9b35ee1b8fed2f93c1"]
  is: "true"
  says: "the validator recovered in recent updates is approved"
  for: [what, notes]
- id: "val2"
  call: "0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e"
  fn: "isValidatorApproved(address)(bool)"
  args: ["0xef1d05e206af8103619df7cb576068e11fd07270"]
  is: "true"
  says: "a second validator seen in earlier updates is approved"
  for: [what, notes]
- id: "is1271"
  source: "0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e"
  file: "lib/protocol/lib/common/src/libs/SignatureChecker.sol"
  lines: [44, 45]
  has: "isValidERC1271Signature("
  says: "a signature also counts when the signer contract itself accepts it"
  for: [evidence-1, justification, action, notes]
- id: "val-now"
  call: "0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e"
  fn: "isValidatorApproved(address)(bool)"
  args: ["0xee4d4938296e3bd4cd166b9b35ee1b8fed2f93c1"]
  is: true
  says: "0xee4d is an approved validator"
  for: [evidence-2, notes]
- id: "val-eoa"
  code: "0xee4d4938296e3bd4cd166b9b35ee1b8fed2f93c1"
  is: "empty"
  says: "that validator is a plain account"
  for: [evidence-2, what, notes]
- id: "thr-now"
  call: "0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e"
  fn: "updateCollateralValidatorThreshold()(uint256)"
  is: 1
  says: "one signature is enough"
  for: [evidence-2, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: m^0's minter gateway accepts forgeable validator signatures."
  claims: "65f7bb9a604b7b87318c516a718151a3aa8fc3987e5e80f0cf9bd95cc3566dd5"
related:
- mintergateway-f7f9638c-rotate-signer-before-migrating
---

## What happens

Minters of M^0's token post collateral here with a signature from one approved validator, and mint against it. Two approved validators sign with ECDSA. A quantum attacker who derives one validator's key and a minter's can report collateral that doesn't exist and mint.

## Evidence

- [_verifyValidatorSignature](https://etherscan.io/address/0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e#code) needs an approved validator and a valid ECDSA or ERC-1271 signature.
- One valid signature is enough at this block, and [this validator](https://etherscan.io/address/0xee4d4938296e3bd4cd166b9b35ee1b8fed2f93c1), a plain account, is approved.

## Reviewer notes

### Mechanism

updateCollateral (MinterGateway.sol 177) takes an active minter as caller and counts signatures of validators the TTG registrar approves (1163); one is needed at the block. SignatureChecker accepts an ECDSA recovery or the validator's own isValidSignature. A contract has no key to derive, so once governance approves only contract validators and minters that check post-quantum signatures, the check holds without new code here. Minting follows after a delay in which validators can cancel or freeze. The signed path is live: one validator is approved and threshold is 1; updateCollateral takes an active minter. Rated MEDIUM (exposure rubric, step 3): a governance vote on the approved list.

### Checks

- eth_getCode at block 26,700,000: 21,140 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e: verified, name MinterGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a stranger minting with a validator's signature: the caller must be an active minter.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
