---
id: gateway-0f545c61-signer-key
format: 2
title: "Payment gateway runs any call one listed ECDSA key signs"
status: candidate
severity: MEDIUM
justification: "A forged signer key spends what users approved to it; the owner can remove signers but not change the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0f545c6178830e249117b5162120378735fdd635"
  name: "Gateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0f545c6178830e249117b5162120378735fdd635#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd21bf21b26969c4556ddbe7099798228b9a8cf46"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Tell users to cancel approvals, and move to a gateway that calls only listed contracts."
evidence_level: source
checks:
- id: "execute-uses"
  source: "0x0f545c6178830e249117b5162120378735fdd635"
  file: "contracts/Gateway.sol"
  line: 202
  has: "_requireValidSigned(ECDSA.toEthSignedMessageHash(keccak256(abi.encode(address(this), block.chainid, txs, eventType, eventData))), signature);"
  says: "execute requires a signed message"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x0f545c6178830e249117b5162120378735fdd635"
  file: "contracts/Gateway.sol"
  line: 450
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: "the signature is recovered with the ECDSA library"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x0f545c6178830e249117b5162120378735fdd635"
  file: "contracts/Gateway.sol"
  line: 452
  has: "_isValidSigner(recovered)"
  says: "the recovered address must be in the stored signer set"
  for:
  - evidence-1
- id: "setter"
  source: "0x0f545c6178830e249117b5162120378735fdd635"
  file: "contracts/Whitelist.sol"
  line: 59
  has: "function setSigners(address[] memory signers, bytes32 flag) public onlyOwner {"
  says: "the owner adds or removes signers"
  for:
  - evidence-2
  - justification
  - action
- id: "owner"
  call: "0x0f545c6178830e249117b5162120378735fdd635"
  fn: "owner()(address)"
  is: "0xd21bf21B26969C4556dDBE7099798228B9a8cf46"
  says: "the owner that can replace signers is a live account at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "anycall"
  source: "0x0f545c6178830e249117b5162120378735fdd635"
  file: "contracts/Gateway.sol"
  lines: [205, 223]
  has: "to.functionCall("
  says: "execute runs every call in the signed batch"
  for:
  - evidence-3
  - what
  - notes
- id: "pulls"
  source: "0x0f545c6178830e249117b5162120378735fdd635"
  file: "contracts/Gateway.sol"
  line: 315
  has: "tokenFrom.safeTransferFrom(msg.sender"
  says: "an order takes tokens the user approved to the gateway"
  for:
  - evidence-3
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- gateway-0f545c61-rotate-signer-before-migrating
---

## What happens

This gateway pays an order with a user's tokens, and it runs any calls that a listed key has signed with ECDSA. A quantum attacker who derives that key can make it call a token and take what users still approve to it.

## Evidence

- [execute](https://etherscan.io/address/0x0f545c6178830e249117b5162120378735fdd635#code) requires a signature that recovers to an address in the stored signer set.
- [setSigners](https://etherscan.io/address/0x0f545c6178830e249117b5162120378735fdd635#code) adds or removes signers, and the owner at the block is a live account.
- [execute](https://etherscan.io/address/0x0f545c6178830e249117b5162120378735fdd635#code) runs each signed call, whatever its target, and orders pull tokens that users approved.

## Reviewer notes

### Mechanism

execute (Gateway.sol line 201)  hashes the transaction batch with this address and chain id and calls _requireValidSigned (line 449), which recovers the signer with ECDSA.tryRecover (line 450) and requires the recovered address to pass _isValidSigner (line 452). _isValidSigner reads _roles[keccak256(abi.encode(signerAddress, ROLE_SIGNER))] (Whitelist.sol line 46). Rated MEDIUM (exposure rubric, step 3): the owner can empty the signer list, and a new gateway replaces this one.

### Checks

- eth_getCode at block 26,700,000: 12,931 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xd21bf21b26969c4556ddbe7099798228b9a8cf46
- Sourcify for 0x0f545c6178830e249117b5162120378735fdd635: verified, name Gateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
