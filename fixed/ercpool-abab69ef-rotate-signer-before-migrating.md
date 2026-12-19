---
id: ercpool-abab69ef-rotate-signer-before-migrating
format: 2
title: Pool stops provisioning swaps if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner Safe can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabab69ef6bce7f57db741680adadc3827a6325eb'
  name: ERCPool
  project: archethic
  code: verified
  code_url: https://etherscan.io/address/0xe36bd669b799292ea7cc79db787a611ab5fcc170#code
  proxy_of: '0xe36bd669b799292ea7cc79db787a611ab5fcc170'
  copies: 3
  family: c3040dbb957f3b0a5f6163426f3fe8ee
  upgradeable: 'yes'
  admin: '0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the pool signer with setArchethicPoolSigner before that account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xe36bd669b799292ea7cc79db787a611ab5fcc170'
  file: contracts/Pool/PoolBase.sol
  line: 203
  has: address signer = ECDSA.recover(signedMessageHash, _v, _r, _s);
  says: provisionHTLC recovers the signer from the ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xe36bd669b799292ea7cc79db787a611ab5fcc170'
  file: contracts/Pool/PoolBase.sol
  lines:
  - 203
  - 206
  has: address signer = ECDSA.recover(signedMessageHash, _v, _r, _s); if (signer != archethicPoolSigner) { revert
    InvalidSignature(); }
  says: the recovered signer must equal the stored archethicPoolSigner or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0xe36bd669b799292ea7cc79db787a611ab5fcc170'
  file: contracts/Pool/PoolBase.sol
  line: 26
  has: address public archethicPoolSigner;
  says: the trusted signer is stored in the pool's storage
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe36bd669b799292ea7cc79db787a611ab5fcc170'
  file: contracts/Pool/PoolBase.sol
  lines:
  - 123
  - 130
  has: function setArchethicPoolSigner(address _archPoolSigner) virtual external { _checkOwner();
  says: only the owner can replace the stored signer with setArchethicPoolSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0xe36bd669b799292ea7cc79db787a611ab5fcc170'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: the recovery calls the ecrecover precompile and treats empty output as failure
  for:
  - what
- id: owner
  call: '0xabab69ef6bce7f57db741680adadc3827a6325eb'
  fn: owner()(address)
  is: '0xEcA37F68c9ca7964fC0b3A7aB4f0D6e964f8FD68'
  says: the owner that can replace the signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68'
  is: contract
  bytes: 171
  says: the owner account is a contract, not an EOA
  for:
  - evidence-2
- id: safe-master
  call: '0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68'
  fn: masterCopy()(address)
  is: '0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552'
  says: the owner is a Gnosis Safe proxy pointing at the Safe singleton
  for:
  - evidence-2
- id: safe-threshold
  call: '0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe requires 2 owners to execute
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-owners
  call: '0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68'
  fn: getOwners()(address[])
  is:
  - '0xA49589fc586B8711d19e40378BD57a68F2719492'
  - '0xaCb809390fCCe8c48BC48b8A22fbB925fa5fc46f'
  - '0x2E5c433b13011bed4F65eA608F0323ae3A379953'
  says: the owner Safe has three owners
  for:
  - evidence-2
  - what
- id: safe-nonce
  call: '0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68'
  fn: nonce()(uint256)
  is: 23
  says: the owner Safe has executed 23 transactions
  for:
  - evidence-2
- id: unlocked
  call: '0xabab69ef6bce7f57db741680adadc3827a6325eb'
  fn: locked()(bool)
  is: false
  says: the pool is unlocked at the block, so provisionHTLC is open
  for:
  - evidence-3
  - what
- id: signer
  call: '0xabab69ef6bce7f57db741680adadc3827a6325eb'
  fn: archethicPoolSigner()(address)
  is: '0xF12BF6064165c24Df79f268b7bE7dc3213970dF4'
  says: the stored pool signer at the block
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0xf12bf6064165c24df79f268b7be7dc3213970df4'
  is: empty
  says: the stored signer account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xf12bf6064165c24df79f268b7be7dc3213970df4'
  is: 0
  says: the stored signer account has never sent a transaction
  for:
  - evidence-3
  - what
- id: token
  call: '0xabab69ef6bce7f57db741680adadc3827a6325eb'
  fn: token()(address)
  is: '0x3231Cb76718CDeF2155FC47b5286d82e6eDA273f'
  says: the pool's asset token at the block
  for:
  - evidence-3
  - what
- id: token-symbol
  call: '0x3231cb76718cdef2155fc47b5286d82e6eda273f'
  fn: symbol()(string)
  is: EURe
  says: the pool's token is EURe
  for:
  - evidence-3
  - what
- id: token-balance
  call: '0x3231cb76718cdef2155fc47b5286d82e6eda273f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xabab69ef6bce7f57db741680adadc3827a6325eb'
  is: 100000000000000000
  says: the pool holds 0.1 EURe at the block
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xe36bd669b799292ea7cc79db787a611ab5fcc170'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is absent from the implementation
  for:
  - notes
- id: no-1271-legacy
  selector: '0xe36bd669b799292ea7cc79db787a611ab5fcc170'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector 0x20c13b0b is absent from the implementation
  for:
  - notes
- id: team
  source: '0xe36bd669b799292ea7cc79db787a611ab5fcc170'
  file: contracts/Pool/ERCPool.sol
  line: 14
  has: '@author Archethic Foundation'
  says: the verified source names Archethic Foundation as the author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-abab69ef, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): provisionHTLC requires an ECDSA signature recovered
    to the stored signer, so it reverts once that account takes real code until the owner replaces the key with
    setArchethicPoolSigner (onlyOwner). At block 26,438,999 the signer has no code and nonce 0, the pool is unlocked
    and holds 0.1 unpriced EURe (value.usd 0, whose empty), and the owner is a live 2-of-3 Gnosis Safe 1.3.0 (nonce
    23). Fix: replace the signer before that account takes real code. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: provisionHTLC recovers with ECDSA and compares to stored archethicPoolSigner; setArchethicPoolSigner onlyOwner on a live 2-of-3 Safe; signer code-less, no ERC-1271, pool holds 0.1 unpriced EURe"
  claims: "5e3a26e8e128bb83d6bb9d444bc8433ac00de3c0aa4327c6af64a77a96d19f97"
related: []
---

## What happens

The pool's provisionHTLC needs an ECDSA signature recovering to its stored signer. It is unlocked, holds 0.1 EURe, and the signer has no code or transactions. If the signer takes real code, recovery fails and provisionHTLC reverts until the owner replaces it; an EIP-7702 delegation works.

## Evidence

- The [implementation's verified source](https://etherscan.io/address/0xe36bd669b799292ea7cc79db787a611ab5fcc170#code) recovers the provisionHTLC signer with ECDSA and requires it to equal the stored archethicPoolSigner.
- The owner-only setArchethicPoolSigner replaces that key; the [owner](https://etherscan.io/address/0xEcA37F68c9ca7964fC0b3A7aB4f0D6e964f8FD68#code) is a 2-of-3 Safe that has executed 23 transactions.
- At the block the pool is unlocked and holds 0.1 EURe; the [stored signer](https://etherscan.io/address/0xF12BF6064165c24Df79f268b7bE7dc3213970dF4) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

The proxy at 0xabab69ef6bce7f57db741680adadc3827a6325eb delegates to ERCPool 0xe36bd669b799292ea7cc79db787a611ab5fcc170. PoolBase.provisionHTLC (lines 176-218) checks the pool is unlocked, hashes the payload with chain id, caller and amount, and recovers the signature with ECDSA.recover (line 203). It requires the recovered address to equal the stored archethicPoolSigner (lines 204-206), then creates a SignedHTLC_ERC carrying the same address as an immutable poolSigner and transfers pool tokens to it. setArchethicPoolSigner (lines 123-130) is onlyOwner and writes that storage slot. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so once the signer's account takes real code ECDSA.recover reverts and provisionHTLC fails until the owner calls setArchethicPoolSigner. The owner is a live Gnosis Safe 1.3.0 (threshold 2, three owners, nonce 23). The pool holds 0.1 EURe, which is unpriced so value.usd is $0; whose funds these are is not established, so whose is left empty.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's bytecode, and provisionHTLC recovers with ECDSA and compares the address (checks no-1271, no-1271-legacy, recover, compare).
- Ruled out: A fixed gas amount: PoolBase.sol line 203 calls ECDSA.recover normally, whose library calls ecrecover directly (ECDSA.sol line 139); no gas stipend is fixed (checks recover, ecrecover).
- Ruled out: A closed or dormant path: locked() is false at the block, archethicPoolSigner is an account with empty code and nonce 0, and the owner Safe is live (threshold 2, nonce 23), so provisionHTLC is open (checks unlocked, signer, signer-code, signer-nonce, safe-threshold, safe-nonce).
- Ruled out: A key only an upgrade can replace: setArchethicPoolSigner is onlyOwner and the live owner Safe can call it, so no upgrade is needed (checks setter, owner, safe-threshold, safe-nonce).
- Ruled out: An unused implementation or copy: this address is the initialized ERC1967 proxy itself, with its own owner, signer and token, holding 0.1 EURe; the three addresses sharing its code are separate rows (checks owner, signer, unlocked, token-balance).
- Ruled out: A signature re-checked later by another party: provisionHTLC verifies the signer in the same call that creates the HTLC (checks recover, compare).
- Ruled out: A signed shortcut beside a direct call: provisionHTLC has no direct-call alternative; mintHTLC is a different entry point that locks the caller's own tokens, not a way to provision a swap (checks recover, compare).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
