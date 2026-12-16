---
id: sylvester-a615197e-rotate-signer-before-migrating
format: 2
title: Dormant Sylvester signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no account holds SIGNER; the live admins can grant it, and a signer with real code fails.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  name: Sylvester
  code: verified
  code_url: https://etherscan.io/address/0xa615197ef7e9a4613778099dce0a5f29999af73a#code
  copies: 4
  family: 61e55270db9476b4279e027f1dd116e4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the SIGNER role to a new key and revoke the old one before moving any signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: contracts/v2/NiftysERC721A.sol
  lines:
  - 96
  - 98
  has: address signer = hashMintData(to, quantity, nonce, expires) .toEthSignedMessageHash() .recover(sig);
  says: validateSignature recovers the mint authorization signer with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: contracts/v2/NiftysERC721A.sol
  line: 99
  has: return hasRole(SIGNER, signer);
  says: the recovered account must hold the SIGNER role
  for:
  - evidence-1
  - justification
  - what
- id: signerconst
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: contracts/v2/utils/NiftysAccessControl.sol
  line: 12
  has: bytes32 public constant SIGNER = keccak256('SIGNER');
  says: SIGNER is a role hash stored in AccessControl, not a fixed address
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: authmint
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: contracts/v2/NiftysERC721A.sol
  line: 127
  has: if (validateSignature(to, quantity, nonce, expires, sig) == false) revert Unauthorized();
  says: authorizedMint rejects the call unless validateSignature passes
  for:
  - evidence-1
  - what
- id: mintcall
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: contracts/v2/NiftysERC721A.sol
  line: 132
  has: _mint(to, quantity);
  says: authorizedMint mints the requested quantity to the recipient
  for:
  - evidence-1
  - what
- id: grant
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 129
  - 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole gives a role only to the role's admin role holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 142
  - 143
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: revokeRole removes a role only for the role's admin role holder
  for:
  - action
  - evidence-2
  - what
- id: grant-sel
  selector: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: grantRole(bytes32,address)
  says: the deployed code contains grantRole(bytes32,address)
  for:
  - action
  - evidence-2
- id: no1271
  bytecode: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: paused
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: max
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: maxIssuance()(uint256)
  is: 0
  says: maxIssuance is 0, so no supply cap is set
  for:
  - evidence-3
  - what
- id: supply
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply is 0 at the block
  for:
  - evidence-3
  - what
- id: slot0
  storage: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  slot: '0x0'
  is: 1
  says: the mint counter is 1, the starting value for token id 1
  for:
  - evidence-3
  - what
- id: slot1
  storage: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  slot: '0x1'
  is: 0
  says: the burn counter is 0 at the block
  for:
  - evidence-3
  - what
- id: startid
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: contracts/v2/NiftysERC721A.sol
  lines:
  - 137
  - 139
  has: function _startTokenId() internal view virtual override returns (uint256) { return 1; }
  says: token ids start at 1
  for:
  - evidence-3
  - what
- id: supplysrc
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: contracts/v2/721ALib/ERC721A.sol
  line: 127
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply is the mint counter minus burns and the start id
  for:
  - evidence-3
  - what
- id: signer-hash
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: SIGNER()(bytes32)
  is: '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  says: the deployed SIGNER getter returns the role hash
  for:
  - notes
- id: roleadmin
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the SIGNER role's admin role is the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-owner
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  is: true
  says: the owner account holds the default admin role
  for:
  - action
  - justification
- id: admin2
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x53232f9a89cde9032491a4dd70ecb60edb8aa391'
  is: true
  says: the admin account holds the default admin role
  for:
  - action
  - justification
- id: owner-code
  code: '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  is: empty
  says: the owner account has no code, so an ECDSA key controls it
  for:
  - action
  - justification
- id: admin2-code
  code: '0x53232f9a89cde9032491a4dd70ecb60edb8aa391'
  is: empty
  says: the admin account has no code, so an ECDSA key controls it
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  is: 205
  says: the owner account has sent 205 transactions by the block
  for:
  - notes
- id: admin2-nonce
  nonce: '0x53232f9a89cde9032491a4dd70ecb60edb8aa391'
  is: 9
  says: the admin account has sent 9 transactions by the block
  for:
  - notes
- id: owner-slot
  storage: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  slot: '0xd'
  is: '0x000000000000000000000066faba8c638bc8f336450d3523568da0f4f7a77100'
  says: slot 13 packs the owner account and the paused flag false
  for:
  - notes
- id: signer-owner
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  is: false
  says: the owner account does not hold the SIGNER role at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-admin
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x53232f9a89cde9032491a4dd70ecb60edb8aa391'
  is: false
  says: the admin account does not hold the SIGNER role at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-operator
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x5eacd383b4e8340d7f7f9c2ff076217a7ed89610'
  is: false
  says: the default operator does not hold the SIGNER role at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-relay
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  is: false
  says: the relay contract does not hold the SIGNER role at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-royalty
  call: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x76584bce7eb23aaeefd0eb20a02bf0e626aacc72'
  is: false
  says: the royalty recipient does not hold the SIGNER role at the block
  for:
  - evidence-3
  - justification
  - what
- id: minter
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: contracts/v2/utils/NiftysAccessControl.sol
  lines:
  - 21
  - 24
  has: require(hasRole(MINTER, _msgSender()), 'sender must have the MINT role');
  says: the isMinter modifier requires the MINTER role
  for:
  - notes
- id: mintfunc
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: contracts/v2/NiftysERC721A.sol
  line: 102
  has: function mint(address to, uint256 quantity) external isMinter whenNotPaused {
  says: mint needs the MINTER role and is paused-gated
  for:
  - notes
- id: rolemap
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 83
  - 85
  has: function hasRole(bytes32 role, address account) public view override returns (bool) { return _roles[role].members[account];
    }
  says: role membership is read one address at a time by hasRole
  for:
  - notes
- id: defaultop
  source: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  file: contracts/v2/utils/NiftysDefaultOperators.sol
  line: 51
  has: _revokedDefaultOperators[_msgSender()][_defaultOperator] = true;
  says: revokeDefaultOperator marks the caller's default operator revoked, not the signer role
  for:
  - notes
- id: signer-logs
  logs: '0xa615197ef7e9a4613778099dce0a5f29999af73a'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  from: 15579750
  count: 0
  says: no RoleGranted log granted the SIGNER role from deployment to the block
  for:
  - action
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
- who: r-a615197e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/justification/action: no address holds the SIGNER role at the block (it was never granted:
    the constructor granted only DEFAULT_ADMIN_ROLE, ADMIN and MINTER, and only setMaxIssuance, setContractURI and
    setBaseURI followed), so ''the role admin can replace that key'', ''replace that signer first'' and ''any current
    signer'' presuppose a signer that is unset; the card should state the signer path is dormant and the live DEFAULT_ADMIN_ROLE
    holders can grant SIGNER.; evidence-3: the state bullet sh (the card was edited after this answer)'
- who: reader-130, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): Sylvester mints on an ECDSA signature recovering
    to a holder of SIGNER. No RoleGranted log ever granted SIGNER from deployment (block 15,579,750) to the block,
    and hasRole(SIGNER) is false for the owner, admin, default operator, relay and royalty recipient, so the signed
    mint path is dormant, not closed: the two live default-admin accounts (code-less, nonces 205 and 9) can grant
    the role with grantRole. A signer account taking real code stops recovering until replaced, a 7702 delegation
    keeps working. Correction after refuter: the draft implied a current signer; I corrected it to state the dormancy
    and added the signer-logs check, submitted until ACCEPTED, kept the first answer as refute-before-edit.json.
    Refuter''s objection resolved; no open questions.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: authorizedMint checks ECDSA against SIGNER role; no account holds SIGNER at the block (no RoleGranted log, five tied addresses false) so dormant, with live admins able to grant; no ERC-1271."
  claims: "0283b40ccddbf1ea2f5cebf04d7aa8a275e924b52d42c4a4054cc04e8b961828"
related: []
---

## What happens

Sylvester mints on an ECDSA signature from a SIGNER role holder. No account holds SIGNER at the block: dormant, not closed, and the live admins can grant it. A signer with real code stops recovering; a 7702 delegation keeps working. It is unpaused, uncapped and unminted.

## Evidence

- [authorizedMint](https://etherscan.io/address/0xa615197ef7e9a4613778099dce0a5f29999af73a#code) mints when a signature recovers with ECDSA to an account holding the SIGNER role; the check never asks that account.
- [grantRole](https://etherscan.io/address/0xa615197ef7e9a4613778099dce0a5f29999af73a#code) lets the role admin grant the signer role to another key, and revokeRole removes it.
- At the block [Sylvester](https://etherscan.io/address/0xa615197ef7e9a4613778099dce0a5f29999af73a#readContract) is unpaused, has no supply cap, has minted no tokens, and no account holds the SIGNER role.

## Reviewer notes

### Mechanism

validateSignature (NiftysERC721A.sol lines 89-100) hashes (to, quantity, nonce, expires) with hashMintData, recovers with toEthSignedMessageHash().recover(sig) (lines 96-98; ECDSA.sol line 170 calls ecrecover), and returns hasRole(SIGNER, signer) on line 99. SIGNER is keccak256('SIGNER') (NiftysAccessControl.sol line 12). authorizedMint (lines 120-133) reverts Unauthorized unless validateSignature passes, checks expiry and nonce, then mints. Neither ERC-1271 selector is in the deployed code, so the signer account is never asked. grantRole and revokeRole (AccessControl.sol lines 129-143) change role holders for the role's admin role; getRoleAdmin(SIGNER) is DEFAULT_ADMIN_ROLE, held by owner 0x66FaBa8c638BC8F336450D3523568da0F4F7a771 and admin 0x53232f9a89cde9032491a4dd70ecb60edb8aa391, both code-less with nonces. At the block: paused false, maxIssuance 0, totalSupply 0, slot 0 = 1, slot 1 = 0 (start id 1), slot 13 holds the owner and paused false. hasRole(SIGNER) is false for the owner, admin, default operator, relay and royalty recipient; no RoleGranted log grants SIGNER, so no account holds it; the path is dormant, and the two live default-admin accounts can grant it. Under EIP-8151 ecrecover returns no address for an account with real code, so such a signer cannot sign; an EIP-7702 delegation recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 path: neither 1626ba7e nor 20c13b0b is in the deployed code; validateSignature recovers with ECDSA and never tests the signer's code.
- Ruled out: Fixed gas: the source uses Solidity ecrecover, which forwards all gas; no fixed-gas staticcall is in the contract.
- Ruled out: Rechecked later (PQ-15): authorizedMint checks the signature in the same call that mints; no other party acts on it first.
- Ruled out: Direct path: mint and mintBatch require the MINTER role; authorizedMint requires the SIGNER signature and the role itself gives no mint function.
- Ruled out: One recovery site: validateSignature compares the recovered address with hasRole(SIGNER, ...).
- Ruled out: Old lead: revokeDefaultOperator is a per-holder operator revocation, not the SIGNER role; grantRole and revokeRole change the signer role.
- Ruled out: Copies: the header lists 4 addresses running this code; every check reads this address at the block.
- Ruled out: Signed path state: dormant, not closed: no RoleGranted log ever granted SIGNER from deployment to the block and hasRole is false for the owner, admin, default operator, relay and royalty recipient; the two live default-admin accounts can grant the role (grantRole succeeds from both at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
