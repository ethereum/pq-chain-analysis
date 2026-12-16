---
id: arttoken-2a87f19d-rotate-signer-before-migrating
format: 2
title: ArtToken's admin signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: The admin key is unset; once set, that signer moving to real code stops buy, and the main account
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  name: ArtToken
  code: verified
  code_url: https://etherscan.io/address/0x2a87f19dc4ff1633691813cca5b04690c3c22862#code
  copies: 1
  upgradeable: 'no'
  admin: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the admin signer with transferUniqueRole before that signer's account takes real code.
evidence_level: source
checks:
- id: buy
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/art-token/ArtToken.sol
  line: 109
  has: _requireValidSignature(uniqueRoleAccount(ADMIN_ROLE), structHash, params.deadline, params.signature);
  says: buy checks the permit signature against the ADMIN_ROLE unique role account
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/utils/EIP712.sol
  lines:
  - 59
  - 62
  has: address recovered = ECDSA.recover(digest, signature); if (recovered != signer)
  says: the signature is recovered with ECDSA and must equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0))
  says: the signer is recovered with the ecrecover precompile, and an empty result is an invalid signature
  for:
  - evidence-3
  - what
- id: invalid
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 166
  - 167
  has: else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
  says: an invalid recovery reverts the call
  for:
  - evidence-3
  - what
- id: stored
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/utils/role-system/RoleSystem.sol
  line: 115
  has: account = $._uniqueRoles[uniqueRole];
  says: the signer is read from the stored unique role mapping
  for:
  - evidence-1
  - what
- id: role-storage
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/utils/role-system/RoleSystemStorage.sol
  line: 18
  has: mapping(bytes32 role => address account) _uniqueRoles;
  says: the unique role account is kept in contract storage
  for:
  - evidence-1
  - what
- id: unset-revert
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/utils/role-system/RoleSystem.sol
  lines:
  - 117
  - 118
  has: if (account == address(0)) { revert RoleSystemZeroAddress();
  says: uniqueRoleAccount reverts while the unique role account is unset
  for:
  - evidence-2
  - what
- id: unset
  call: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  fn: uniqueRoleAccount(bytes32)(address)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  reverts_with: '0x9e66d53d'
  says: the ADMIN_ROLE signer is unset at the block
  for:
  - evidence-2
  - justification
  - what
- id: uninit
  storage: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 0
  says: the contract's initializer has not been called at the block
  for:
  - what
- id: init
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/art-token/ArtToken.sol
  lines:
  - 74
  - 76
  has: _initialize("DigitalOriginal", "DO");
  says: initialize sets the token name and symbol
  for:
  - notes
- id: init-base
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/art-token/ArtTokenBase.sol
  lines:
  - 20
  - 22
  has: function _initialize(string memory _name, string memory _symbol) internal initializer { __ERC721_init(_name,
    _symbol); }
  says: the initializer only sets the ERC721 name and symbol
  for:
  - notes
- id: supply
  call: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  fn: totalSupply()(uint256)
  is: 0
  says: no NFT has been minted at the block
  for:
  - what
- id: main
  call: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  fn: MAIN()(address)
  is: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  says: MAIN is the account that can set the admin role
  for:
  - action
  - admin
  - evidence-2
  - what
- id: main-version
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: VERSION()(string)
  is: 1.3.0
  says: the main account is a Gnosis Safe 1.3.0
  for:
  - what
- id: main-threshold
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 of its owners to execute a transaction
  for:
  - action
  - evidence-2
  - what
- id: main-owners
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: getOwners()(address[])
  is:
  - '0x11aeb2f71da312fc538df8edd26834500747d17e'
  - '0x1faffb49be6edbaeb5a83e7ee783e14241f4544d'
  - '0xd0d79b245de9130a46d3f6a20af5d8b3fac9d848'
  says: the Safe has three owners
  for:
  - action
  - evidence-2
  - what
- id: main-nonce
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: nonce()(uint256)
  is: 16
  says: the Safe's transaction nonce is 16, so it is live
  for:
  - notes
- id: owner1-code
  code: '0x11aeb2f71da312fc538df8edd26834500747d17e'
  is: empty
  says: this Safe owner has no code, so an ECDSA key controls it
  for:
  - notes
- id: owner2-code
  code: '0x1faffb49be6edbaeb5a83e7ee783e14241f4544d'
  is: empty
  says: this Safe owner has no code, so an ECDSA key controls it
  for:
  - notes
- id: owner3-code
  code: '0xd0d79b245de9130a46d3f6a20af5d8b3fac9d848'
  is: empty
  says: this Safe owner has no code, so an ECDSA key controls it
  for:
  - notes
- id: no-1271
  selector: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - notes
- id: no-1271-legacy
  selector: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract has no legacy ERC-1271 signature check
  for:
  - notes
- id: mint
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/art-token/ArtToken.sol
  line: 84
  has: function mint(address to, uint256 tokenId, string memory _tokenURI) external canMint
  says: mint uses the canMint modifier
  for:
  - notes
- id: mint-guard
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/art-token/ArtToken.sol
  lines:
  - 50
  - 56
  has: if (msg.sender != address(AUCTION_HOUSE)) { revert ArtTokenUnauthorizedAccount(msg.sender); }
  says: only the auction house can mint
  for:
  - notes
- id: constructor
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/art-token/ArtToken.sol
  line: 63
  has: constructor(address main, address auctionHouse, address usdc) RoleSystem(main)
  says: the contract is deployed directly with a constructor, not as an implementation
  for:
  - notes
- id: setter
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/utils/role-system/RoleSystem.sol
  lines:
  - 99
  - 104
  has: function transferUniqueRole(bytes32 uniqueRole, address to) external onlyMain
  says: transferUniqueRole sets the unique role account and only MAIN can call it
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: only-main
  source: '0x2a87f19dc4ff1633691813cca5b04690c3c22862'
  file: contracts/utils/role-system/RoleSystem.sol
  lines:
  - 32
  - 38
  has: if (msg.sender != MAIN) { revert RoleSystemNotMain(); }
  says: only the immutable main account can call transferUniqueRole
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2a87f19d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ArtToken is a dormant PQ-17 notice: buy checks an ECDSA signature from the stored admin-role
    key, which is unset at the block, and the live main account (a 2-of-3 Safe) can set it with transferUniqueRole.
    The study filed the row LOW; a migration notice is INFORMATIONAL, and the refuter agreed on every part, confirming
    the role is unset, the Safe can reopen it, and there is no ERC-1271 path. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: buy recovers with ECDSA and requires the stored admin key, which is unset at the block, and the main Safe can set it."
  claims: "3b5d2689bf06d6869618ead17208d823ad4e2d6dcae7fd3866422f219fa33302"
related: []
---

## What happens

ArtToken's buy takes an ECDSA signature from its stored admin key. At the block the key is unset, so buy reverts; the contract is uninitialized and no NFT has been minted. The main account, a 2-of-3 Safe, can set it; a signer whose account takes real code stops working until replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0x2a87f19dc4ff1633691813cca5b04690c3c22862#code) recovers the permit signature with ECDSA and requires it to equal the stored ADMIN_ROLE account.
- [RoleSystem](https://etherscan.io/address/0x2a87f19dc4ff1633691813cca5b04690c3c22862#code) leaves ADMIN_ROLE unset at the block; only MAIN, a 2-of-3 Safe, can set it with transferUniqueRole.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) stops a signature from an account with real code from recovering; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

buy (ArtToken.sol:94-109) calls _requireValidSignature(uniqueRoleAccount(ADMIN_ROLE), ...). _requireValidSignature (contracts/utils/EIP712.sol:44-64) recovers the signer with ECDSA.recover and requires it to equal that account. ECDSA.recover (OpenZeppelin ECDSA.sol:142-145, 166-167) calls ecrecover and reverts ECDSAInvalidSignature when it returns address(0). uniqueRoleAccount (RoleSystem.sol:112-120) reads _uniqueRoles[ADMIN_ROLE] and reverts RoleSystemZeroAddress while unset. transferUniqueRole (RoleSystem.sol:99-107) is onlyMain (lines 32-38) and writes _uniqueRoles[uniqueRole] = to. MAIN (line 16) reads 0x445458607007b26db4f80dcf0f26bd6e1a4af8a5. At the block ADMIN_ROLE is unset, the initializer slot and totalSupply are 0; MAIN is a Gnosis Safe 1.3.0 that can set the key. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the admin signer: neither isValidSignature selector is in the bytecode, and _requireValidSignature only calls ECDSA.recover (EIP712.sol:59-62).
- Ruled out: a direct path for buyers without the admin signature: buy always calls _requireValidSignature with uniqueRoleAccount(ADMIN_ROLE) (ArtToken.sol:109); mint is restricted to AUCTION_HOUSE by canMint (ArtToken.sol:50-56, 84).
- Ruled out: a closed path from the unset key: although uniqueRoleAccount(ADMIN_ROLE) reverts at the block, transferUniqueRole is onlyMain (RoleSystem.sol:32-38, 99-104), MAIN() reads 0x445458607007b26db4f80dcf0f26bd6e1a4af8a5, and that account is a Gnosis Safe 1.3.0 with threshold 2, three EOA owners and Safe nonce 16, so its owners can set the admin key at any time.
- Ruled out: an unused implementation or a copy: the address is not a proxy (no proxy slots, no DELEGATECALL, 16,360 bytes of code), the verified source has a constructor (ArtToken.sol:63), and the dossier lists no copies; the card is about this address alone.
- Ruled out: a later re-check after reliance: buy checks the permit in the same call that mints, so nothing is checked after another party acted.
- Ruled out: an activation-day break: the dossier holds no replay for this row, and no fixed gas amount appears in the verified source.
- Ruled out: a replay or real transaction: the dossier has no scan or replays for this row and no call in the last 90 days, so none is cited and the evidence level stays source.
- Ruled out: a second recovery site: ADMIN_ROLE appears only in buy (ArtToken.sol:40, 109); no other function calls _requireValidSignature.
- Ruled out: the initializer: initialize (ArtToken.sol:74-76) is callable by anyone at the block, but it only sets the name and symbol (ArtTokenBase.sol:20-22); it does not set roles or move funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
