---
id: gateway-0f545c61-rotate-signer-before-migrating
format: 2
title: Gateway signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The owner can replace signers; a signer that moves to real code first cannot sign an execution until
  replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f545c6178830e249117b5162120378735fdd635'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0x0f545c6178830e249117b5162120378735fdd635#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd21bf21b26969c4556ddbe7099798228b9a8cf46'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace any signer key with setSigners before moving that key's account to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x0f545c6178830e249117b5162120378735fdd635'
  is: contract
  bytes: 12931
  says: 'the address runs its own 12,931 bytes of code: not a proxy and not a delegation'
  for:
  - notes
- id: execute-uses
  source: '0x0f545c6178830e249117b5162120378735fdd635'
  file: contracts/Gateway.sol
  line: 202
  has: _requireValidSigned(ECDSA.toEthSignedMessageHash(keccak256(abi.encode(address(this), block.chainid, txs,
    eventType, eventData))), signature);
  says: execute requires a signed message
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0f545c6178830e249117b5162120378735fdd635'
  file: contracts/Gateway.sol
  line: 450
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: the signature is recovered with the ECDSA library
  for:
  - evidence-1
  - what
- id: compare
  source: '0x0f545c6178830e249117b5162120378735fdd635'
  file: contracts/Gateway.sol
  line: 452
  has: _isValidSigner(recovered)
  says: the recovered address must be in the stored signer set
  for:
  - evidence-1
  - what
- id: role
  source: '0x0f545c6178830e249117b5162120378735fdd635'
  file: contracts/Whitelist.sol
  line: 46
  has: _roles[keccak256(abi.encode(signerAddress, ROLE_SIGNER))] == TRUE;
  says: the signer set is the stored ROLE_SIGNER mapping
  for:
  - what
- id: setter
  source: '0x0f545c6178830e249117b5162120378735fdd635'
  file: contracts/Whitelist.sol
  line: 59
  has: function setSigners(address[] memory signers, bytes32 flag) public onlyOwner {
  says: the owner adds or removes signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0f545c6178830e249117b5162120378735fdd635'
  fn: owner()(address)
  is: '0xd21bf21B26969C4556dDBE7099798228B9a8cf46'
  says: the owner that can replace signers is a live account at the block
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f545c61, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gateway executes a batch only when a signature recovers to an address in its stored signer set:
    execute (Gateway.sol line 202) calls _requireValidSigned (line 449), which recovers with ECDSA.tryRecover (line
    450) and requires _isValidSigner(recovered) (line 452), reading the ROLE_SIGNER entry (Whitelist.sol line 46);
    setSigners (Whitelist.sol line 59, onlyOwner) changes the set. PQ-17, INFORMATIONAL (the row was LOW): a signer
    whose account takes real code cannot authorise an execution until it is replaced, and the owner 0xd21bf2… is
    a live account. The refuter agreed: the role entry is set, a real execute succeeded at block 26,355,461, the
    replay record shows a signer with code reverts, and no ERC-1271 path exists.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers with ECDSA and requires an address in the stored ROLE_SIGNER set (Gateway.sol:450-452, Whitelist.sol:46), which setSigners changes; a real execute succeeded."
  claims: "b160294d1d0ca1b4522c7354116aa393540d71bd6e060ec4b5d32c09a010b4c6"
related: []
---

## What happens

Gateway runs a transfer when a signature from its stored signer set authorises it. It recovers the signer with ECDSA and requires it in that set; the owner can add or remove signers. A signer whose account takes real code can no longer sign an execution; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x0f545c6178830e249117b5162120378735fdd635#code) requires a signature that recovers to an address in the stored signer set.
- [setSigners](https://etherscan.io/address/0x0f545c6178830e249117b5162120378735fdd635#code) adds or removes signers, and the owner at the block is a live account.

## Reviewer notes

### Mechanism

execute (Gateway.sol line 201)  hashes the transaction batch with this address and chain id and calls _requireValidSigned (line 449), which recovers the signer with ECDSA.tryRecover (line 450) and requires the recovered address to pass _isValidSigner (line 452). _isValidSigner reads _roles[keccak256(abi.encode(signerAddress, ROLE_SIGNER))] (Whitelist.sol line 46). setSigners (Whitelist.sol line 59, onlyOwner) writes that role, and the owner at the block is 0xd21bf21B26969C4556dDBE7099798228B9a8cf46.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ECDSA.tryRecover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the recovered address is checked against the stored role and the signer account is never asked.
- Ruled out: A signer no function replaces: setSigners replaces the set, and the owner is a live account.
- Ruled out: A path closed for good: execute has no pause or end flag in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
