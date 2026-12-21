---
id: token-2cee41c2-signed-shortcut-lost
format: 2
title: Monerium EUR token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A way of signing is lost for holders whose accounts take real code; approve by direct call remains,
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cee41c2f6aed32e7a05616fe64bfa565a12d250'
  name: Token
  project: monerium
  code: verified
  code_url: https://etherscan.io/address/0xc5c1850043401a5e6e0f679f5c3db6b24333ceda#code
  proxy_of: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  copies: 10
  family: 86655723b5742963bf81ebbc3cf02796
  upgradeable: 'yes'
  admin: '0x798728d5410ab4fb49d2c277a49bac5048ab43ca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit fails once their account takes real code; approve by direct call still works.
evidence_level: source
checks:
- id: permit
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercheck
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 68
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address equals the holder argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover helper calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: address owner = _msgSender();
  says: approve sets the allowance for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: Token.sol
  line: 59
  has: require(validator.CONTRACT_ID() == keccak256("monerium.validator"), "Not Monerium Validator Contract");
  says: the token requires a Monerium validator contract
  for:
  - project
- id: name
  call: '0x2cee41c2f6aed32e7a05616fe64bfa565a12d250'
  fn: name()(string)
  is: Monerium EUR emoney
  says: the token at this address is named Monerium EUR emoney
  for:
  - project
  - what
- id: supply
  call: '0x2cee41c2f6aed32e7a05616fe64bfa565a12d250'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's supply is 0 at the block
  for:
  - evidence-3
  - what
- id: maxmint
  call: '0x2cee41c2f6aed32e7a05616fe64bfa565a12d250'
  fn: getMaxMintAllowance()(uint256)
  is: 0
  says: the max mint allowance is 0 at the block
  for:
  - what
- id: setmax
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: Token.sol
  lines:
  - 139
  - 140
  has: function setMaxMintAllowance(uint256 amount) public onlyOwner {
  says: the owner sets the max mint allowance
  for:
  - what
- id: owner
  call: '0x2cee41c2f6aed32e7a05616fe64bfa565a12d250'
  fn: owner()(address)
  is: '0x798728d5410ab4fb49d2c277a49bac5048ab43ca'
  says: the owner is set at the block
  for:
  - what
- id: impl
  storage: '0x2cee41c2f6aed32e7a05616fe64bfa565a12d250'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c5c1850043401a5e6e0f679f5c3db6b24333ceda'
  says: this proxy runs the verified Token implementation
  for:
  - notes
- id: mainimpl
  storage: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006f916c6eaa99073dfafeb7f210235acb6028f437'
  says: Monerium's main EURe proxy runs another implementation
  for:
  - notes
- id: ownerlive
  nonce: '0x798728d5410ab4fb49d2c277a49bac5048ab43ca'
  min: 120
  says: the owner key has sent transactions
  for:
  - what
- id: mint-uses
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: Token.sol
  lines:
  - 69
  - 70
  has: _useMintAllowance(_msgSender(), amount);
  says: mint is for system accounts and spends the caller's mint allowance
  for:
  - notes
- id: use-allowance
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: MintAllowanceUpgradeable.sol
  lines:
  - 57
  - 60
  has: '"MintAllowance: not allowed to mint more than allowed"'
  says: minting more than the caller's allowance reverts
  for:
  - notes
- id: set-allowance-max
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: MintAllowanceUpgradeable.sol
  lines:
  - 44
  - 47
  has: amount <= s._maxMintAllowance,
  says: an allowance can only be set up to the max mint allowance
  for:
  - notes
- id: nonowner-setmax
  call: '0x2cee41c2f6aed32e7a05616fe64bfa565a12d250'
  fn: setMaxMintAllowance(uint256)
  args:
  - '1'
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000bad'
  says: setMaxMintAllowance from an address other than the owner reverts with OwnableUnauthorizedAccount
  for:
  - notes
- id: nonowner-upgrade
  call: '0x2cee41c2f6aed32e7a05616fe64bfa565a12d250'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  - 0x
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000bad'
  says: an upgrade from an address other than the owner reverts with OwnableUnauthorizedAccount
  for:
  - notes
- id: upgrade-auth
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: Token.sol
  lines:
  - 65
  - 67
  has: internal override onlyOwner {}
  says: _authorizeUpgrade requires the owner
  for:
  - notes
- id: disable-init
  source: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  file: Token.sol
  lines:
  - 39
  - 41
  has: _disableInitializers();
  says: the implementation's constructor disables its initializers
  for:
  - notes
- id: impl-init
  call: '0xc5c1850043401a5e6e0f679f5c3db6b24333ceda'
  fn: initialize(string,string,address)
  args:
  - X
  - X
  - '0x0000000000000000000000000000000000000bad'
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: '0xf92ee8a9'
  says: initialize on the implementation reverts with InvalidInitialization
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2cee41c21, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled a third time after the second card check rejected an ''only X can'' sentence: the reader
    had it backed by calls from an address without the role that revert, or reworded; SyrupBar''s ruled-out line
    about a single ecrecover was corrected (Fomoegg.sol line 114 has another, in a separate contract). Finding,
    pattern and rating unchanged.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover to return the holder (ERC20PermitUpgradeable.sol:66-68), approve takes the caller (155-157); the card states supply and max mint allowance 0 and the owner-only cap setter"
  claims: "dcfd047684d0320201a06bd37e2947426d3cc2c8af2495690b1f70d03b49aa4f"
related: []
---

## What happens

This Monerium EUR token sets an allowance by signed permit or by approve. Permit recovers the holder with ecrecover, which fails once the account takes real code (an EIP-7702 delegation still recovers); approve still works. At the block the supply and mint cap are 0; the owner can raise the cap.

## Evidence

- [permit](https://etherscan.io/address/0xc5c1850043401a5e6e0f679f5c3db6b24333ceda#code) recovers the holder with ECDSA and reverts unless it equals the holder argument.
- [approve](https://etherscan.io/address/0xc5c1850043401a5e6e0f679f5c3db6b24333ceda#code) sets an allowance for the calling account with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x2cee41c2f6aed32e7a05616fe64bfa565a12d250#readProxyContract) reads 0.

## Reviewer notes

### Mechanism

This address is an ERC-1967 proxy whose implementation is Monerium's Token (OpenZeppelin 5 upgradeable ERC20 with permit, UUPS, owner-only upgrades); the implementation's constructor disables its initializers, so only the proxy's state is live. permit (ERC20PermitUpgradeable lines 49-72) hashes the permit, calls ECDSA.recover, which calls the ecrecover precompile, and reverts unless the recovered address equals the owner argument; it has no ERC-1271 branch. approve (ERC20Upgradeable line 155) takes the allowance owner from the caller and needs no signature. mint (Token.sol lines 69-71) is open to system accounts and spends the caller's mint allowance (MintAllowanceUpgradeable lines 57-60); setting an allowance requires it to be at most the max mint allowance (lines 44-47); setMaxMintAllowance is owner-only. At block 26,438,999 totalSupply is 0, the max mint allowance is 0, the owner is 0x798728d5410ab4fb49d2c277a49bac5048ab43ca, a plain address that has sent 120 transactions, and the name is Monerium EUR emoney. The proxy holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: A second ECDSA-only path: burn and recover (Token.sol lines 74-108) check the holder's signature of a fixed hash through SignatureChecker, which tries ECDSA and then asks the holder through ERC-1271, so a holder whose account takes real code and answers ERC-1271 still counts there.
- Ruled out: The implementation in use alone: its constructor disables initializers, and this row's address is the proxy whose EIP-1967 slot points at it.
- Ruled out: The same token as Monerium's main EURe: 0x39b8b6385416f4ca36a20319f70d28621895279d is a different proxy with a different implementation and its own supply; it has its own cards.
- Ruled out: A failure without migration: permit works for accounts without real code, and the dossier lists no replay against this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
