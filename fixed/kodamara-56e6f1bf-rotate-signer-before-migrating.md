---
id: kodamara-56e6f1bf-rotate-signer-before-migrating
format: 2
title: Kodamara mints stop if the mint signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; an admin can set a new signer with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56e6f1bffde5dccd9a183585ce31f2902fc52707'
  name: Kodamara
  project: yuga-labs
  code: verified
  code_url: https://etherscan.io/address/0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622#code
  proxy_of: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have an admin-role member call setSigner with a new key before the current signer's account moves to real
  code.
evidence_level: source
checks:
- id: verify
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  lines:
  - 101
  - 103
  has: if (!_verify(msg.sender, nonce, fragmentIds, itemAmounts, signature)) { revert MismatchedSignature();
  says: mint reverts unless the signature verifies for the caller, the nonce and the listed items
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  lines:
  - 132
  - 137
  has: return signer == keccak256(abi.encodePacked(
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  line: 137
  has: )).toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with the ECDSA library over the prefixed hash
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recover uses the ecrecover builtin
  for:
  - what
- id: ozver
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.9.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin 4.9.0
  for:
  - what
- id: nonce
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  lines:
  - 105
  - 107
  has: if (currentNonce[msg.sender] >= nonce) { revert AlreadyClaimed();
  says: a signed mint is refused unless its nonce is above the caller's stored nonce
  for:
  - what
- id: burn
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  lines:
  - 109
  - 114
  has: mara.burn(maraId); catalyst.burn(catalystId);
  says: the caller must own the Mara and the Catalyst, and mint burns both
  for:
  - what
- id: mint
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  line: 117
  has: _mint(msg.sender, maraId);
  says: a valid mint gives the caller the Kodamara with the Mara's id
  for:
  - what
- id: hook
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  lines:
  - 224
  - 233
  has: revert IRegistry.NotAllowed();
  says: every mint and transfer reverts unless the registry allows the caller
  for:
  - what
- id: hookreg
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  line: 203
  has: return registry.isAllowedOperator(operator);
  says: the hook asks the stored registry's isAllowedOperator
  for:
  - what
- id: hookmint
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  line: 273
  has: _beforeTokenTransfer(address(0), to, tokenId, 1);
  says: minting runs the transfer hook
  for:
  - what
- id: setsigner
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  lines:
  - 170
  - 175
  has: function setSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) { signer = _signer;
  says: the admin role can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: upgrade
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  lines:
  - 250
  - 255
  has: function _authorizeUpgrade(address newImplementation) internal virtual override onlyRole(DEFAULT_ADMIN_ROLE)
    {}
  says: upgrades are authorised by the admin role
  for:
  - notes
- id: uups
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol'
  lines:
  - 74
  - 75
  has: function upgradeTo(address newImplementation) public virtual onlyProxy { _authorizeUpgrade(newImplementation);
  says: upgradeTo replaces the code once that authorisation passes
  for:
  - notes
- id: team
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  line: 19
  has: Y u g a
  says: the verified source's banner reads Yuga
  for:
  - project
  - what
- id: team2
  source: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  file: contracts/contracts-upgradeable/Kodamara.sol
  line: 20
  has: L a b s
  says: the banner's next line reads Labs, so the source names Yuga Labs
  for:
  - project
  - what
- id: no1271
  bytecode: '0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: signer
  call: '0x56e6f1bffde5dccd9a183585ce31f2902fc52707'
  fn: signer()(address)
  is: '0x155e46665a89f8282dbbea3daf5b4236250bdcdf'
  says: the stored mint signer at the block
  for:
  - action
  - evidence-2
  - what
- id: signercode
  code: '0x155e46665a89f8282dbbea3daf5b4236250bdcdf'
  is: empty
  says: the signer has no code at the block, so its key signs today
  for:
  - evidence-2
  - what
- id: admincount
  call: '0x56e6f1bffde5dccd9a183585ce31f2902fc52707'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 2
  says: the admin role has two members
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin0
  call: '0x56e6f1bffde5dccd9a183585ce31f2902fc52707'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x6f8f2ac3b7b72e6c31c3acec594b354fd37d0c26'
  says: the admin role's first member
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin1
  call: '0x56e6f1bffde5dccd9a183585ce31f2902fc52707'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1
  is: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  says: the admin role's second member
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mara
  call: '0x56e6f1bffde5dccd9a183585ce31f2902fc52707'
  fn: mara()(address)
  is: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  says: the Mara token whose ownership mint checks and which it burns
  for:
  - evidence-2
  - what
- id: catalyst
  call: '0x56e6f1bffde5dccd9a183585ce31f2902fc52707'
  fn: catalyst()(address)
  is: '0x41e4a828630dd4729fc010e9483cd900bb37fc79'
  says: the Catalyst token whose ownership mint checks and which it burns
  for:
  - evidence-2
  - what
- id: registry
  call: '0x56e6f1bffde5dccd9a183585ce31f2902fc52707'
  fn: registry()(address)
  is: '0x2d3ebffce89a69529e25aee01cadf1549d8aa90e'
  says: the registry the transfer hook asks
  for:
  - what
- id: maraburn
  call: '0x3bdca51226202fc2a64211aa35a8d95d61c6ca99'
  data: '0x42966c68ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  from: '0x56e6f1bffde5dccd9a183585ce31f2902fc52707'
  reverts_with: 'ERC721: invalid token ID'
  says: a Mara burn sent from this contract passes the sender gate and fails only on the unknown token id
  for:
  - evidence-2
  - what
- id: catburn
  call: '0x41e4a828630dd4729fc010e9483cd900bb37fc79'
  data: '0x42966c68ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  from: '0x56e6f1bffde5dccd9a183585ce31f2902fc52707'
  reverts_with: 'ERC721: invalid token ID'
  says: a Catalyst burn sent from this contract passes the sender gate and fails only on the unknown token id
  for:
  - evidence-2
  - what
- id: regallow
  call: '0x2d3ebffce89a69529e25aee01cadf1549d8aa90e'
  fn: isAllowedOperator(address)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: the registry allows a caller that is the transaction's own sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56e6f1bf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kodamara proxy: mint burns the caller''s Mara and Catalyst and needs an ECDSA signature from
    the one stored signer (OpenZeppelin 4.9.0 recover, no ERC-1271 path); the admin role, with two members at the
    block, replaces the key with setSigner. The mint is open at the block: the signer is set and has no code, both
    burn gates accept this contract and the registry allows an ordinary sender. PQ-17 INFORMATIONAL: the signer
    rotates before moving its account to real code. The team name rests on the verified source''s banner. No correction
    by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs ECDSA.recover to equal the stored signer, no other mint path; the admin role's setSigner replaces it; stated open: signer set without code, both burn gates and the registry pass"
  claims: "7961a7c97c4385763c480fed9c0320d82e67a5e7a6349865f31fe580a8e0f91b"
related: []
---

## What happens

Yuga Labs' Kodamara mints to a caller who burns a Mara and a Catalyst, only with an ECDSA signature from one stored signer key. The mint is open at the block. If the signer's account takes real code, mints fail until an admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x37a35c2c8a29a099c3eb75affec9b3bfb7d37622#code) reverts unless ECDSA recovers the stored signer; setSigner, open to the admin role, replaces that signer.
- The [signer](https://etherscan.io/address/0x155e46665a89f8282dbbea3daf5b4236250bdcdf) has no code at the block; the admin role has two members; Mara and Catalyst accept burns from this contract.

## Reviewer notes

### Mechanism

An EIP-1967 proxy (UUPS) for Kodamara 1.0.0. mint first calls _verify (Kodamara.sol 121-138): it hashes the caller, nonce and both arrays, adds the eth-signed prefix and compares OpenZeppelin 4.9.0 ECDSA.recover (the ecrecover builtin, no ERC-1271 branch) with the stored signer; a mismatch reverts (101-103). Then the nonce must exceed the caller's stored one (105-107), the caller must own the Mara and the Catalyst (109-111), both are burned (113-114) and the Kodamara with the Mara's id is minted (117); the transfer hook asks the registry about the caller (214-234). No flag, window or supply cap is on the path. setSigner (170-175), setMara (177-182) and _authorizeUpgrade (250-255) are gated by DEFAULT_ADMIN_ROLE. At block 26,438,999: signer 0x155e4666...bdcdf has no code; the role has two members, 0x6f8f2ac3...0c26 and 0xac40822f...ca40 (code not read; neither is zero); a burn sent as this contract to Mara 0x3bdca512...ca99 and Catalyst 0x41e4a828...fc79 reverts only with 'ERC721: invalid token ID', so both sender gates pass; registry 0x2d3ebffc...a90e allows a caller that is the transaction's sender. Not read: how many Maras and Catalysts remain to burn.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _verify only compares OpenZeppelin 4.9.0 ECDSA.recover with the stored signer; the source has no isValidSignature and the code no 0x1626ba7e.
- Ruled out: a direct path without a signature: the only _mint call is in mint (line 117), after _verify.
- Ruled out: a rated rechecked signature: it is checked in the call that burns and mints.
- Ruled out: breaking by itself: the ecrecover builtin, no gas amount fixed in the source; the dossier has no scan or replays for this row (added in review).
- Ruled out: an unused or dormant address: signer, role members and the three contracts are set and the guards pass. No use data in the dossier; an explorer lists transfers in December 2026 and its latest mint in block 22,717,971, June 2025 (leads, not checked).
- Ruled out: other proxies of this implementation (0xdff4f02e...ce2d, 0xc775510c...d846, origin row's scan) are their own rows.
- Ruled out: "holds nothing" is not claimed: an explorer lists 1 unpriced HEX sent here (a lead, not read); no function of this code moves tokens out.
- Ruled out: what the admin members are is not claimed: 0xac40822f...ca40 is the admin Safe in Mara's and Catalyst's filed cards (a lead), the other is not identified; the header's admin stays empty, as it takes one address.
- Ruled out: the registry read at the block differs from the proxy's creation argument on Sourcify (0x4fc5da46...d622, a lead); this code has no setter for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
