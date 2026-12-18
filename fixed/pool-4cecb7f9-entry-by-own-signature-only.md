---
id: pool-4cecb7f9-entry-by-own-signature-only
format: 2
title: Accounts with real code can no longer register a shielded address here
status: confirmed
severity: INFORMATIONAL
justification: Only an account that takes real code before registering is refused; it can register before it migrates.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cecb7f987d220fe2e8608149fa76ed6d021ad11'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0x5eb65c20ed22ed7f754b603e798f00dc06425f65#code
  proxy_of: '0x5eb65c20ed22ed7f754b603e798f00dc06425f65'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa285717bfd608468566bfbda742b56b1177494f7'
value:
  usd: 244
  whose: users
  basis: held
activity:
  txs_90d: 173
impact: liveness
action: Tell users to register before moving their account to real code, or upgrade registerAddress to accept ERC-1271
  signatures.
evidence_level: source
checks:
- id: reg
  source: '0x5eb65c20ed22ed7f754b603e798f00dc06425f65'
  file: src/core/Pool.sol
  line: 370
  has: ECDSA.recover(hashTypedData, addressRegData.signature)
  says: registerAddress recovers the registrant from its ECDSA signature over the shielded address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bind
  source: '0x5eb65c20ed22ed7f754b603e798f00dc06425f65'
  file: src/libraries/ShieldedAddressLogic.sol
  line: 41
  has: address publicAddress = ECDSA.recover(hashTypedData, self.signature);
  says: register recovers the signer again with ECDSA and uses it as the account to bind
  for:
  - evidence-1
  - what
- id: insert
  source: '0x5eb65c20ed22ed7f754b603e798f00dc06425f65'
  file: src/libraries/ShieldedAddressLogic.sol
  line: 108
  has: publicAddresses[publicAddress] = rootAddress;
  says: the recovered signer is stored as the account bound to the shielded address
  for:
  - evidence-1
  - what
- id: zero
  source: '0x5eb65c20ed22ed7f754b603e798f00dc06425f65'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: if (signer == address(0)) {
  says: an ecrecover that returns no address is an invalid signature
  for:
  - justification
  - what
- id: revert
  source: '0x5eb65c20ed22ed7f754b603e798f00dc06425f65'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature, so the registration reverts
  for:
  - justification
  - what
- id: notpaused
  source: '0x5eb65c20ed22ed7f754b603e798f00dc06425f65'
  file: src/core/Pool.sol
  line: 357
  has: ) external whenNotPaused {
  says: registerAddress runs only while the pool is not paused
  for:
  - what
- id: paused
  call: '0x4cecb7f987d220fe2e8608149fa76ed6d021ad11'
  fn: paused()(bool)
  is: false
  says: the pool is not paused at the block
  for:
  - what
- id: upgrade
  source: '0x5eb65c20ed22ed7f754b603e798f00dc06425f65'
  file: src/core/Pool.sol
  lines:
  - 630
  - 632
  has: internal override onlyOwner {}
  says: only the owner can upgrade the pool
  for:
  - action
  - evidence-3
- id: owner
  call: '0x4cecb7f987d220fe2e8608149fa76ed6d021ad11'
  fn: owner()(address)
  is: '0xa285717bfd608468566bfbda742b56b1177494f7'
  says: the owner that can upgrade the pool
  for:
  - action
  - evidence-3
- id: ownercode
  code: '0xa285717bfd608468566bfbda742b56b1177494f7'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
- id: ownernonce
  nonce: '0xa285717bfd608468566bfbda742b56b1177494f7'
  is: 17
  says: the owner has sent 17 transactions, so its key is in use
  for:
  - evidence-3
- id: impl
  storage: '0x4cecb7f987d220fe2e8608149fa76ed6d021ad11'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x5eb65c20ed22ed7f754b603e798f00dc06425f65'
  says: the proxy runs the verified Pool implementation
  for:
  - evidence-3
- id: deposit
  source: '0x5eb65c20ed22ed7f754b603e798f00dc06425f65'
  file: src/libraries/ShieldedTransactionLogic.sol
  lines:
  - 307
  - 314
  has: msg.sender,
  says: deposits pull the depositors' tokens into the pool, so what it holds is its users'
  for:
  - whose
- id: tx
  tx: '0x2bf5e08f540b46404079115e5959cb82a01309097636f195597620e265b6ac1f'
  to: '0x4cecb7f987d220fe2e8608149fa76ed6d021ad11'
  ok: true
  says: a registration call to the pool that succeeded
  for:
  - evidence-2
- id: regd
  logs: '0x4cecb7f987d220fe2e8608149fa76ed6d021ad11'
  topic: '0x32c3b8a2f3525ac2a5182bb8e6caaaaffdc36be8996724c453d9f2a8f2d0fd57'
  topics:
  - '0x0000000000000000000000006cff52a129a68b4e589e01a630f0448168033380'
  from: 26400585
  to: 26400585
  count: 1
  says: RegisterAddress bound account 0x6cff52a1... in that block
  for:
  - evidence-2
- id: delegated
  code: '0x6cff52a129a68b4e589e01a630f0448168033380'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  at: 26400585
  says: the registered account held an EIP-7702 delegation when it registered
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4cecb7f9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A shielded pool: an account registers its shielded address only with its own ECDSA signature (the
    recovered signer is stored as the bound account, ShieldedAddressLogic.sol 41 and 108), with no ERC-1271 path
    and no direct registration. Moved from signer-upgrade-only (was LOW; the recovered address is the registrant,
    not a stored key) to entry-by-own-signature-only, INFORMATIONAL PQ-21: an account that takes real code before
    registering can no longer join. Registration is open at the block; both replays succeed under EIP-8151 alone
    (400 more gas). The refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registration binds only the ECDSA signer (Pool.sol:370, ShieldedAddressLogic.sol:41,108), recover reverts on zero, no ERC-1271 or direct path, pool unpaused at the block"
  claims: "57069048872b998c6703523e460c4bcf81a4e7b4b803c10d2cbe372a7fecacae"
related: []
---

## What happens

This shielded pool binds each new shielded address to the account that signed the registration with ECDSA. Once that account has real code, its signature recovers nothing and registration reverts; an EIP-7702 delegation keeps working. Registration is open at the block.

## Evidence

- [registerAddress](https://etherscan.io/address/0x5eb65c20ed22ed7f754b603e798f00dc06425f65#code) recovers the signer with ECDSA and stores it as the account bound to the shielded address.
- [A registration at block 26,400,585](https://etherscan.io/tx/0x2bf5e08f540b46404079115e5959cb82a01309097636f195597620e265b6ac1f) bound an account that holds an EIP-7702 delegation.
- The pool's [owner](https://etherscan.io/address/0xa285717bfd608468566bfbda742b56b1177494f7), an account without code, can upgrade it.

## Reviewer notes

### Mechanism

registerAddress (Pool.sol, lines 355-380) builds the EIP-712 hash of the shielded address, screens the ECDSA-recovered signer against the sanctions screener, then delegates to ShieldedAddressLogic.register. register (lines 29-55) recovers the same signer again with OpenZeppelin ECDSA.recover (line 41), binds it as a public input of the address proof (lines 126-137) and stores publicAddresses[signer] = rootAddress (line 108), emitting RegisterAddress with the signer as an indexed topic. ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns zero (ECDSA.sol, lines 142-145 and 167), which is what EIP-8151 gives for a signer with real code, so the whole call reverts. The sender may be a relayer: only the signer's own signature binds it. The function is whenNotPaused; paused() is false at the block. The pool is a UUPS proxy (implementation 0x5eb6...5f65 in the EIP-1967 slot) and _authorizeUpgrade is onlyOwner; the owner is an account without code with nonce 17.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old row's stored signer set replaceable only by upgrade: the recovered address is the registrant itself, written into publicAddresses at registration; no stored key is compared with it, so the root issue is entry by own signature, not a signer key.
- Ruled out: an ERC-1271 or code-size path for a signer with code: registerAddress and ShieldedAddressLogic.register call only ECDSA.recover (Pool.sol line 370, ShieldedAddressLogic.sol line 41).
- Ruled out: a direct registration without a signature: in the verified source, publicAddresses and rootAddresses are written only in ShieldedAddressLogic._insertAddress, reached only from register, reached only from registerAddress; only an owner upgrade could add another path.
- Ruled out: a break under EIP-8151 alone: both listed replays with the registerAddress selector 0x099bafeb (0xd8850b5b..., 0xcea3d877...) pass under eip8151, using 400 more gas; OpenZeppelin ECDSA forwards all gas to the precompile, and the scanner found no constant gas.
- Ruled out: the path being closed: paused() is false at the block, and the 90-day activity shows 173 transactions calling the pool.
- Ruled out: spending shielded notes: the verified source has no other ECDSA recovery (only Pool.sol line 370 and ShieldedAddressLogic.sol line 41); transact's signature is a Schnorr signature inside the proof (PoolStorage.sol line 69), which EIP-8151 does not touch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
