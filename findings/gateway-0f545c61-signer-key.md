---
id: gateway-0f545c61-signer-key
format: 2
title: "Payment gateway runs any call one listed ECDSA key signs"
status: confirmed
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
- id: "signers-added"
  logs: "0x0f545c6178830e249117b5162120378735fdd635"
  topic: "0x8f274dd93892c16bd176917df3ac9c96c46485a816e07abb0a330c8a694e85a7"
  from: 18009552
  to: 18009552
  count: 2
  says: "the deployment added two signers"
  for:
  - notes
- id: "signer-1"
  call: "0x0f545c6178830e249117b5162120378735fdd635"
  fn: "_roles(bytes32)(bytes32)"
  args: ["0x803b15041f1ceb9e4b80c0226a7b2d726240a0a439e51edc51fa39fcc3ec7326"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x0e83e300 still holds the signer role at the block"
  for:
  - notes
  - evidence-1
- id: "signer-2"
  call: "0x0f545c6178830e249117b5162120378735fdd635"
  fn: "_roles(bytes32)(bytes32)"
  args: ["0x42f2efe96760fc1a4f8a4a3af305c36fad7003a0b4c5a7e165a4bed952c11b81"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0xebb30963 still holds the signer role at the block"
  for:
  - notes
  - evidence-1
- id: "signer-1-code"
  code: "0x0e83e300eddd24ef90b994e1198c6a1f199c3f6d"
  is: "empty"
  says: "the first signer is a key account"
  for:
  - notes
- id: "signer-2-code"
  code: "0xebb3096348a4845577cd9bfa9e0898e8f685c7a4"
  is: "empty"
  says: "the second signer is a key account"
  for:
  - notes
- id: "owner-key"
  code: "0xd21bf21b26969c4556ddbe7099798228b9a8cf46"
  is: "empty"
  says: "the owner is a key account"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute needs a signer-role key through tryRecover (Gateway.sol 449-452); the two codeless signers added at deployment still hold the role; no pause"
  claims: "3b860e7ffd7ac52fa9e6f22750466f29739802d36e3d130d554a94c7275cfc05"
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

execute (Gateway.sol line 201)  hashes the transaction batch with this address and chain id and calls _requireValidSigned (line 449), which recovers the signer with ECDSA.tryRecover (line 450) and requires the recovered address to pass _isValidSigner (line 452). _isValidSigner reads _roles[keccak256(abi.encode(signerAddress, ROLE_SIGNER))] (Whitelist.sol line 46). Rated MEDIUM (exposure rubric, step 3): the owner can empty the signer list, and a new gateway replaces this one. The path is live at the block: execute has no pause, and both signers added at deployment, keys without code, still hold the role. The owner, a key account, removes signers with setSigners.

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

- 2026-12-24: confirmed by a second reader: the signer roles and the owner read at the block; MEDIUM kept (exposure rubric, step 3: the owner empties the signer list or a new gateway replaces this one).