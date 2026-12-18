---
id: factory-2e1ea208-fixed-signer
format: 2
title: Token launches with airdrops stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer moves its account to real code; launches without an airdrop keep
  working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865'
  name: Factory
  project: droppad
  code: verified
  code_url: https://etherscan.io/address/0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865#code
  copies: 1
  admin: '0x9a84b1be1e48cbdd17e4a0fe5cc97b3aec186f28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a new factory with another signer before moving the signer's account to real code; it cannot be replaced
  here.
evidence_level: source
checks:
- id: recover
  source: '0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865'
  file: project/contracts/Factory.sol
  line: 630
  has: if (ECDSA.recover(digest, merkleSignature) != merkleSigner) revert InvalidMerkleSignature();
  says: an airdrop launch reverts unless the ECDSA-recovered address equals merkleSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865'
  file: project/contracts/Factory.sol
  line: 82
  has: address public immutable merkleSigner;
  says: the signer is an immutable, fixed in the code at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865'
  file: project/contracts/Factory.sol
  line: 100
  has: merkleSigner = _merkleSigner;
  says: the constructor is the only place the signer is set
  for:
  - action
  - evidence-1
  - what
- id: noairdrop
  source: '0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865'
  file: project/contracts/Factory.sol
  lines:
  - 611
  - 615
  has: if (airdropAllocation == 0) {
  says: a launch without an airdrop returns before any signature check
  for:
  - justification
  - what
- id: team
  source: '0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865'
  file: project/contracts/Factory.sol
  line: 10
  has: https://droppad.fun
  says: the verified source names DropPad
  for:
  - project
  - what
- id: signer
  call: '0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865'
  fn: merkleSigner()(address)
  is: '0x9a84b1be1e48cbdd17e4a0fe5cc97b3aec186f28'
  says: the fixed signer at the block
  for:
  - action
  - evidence-2
- id: owner
  call: '0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865'
  fn: owner()(address)
  is: '0x9a84b1be1e48cbdd17e4a0fe5cc97b3aec186f28'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-2
- id: signercode
  code: '0x9a84b1be1e48cbdd17e4a0fe5cc97b3aec186f28'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: enabled
  call: '0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865'
  fn: createTokenEnabled()(bool)
  is: true
  says: launches are enabled at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-2e1ea208, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DropPad factory: only launches that reserve an airdrop need a signature from the immutable merkleSigner
    (Factory.sol 82, 100, 630); launches without one skip it. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks only
    if the signer (also the owner, no code) moves to real code. Team name droppad from the verified source banner,
    with a source check for project. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: airdrop launches require ECDSA recovery to immutable merkleSigner (Factory.sol 82, 100, 630); no-airdrop launches skip it; team named in source"
  claims: "2431f3db6c2a8aaa1cc521babd78622fa1031d0b77ebf5cf50fbcb56e4129081"
related: []
---

## What happens

This DropPad factory launches tokens; a launch that reserves an airdrop needs an ECDSA signature from a signer fixed at deployment. If that signer's account takes real code, airdrop launches stop for good; an EIP-7702 delegation keeps working, and launches without an airdrop are unaffected.

## Evidence

- The [verified source](https://etherscan.io/address/0x2e1ea208d47152bbb5bd1b4d2e2ac1c2dbe7c865#code) requires the recovered address to equal merkleSigner, an immutable set in the constructor.
- The [signer](https://etherscan.io/address/0x9a84b1be1e48cbdd17e4a0fe5cc97b3aec186f28) is also the owner and has no code; launches are enabled.

## Reviewer notes

### Mechanism

Both createToken overloads call _createToken, which reverts unless createTokenEnabled, then _validateAirdropAuthorization (lines 602-631). With airdropAllocation 0 it requires a zero root and an empty signature and returns without recovering (lines 611-615). With an airdrop it builds an eth_sign digest of factory, chain, msg.sender, name, symbol, metadata, salt, root and allocation, and requires ECDSA.recover(digest, sig) == merkleSigner (line 630). merkleSigner is an immutable set once in the constructor (lines 82, 100); no function writes it and the contract is not a proxy. At block 26,438,999 merkleSigner and owner are the same address, an account with no code and nonce 10; createTokenEnabled is true and tokenCount is 3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: the check uses OpenZeppelin ECDSA.recover only (line 630) and there is no other branch.
- Ruled out: a direct call by the signer doing the same act: the airdrop launch requires the signature whatever the caller, so this is not a signed shortcut.
- Ruled out: signatures in deployed tokens: Token.claimAirdrop checks a Merkle proof, not a signature.
- Ruled out: path closed: createTokenEnabled is true at the block and the owner can toggle it.
- Ruled out: a failure with nobody migrating: the recovery goes through Solidity ecrecover with all gas forwarded; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
