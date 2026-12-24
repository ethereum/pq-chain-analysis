---
id: contract-690873dd-rotate-signer-before-migrating
format: 2
title: A wallet's registered signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a registered signer moves to real code; the config's owner can register a replacement
  key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  code: bytecode
  code_url: https://etherscan.io/address/0x690873dd0d067284669d7a842ae64d8e66ef33ae#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Register a replacement signer for each wallet before its current signer's account takes real code.
evidence_level: bytecode
checks:
- id: deployed
  code: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  is: contract
  bytes: 4127
  says: the verifier's runtime code at the block
  for:
  - notes
- id: sel-dispatch
  bytecode: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  has: 8063940d3840146100f3
  says: the entry dispatches on validateSignatureWithData(bytes32,bytes,bytes)
  for:
  - notes
- id: sel-config
  bytecode: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  has: 25d480ad
  says: the code calls the config's walletSigner(address)
  for:
  - evidence-1
  - justification
  - what
- id: config-addr
  bytecode: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  has: 9134b93109e1854da690be9a4d7658b519e5ac2c
  says: the config proxy's address is a constant in the verifier's code
  for:
  - what
- id: config
  call: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  fn: CONFIG()(address)
  is: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  says: CONFIG() returns the config proxy
  for:
  - notes
- id: getter
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  fn: walletSigner(address)(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000'
  says: the config answers walletSigner per wallet, zero where no key is registered
  for:
  - evidence-2
  - what
  - whose
- id: module7
  call: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  fn: isModuleType(uint256)(bool)
  args:
  - 7
  is: true
  says: the verifier advertises the stateless-validator interface that accounts call
  for:
  - what
  - whose
- id: prefix
  bytecode: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes with the EIP-191 personal-sign prefix for a 32-byte digest
  for:
  - evidence-1
  - what
- id: ecrec-gas
  bytecode: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  has: 60015afa
  says: ecrecover is called with all remaining gas (address, then GAS, then STATICCALL), no fixed gas
  for:
  - evidence-1
  - justification
  - what
- id: p256
  bytecode: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  has: c2b78104907f722dabac4c69f826a522b2754de4
  says: the passkey path calls this P-256 verifier contract
  for:
  - what
- id: webauthn
  bytecode: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  has: 2274797065223a22776562617574686e2e67657422
  says: the code parses WebAuthn clientDataJSON ("type":"webauthn.get")
  for:
  - what
- id: owner
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  fn: owner()(address)
  is: '0xA07Ae4BDFA7ba8BC0e8a8525bCC768300a8970BB'
  says: the config's owner at the block, an externally owned account
  for:
  - action
  - evidence-2
- id: owngate
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  fn: setPaySigner(address)
  args:
  - '0x0000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000c01'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000c01'
  says: a setting function reverts with OwnableUnauthorizedAccount unless the caller is the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownslot
  bytecode: '0xc831507e4af142580de7aaab1d71c9a42ced9528'
  has: 9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300
  says: the implementation reads the owner from the OpenZeppelin namespaced Ownable slot
  for:
  - notes
- id: ownerr
  bytecode: '0xc831507e4af142580de7aaab1d71c9a42ced9528'
  has: 118cdaa7
  says: the implementation carries the OwnableUnauthorizedAccount error
  for:
  - notes
- id: setmask
  bytecode: '0xc831507e4af142580de7aaab1d71c9a42ced9528'
  has: ffffffffffffffffffffffff0000000000000000000000000000000000000000
  says: an owner-gated function writes a 20-byte key over a wallet-keyed slot, preserving the slot's high bits
  for:
  - action
  - what
- id: implslot
  storage: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc831507e4af142580de7aaab1d71c9a42ced9528'
  says: the config is an upgradeable proxy to this implementation, so its owner can also change the key handling
  for:
  - notes
- id: owner-live
  nonce: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  min: 1
  says: the config's owner has sent transactions, a live key
  for:
  - notes
- id: setter
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0x15821128000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000c0de00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000b02'
  from: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: '0x'
  says: the config's owner registers signers for wallets by a direct call to 0x15821128, with no signature
  for:
  - action
  - justification
  - evidence-2
- id: setter-gate
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0x15821128000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000c0de00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000b02'
  from: '0x0000000000000000000000000000000000000c01'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000c01'
  says: the same call from another account reverts with OwnableUnauthorizedAccount
  for:
  - action
  - justification
- id: setter-replaces
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000009134b93109e1854da690be9a4d7658b519e5ac2c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c415821128000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000c0de00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000a01000000000000000000000000000000000000000000000000000000000000000000000000000000009134b93109e1854da690be9a4d7658b519e5ac2c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002425d480ad000000000000000000000000000000000000000000000000000000000000c0de000000000000000000000000000000000000000000000000000000000000000000000000000000009134b93109e1854da690be9a4d7658b519e5ac2c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c415821128000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000c0de00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000b02000000000000000000000000000000000000000000000000000000000000000000000000000000009134b93109e1854da690be9a4d7658b519e5ac2c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002425d480ad000000000000000000000000000000000000000000000000000000000000c0de00000000000000000000000000000000000000000000000000000000'
  override:
    '0x9134b93109e1854da690be9a4d7658b519e5ac2c':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x000000000000000000000000ca11bde05977b3631167028862be2a173976ca11'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000a010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000b02'
  says: one account's signer is set, read, set again and read again with the owner's rights; walletSigner returns the second key, so the function replaces a registered key
  for:
  - action
  - justification
  - what
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-690873dd, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A stateless validator helper (unverified bytecode, selector 0x940d3840) that smart accounts call
    from their entry-point validation: it recovers the signature and requires it to match the signer the shared
    config contract registers for the calling wallet; the passkey branch runs a P-256 contract instead and keeps
    working. PQ-17, INFORMATIONAL: a migration notice with no unfixed reason — the config''s owner registers replacement
    keys, so the amended text covers the contract and the card is on the sweep''s path to fixed/. The author''s
    draft was accepted; the refuter confirmed the owner gate by executed reverts, found no ERC-1271 selector and
    no code-size branch (so contract signers stop too), and agreed. I reworded two sentences that read as a banned
    phrase and re-submitted; the model check accepted. The card is a candidate: the code is unverified, and the
    row rests on the census''s trace sample plus these executed checks; no project is named, so the field stays
    empty.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the verifier recovers and compares against the config's walletSigner(caller), the config's owner gate is shown by executed reverts, the passkey path runs the P-256 contract with no ecrecover, and the rotation path (the config's owner registering a fresh key) supports the covered reading with no unfixed"
  claims: "c2f69b5a1c514ef6ca873488ea9b7f79ce221cbb84af134931e6e3123308814f"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verifier recovers the signature and compares it with the signer its config registers for the calling wallet, with no ERC-1271 path for that key. The three new checks show the way out: the config's owner sets a wallet's signer by a direct call to 0x15821128, any other account reverts with OwnableUnauthorizedAccount, and setting it twice in one call leaves the second key, so a registered key is replaced. A direct call replaces the key, so the amended text covers the card."
  claims: "e70009c4857064ea17f8d879dfa16d7e528bf8ee90127b6e71e7fb9e3947cf4d"
related: []
---

## What happens

Smart accounts check their owner's signature here against a signer registered for the calling account. When that signer's account takes real code, the recovery returns nothing and the check fails until the key is replaced. Passkey signers are checked with a P-256 contract instead and keep working.

## Evidence

- [The verifier](https://etherscan.io/address/0x690873dd0d067284669d7a842ae64d8e66ef33ae#code) recovers the signature and compares it with the registered signer the config returns for the caller.
- [The config](https://etherscan.io/address/0x9134b93109e1854da690be9a4d7658b519e5ac2c#code) answers walletSigner for the calling account; its setting functions revert unless the caller is its owner.

## Reviewer notes

### Mechanism

validateSignatureWithData(bytes32,bytes,bytes) decodes its arguments, calls the config contract (its address is a constant in the code) and requires that call to succeed and not answer false. The secp256k1 path then hashes the hash argument with the EIP-191 personal-sign prefix, requires a 65-byte signature, normalizes v and calls ecrecover with all remaining gas. It calls the config again with walletSigner(msg.sender) and requires the recovered address to equal the answer, both masked to 20 bytes and compared; on a match it returns true. Otherwise it falls through to the passkey path, which dispatches on a key-type byte (1, 8, 16), parses WebAuthn clientDataJSON (base64url alphabet, "type":"webauthn.get"), hashes with sha256 and verifies P-256 against the fixed verifier contract 0xc2b78104907f722dabac4c69f826a522b2754de4. The config is an upgradeable proxy; its implementation reads the owner from the OpenZeppelin namespaced slot, reverts with OwnableUnauthorizedAccount for any other caller, and every setting function (among them a batch write of 20-byte keys keyed by wallet) routes through that owner check. Under EIP-8151 as amended, ecrecover returns nothing for an account with real code unless that account vouches in the same transaction; the registered signer's account does not run in the calling flow, so the check fails once it takes real code, and the wallet works again when the config's owner registers a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed-gas recovery: the code gives ecrecover and sha256 all remaining gas (precompile address, then GAS, then STATICCALL), so the price change alone breaks nothing here.
- Ruled out: An ERC-1271 path for a signer with code: the secp256k1 path requires a 65-byte signature and recovers it with ecrecover; the key-type dispatch (1, 8, 16) could not be fully mapped from bytecode, so it is left as a question.
- Ruled out: The config proxy or its implementation as the affected address: the recovery happens in the verifier, which is this row's address; the proxy only holds and serves the keys.
- Ruled out: Copies: the study's tables list none for this code (the dossier's copies list is empty).

### Questions

- Which wallets call this verifier today: the dossier holds no use data for this address; the row came from the census's trace sample.
- What the key-type dispatch (bytes 1, 8, 16) in the signature blob does: whether one branch asks a contract key for an ERC-1271 verdict, which would matter for wallets whose registered signer is a contract.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4636: three checks show that the config's owner replaces a registered signer by a direct call (0x15821128); its question is answered and gone.
