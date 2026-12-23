---
id: origin-278a055f-rotate-signer-before-migrating
format: 2
title: Origin tokens stop minting if the root key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the root key's account moves to real code, and an admin can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x278a055fc548ec73cd7d048723028b6081c4a05d'
  name: Origin
  code: verified
  code_url: https://etherscan.io/address/0x36dde479dd3d17a086b95f561651be91f10f2e49#code
  proxy_of: '0x36dde479dd3d17a086b95f561651be91f10f2e49'
  copies: 4
  family: 9967039973d2dd09dda0d28bfd23bdb8
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the root key with setOriginRoot before moving the root key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x36dde479dd3d17a086b95f561651be91f10f2e49'
  file: contracts/Origin/Origin.sol
  line: 75
  has: if (digest.recover(approval.rootSignature) != OriginStorage.layout().root)
  says: the root signature is recovered with ECDSA and must equal the stored root key
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x36dde479dd3d17a086b95f561651be91f10f2e49'
  file: contracts/Origin/Origin.sol
  line: 91
  has: _checkSignatures(tokenId, digest, approval);
  says: mint checks the root signature
  for:
  - evidence-1
  - what
- id: burn
  source: '0x36dde479dd3d17a086b95f561651be91f10f2e49'
  file: contracts/Origin/Origin.sol
  line: 113
  has: _checkSignatures(tokenId, digest, approval);
  says: burn checks the root signature
  for:
  - evidence-1
  - what
- id: migrate
  source: '0x36dde479dd3d17a086b95f561651be91f10f2e49'
  file: contracts/Origin/Origin.sol
  line: 130
  has: _checkSignatures(tokenId, digest, approval);
  says: migrate, which moves a token, checks the root signature
  for:
  - evidence-1
  - what
- id: nt
  source: '0x36dde479dd3d17a086b95f561651be91f10f2e49'
  file: contracts/Origin/ERC721NTUpgradeable.sol
  line: 151
  has: 'revert("Origin: tokens are non-transferable");'
  says: 'ERC-721 transferFrom reverts: the tokens move only through migrate'
  for:
  - what
- id: setroot
  source: '0x36dde479dd3d17a086b95f561651be91f10f2e49'
  file: contracts/Origin/Origin.sol
  lines:
  - 63
  - 65
  has: function setOriginRoot(address root) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an account with the admin role can replace the root key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x278a055fc548ec73cd7d048723028b6081c4a05d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1f93d074280ad4c6fe6b15e3dd39f914b1d9bfa7'
  is: true
  says: 0x1f93d074 holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: root
  storage: '0x278a055fc548ec73cd7d048723028b6081c4a05d'
  slot: '0x09a7adaaf37e6bc3740e4a565e60e9be2d17003cba3f961d3304201416c88ff6'
  is: '0x0000000000000000000000002035c6de8ecb9fd972477fe3baa569ed69b98345'
  says: the stored root key is set
  for:
  - what
- id: rootcode
  code: '0x2035c6de8ecb9fd972477fe3baa569ed69b98345'
  is: empty
  says: the root key's account has no code at the block
  for:
  - notes
- id: paused
  call: '0x278a055fc548ec73cd7d048723028b6081c4a05d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-278a055f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: Origin proxy, mint, burn and migrate need one stored root key''s ECDSA signature;
    a live admin can replace it with setOriginRoot; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint, burn and migrate call _checkSignatures (Origin.sol:75 requires the root's ECDSA signature); setOriginRoot (63-65) lets the admin, holding the role at the block, replace the root."
  claims: "8de930976ec93215513bbd15a486362eef31f0526c43a9e5384395f6cf999a71"
related: []
---

## What happens

Minting, burning and moving these non-transferable tokens each need a signature from one stored root key, recovered with ECDSA. If that key's account moves to real code, all three stop; an EIP-7702 delegation keeps working. An admin can set a new root key.

## Evidence

- [_checkSignatures](https://etherscan.io/address/0x36dde479dd3d17a086b95f561651be91f10f2e49#code) recovers the root signature with ECDSA and reverts unless it matches the stored root key.
- [setOriginRoot](https://etherscan.io/address/0x36dde479dd3d17a086b95f561651be91f10f2e49#code) replaces the root key for an account with the admin role, which an account holds at this block.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running Origin. mint (line 91), burn (line 113) and migrate (line 130) each call _checkSignatures, which rejects a used nonce or an unset root, then requires digest.recover(rootSignature) to equal the stored root (line 75), else InvalidSignature. Under EIP-8151 a root account with real code recovers nothing, so all three revert. The root is stored at keccak256("originsecured.origin.storage.v1") + 4 and holds 0x2035c6de8ecb9fd972477fe3baa569ed69b98345 (no code, nonce 0: it signs off chain only). setOriginRoot (lines 63-65) replaces it for DEFAULT_ADMIN_ROLE; 0x1f93d074280ad4c6fe6b15e3dd39f914b1d9bfa7 holds that role at the block (granted in the deployment transaction). Tokens are non-transferable through ERC-721 (ERC721NTUpgradeable reverts transfers). The admin can also pause and upgrade (UUPS, _authorizeUpgrade onlyRole admin).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a root with code: _checkSignatures has none (line 75 compares the ECDSA recovery only).
- Ruled out: a direct path without the root signature: transfers revert in ERC721NTUpgradeable and there is no admin mint or burn (left as TODO in the source); only an upgrade would add one.
- Ruled out: a fixed gas amount: the recovery uses the ecrecover builtin, which forwards the gas needed.
- Ruled out: paused: paused() is false at the block.
- Ruled out: unset key: the root slot holds a nonzero address with no code.
- Ruled out: copies: the code-copy tables list no proxies running 0x36dde479 other than this address; the address has one row in runs.tsv with no proxies pointing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
