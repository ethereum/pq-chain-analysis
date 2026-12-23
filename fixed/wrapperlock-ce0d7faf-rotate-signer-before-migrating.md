---
id: wrapperlock-ce0d7faf-rotate-signer-before-migrating
format: 2
title: OMG wrapper signers must add a replacement key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed early withdrawals stop counting for a signer whose account takes real code; a signer can add
  another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce0d7faf97604dcdb5b775b57198c0719c119f71'
  name: WrapperLock
  label: 'deployed by Bitfinex: Deployer 6'
  code: verified
  code_url: https://etherscan.io/address/0xce0d7faf97604dcdb5b775b57198c0719c119f71#code
  copies: 24
  family: 87aa1458a6a9ae6fc2e883dde32c2b4a
  upgradeable: 'no'
  admin: '0x14d06788090769f669427b6aea1c0240d2321f34'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have a signer add a replacement key with addSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xce0d7faf97604dcdb5b775b57198c0719c119f71'
  file: WrapperLock.sol
  lines:
  - 435
  - 441
  has: return isSigner[ecrecover(
  says: the signature is recovered with ecrecover and the address must be a stored signer; nothing asks a contract
    through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xce0d7faf97604dcdb5b775b57198c0719c119f71'
  file: WrapperLock.sol
  lines:
  - 377
  - 380
  has: require(isValidSignature(keccak256(msg.sender, address(this), signatureValidUntilBlock), v, r, s));
  says: while the deposit is locked, withdraw requires a valid signer signature
  for:
  - justification
  - what
- id: addsigner
  source: '0xce0d7faf97604dcdb5b775b57198c0719c119f71'
  file: WrapperLock.sol
  lines:
  - 443
  - 446
  has: function addSigner(address _newSigner) public {
  says: any stored signer adds a new signer key
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xce0d7faf97604dcdb5b775b57198c0719c119f71'
  fn: totalSupply()(uint256)
  is: '0'
  says: no deposits at the block
  for:
  - what
- id: omg
  call: '0xd26114cd6ee289accf82350c8d8487fedb8a0c07'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce0d7faf97604dcdb5b775b57198c0719c119f71'
  is: '0'
  says: the contract holds no OMG at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce0d7faf, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wrapper lock: withdrawals while a deposit is locked need an ECDSA signature from a stored signer,
    no ERC-1271; addSigner only adds keys (nothing removes one); idle (totalSupply 0, no OMG held), stated; whose
    unestablished. INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: locked withdraw needs isValidSignature (WrapperLock.sol 377-380), which uses raw ecrecover + isSigner (435-441); addSigner by any signer (443-446); zero supply and OMG."
  claims: "a55ae6ddd4d2d3ba9ce7b1bf7a891fb3bfc62141f3c60d3d120e561a60539dea"
related: []
---

## What happens

Users deposit OMG here and lock it for a time. While it is locked, a withdrawal needs a signature from a stored signer, checked with ECDSA only. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The contract holds no OMG and has no deposits at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xce0d7faf97604dcdb5b775b57198c0719c119f71#code) recovers the signature with ecrecover and accepts only an address stored in isSigner.
- [addSigner](https://etherscan.io/address/0xce0d7faf97604dcdb5b775b57198c0719c119f71#code) lets any stored signer add a new signer key.

## Reviewer notes

### Mechanism

withdraw (lines 365-386) needs a valid signature from a signer only while now <= depositLock[msg.sender]; after the lock ends it needs none. The signature is checked by isValidSignature (lines 425-441): ecrecover, then isSigner[recovered]; there is no ERC-1271 path. isSigner is set for the deployer in the constructor and grows only through addSigner (lines 443-446), callable by any stored signer; no function removes a signer. The owner (the contract's admin per the facts) is itself a stored signer at the block and its account holds an EIP-7702 delegation, which EIP-8151 still recovers. Other stored signers cannot be listed without event logs.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: isValidSignature has none (lines 425-441).
- Ruled out: a loss of funds: totalSupply is 0 and the contract holds no OMG at the block, so no deposit waits on a signature; a signed withdrawal is only needed while a deposit is locked, and an unlocked deposit withdraws without one.
- Ruled out: a direct-call alternative to the signature (PQ-19): withdraw has none while a deposit is locked.
- Ruled out: other stored signers: isSigner is a mapping with no list; they are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
