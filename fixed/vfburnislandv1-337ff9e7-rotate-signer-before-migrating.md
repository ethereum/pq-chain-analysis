---
id: vfburnislandv1-337ff9e7-rotate-signer-before-migrating
format: 2
title: NFT burn deposits stop if the burn signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the burn signer's account moves to real code; the access admin replaces it by a direct call."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  name: VFBurnIslandV1
  code: verified
  code_url: https://etherscan.io/address/0x337ff9e7569388df57f8e16f072e9ec4eebb1733#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: "Replace the burn signer with setBurnSigner from the access admin 0xefbf105c before the signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  file: contracts/examples/VFBurnIslandV1.sol
  line: 184
  has: address signer = txHash.toEthSignedMessageHash().recover(signature);
  says: the burn signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  file: contracts/examples/VFBurnIslandV1.sol
  line: 185
  has: return signer == _burnSigner;
  says: the recovered address must equal the one stored burn signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  file: contracts/examples/VFBurnIslandV1.sol
  lines:
  - 94
  - 96
  has: revert InvalidBurnSignature();
  says: sendTokensToBurnIsland reverts when the signature does not match
  for:
  - evidence-1
  - what
- id: pull
  source: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  file: contracts/examples/VFBurnIslandV1.sol
  lines:
  - 112
  - 117
  has: IBurnVF(contractAddress).transferFrom(
  says: after the checks, each NFT is pulled from the caller into this contract
  for:
  - what
- id: setter
  source: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  file: contracts/examples/VFBurnIslandV1.sol
  lines:
  - 52
  - 54
  has: function setBurnSigner(address signer) external onlyRole(getAdminRole()) {
  says: setBurnSigner replaces the burn signer, for the admin role
  for:
  - evidence-2
  - justification
  - what
- id: role
  source: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  file: contracts/extensions/accesscontrol/AccessControlVFExtension.sol
  line: 17
  has: _controlContract.checkRole(role, _msgSender());
  says: onlyRole asks the linked access contract whether the caller holds the role
  for:
  - evidence-2
  - what
- id: control
  storage: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  slot: 0
  is: '0x000000000000000000000000cdf831868185c4e92433b2f66a88123523011ecf'
  says: the linked access contract at the block
  for:
  - evidence-2
  - what
- id: signer
  storage: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  slot: 3
  is: '0x00000000000000000000000091e29c8cfdc161217d75286188507f07a576629b'
  says: the stored burn signer at the block is set
  for:
  - what
- id: signer-code
  code: '0x91e29c8cfdc161217d75286188507f07a576629b'
  is: delegation
  target: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  says: the burn signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: admin-role
  call: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  fn: getAdminRole()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: setBurnSigner asks for role 0x00
  for: [justification, action, notes]
- id: admin
  call: '0xcdf831868185c4e92433b2f66a88123523011ecf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  is: 'true'
  says: 0xefbf105c holds that role in the access contract
  for: [justification, action, notes]
- id: admin-code
  code: '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  is: empty
  says: the admin's account has no code
  for: [justification, notes]
- id: admin-live
  nonce: '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  min: 4755
  says: the admin's account has sent 4,755 transactions
  for: [justification, notes]
- id: admin-replaces
  call: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  data: '0xfdb346f30000000000000000000000007e57000000000000000000000000000000000abc'
  from: '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  is: '0x'
  says: setBurnSigner with a new key passes from the admin, a direct call
  for: [justification, action, evidence-2, notes]
- id: stranger-refused
  call: '0x337ff9e7569388df57f8e16f072e9ec4eebb1733'
  fn: setBurnSigner(address)()
  args: ['0x7e57000000000000000000000000000000000abc']
  from: '0x7777777777777777777777777777777777777713'
  reverts_with: 'missing role'
  says: an account without the role is refused
  for: [justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-337ff9e7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (admin of the access contract not established): VFBurnIslandV1 burn
    deposits check one stored burn signer; an access admin can setBurnSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "eb3649c0aca5913568b310fb15f1a3f0d1ecfb8979c9952a19dfc681e9fad9e0"
related: []
---

## What happens

This contract takes holders' NFTs for a burn only with a signature from one stored burn signer key, checked with ECDSA. If that key's account moves to real code, every deposit is refused; its EIP-7702 delegation keeps working. An access contract admin can replace the key with setBurnSigner.

## Evidence

- [sendTokensToBurnIsland](https://etherscan.io/address/0x337ff9e7569388df57f8e16f072e9ec4eebb1733#code) reverts unless the recovered signer equals the stored burn signer.
- [setBurnSigner](https://etherscan.io/address/0x337ff9e7569388df57f8e16f072e9ec4eebb1733#code) replaces the burn signer and is open to the admin role of the access contract.

## Reviewer notes

### Mechanism

sendTokensToBurnIsland (VFBurnIslandV1.sol lines 77-119) hashes eruptionId, burnId, the caller, the NFT contract, the token ids and a nonce, and _isValidBurnSignature (lines 180-186) recovers the eth-signed hash with OpenZeppelin ECDSA and compares it with _burnSigner (storage slot 3, set to 0x91e29c8c... at the block). A mismatch reverts with InvalidBurnSignature (lines 94-96) before the eruption window checks and the transferFrom of each NFT to this contract. setBurnSigner (lines 52-54) replaces _burnSigner under onlyRole(getAdminRole()), which asks the access contract in slot 0 (0xcdf83186...) checkRole; the admin role there is 0x00. Under EIP-8151 a signer account with real code recovers nothing, so every deposit would revert until an admin sets a new key. The signer account holds an EIP-7702 delegation at the block, which still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _isValidBurnSignature has only the ECDSA comparison (lines 184-185).
- Ruled out: an unset key: slot 3 holds a nonzero burn signer at the block.
- Ruled out: a proxy or an implementation used only by others: the tool read no proxy slots and no DELEGATECALL; the burn signer and access contract are set in this address's own storage.
- Ruled out: locked NFTs: returnTokens and withdrawToken let the admin role move NFTs out without the burn signer (lines 147-167 and the withdraw extension), so the notice's impact is liveness.

- The admin: hasRole(0x00) on the access contract is true for 0xefbf105c, an account without code that has sent 4,755 transactions. setBurnSigner with a new key passes from it and is refused to a stranger, so it replaces the signer by a direct call.
- Not established: whether an eruption is open at the block (eruptionConfig is keyed by strings the contract does not list), and which NFTs it holds. Neither decides coverage: the impact is liveness, and the admin's returnTokens and withdrawToken move NFTs out without the burn signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the access contract has neither getRoleMemberCount nor owner(); no candidate for its admin role (0x00) found without a wider log scan. The open question stands.
- 2026-12-29: back from triage/ to fixed/ (#6276): a live admin holds role 0x00 and replaces the burn signer by a direct setBurnSigner call, which PQ-17 covers.
