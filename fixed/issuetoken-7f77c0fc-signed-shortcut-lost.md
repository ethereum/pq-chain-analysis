---
id: issuetoken-7f77c0fc-signed-shortcut-lost
format: 2
title: IssueToken's signed self-registration stops when a registrar takes real code
status: confirmed
severity: INFORMATIONAL
justification: A registrar's signed shortcut stops once that account takes real code; the registrar can still whitelist
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  name: IssueToken
  code: verified
  code_url: https://etherscan.io/address/0x7f77c0fc2fd3b6379139f45fa140c04808d313e2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask registrars to whitelist users with addWhitelistedUsers directly before a registrar's account takes real
  code.
evidence_level: source
checks:
- id: recover-call
  source: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  file: contracts/IssueToken.sol
  line: 467
  has: address recoveredSigner = recoverSigner(ethSignedMessageHash, registrarSignedMessage);
  says: whitelistUserWithRegKey recovers the registrar's signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  file: contracts/IssueToken.sol
  line: 491
  has: return ecrecover(hash, v, r, s);
  says: recoverSigner returns the ecrecover precompile's answer
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  file: contracts/IssueToken.sol
  line: 468
  has: require(IController(peerTreasuryController).isOfficialEntityFast(KECCAK_REGISTRAR, recoveredSigner),"!Reg");
  says: the recovered address must be a Registrar the controller lists, else revert
  for:
  - evidence-1
  - justification
  - what
- id: open
  source: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  file: contracts/IssueToken.sol
  line: 453
  has: function whitelistUserWithRegKey(bool isUS, bytes calldata registrarSignedMessage, string calldata registrationNote)
    external {
  says: the signed whitelisting function is external with no activation guard
  for:
  - notes
- id: immutable
  source: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  file: contracts/ExecutivePeerTreasury.sol
  line: 50
  has: address public immutable peerTreasuryController;
  says: the controller address is fixed at deployment
  for:
  - notes
- id: direct
  source: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  file: contracts/IssueToken.sol
  lines:
  - 123
  - 126
  has: KECCAK_REGISTRAR, msg.sender
  says: only a listed Registrar passes the onlyRegistrar check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-fn
  source: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  file: contracts/IssueToken.sol
  line: 367
  has: function addWhitelistedUsers(WhitelistEntry[] calldata entries) external onlyRegistrar {
  says: a listed registrar can add whitelist entries by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: ctrl
  call: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  fn: peerTreasuryController()(address)
  is: '0xFfACFdF52034ae8386741F763858b651E2F4e74b'
  says: the token's controller is 0xFfACFdF52034ae8386741F763858b651E2F4e74b
  for:
  - evidence-3
  - what
- id: types
  call: '0xffacfdf52034ae8386741f763858b651e2f4e74b'
  fn: getRegisteredAdminTypes()(string[])
  is:
  - TreasuryAdmin
  - SmartContract
  - Super
  - PLATFORM_CHAIN_TREASURY
  - TokenAdmin
  - SalesTargetToken
  says: the controller has no Registrar type registered at the block
  for:
  - evidence-3
  - what
- id: reg-revert
  call: '0xffacfdf52034ae8386741f763858b651e2f4e74b'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  reverts_with: Invalid admin type
  says: the controller rejects the Registrar type at the block
  for:
  - evidence-3
  - what
- id: super
  call: '0xffacfdf52034ae8386741f763858b651e2f4e74b'
  fn: isOfficialEntityFast(bytes32,address)(bool)
  args:
  - '0xd732b5956b958ee551c6a12db95e096f9b8a89621d01f137c835e13f57d2c8b4'
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: 'true'
  says: the controller lists 0xEAD140... as Super at the block
  for:
  - action
  - evidence-3
- id: super-code
  code: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: empty
  says: 'the Super key''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
- id: super-nonce
  nonce: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: 1074
  says: 'the Super key has sent transactions: it is a live account'
  for:
  - notes
- id: super-add
  call: '0xffacfdf52034ae8386741f763858b651e2f4e74b'
  fn: addOfficialEntity(string,address,string,string)(bool)
  args:
  - Registrar
  - '0x0000000000000000000000000000000000000001'
  - probe
  - probe
  from: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: 'true'
  says: the Super key can add a Registrar (a simulated call)
  for:
  - action
  - evidence-3
- id: ctrl-onlysuper
  source: '0xffacfdf52034ae8386741f763858b651e2f4e74b'
  file: contracts/Controller.sol
  lines:
  - 148
  - 149
  has: require(isOfficialEntityFast(KECCAK_SUPER_ADMIN, tx.origin), "caller not Super");
  says: only an account the controller lists as Super can call addOfficialEntity
  for:
  - evidence-3
- id: ctrl-addfn
  source: '0xffacfdf52034ae8386741f763858b651e2f4e74b'
  file: contracts/Controller.sol
  line: 281
  has: function addOfficialEntity(string memory adminType, address entityAddr, string memory label,string memory
    nationalIdOrSC) public onlySuper returns (bool)
  says: addOfficialEntity is restricted to the Super key
  for:
  - notes
- id: ctrl-addtype
  source: '0xffacfdf52034ae8386741f763858b651e2f4e74b'
  file: contracts/Controller.sol
  line: 325
  has: addAdminType(adminType);
  says: adding an entity registers its admin type
  for:
  - evidence-3
- id: ctrl-zero
  source: '0xffacfdf52034ae8386741f763858b651e2f4e74b'
  file: contracts/Controller.sol
  line: 382
  has: require(entityAddr != address(0), "Invalid entity address");
  says: the controller reverts when the recovered signer is the zero address
  for:
  - what
- id: inactive
  call: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  fn: isActivated()(bool)
  is: 'false'
  says: the token is not activated at the block
  for:
  - notes
- id: gating
  call: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  fn: gatingActive()(bool)
  is: 'true'
  says: gating is on at the block
  for:
  - notes
- id: wl-empty
  call: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  fn: getAllWhitelistedUsers()(address[])
  is: []
  says: no user is whitelisted at the block
  for:
  - notes
- id: supply
  call: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  fn: totalSupply()(uint256)
  is: 200000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: held
  call: '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f77c0fc2fd3b6379139f45fa140c04808d313e2'
  is: 200000000
  says: the whole supply sits at the token itself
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
- who: r-7f77c0fc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the same act (whitelisting a user) stays open by a direct call — addWhitelistedUsers
    is onlyRegistrar and writes the same whitelist note and US flag — so under Choosing between patterns step 3
    this is PQ-19 signed-shortcut-lost, not PQ-17 rotate-signer-before-migrating.; justification/action: for PQ-19
    the card should say the direct call keeps the act open and lead the action with addWhitelistedUsers instead
    of adding a replacement registrar key. (the card was edited after this answer)'
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: IssueToken 0x7f77c0fc: self-registration (whitelistUserWithRegKey, line 453) recovers a Registrar''s
    ECDSA signature through raw ecrecover (recoverSigner, lines 477-491) and requires the controller to list the
    signer as a Registrar; no ERC-1271 path. Moved from rotate-signer-before-migrating (PQ-17) to signed-shortcut-lost
    (PQ-19) as the refuter objected: the same act stays open for the registrar by a direct call, addWhitelistedUsers
    (onlyRegistrar, lines 123-126, 367), so under Choosing between patterns step 3 this is a signed shortcut the
    signer loses, not a stored-key notice. Resolved the second objection (justification/action): the justification
    now says the direct call keeps the act open and the action leads with addWhitelistedUsers instead of adding
    a replacement registrar key. The card states the path is dormant at the block: the controller has no Registrar
    type, its Super key (live EOA, nonce 1,074) can add one (simulated addOfficialEntity returns true), the token
    is not activated and no user is whitelisted. INFORMATIONAL migration notice; holds its own supply at this address,
    /bin/bash in priced assets.'
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistUserWithRegKey recovers a Registrar's ECDSA signature with no ERC-1271 path, and addWhitelistedUsers does the same whitelisting directly for a listed Registrar (PQ-19)."
  claims: "96c65d373d7cc43bb45251299c6a70e748154659cc6e12ca49aea56943c284fd"
related: []
---

## What happens

Self-registration needs a Registrar's ECDSA signature the controller lists; it is dormant at the block, with no Registrar type. A Registrar whose account takes real code recovers nothing; an EIP-7702 delegation still works. A listed Registrar can whitelist users directly with addWhitelistedUsers.

## Evidence

- [whitelistUserWithRegKey](https://etherscan.io/address/0x7f77c0fc2fd3b6379139f45fa140c04808d313e2#code) recovers the signer with ecrecover and accepts only an address the controller lists as a registrar.
- [addWhitelistedUsers](https://etherscan.io/address/0x7f77c0fc2fd3b6379139f45fa140c04808d313e2#code) lets a listed Registrar whitelist users directly, the same act without a signature.
- [The controller](https://etherscan.io/address/0xFfACFdF52034ae8386741F763858b651E2F4e74b#code) has no Registrar type at the block; its Super key can add one.

## Reviewer notes

### Mechanism

whitelistUserWithRegKey (IssueToken.sol line 453) is external: it hashes msg.sender, address(this) and isUS, recovers the signer with recoverSigner (line 467; raw ecrecover, lines 477-491) and requires IController(peerTreasuryController).isOfficialEntityFast(KECCAK_REGISTRAR, recoveredSigner) (line 468). Under EIP-8151 ecrecover returns nothing for an account with real code, so recoveredSigner is address(0) and the controller reverts on a zero entity (Controller.sol line 382); an EIP-7702 delegation still recovers. The same act stays open by a direct call: addWhitelistedUsers (line 367, onlyRegistrar, lines 123-126) lets a listed Registrar whitelist users without a signature, so this is PQ-19. At the block the controller 0xFfACFdF52034ae8386741F763858b651E2F4e74b has no Registrar type (isOfficialEntityFast reverts Invalid admin type), its Super key 0xEAD140AF0ec3de7D47C18efc17b1B1e479f2326c is a live account without code (nonce 1,074) and a simulated addOfficialEntity("Registrar", ...) from it returns true (onlySuper, lines 148-149, 281; addOfficialEntityNow calls addAdminType, line 325). The token is not activated, no user is whitelisted, and its whole supply sits at the token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: recoverSigner is a raw ecrecover with no code-size branch (IssueToken.sol lines 477-491), and neither isValidSignature selector is in the code.
- Ruled out: A key unset or a contract: the controller has no Registrar type at the block, so the path is dormant; the Super key 0xEAD140... has no code and a simulated addOfficialEntity("Registrar", ...) from it returns true.
- Ruled out: Closed for good: addOfficialEntity is onlySuper (Controller.sol lines 148-149, 281) and addOfficialEntityNow calls addAdminType (line 325), so the Super key can register the type and add a key.
- Ruled out: A direct call removes this row: the direct call is why this is PQ-19, not PQ-17; a listed Registrar can call addWhitelistedUsers (onlyRegistrar, lines 123-126; function line 367) for the same whitelisting, so nothing is locked.
- Ruled out: Another recovery: the inherited ERC-20 permit recovers the holder's own key (ERC20Permit.sol lines 64-65) beside a direct approve, a separate notice; payActivationFeeWithPermit calls the stablecoin's permit (IssueToken.sol line 696).
- Ruled out: A fixed gas amount: recoverSigner calls ecrecover directly with no gas cap (IssueToken.sol line 491), and nothing fails with nobody migrating.
- Ruled out: An unused implementation: not a proxy, the only address running this code, holds its whole supply (200,000,000 base units); gating is on and no user is whitelisted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
