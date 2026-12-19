---
id: raffle-f1c0c572-rotate-signer-before-migrating
format: 2
title: Raffle whitelist sales stop if the signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; an admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  name: Raffle
  project: win3-fun
  code: verified
  code_url: https://etherscan.io/address/0xf1c0c5728c5508622e5f976343322f2b1b82a735#code
  copies: 1
  upgradeable: 'no'
  admin: '0x306357e65f507e4ee029739338ef175269ea5b46'
value:
  usd: 208
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace signerWallet with setGlobalConfig before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  file: contracts/Raffle.sol
  lines:
  - 659
  - 668
  has: '(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover( digest, signature ); if ( error != ECDSA.RecoverError.NoError
    || recovered != _globalConfig.signerWallet ) { revert("Raffle: Invalid signature");'
  says: buyTicket recovers the signature with ECDSA and reverts unless it is the stored signerWallet
  for:
  - evidence-1
  - justification
  - what
- id: flag
  source: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  file: contracts/Raffle.sol
  line: 647
  has: if (raffle.verifySignature) {
  says: the signature is checked only for raffles whose seller set verifySignature
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  file: contracts/Raffle.sol
  lines:
  - 1039
  - 1041
  has: function setGlobalConfig(GlobalConfig calldata config_) external onlyRole(ADMIN)
  says: setGlobalConfig can be called by holders of the ADMIN role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-write
  source: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  file: contracts/Raffle.sol
  line: 1074
  has: _globalConfig = config_;
  says: setGlobalConfig overwrites the whole config, signerWallet included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: holder
  source: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  file: contracts/Raffle.sol
  line: 249
  has: signerWallet The wallet hold by owner that generate a signature for a whitelist user.
  says: the source says the owner holds the signer wallet
  for:
  - action
- id: signer
  storage: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  slot: 15
  is: '0x000000003143d0ad8184e0dc1032a0cff37a4657d6473cca0000005a002625a0'
  says: the stored signerWallet is 0x3143d0ad8184e0dc1032a0cff37a4657d6473cca (packed with recycleDays 90 and the
    VRF callback gas limit)
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x3143d0ad8184e0dc1032a0cff37a4657d6473cca'
  is: empty
  says: the signer key's account has no code
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x3143d0ad8184e0dc1032a0cff37a4657d6473cca'
  is: 0
  says: the signer key's account has sent no transaction
  for:
  - evidence-3
- id: admin-role
  call: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  - '0x306357e65f507e4ee029739338ef175269ea5b46'
  is: true
  says: 0x306357e65f507e4ee029739338ef175269ea5b46 holds the ADMIN role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x306357e65f507e4ee029739338ef175269ea5b46'
  is: empty
  says: the admin is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: admin-nonce
  nonce: '0x306357e65f507e4ee029739338ef175269ea5b46'
  is: 12
  says: the admin has sent 12 transactions
  for:
  - notes
- id: paused
  call: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: create-open
  source: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  file: contracts/Raffle.sol
  line: 350
  has: ) external whenNotPaused returns (uint32) {
  says: create has no role check; anyone can create a raffle while it is not paused
  for:
  - what
- id: counter
  storage: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  slot: 3
  is: '0x600'
  says: 'slot 3 packs _paused (false) and _idCounter (6): six raffles were created'
  for:
  - what
- id: r1
  storage: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  slot: '0xabd6e7cb50984ff9c2f3e18a2660c3353dadf4e3291deeb275dae2cd1e44fe05'
  is: '0x0000000014000000050033857ad1031122a00a68e6bf9ac4475ba6c6f8be0301'
  says: raffle 1 has status 3, Ended
  for:
  - what
- id: r2
  storage: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  slot: '0x91da3fd0782e51c6b3986e9e672fd566868e71f3dbc2d6c2cd6fbb3e361af2a7'
  is: '0x000000001e0000001e01d9c036e9eef725e5aca4a22239a23feb47c3f05d0701'
  says: raffle 2 has status 7, Refunded (it was whitelist-only)
  for:
  - what
- id: r3
  storage: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  slot: '0x2e174c10e159ea99b867ce3205125c24a42d128804e4070ed6fcc8cc98166aa0'
  is: '0x00000000640000003200d1169e5349d1cb9941f3dcba135c8a4b9eacfdde0701'
  says: raffle 3 has status 7, Refunded
  for:
  - what
- id: r4
  storage: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  slot: '0x1a1e6821cde7d0159c0d293177871e09677b4e42307c7db3ba94f8648a5a050f'
  is: '0x00000000320000001e00123b30e25973fecd8354dd5f41cc45a3065ef88c0701'
  says: raffle 4 has status 7, Refunded
  for:
  - what
- id: r5
  storage: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  slot: '0x04cde762ef08b6b6c5ded8e8c4c0b3f4e5c9ad7342c88fcc93681b4588b73f05'
  is: '0x00000001f400000000001a92f7381b9f03921564a437210bb9396471050c0701'
  says: raffle 5 has status 7, Refunded
  for:
  - what
- id: r6
  storage: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  slot: '0xc59312466997bb42aaaf719ece141047820e6b34531e1670dc1852a453648f0f'
  is: '0x00000000000000000100a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480700'
  says: raffle 6 has status 7, Refunded
  for:
  - what
- id: team
  source: '0xf1c0c5728c5508622e5f976343322f2b1b82a735'
  file: contracts/Raffle.sol
  line: 21
  has: /// @notice WIN3.FUN
  says: the verified source names WIN3.FUN as its platform
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f1c0c572, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WIN3.FUN raffle: whitelist ticket sales take only signatures from the stored signerWallet (no
    code); the ADMIN holder (no code, nonce 12) can replace it with setGlobalConfig. Idle (all six raffles ended
    or refunded) but not paused, so a new raffle can start. INFORMATIONAL PQ-17 migration notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTicket needs tryRecover == signerWallet (Raffle.sol:659-668); setGlobalConfig (1039-1074) lets the codeless ADMIN replace it; node checks confirm signer, admin and paused state"
  claims: "c1a6e442b92153859ed1e8712ee1ae0ddb57ccf839c822d9d79a82e744a5397d"
related: []
---

## What happens

A seller can make a raffle whitelist-only; a ticket then sells only if its signature recovers to one stored signer key. If that key's account takes real code, those sales stop until an admin sets a new key. No raffle is open now; anyone can start one while it is unpaused.

## Evidence

- [buyTicket](https://etherscan.io/address/0xf1c0c5728c5508622e5f976343322f2b1b82a735#code) recovers the whitelist signature with ECDSA and reverts unless it is the stored signer key.
- [setGlobalConfig](https://etherscan.io/address/0xf1c0c5728c5508622e5f976343322f2b1b82a735#code) replaces that key; the [admin](https://etherscan.io/address/0x306357e65f507e4ee029739338ef175269ea5b46), an account without code, may call it.
- The [signer key](https://etherscan.io/address/0x3143d0ad8184e0dc1032a0cff37a4657d6473cca) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

buyTicket (Raffle.sol 633-670): when the raffle's verifySignature flag is set (line 647), it builds an EIP-712 digest of the caller, raffle id, ticket count and expiry, recovers it with OpenZeppelin ECDSA.tryRecover and reverts unless the result equals _globalConfig.signerWallet (lines 659-668). tryRecover maps a zero result from ecrecover to an error, so under EIP-8151 a signer with real code makes every whitelist purchase revert. The seller sets the flag at create and can clear it with update only before any sale (ableToEdit, lines 476-479). setGlobalConfig (lines 1039-1078, onlyRole(ADMIN)) writes the whole config, signerWallet included. At the block: signerWallet is 0x3143...3cca (slot 15), an account without code and nonce 0; 0x3063...5b46 holds ADMIN and OWNER (OWNER is ADMIN's role admin), has no code and nonce 12; the contract is not paused; _idCounter is 6 (slot 3) and raffles 1-6 are Ended (1) or Refunded (2-6). Whose the 0.115 ETH held is was not settled: the statuses alone do not show that every refund ran through refund().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: buyTicket uses ECDSA.tryRecover only (lines 659-668).
- Ruled out: a closed path: create is open to anyone while not paused (line 350), the contract is not paused, and the seller chooses verifySignature.
- Ruled out: a failure with nobody migrating: tryRecover forwards all gas to the precompile, and the dossier lists no replays.
- Ruled out: a direct path for a whitelist raffle: buying needs the signature while the flag is set; the seller can clear it only before the first sale.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
