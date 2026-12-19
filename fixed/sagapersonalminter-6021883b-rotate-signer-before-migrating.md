---
id: sagapersonalminter-6021883b-rotate-signer-before-migrating
format: 2
title: Signed mint verifier key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed mint path trusts one stored address, and an owner-guarded function replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  name: SagaPersonalMinter
  code: verified
  code_url: https://etherscan.io/address/0x6021883b8bdbeb7ed9cb0016502540a9969a296e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x28558ba4343feb2709ed7a9531b72402a7794d8d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: executed
checks:
- id: name
  source: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  file: contracts/minters/SagaPersonalMinter.sol
  line: 12
  has: contract SagaPersonalMinter is
  says: the contract declaration line names SagaPersonalMinter
  for:
  - name
  - what
- id: mint-head
  source: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  file: contracts/minters/SagaPersonalMinter.sol
  line: 93
  has: function mint(SignedMint[] memory signedMints) public payable
  says: the header of the mint function
  for:
  - evidence-1
- id: mint-verify
  source: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  file: contracts/minters/SagaPersonalMinter.sol
  line: 97
  has: verifyPersonalMint(verifier, signedMints[i])
  says: mint checks each signed request against the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  file: contracts/mixin/MixinSignature.sol
  line: 26
  has: return ecrecover(messageHash, v, r, s) == _address;
  says: the signature check compares the ecrecover result with the address given
  for:
  - evidence-1
  - what
- id: verifier-decl
  source: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  file: contracts/minters/SagaPersonalMinter.sol
  line: 27
  has: address public verifier;
  says: the verifier is a stored address
  for:
  - justification
- id: set-verifier
  source: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  file: contracts/minters/SagaPersonalMinter.sol
  lines:
  - 75
  - 77
  has: function setVerifier(address _verifier) external onlyOwner()
  says: setVerifier is guarded by onlyOwner
  for:
  - evidence-2
  - justification
- id: verifier
  call: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  fn: verifier()(address)
  is: '0xf3087c9c2bdabb111b8865ae5efd38511eed7556'
  says: the stored verifier at the block
  for:
  - what
- id: verifier-code
  code: '0xf3087c9c2bdabb111b8865ae5efd38511eed7556'
  is: empty
  says: the verifier account has no code
  for:
  - what
- id: verifier-nonce
  nonce: '0xf3087c9c2bdabb111b8865ae5efd38511eed7556'
  is: 0
  says: the verifier account has sent no transaction
  for:
  - what
- id: owner
  call: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  fn: owner()(address)
  is: '0x28558ba4343feb2709ed7a9531b72402a7794d8d'
  says: the owner read at the block
  for:
  - notes
- id: guard
  call: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  fn: setVerifier(address)
  args:
  - '0xf3087c9c2bdabb111b8865ae5efd38511eed7556'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a call from another account to setVerifier reverts with the owner message
  for:
  - evidence-2
  - justification
- id: unsigned
  call: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  data: '0x56500c940000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004137f7d76b799a599b358a02276d60ca0d6874e44a4cb11e5539d4e53a3036300759ed057bfb12fde69a95b292e7ea5fe85617a7cb150ca3e517ebeb0edf6a6abb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: invalid signature
  says: 'a mint request signed by a test key reverts: invalid signature'
  for:
  - what
- id: signed
  call: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  data: '0x56500c940000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004137f7d76b799a599b358a02276d60ca0d6874e44a4cb11e5539d4e53a3036300759ed057bfb12fde69a95b292e7ea5fe85617a7cb150ca3e517ebeb0edf6a6abb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x6021883b8bdbeb7ed9cb0016502540a9969a296e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000613b3939db4d03fb5229234b582e8a4fa3dc6d74'
  reverts_with: not an approved creator of id
  says: 'the same request, with the verifier slot pointed at the test key, passes the signature check and reverts:
    not an approved creator of id'
  for:
  - what
- id: paused
  call: '0x6021883b8bdbeb7ed9cb0016502540a9969a296e'
  fn: paused()(bool)
  is: false
  says: paused reads false at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x6021883b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed mint path trusts one stored address, and an owner-guarded function
    replaces it. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint-verify/ecdsa (SagaPersonalMinter.sol:97, MixinSignature.sol:26) back the ecrecover-to-verifier claim; verifier code empty, nonce 0, setVerifier onlyOwner, paused false all read."
  claims: "7b5834edf267c44f10c02d056849db1f3564fc281f0f8b997f4587126c01a654"
related: []
---

## What happens

SagaPersonalMinter mints when a signature recovers by ECDSA to the stored verifier, an address with no code that has sent no transaction. A mint signed by a test key, with the verifier slot pointed at that key, reverts: not an approved creator of id.

## Evidence

- [mint](https://etherscan.io/address/0x6021883b8bdbeb7ed9cb0016502540a9969a296e#code) checks each signed request against the stored verifier with ecrecover.
- [setVerifier](https://etherscan.io/address/0x6021883b8bdbeb7ed9cb0016502540a9969a296e#code) is guarded by onlyOwner; another caller gets the owner revert, and paused reads false.

## Reviewer notes

### Mechanism

Check mint-verify: mint passes the stored verifier to the signature check for each request; check ecdsa compares the ecrecover result with it. Checks unsigned and signed differ in one variable, the verifier slot: the signature check passes and the call reaches a revert, not an approved creator of id. Check owner reads the owner; setVerifier is owner-guarded (set-verifier, guard).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Whether the owner, an account with code, can call setVerifier is not read here.
- Ruled out: The token's creator approval for this minter is not read here beyond the revert in check signed.

### Questions

- Can the owner (an account with code) reach setVerifier? Not read; so no action is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
