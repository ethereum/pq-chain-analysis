---
id: contract-4effb7b2-rotate-signer-before-migrating
format: 2
title: A wallet's registered signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a registered signer's account takes real code; the config's owner can register a replacement
  first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  code: bytecode
  code_url: https://etherscan.io/address/0x4effb7b2faa64b812aa6b2547fa8db41bbb22107#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the config's owner register a replacement signer for each wallet before that wallet's signer account
  takes real code.
evidence_level: bytecode
checks:
- id: deployed
  code: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  is: contract
  bytes: 4005
  says: the validator's runtime code at the block
  for:
  - notes
- id: sel-dispatch
  bytecode: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  has: 8063940d3840146100ef
  says: the entry dispatches on validateSignatureWithData(bytes32,bytes,bytes)
  for:
  - notes
- id: sel-walletsigner
  bytecode: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  has: 25d480ad
  says: the code calls the config's walletSigner(address)
  for:
  - evidence-1
  - what
- id: config-addr
  bytecode: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  has: 9134b93109e1854da690be9a4d7658b519e5ac2c
  says: the config proxy's address is a constant in the code
  for:
  - evidence-1
- id: prefix
  bytecode: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes with the EIP-191 personal-sign prefix for a 32-byte digest
  for:
  - notes
- id: ecrec-gas
  bytecode: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  has: 60015afa
  says: ecrecover is called with all remaining gas (address, then GAS, then STATICCALL), no fixed gas
  for:
  - evidence-1
  - what
- id: no-erc1271
  bytecode: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  has: 1626ba7e
  says: the final ERC-1271 isValidSignature selector is absent from the code
  absent: true
  for:
  - what
- id: p256
  bytecode: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  has: c2b78104907f722dabac4c69f826a522b2754de4
  says: the passkey path verifies P-256 against this fixed verifier contract
  for:
  - what
- id: pre100
  bytecode: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  has: 6101005afa
  says: the P-256 check first tries the precompile at 0x0100 with all remaining gas
  for:
  - what
- id: config
  call: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  fn: CONFIG()(address)
  is: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  says: CONFIG() returns the config proxy
  for:
  - what
- id: module7
  call: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  fn: isModuleType(uint256)(bool)
  args:
  - 7
  is: true
  says: the module advertises the stateless-validator interface that accounts call
  for:
  - what
  - whose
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
- id: firstcall
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0xb55b70660000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the first call the module makes to the config answers true for validation type 0 at the block
  for:
  - notes
- id: owner
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  fn: owner()(address)
  is: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  says: the config's owner at the block, an externally owned account
  for:
  - evidence-2
  - justification
- id: owngate
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0x158211280000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000d0c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000022dd'
  from: '0x0000000000000000000000000000000000000c01'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000c01'
  says: the config's batch write of wallet signers reverts with OwnableUnauthorizedAccount unless the caller is
    the owner
  for:
  - evidence-2
- id: ownreplace
  call: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  data: '0x000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb':
      code: '0x6100c4610069600039600060006100c460006000739134b93109e1854da690be9a4d7658b519e5ac2c63fffffffff15061002461012d61010039610020610140610024610100739134b93109e1854da690be9a4d7658b519e5ac2c63fffffffffa50610020610140f3158211280000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000d0c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000022dd25d480ad0000000000000000000000000000000000000000000000000000000000000d0c'
    '0x9134b93109e1854da690be9a4d7658b519e5ac2c':
      stateDiff:
        '0x3bf159e90de38acd033829900b1644c4e7b02c1b125e792610bf06cc38698235': '0x00000000000000000000000000000000000000000000000000000000000011ce'
  is: '0x00000000000000000000000000000000000000000000000000000000000022dd'
  says: 'with code at the owner and the wallet''s key pre-set via the overrides: the owner''s batch write replaces
    a registered signer'
  for:
  - action
  - justification
  - what
- id: selfset-once
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0x4b04ad5100000000000000000000000000000000000000000000000000000000000022dd'
  from: '0x0000000000000000000000000000000000000d0c'
  override:
    '0x9134b93109e1854da690be9a4d7658b519e5ac2c':
      stateDiff:
        '0x264316a63a509a92fbd4ff43a28dd0e13e3a6ad34292632fb980dc8d4aa8028e': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x3bf159e90de38acd033829900b1644c4e7b02c1b125e792610bf06cc38698235': '0x00000000000000000000000000000000000000000000000000000000000011ce'
  reverts_with: '0xe6c4247b'
  says: 'a wallet''s own registration call reverts when a signer is already registered: the wallet cannot replace
    its key'
  for:
  - action
- id: ownernonce
  nonce: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  min: 1
  says: the config's owner has sent transactions, a live key
  for:
  - action
  - evidence-2
- id: implslot
  storage: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc831507e4af142580de7aaab1d71c9a42ced9528'
  says: the config is an upgradeable proxy to this implementation
  for:
  - notes
- id: sib-bytes
  code: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  is: contract
  bytes: 4127
  says: the sibling validator's runtime code at the block, 122 bytes longer than this one
  for:
  - notes
- id: sib-config
  bytecode: '0x690873dd0d067284669d7a842ae64d8e66ef33ae'
  has: 9134b93109e1854da690be9a4d7658b519e5ac2c
  says: the sibling runs against the same config proxy
  for:
  - notes
- id: sel-firstcall
  bytecode: '0x4effb7b2faa64b812aa6b2547fa8db41bbb22107'
  has: b55b7066
  says: the code calls the config's per-validation-type flag before checking the signature
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4effb7b2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A validator module (unverified bytecode, selector 0x940d3840) that smart accounts call from their
    entry-point validation: it recovers the signature and compares it with the signer the shared config contract
    registers for the calling wallet; a wallet sets its own signer once, and only the config''s live owner can replace
    an already-registered one (shown by an executed write-then-read through the owner-gated batch setter); the passkey
    branch runs P-256 and keeps working. PQ-17, INFORMATIONAL: a migration notice with no unfixed reason — the config''s
    owner registers replacement keys, so the amended text covers the contract and the card is on the sweep''s path
    to fixed/. The census''s no-vouch claim was corrected per patterns.md PQ-17''s owner rulings. The author''s
    draft was accepted; the refuter agreed after disassembling the module (no ERC-1271 selector, no code-size branch,
    all staticcalls to fixed targets) and re-running the owner path. The model check accepted. The card is a candidate:
    the code is unverified; it is the same logic as the sibling card contract-690873dd in a different compilation,
    and each address carries its own card.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the module recovers and compares against the config's per-wallet signer with no ERC-1271 path, the passkey branch never touches ecrecover, the owner-gated batch setter executed as a write-then-read replaces a set signer while a wallet's own self-registration cannot, and the owner is a live key, so the covered reading with no unfixed stands"
  claims: "bed209d143a4924f2aba7f36c67d297a08adc829130822b31db74ff4602d8cc4"
related: []
---

## What happens

Smart accounts check their owner's signature here against a signer the config contract registers for them. When that signer's account takes real code, the recovery returns nothing and the check fails until the key is replaced. Passkey signers are checked with P-256 and keep working.

## Evidence

- [The module](https://etherscan.io/address/0x4effb7b2faa64b812aa6b2547fa8db41bbb22107#code) recovers the signature and compares it with the registered signer the config returns for the caller.
- [The config](https://etherscan.io/address/0x9134b93109e1854da690be9a4d7658b519e5ac2c#code) answers walletSigner per wallet; a wallet sets its own signer once, replacing needs the owner, and is live.

## Reviewer notes

### Mechanism

validateSignatureWithData(bytes32,bytes,bytes) calls the config contract (a constant in the code) and requires a true answer; the config keeps a per-type flag for numbers below 3 (type 0 answers true at the block). The secp256k1 path hashes the given hash with the EIP-191 personal-sign prefix, requires a 65-byte signature and calls ecrecover with all remaining gas, then requires the recovered address to equal the config's walletSigner(msg.sender) answer, masked to 20 bytes; on a match it returns true. Otherwise it falls through to the passkey path: it dispatches on a key-type byte (1, 8, 16), parses WebAuthn clientDataJSON and verifies P-256 against the precompile at 0x0100 and two verifier contracts. The config is an upgradeable proxy; each wallet's signer sits at keccak256(abi.encode(wallet, 4)); a wallet registers its own signer only while that slot is empty. Its owner-gated batch call writes the signer for arrays of wallets, replacing an existing key; other callers revert with OwnableUnauthorizedAccount; the owner is a live EOA. Under the amended EIP-8151 the recovery returns nothing once the registered signer's account takes real code; its code does not run in the wallet's validation flow, so the check fails until the owner registers a new key. The sibling code (0x690873dd...) carries the same selectors, config constant and verifier constants in other bytes: same logic, different compilation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed-gas recovery: ecrecover and sha256 get all remaining gas (precompile address, then GAS, then STATICCALL).
- Ruled out: An ERC-1271 path for a signer with code: the secp256k1 path requires a 65-byte signature and recovers it with ecrecover; the final isValidSignature selector is absent.
- Ruled out: The config or its implementation as the affected address: the recovery happens in this row's code; the config only serves the keys.
- Ruled out: Copies: the dossier lists none for this code.
- Ruled out: A closed path: the config's owner is live and its owner-gated batch call replaces a registered signer (executed), so the rotation stays open.
- Ruled out: A different module from the sibling row: the sibling's code carries the same selectors, config constant and verifier constants; only the byte length and the metadata hash differ.

### Questions

- Which wallets call this module today: the dossier holds no use data; the row came from the census's trace sample.
- What the validation-type number (below 3) in the third argument means; type 0's flag answers true at the block.
- The fields of the signature wrapper and data struct: the decode could not be fully mapped, so a failing user operation was not replayed end to end.
- Whether any wallet has a registered signer: the mapping cannot be enumerated without logs.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
