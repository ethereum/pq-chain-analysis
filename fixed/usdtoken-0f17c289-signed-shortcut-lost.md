---
id: usdtoken-0f17c289-signed-shortcut-lost
format: 2
title: USDToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, and only by taking real code; a direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  name: USDToken
  code: verified
  code_url: https://etherscan.io/address/0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a#code
  copies: 2
  family: 2c70861752a1f0369029e25cc9826080
  upgradeable: 'no'
  admin: '0xcbfd84a84466c06c4faaf1510e2750ceb66827bd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit entry point
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 62
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: the recovered address must equal the permit's owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: after the check permit sets the owner's allowance
  for:
  - what
- id: ecrecover
  source: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-zero
  source: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 151
  has: if (signer == address(0)) {
  says: an empty answer from the precompile becomes an invalid-signature revert
  for:
  - what
- id: no-1271
  bytecode: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  fn: approve(address,uint256)
  says: the code has the ERC-20 approve function
  for:
  - evidence-2
  - what
- id: approve-direct
  source: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value); return true; }
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  fn: owner()(address)
  is: '0xCbFd84A84466c06c4faAF1510E2750ceb66827bd'
  says: the contract's admin is 0xCbFd84A84466c06c4faAF1510E2750ceb66827bd
  for:
  - what
- id: admin-role
  call: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xCbFd84A84466c06c4faAF1510E2750ceb66827bd'
  is: true
  says: the admin holds the default admin role
  for:
  - what
- id: grant-role
  source: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  file: src/utils/SingleAdminAccessControl.sol
  lines:
  - 41
  - 43
  has: function grantRole(bytes32 role, address account) public override onlyRole(DEFAULT_ADMIN_ROLE) notAdmin(role)
    { _grantRole(role, account); }
  says: the admin can grant any role but the default admin role
  for:
  - what
- id: mint-role
  source: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  file: src/USDToken.sol
  lines:
  - 78
  - 80
  has: function mint(address _to, uint256 _amount) external onlyRole(MINTER_ROLE) { _mint(_to, _amount); }
  says: a holder of the minter role can issue supply
  for:
  - what
- id: admin-live
  nonce: '0xcbfd84a84466c06c4faaf1510e2750ceb66827bd'
  is: 42
  says: the admin account has sent 42 transactions, so its key is live
  for:
  - what
- id: eip-8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: impl-slot
  storage: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: domain
  call: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xdbbc85dfcc063a5c2619f4f5960694298ceeb4fa6a95de1ce35a06fd0145abf4'
  says: the address answers with its own EIP-712 domain separator
  for:
  - notes
- id: code
  code: '0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a'
  is: contract
  bytes: 7119
  says: the address runs 7,119 bytes of its own code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f17c289, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDToken, verified, 7,119 bytes, not a proxy. Its permit is a plain EIP-2612 recovery compared with
    the holder (a real signature from a code-less key is accepted, the same signature with another owner reverts
    ERC2612InvalidSigner), no ERC-1271 selector is present, and approve writes the caller''s own allowance. A holder
    whose account takes real code loses permit and keeps approve. PQ-19, INFORMATIONAL, liveness. Dormant, not closed:
    totalSupply is 0 at the block and at every earlier block, but the owner 0xcbfd84a8… (no code, nonce 42) holds
    DEFAULT_ADMIN_ROLE and its grantRole(MINTER_ROLE, itself) passes, so minting can start. The second address on
    this code is a direct deployment by a different deployer and is described in ruled_out only. The refuter agreed.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers with ecdsa and requires the holder (a real permit is accepted, another owner reverts), no ERC-1271 selector exists, approve works directly, and the card states the zero supply plus the live admin who can grant the minter role."
  claims: "004c92434514b7ebf81fc2dbf2feb09bac9b8df45abd31fec04f1f38033a8938"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by a direct call to approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No tokens exist at the block, and the admin, a live account, can grant the minter role and mint.

## Evidence

- [permit](https://etherscan.io/address/0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a#code) recovers the signer with ECDSA and requires it to equal the holder; nothing asks the holder's account.
- [approve](https://etherscan.io/address/0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a#code) sets the caller's own allowance with no signature.
- [totalSupply](https://etherscan.io/address/0x0f17c289a47fd67de943cf3be5a12c3e205ecf2a#code) is zero at the block: no tokens are outstanding, so no holder has a balance yet.

## Reviewer notes

### Mechanism

permit (node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, lines 42-65) checks the deadline, hashes the EIP-2612 struct with the owner's nonce (line 55), recovers the signer with ECDSA.recover (line 59), requires it to equal the owner (lines 60-62) and sets the allowance (line 64). ECDSA.recover calls the ecrecover precompile (node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol, line 148) and turns a zero answer into an invalid-signature revert (lines 149-151). approve (node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol, lines 120-124) sets the caller's own allowance with no signature. No ERC-1271 selector is in the code, and permit has no branch on the signer's code. At the block totalSupply() is 0; the admin 0xCbFd84A84466c06c4faAF1510E2750ceb66827bd, an account with no code and nonce 42, holds the default admin role, and grantRole (src/utils/SingleAdminAccessControl.sol, lines 41-43) lets it grant the minter role, whose mint (src/USDToken.sol, line 78) issues supply. The EIP-1967 implementation slot is empty and no upgradeTo selector is present.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or account-code path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and permit has no branch on the signer's code.
- Ruled out: another signed function left out: the only recovery in the verified source is permit's (ERC20Permit.sol line 59, through the ECDSA library); mint, burn, the denylist functions and the role functions recover no signature.
- Ruled out: a proxy or a change of the code that runs: the EIP-1967 implementation slot is empty, no upgradeTo or upgradeToAndCall selector is present, and the address answers with its own EIP-712 domain separator.
- Ruled out: a token no holder can ever exist for: totalSupply() is 0 at the block and at the first block that has the code, but mint is open to the minter role and the live admin can grant that role, so supply can be issued later; the card states the dormancy.
- Ruled out: the denylist as a gate on the signed path: permit only sets an allowance, and the denylist is read in _update on transfers, so it neither blocks nor opens permit.
- Ruled out: an unused or retired copy: this address holds its code directly and is not a proxy; the scaffold counts one other address on this code, a direct deployment by a different deployer, and this card reads this address's own state only.
- Ruled out: a replay or a real transaction: the dossier lists no replay for this code family and no recovered signer in its use read, so the card rests on source and state reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
