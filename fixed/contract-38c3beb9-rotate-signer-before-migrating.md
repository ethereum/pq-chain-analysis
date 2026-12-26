---
id: contract-38c3beb9-rotate-signer-before-migrating
format: 2
title: The two-factor check refuses a stored signer whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: The check trusts a stored key the operator can replace on a direct call; the amended text covers
  it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38c3beb9c5d208d0f36c66e286995538884b7b03'
  project: okx
  code: bytecode
  code_url: https://etherscan.io/address/0x38c3beb9c5d208d0f36c66e286995538884b7b03#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Rebind a stored signer before its account takes real code, or keep the holder's operations self-bundled
  so its code can vouch.
evidence_level: bytecode
checks:
- id: config-const
  bytecode: '0x38c3beb9c5d208d0f36c66e286995538884b7b03'
  has: '0x4ca344eb8b4c42948cf27100e62f83890fb48f97'
  says: the module's code carries the address of the config contract it reads keys from
  for:
  - what
- id: config-get
  bytecode: '0x38c3beb9c5d208d0f36c66e286995538884b7b03'
  has: '0x637a1c8449'
  says: the code asks the config for the calling account's stored key with that selector, passing the caller
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x38c3beb9c5d208d0f36c66e286995538884b7b03'
  has: '0x6102ab9a9b9c9d9e16911614'
  says: the code masks the recovered address and the config's answer to 20 bytes and requires them equal
  for:
  - evidence-1
  - justification
  - what
- id: getsigner
  call: '0x4ca344eb8b4c42948cf27100e62f83890fb48f97'
  data: '0x7a1c844900000000000000000000000026e9cf16ef5ea7071028016c33fed15583cca61e'
  is: '0x000000000000000000000000424d009a7e125fe526d23810315dce50cea18eb5'
  says: the config returns the stored signer for the sampled account
  for:
  - what
- id: stored-slot
  storage: '0x4ca344eb8b4c42948cf27100e62f83890fb48f97'
  slot: '0x5aaf077150914ca74764eed4f9a3b3603ba94fc705711f4a6311ad19f1afb5b0'
  is: '0x000000000000000000000000424d009a7e125fe526d23810315dce50cea18eb5'
  says: the key sits in the config's per-account map at that slot
  for:
  - evidence-2
- id: bind-log
  logs: '0x4ca344eb8b4c42948cf27100e62f83890fb48f97'
  topic: '0x03b72cb2fffc620d2a9c4f6bce0636faa82c948488a45f2f4b0684bb17cfdc72'
  from: 21104755
  to: 21104755
  count: 1
  has: '0x000000000000000000000000424d009a7e125fe526d23810315dce50cea18eb5'
  says: the config bound the sampled account to that signer key in one transaction
  for:
  - evidence-2
- id: bind2
  storage: '0x4ca344eb8b4c42948cf27100e62f83890fb48f97'
  slot: '0x6fc7f60eb50a13608b15bab0faaa969dedb9a5a432cd5b6638fa6e89b062d0a0'
  is: '0x0000000000000000000000004fb637a082d9bdd24f3548774e38d80b3a3fd4cd'
  says: a second sampled account's key is still bound at the block
  for:
  - evidence-2
- id: unbind
  storage: '0x4ca344eb8b4c42948cf27100e62f83890fb48f97'
  slot: '0x3fad6a4d480cb38a7da2aca016a1db41c5bb836eee43771653ace249160308ee'
  is: 0
  says: a tenth account's binding was removed before the block
  for:
  - evidence-2
- id: ecdsa-run
  call: '0x38c3beb9c5d208d0f36c66e286995538884b7b03'
  data: '0x54c015f30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000003a00000000000000000000000000000000000000000000000000000000000000320000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000025000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x26e9cf16ef5ea7071028016c33fed15583cca61e'
  reverts_with: '0xf645eedf'
  says: a check whose signature blob carries no valid signature reverts in the recovery library
  for:
  - what
- id: refuse
  call: '0x38c3beb9c5d208d0f36c66e286995538884b7b03'
  data: '0x54c015f3d0b024007b6e4485dfb1a7d0ea156fb5698339cc0aa8627d19294f6f296887fd000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000003a00000000000000000000000000000000000000000000000000000000000000320000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010033333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000004163cb44572440f5bfd9b3aa50f522bf87a105f31ba40bf62e47510c879b3c0f6779aacc7d9923bf00cd17a3d3f05f28cba115793af8767b25a6d2510473db45771c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005b3059301306072a8648ce3d020106082a8648ce3d03010703420004aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0000000000'
  from: '0x26e9cf16ef5ea7071028016c33fed15583cca61e'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a valid signature from a key that is not the stored one returns the ERC-1271 invalid value
  for:
  - what
- id: allgas
  bytecode: '0x38c3beb9c5d208d0f36c66e286995538884b7b03'
  has: '0x60015afa'
  says: the recovery pushes the precompile address, forwards all gas and calls it, so no fixed gas allowance sits
    in the code
  for:
  - evidence-1
- id: eip191
  bytecode: '0x38c3beb9c5d208d0f36c66e286995538884b7b03'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a33'
  says: the check wraps the digest with the personal-sign prefix before recovering it
  for:
  - evidence-1
  - what
- id: daimo
  bytecode: '0x38c3beb9c5d208d0f36c66e286995538884b7b03'
  has: '0xc2b78104907f722dabac4c69f826a522b2754de4'
  says: the passkey half verifies with the Daimo P-256 verifier (alongside the precompile at 0x100)
  for:
  - what
- id: bundler-gate
  call: '0x4ca344eb8b4c42948cf27100e62f83890fb48f97'
  data: '0x87ab75e800000000000000000000000026e9cf16ef5ea7071028016c33fed15583cca61e0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: '0xf8a0c54b'
  says: a transaction whose origin is not a whitelisted bundler cannot rebind an account's stored key
  for:
  - action
  - justification
  - what
- id: bundler-live
  call: '0x4ca344eb8b4c42948cf27100e62f83890fb48f97'
  data: '0x9de78db2000000000000000000000000e24bfa481cee75e4fd64e14915e6d104f8696159'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a sampled bundler key is still whitelisted at the block
  for:
  - action
  - justification
  - what
- id: bundler-nonce
  nonce: '0xe24bfa481cee75e4fd64e14915e6d104f8696159'
  min: 1
  says: that bundler key has sent transactions and is live
  for:
  - notes
- id: owner-gate
  call: '0x4ca344eb8b4c42948cf27100e62f83890fb48f97'
  data: '0xee3a5fab0000000000000000000000009b224187465add81cf96c7bffbfac64b7f4b0320'
  from: '0x0c091a7f09bf4ec2a6f1d664d3792f6518148214'
  is: 0x
  says: the config's owner can run the signer-setting function (it writes the same value back)
  for:
  - action
- id: owner-deny
  call: '0x4ca344eb8b4c42948cf27100e62f83890fb48f97'
  data: '0xee3a5fab0000000000000000000000009b224187465add81cf96c7bffbfac64b7f4b0320'
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: '0x118cdaa7'
  says: an address that is not the config's owner is refused
  for:
  - notes
- id: owner-code
  code: '0x0c091a7f09bf4ec2a6f1d664d3792f6518148214'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the config's owner is an account delegated to code
  for:
  - notes
- id: owner-nonce
  nonce: '0x0c091a7f09bf4ec2a6f1d664d3792f6518148214'
  min: 1
  says: the owner has sent transactions and is live
  for:
  - notes
- id: impl-calls
  bytecode: '0x6ab3e8b9a3819ed2da53a12b21500b57cf8849c0'
  has: '0x6354c015f360e01b'
  says: the account implementation's code calls this module's check selector and compares the ERC-1271 magic
  for:
  - notes
- id: entrypoint
  call: '0x26e9cf16ef5ea7071028016c33fed15583cca61e'
  fn: ENTRYPOINT()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the account validates operations for the canonical v0.7 entry point
  for:
  - notes
- id: accountid
  call: '0x26e9cf16ef5ea7071028016c33fed15583cca61e'
  fn: accountId()(string)
  is: okx.account.pay
  says: the account's code names its team and product
  for:
  - project
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x26e9cf16ef5ea7071028016c33fed15583cca61e'
  is: 26259229742197280
  says: the sampled account holds about 0.026 ETH of its owner's money
  for:
  - evidence-3
  - whose
- id: epnonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x26e9cf16ef5ea7071028016c33fed15583cca61e'
  - 0
  is: 3
  says: the account's entry-point nonce shows it has validated operations
  for:
  - evidence-3
- id: signer-code
  code: '0x424d009a7e125fe526d23810315dce50cea18eb5'
  is: empty
  says: the stored signer is a plain account without code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x424d009a7e125fe526d23810315dce50cea18eb5'
  is: 0
  says: the stored signer has never sent a transaction
  for:
  - notes
- id: recover-reg
  call: '0x26e9cf16ef5ea7071028016c33fed15583cca61e'
  fn: recover(address,bytes,bytes)
  args:
  - '0x38c3beb9c5d208d0f36c66e286995538884b7b03'
  - 0x
  - 0x
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  reverts_with: '0x7f263111'
  says: the account's recovery entry refuses this module as unregistered even from the v0.7 entry point
  for:
  - notes
- id: novalidator
  storage: '0x26e9cf16ef5ea7071028016c33fed15583cca61e'
  slot: '0x5444bfc523aa1cb75aeb8f6ed517a7f2f65284aedaf9f7da59e260716a1e7dcf'
  is: 0
  says: the module is not installed as the account's operation validator in its own storage
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38c3beb9, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An OKX-style two-factor ERC-7579 validator module (unverified bytecode): its check takes an ECDSA
    signature from the key the config contract stores for the calling account plus a WebAuthn passkey, with no ERC-1271
    fallback and all-remaining-gas recovery. PQ-17, INFORMATIONAL: a migration notice with no unfixed reason — the
    config''s rebind writes the signer map behind only the owner-set tx.origin bundler whitelist (a plain caller
    check, executed from a whitelisted origin and refused from the owner''s own), so the operator can replace the
    key, and per the lead''s 2026-12-20 batch-D ruling the holder can also self-bundle so its code vouches; the
    card is on the sweep''s path to fixed/. The census''s no-vouch claim was corrected. The author''s draft was
    accepted; the refuter agreed after 26 checks (noting one loose end: an owner-gated single-address setter is
    not the signer map, which the card does not claim). The model check accepted. The card stays a candidate: the
    code is unverified, the executed evidence is refusal-only, and one open question remains (which live path reaches
    the check).'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the module's check recovers with all remaining gas against the config-stored key plus a passkey with no ERC-1271 fallback, the config's rebind writes the same signer map behind only the owner-set tx.origin whitelist (executed from a whitelisted origin and refused from the owner's own), nine bindings are live with active accounts, and the replaceable key plus the self-bundled vouch path support the covered reading with no unfixed"
  claims: "23461c52a5fcbf4a012f1e64abaa3d9711e5bcfc309648df5a55b5c3b5b1efe8"
related: []
---

## What happens

This validator guards two-factor actions of OKX pay accounts: a signature from the key the config stores for the caller and a WebAuthn passkey. A stored signer whose account takes real code stops recovering; the check refuses until the key is replaced, which the operator can do on a direct call.

## Evidence

- The [check](https://etherscan.io/address/0x38c3beb9c5d208d0f36c66e286995538884b7b03#code) recovers each signature with the precompile and requires it to equal the key the config stores for the caller.
- The [config](https://etherscan.io/address/0x4ca344eb8b4c42948cf27100e62f83890fb48f97#code) bound ten accounts to signer keys in November 2024; nine bindings stay set.
- A [sampled account](https://etherscan.io/address/0x26e9cf16ef5ea7071028016c33fed15583cca61e) holds 0.026 ETH of its owner's money and has validated operations at the entry point.

## Reviewer notes

### Mechanism

The module is a validator-type module whose one check, selector 0x54c015f3, takes a 32-byte digest and two byte blobs: the first ABI-encodes a WebAuthnAuth structure (authenticator data, client JSON, challenge and type indices, r, s), the second a 65-byte ECDSA signature. The code wraps the digest with the personal-sign prefix, recovers the signature with the ecrecover precompile (forwarding all gas), and reads the calling account's stored key from the config contract at the hard-coded address - a UUPS proxy keeping a per-account map (keccak(account, slot 2)). It requires the recovered address to equal the stored one, then verifies the passkey: the client JSON must carry the type and challenge markers, and the P-256 signature is verified by the RIP-7212 precompile with the Daimo verifier as fallback; success returns the ERC-1271 magic value. The account implementation (accountId okx.account.pay, v0.7 entry point) carries this check's selector twice and compares the magic; its recovery entry refuses an unregistered module. The config's owner (a live delegated EOA) whitelists bundler keys and can set a global signer; a transaction whose origin is whitelisted can rebind any account's stored key - the ten binding events of November 2024 came from that path, and nine bindings stay set at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas allowance: the recovery forwards all gas to the precompile (allgas), so the change's gas price is not the fault here.
- Ruled out: The passkey half: it verifies P-256 signatures through the Daimo verifier and the SHA-256 precompile and never touches ecrecover, so it survives the change.
- Ruled out: The module as the accounts' operation validator: its slot in the sampled account's validator map is empty (novalidator), so the notice covers the two-factor check, not ordinary operations.
- Ruled out: An empty-answer match: the stored keys are non-zero (getsigner, stored-slot) and a failed recovery reverts in the library rather than returning zero (ecdsa-run).
- Ruled out: The tenth binding: one account's binding was removed and its code emptied (unbind), so it is not counted among the live ones.
- Ruled out: A rated sibling: no fixed gas amount is claimed and no replay is recorded for this address; this card is the migration notice only.

### Questions

- Which live path reaches this check for the bound accounts: their code shows the module neither as the installed operation validator nor as a registered recovery module (the recovery entry refuses it even from the v0.7 entry point), so the routing through the v0.7 signature envelope is not settled from storage alone.
- Whether any of the nine bound accounts still submit two-factor operations or recoveries through this module today.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
