---
id: contract-bb386393-rotate-signer-before-migrating
format: 2
title: Vault recovery stops once the recovery key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Recovery works until the recovery key takes real code; a recovery to a new owner can install another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb38639312ff30444afd18688c810e65812cc873'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb38639312ff30444afd18688c810e65812cc873#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the recovery key's account takes real code, recover the vault to a new owner registered with another
  key.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xbb38639312ff30444afd18688c810e65812cc873'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-revert
  bytecode: '0xbb38639312ff30444afd18688c810e65812cc873'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'OpenZeppelin ECDSA''s revert ''ECDSA: invalid signature'' for a recovery that returns no address is in
    the code'
  for:
  - what
- id: recover-fn
  bytecode: '0xbb38639312ff30444afd18688c810e65812cc873'
  has: 639dcdf85b
  says: the dispatcher routes selector 0x9dcdf85b, the recovery function
  for:
  - evidence-1
- id: no-1271
  selector: '0xbb38639312ff30444afd18688c810e65812cc873'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xbb38639312ff30444afd18688c810e65812cc873'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: sim-recover
  call: '0x00000000000000000000000000000000000c0ffe'
  data: '0x9dcdf85b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000ed95086d514abd463c573485966be36721a2483b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004157ae0edd3138915eacece0df6fd62c91ebf1494a19a1d88693295bc43c620bd21aa42a1c8972aa4a891fa0fc8ddadbdcbb8eb4f6cc924d9f4845bcf9d4d485200000000000000000000000000000000000000000000000000000000000000010000000000000000000000004bea17e1ebde0a304773f1e6fba572d80a8f1e2b00000000000000000000000000000000000000000000000000000000000000167265636f766572792d7365637265742d706172742d310000000000000000000000000000000000000000000000000000000000000000000000000000000000167265636f766572792d7365637265742d706172742d32000000000000000000000000000000000000000000000000000000000000000000000000000000000041555aa0b51c4ff186eb1b2aecee8cb4b02b1d37095744b3d12d1468d26c8092c37afbbd849ff847739bddfd33b3d42c35736bb48c81b8e891a891078bc5bcfaf11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x86269d05569c2acf21e8cad4e2a3bb67fa5c261d':
      stateDiff:
        '0x070c3cf88ce2842ed66e7dabd24c159556a9431d624f2b72aff7fe0696349696': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x070c3cf88ce2842ed66e7dabd24c159556a9431d624f2b72aff7fe0696349697': '0xd6caa332953ef6c469075b5058fdfc44783995b1dc73cb3056940a73fd7aad64'
    '0x00000000000000000000000000000000000c0ffe':
      code: '0x36600060003760006000366000600073bb38639312ff30444afd18688c810e65812cc8735af1156100e75763893d20e860e01b6000526020600060046000734bea17e1ebde0a304773f1e6fba572d80a8f1e2b5afa5063a087a87e60e01b6101005273ed95086d514abd463c573485966be36721a2483b610104526040602060246101007386269d05569c2acf21e8cad4e2a3bb67fa5c261d5afa5063a087a87e60e01b61010052730000000000000000000000000000000000000003610104526040606060246101007386269d05569c2acf21e8cad4e2a3bb67fa5c261d5afa5060a06000f35b3d6000803e3d6000fd'
  is: '0x00000000000000000000000000000000000000000000000000000000000000030000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf21aa42a1c8972aa4a891fa0fc8ddadbdcbb8eb4f6cc924d9f4845bcf9d4d48520000000000000000000000000000000000000000000000000000000000000004157ae0edd3138915eacece0df6fd62c91ebf1494a19a1d88693295bc43c620bd'
  says: with a test key stored for the user, its signed request moves the vault to the new owner and stores keys
    and hashes as said
  for:
  - action
  - justification
  - what
- id: sim-wrong-key
  call: '0xbb38639312ff30444afd18688c810e65812cc873'
  data: '0x9dcdf85b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000ed95086d514abd463c573485966be36721a2483b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004157ae0edd3138915eacece0df6fd62c91ebf1494a19a1d88693295bc43c620bd21aa42a1c8972aa4a891fa0fc8ddadbdcbb8eb4f6cc924d9f4845bcf9d4d485200000000000000000000000000000000000000000000000000000000000000010000000000000000000000004bea17e1ebde0a304773f1e6fba572d80a8f1e2b00000000000000000000000000000000000000000000000000000000000000167265636f766572792d7365637265742d706172742d310000000000000000000000000000000000000000000000000000000000000000000000000000000000167265636f766572792d7365637265742d706172742d32000000000000000000000000000000000000000000000000000000000000000000000000000000000041825b1fd06cda44bf748db590f96a5e9c6a464ab8e7d0e967656e8fffc080284069c3ada18a814f2e22ea095293a022b71029539e27ac7ec956184f3f138ad2941b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x86269d05569c2acf21e8cad4e2a3bb67fa5c261d':
      stateDiff:
        '0x070c3cf88ce2842ed66e7dabd24c159556a9431d624f2b72aff7fe0696349696': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x070c3cf88ce2842ed66e7dabd24c159556a9431d624f2b72aff7fe0696349697': '0xd6caa332953ef6c469075b5058fdfc44783995b1dc73cb3056940a73fd7aad64'
  reverts_with: Invalid signature
  says: 'the same request signed by another key reverts: the recovered address must be the user''s stored key'
  for:
  - evidence-1
  - justification
  - what
- id: sim-wrong-secret
  call: '0xbb38639312ff30444afd18688c810e65812cc873'
  data: '0x9dcdf85b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000ed95086d514abd463c573485966be36721a2483b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004157ae0edd3138915eacece0df6fd62c91ebf1494a19a1d88693295bc43c620bd21aa42a1c8972aa4a891fa0fc8ddadbdcbb8eb4f6cc924d9f4845bcf9d4d485200000000000000000000000000000000000000000000000000000000000000010000000000000000000000004bea17e1ebde0a304773f1e6fba572d80a8f1e2b00000000000000000000000000000000000000000000000000000000000000167265636f766572792d7365637265742d706172742d310000000000000000000000000000000000000000000000000000000000000000000000000000000000167265636f766572792d7365637265742d706172742d32000000000000000000000000000000000000000000000000000000000000000000000000000000000041555aa0b51c4ff186eb1b2aecee8cb4b02b1d37095744b3d12d1468d26c8092c37afbbd849ff847739bddfd33b3d42c35736bb48c81b8e891a891078bc5bcfaf11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x86269d05569c2acf21e8cad4e2a3bb67fa5c261d':
      stateDiff:
        '0x070c3cf88ce2842ed66e7dabd24c159556a9431d624f2b72aff7fe0696349696': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x070c3cf88ce2842ed66e7dabd24c159556a9431d624f2b72aff7fe0696349697': '0x26b60b6bee32c2d284da42d089b795640a977077a3c25b246fe0448f42ce4ec0'
  reverts_with: Invalid recovery hash
  says: a request whose two values do not hash to the stored recovery hash reverts
  for:
  - what
- id: sim-registered
  call: '0xbb38639312ff30444afd18688c810e65812cc873'
  data: '0x9dcdf85b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000ed95086d514abd463c573485966be36721a2483b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004157ae0edd3138915eacece0df6fd62c91ebf1494a19a1d88693295bc43c620bd21aa42a1c8972aa4a891fa0fc8ddadbdcbb8eb4f6cc924d9f4845bcf9d4d485200000000000000000000000000000000000000000000000000000000000000010000000000000000000000004bea17e1ebde0a304773f1e6fba572d80a8f1e2b00000000000000000000000000000000000000000000000000000000000000167265636f766572792d7365637265742d706172742d310000000000000000000000000000000000000000000000000000000000000000000000000000000000167265636f766572792d7365637265742d706172742d32000000000000000000000000000000000000000000000000000000000000000000000000000000000041555aa0b51c4ff186eb1b2aecee8cb4b02b1d37095744b3d12d1468d26c8092c37afbbd849ff847739bddfd33b3d42c35736bb48c81b8e891a891078bc5bcfaf11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x86269d05569c2acf21e8cad4e2a3bb67fa5c261d':
      stateDiff:
        '0x070c3cf88ce2842ed66e7dabd24c159556a9431d624f2b72aff7fe0696349696': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x070c3cf88ce2842ed66e7dabd24c159556a9431d624f2b72aff7fe0696349697': '0xd6caa332953ef6c469075b5058fdfc44783995b1dc73cb3056940a73fd7aad64'
        '0x7dfe757ecd65cbd7922a9c0161e935dd7fdbcc0e999689c7d31633896b1fc60b': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x7dfe757ecd65cbd7922a9c0161e935dd7fdbcc0e999689c7d31633896b1fc60c': '0x157ae0edd3138915eacece0df6fd62c91ebf1494a19a1d88693295bc43c620bd'
  reverts_with: Security data mismatch
  says: 'an account that already has a key is not given another one: the request reverts when the new owner''s stored
    key differs'
  for:
  - action
- id: real-key-refuses
  call: '0xbb38639312ff30444afd18688c810e65812cc873'
  data: '0x9dcdf85b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000ed95086d514abd463c573485966be36721a2483b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004157ae0edd3138915eacece0df6fd62c91ebf1494a19a1d88693295bc43c620bd21aa42a1c8972aa4a891fa0fc8ddadbdcbb8eb4f6cc924d9f4845bcf9d4d485200000000000000000000000000000000000000000000000000000000000000010000000000000000000000004bea17e1ebde0a304773f1e6fba572d80a8f1e2b00000000000000000000000000000000000000000000000000000000000000167265636f766572792d7365637265742d706172742d310000000000000000000000000000000000000000000000000000000000000000000000000000000000167265636f766572792d7365637265742d706172742d32000000000000000000000000000000000000000000000000000000000000000000000000000000000041555aa0b51c4ff186eb1b2aecee8cb4b02b1d37095744b3d12d1468d26c8092c37afbbd849ff847739bddfd33b3d42c35736bb48c81b8e891a891078bc5bcfaf11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: 'at the block the vault owner''s real stored key is checked: a request signed by the test key reverts'
  for:
  - evidence-1
- id: key-stored
  storage: '0x86269d05569c2acf21e8cad4e2a3bb67fa5c261d'
  slot: '0x070c3cf88ce2842ed66e7dabd24c159556a9431d624f2b72aff7fe0696349696'
  is: '0xefd7332c6e895ebf9c8c96a95338fde0c361caeb'
  says: the security store holds 0xefd7...caeb as the recovery key of vault owner 0xed95...483b
  for:
  - evidence-2
- id: key-code
  code: '0xefd7332c6e895ebf9c8c96a95338fde0c361caeb'
  is: empty
  says: the recovery key's account has no code at the block
  for:
  - evidence-2
- id: key-nonce
  nonce: '0xefd7332c6e895ebf9c8c96a95338fde0c361caeb'
  is: 0
  says: the recovery key has never sent a transaction
  for:
  - evidence-2
- id: store-agent
  storage: '0x86269d05569c2acf21e8cad4e2a3bb67fa5c261d'
  slot: 0
  is: '0xbb38639312ff30444afd18688c810e65812cc873'
  says: the security store names this contract as the one allowed to write it
  for:
  - notes
- id: store-guard
  bytecode: '0x86269d05569c2acf21e8cad4e2a3bb67fa5c261d'
  has: 43616c6c6572206d7573742062652053656375726974794167656e74
  says: the store's write function reverts 'Caller must be SecurityAgent' for any other caller
  for:
  - justification
- id: fac-agent
  storage: '0x6a1cc34099fa8f8fbc4b0b6f91179828e7fd3ee4'
  slot: 1
  is: '0xbb38639312ff30444afd18688c810e65812cc873'
  says: the vault factory points to this contract
  for:
  - notes
- id: vault-agent
  storage: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  slot: 1
  is: '0xbb38639312ff30444afd18688c810e65812cc873'
  says: the vault stores this contract as its security agent
  for:
  - evidence-2
- id: vault-owner
  call: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  fn: getOwner()(address)
  is: '0xed95086d514abd463c573485966be36721a2483b'
  says: the vault's owner is 0xed95...483b
  for:
  - evidence-2
- id: vault-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  is: '25000000000000000'
  says: the vault holds 0.025 ETH
  for:
  - evidence-2
- id: vault-tx
  tx: '0x04a25329d7745f83752c201dd8097e742777697186e06deb60da15be6ad8a911'
  to: '0x6a1cc34099fa8f8fbc4b0b6f91179828e7fd3ee4'
  ok: true
  says: the vault was created through the factory
  for:
  - evidence-2
- id: vault-log
  logs: '0x6a1cc34099fa8f8fbc4b0b6f91179828e7fd3ee4'
  topic: '0xb0a92517173fc2d7192205495804fe423312c7866c6e4d63aead5dd200ec9009'
  from: 17655245
  to: 17655245
  count: 1
  has: 4bea17e1ebde0a304773f1e6fba572d80a8f1e2b
  says: the factory's creation event names the vault
  for:
  - evidence-2
- id: fac-nonce-start
  nonce: '0x6a1cc34099fa8f8fbc4b0b6f91179828e7fd3ee4'
  at: 17655189
  is: 3
  says: after its deployment block the factory's nonce is 3
  for:
  - evidence-2
- id: fac-nonce-now
  nonce: '0x6a1cc34099fa8f8fbc4b0b6f91179828e7fd3ee4'
  is: 4
  says: 'at the block it is 4: the factory has created one contract since, the vault'
  for:
  - evidence-2
- id: vault-owner-guard
  bytecode: '0xbb38639312ff30444afd18688c810e65812cc873'
  has: 5661756c74206f776e657220646f6573206e6f74206d61746368207061737365
  says: the recovery reverts 'Vault owner does not match passed address' for a listed vault the user does not own
  for:
  - notes
- id: vault-key
  storage: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  slot: 2
  is: '0x000000000000000000000001efd7332c6e895ebf9c8c96a95338fde0c361caeb'
  says: the vault keeps the same key in its own state, beside a flag set to 1
  for:
  - notes
- id: r-owner-direct
  call: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  data: '0x900bf1fc00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004'
  from: '0xed95086d514abd463c573485966be36721a2483b'
  reverts_with: Caller must be SecurityAgent
  says: 'the vault owner cannot reassign the vault (owner, signer) itself: only the agent''s recovery can'
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-bb386393, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified security agent (bytecode, so a candidate): it moves a user''s vaults to a new owner when
    that user''s stored recovery key signs the request, with the right secret. ECDSA only, no ERC-1271. A recovery
    key whose account takes real code can no longer recover. Live: one vault holds 0.025 ETH, and its recovery key
    0xefd7 is set, has no code and has never sent a transaction. Moved from signed-shortcut-lost to PQ-17 (rotate-signer-before-migrating):
    no direct path does the same act, and recovering to a new owner resets the key. LOW -> INFORMATIONAL, liveness.
    The refuter agreed. whose stays empty, with the author''s question open (who holds the recovery key).'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned-block checks confirm live recovery requires the stored ECDSA key, lacks ERC-1271 or direct owner reassignment, and can install a replacement key before migration; no duplicate is filed."
  claims: "e0475beff999e1d82e9f90efaaae8ee485be38c69dc4bb3fec8914629917cbab"
related: []
---

## What happens

This contract moves a user's vaults to a new owner when the user's stored recovery key signs the request and the request reveals the recovery secret. If that key's account takes real code, the signature stops counting and recovery fails; an EIP-7702 delegation keeps working.

## Evidence

- [The recovery](https://etherscan.io/address/0xbb38639312ff30444afd18688c810e65812cc873#code) recovers the signer with ECDSA and reverts with "Invalid signature" unless it is the user's stored key.
- [The factory's one vault](https://etherscan.io/tx/0x04a25329d7745f83752c201dd8097e742777697186e06deb60da15be6ad8a911) holds 0.025 ETH; its owner's stored recovery key has no code and has sent nothing.

## Reviewer notes

### Mechanism

Selector 0x9dcdf85b takes a request (user, vaults, two secret values, new owner, the new owner's key and hash, the user's next hash) and a signature. It reads the user's key and recovery hash from the security store 0x8626...261d, recovers the signer of keccak256 of the encoded request with ECDSA, the precompile getting all remaining gas, and reverts with "Invalid signature" unless it is that key. It then requires the two values to hash to the stored recovery hash, stores the new owner's key and hash unless that owner already has a different one (then it reverts), requires the user to own each listed vault and has it take the new owner, and last keeps the user's key and replaces the user's hash. Any account may send the request. The store takes writes only from this contract, and the vault refuses a reassignment sent by its own owner; a recovery to a new owner installs another key. At the block the factory has created one vault, 0x4bea...1e2b, owned by 0xed95...483b and holding 0.025 ETH; its stored key 0xefd7...caeb has no code and has sent no transaction, so the signed path is live. Under EIP-8151 a key whose account has real code recovers to nothing, ECDSA reverts, and that vault can no longer be recovered; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a key with code: neither isValidSignature selector is in the code, and the ecrecover result goes straight to OpenZeppelin's ECDSA.
- Ruled out: A gas amount fixed in the code: the ecrecover call passes all remaining gas, so nothing here fails with nobody migrating.
- Ruled out: A direct way to the same act for the key holder (the row's earlier signed-shortcut issue): every other function is gated on the vault owner (markCompromised, enable2FA, 0x02deaf8f on the caller's vaults), the factory (0x1f4582f7) or the admin (updateFactory).
- Ruled out: Unused code: the store, the factory and the vault all name this address.
- Ruled out: The row's earlier note (zkLink ChangePubKey) came from a template match; this card is read from this address's own bytecode.
- Ruled out: The vault keeps the same key 0xefd7...caeb in its own state; what the vault code does with it is a separate contract's matter.

### Questions

- Who holds recovery key 0xefd7332c6e895ebf9c8c96a95338fde0c361caeb, and is vault owner 0xed95086d514abd463c573485966be36721a2483b the team? The factory (tx 0x522802fea05d1b13d0503c78cee66b8a63b9c7cb8bee09a47f0ee31bf4f86164) and the admin multisig (tx 0x441da57bb7bf2ce267d183161eefd5d3bf7825f237e9dc9b567bd95dc8b4fd18) were deployed by transactions from that address, which no check kind here shows by sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
