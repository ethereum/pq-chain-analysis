---
id: bot-51c72848-rotate-signer-before-migrating
format: 2
title: Market-maker contract stops quoting if its RFQ signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the RFQ signer moves to real code; the role registry can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  name: Bot
  code: verified
  code_url: https://etherscan.io/address/0x51c72848c68a965f66fa7a88855f9f7784502a7f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 67654990
  basis: held
activity: {}
impact: liveness
action: Before 0xa0f1898f moves to real code, revoke its RFQ signer role in registry 0x7ff4ed8a and grant a new
  key.
evidence_level: source
checks:
- id: caller-1inch6
  call: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  fn: _approvedRfqCallers_1CiVF7(address)(bool)
  args:
  - '0x111111125421ca6dc452d289314280a0f8842a65'
  is: true
  says: the 1inch v6 router is an approved RFQ caller
  for:
  - what
- id: caller-bebop
  call: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  fn: _approvedRfqCallers_1CiVF7(address)(bool)
  args:
  - '0xbbbbbbb520d69a9775e85b458c58c648259fad5f'
  is: true
  says: BebopSettlement is an approved RFQ caller
  for:
  - what
- id: caller-permit2
  call: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  fn: _approvedRfqCallers_1CiVF7(address)(bool)
  args:
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: true
  says: Permit2 is an approved RFQ caller
  for:
  - what
- id: ecdsa
  source: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  file: src/Bot.sol
  lines:
  - 694
  - 704
  has: address recovered = ECDSA.recover(hash, signature);
  says: _validateSignature recovers with ECDSA and returns the magic value only if the result is the stored _rfqSigner
  for:
  - evidence-1
  - what
- id: isvalid
  source: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  file: src/Bot.sol
  lines:
  - 689
  - 692
  has: require(_approvedRfqCallers_1CiVF7[msg.sender], "H19"); return _validateSignature(hash, signature);
  says: isValidSignature answers approved RFQ callers while the contract is active, through _validateSignature alone
  for:
  - what
- id: no-1271-alt
  source: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  file: src/Bot.sol
  lines:
  - 694
  - 704
  has: if (recovered == signer) { return 0x1626ba7e; } else { revert("H22"); }
  says: 'there is no other way to pass the check: no ERC-1271 call to a signer contract, no second key'
  for:
  - evidence-1
  - what
- id: registry
  call: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  fn: accessControlRegistry()(address)
  is: '0x7ff4ed8ab94c849b812622eb462682208be06b93'
  says: roles come from registry 0x7ff4ed8a
  for:
  - action
  - justification
- id: revoke
  source: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  file: src/Bot.sol
  lines:
  - 333
  - 337
  has: _rfqSigner = address(0);
  says: revoking the RFQ signer role clears the signer, after which a new one can be granted
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  fn: _rfqSigner()(address)
  is: '0xa0f1898fb62aee04f9aa1aa5866bc48e6b4cb1d8'
  says: the stored RFQ signer is 0xa0f1…b1d8
  for:
  - action
  - what
- id: signer-code
  code: '0xa0f1898fb62aee04f9aa1aa5866bc48e6b4cb1d8'
  is: empty
  says: the signer is an account with no code
  for:
  - what
- id: signer-set
  source: '0x51c72848c68a965f66fa7a88855f9f7784502a7f'
  file: src/Bot.sol
  lines:
  - 294
  - 297
  has: require(_rfqSigner == address(0), "H20"); _rfqSigner = account;
  says: the signer is set only by the access-control registry, one at a time
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Market-maker contract stops quoting if its RFQ signer key takes real code. This contract approves
    Bebop, Permit2 and 1inch orders only when an ECDSA signature recovers to its RFQ signer, 0xa0f1898f…. If that
    key''s account takes real code, every order is refused until the registry grants the role to a new key. Before
    0xa0f1898f moves to real code, revoke its RFQ signer role in registry 0x7ff4ed8a and grant a new INFORMATIONAL
    PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This contract approves Bebop, Permit2 and 1inch orders only when an ECDSA signature recovers to its RFQ signer, 0xa0f1898f…. If that key's account takes real code, every order is refused until the registry grants the role to a new key.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x51c72848c68a965f66fa7a88855f9f7784502a7f#code) returns the ERC-1271 value only when ECDSA recovers the stored RFQ signer.

## Reviewer notes

### Mechanism

isValidSignature (Bot.sol 689-692) requires an approved caller and calls _validateSignature (694-704), which recovers with ECDSA and requires the result to equal _rfqSigner. _rfqSigner is set and cleared only through role callbacks from the access-control registry (294-297, 333-337).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: none (694-704).
- Ruled out: a lock of funds: transfers to approved recipients need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass's probed call was the stored signer's own address misread as a 4-byte selector, not a real function; the actual replacing path (registry role revoke/grant, already in this card's action) is gated to the access-control registry. Holds.
