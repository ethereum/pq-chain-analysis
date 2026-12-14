---
id: syusd-fe0ccc99-signed-shortcut-lost
format: 2
title: sYUSD holders lose the permit shortcut when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; the holder still approves on chain by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  name: sYUSD
  code: verified
  code_url: https://etherscan.io/address/0xb0c63bb1667b6e9215aee562af2957739b2676fe#code
  proxy_of: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5b35fca1874083000a6ef64ff27c891f311282a9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call before their accounts take real code; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: proxy-code
  code: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  is: contract
  bytes: 1167
  says: the address runs the 1,167-byte proxy code, not the token's logic
  for:
  - notes
- id: impl-slot
  storage: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  says: the proxy's implementation slot names sYUSD at 0xb0c63bb1
  for:
  - notes
- id: domain
  call: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x630eb3da136126c6a21fa89eaac79595261cbf60a4e6d683cf26dcd0a7e5febe'
  says: 'the permit domain is this proxy''s own: Staked YUSD, version 1, chain 1'
  for:
  - what
- id: permit-selector
  selector: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code carries permit
  for:
  - what
- id: permit-recover
  source: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the allowance of the owner named in the signature
  for:
  - notes
- id: ecrecover
  source: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the permit's ECDSA.recover reaches the ecrecover precompile
  for:
  - evidence-1
  - what
- id: recover-zero
  source: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 144
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns nothing becomes an invalid-signature error
  for:
  - what
- id: recover-revert
  source: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts on that error, so permit stops
  for:
  - what
- id: no-1271
  selector: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
- id: approve-source
  source: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value); return true; }
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000000
  from: '0x9e645abea675854c33d0ccfab6590fe36e9febf6'
  is: true
  says: a direct approve from an account with no code returns true at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  data: '0xd505accf0000000000000000000000009e645abea675854c33d0ccfab6590fe36e9febf6000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b4029eefa8fb147212747ba3f0333cfb16d59020fb28ac20463b293730c5fdf6e725ada9a7f1738621db5904bee479dadd85c0ad23f382e49b2c1e842e1757f8a'
  from: '0x9e645abea675854c33d0ccfab6590fe36e9febf6'
  is: 0x
  says: a permit signed by a fresh key for an owner with no code is accepted at the block
  for:
  - evidence-3
- id: permit-foreign
  call: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b632ca19ae75ce872233f70d7937fd3649943d11921ef2cd26dd35f2c22fb1c237ec0adad46580ea5e9ce36c74885d8ccee1a025e1b4399ce7d6026ecddad23de'
  from: '0x9e645abea675854c33d0ccfab6590fe36e9febf6'
  reverts_with: '0x4b800e46'
  says: a permit naming another owner is refused at the signer comparison
  for:
  - evidence-3
  - justification
- id: owner-code
  code: '0x9e645abea675854c33d0ccfab6590fe36e9febf6'
  is: empty
  says: the permit check's signer has no code at the block
  for:
  - evidence-3
- id: supply
  call: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  fn: totalSupply()(uint256)
  is: 10861287515914771374774829
  says: 10,861,287 sYUSD shares are outstanding at the block
  for:
  - what
- id: assets
  call: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  fn: totalAssets()(uint256)
  is: 11543678010030645257533056
  says: the vault holds 11,543,678 YUSD at the block
  for:
  - what
- id: asset
  call: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  fn: asset()(address)
  is: '0x4274cd7277c7bb0806bd5fe84b9adae466a8da0a'
  says: the vault's asset is YUSD at 0x4274cd72
  for:
  - what
- id: no-fixed-gas
  bytecode: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  has: 60015afa
  says: the recovery gives the precompile all remaining gas, not a fixed amount
  for:
  - notes
- id: no-pause
  selector: '0xb0c63bb1667b6e9215aee562af2957739b2676fe'
  fn: paused()
  absent: true
  says: the code holds no pause function
  for:
  - notes
- id: admin-slot
  storage: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x5b35fca1874083000a6ef64ff27c891f311282a9'
  says: the proxy's admin slot names 0x5b35fca1
  for:
  - notes
- id: admin-code
  code: '0x5b35fca1874083000a6ef64ff27c891f311282a9'
  is: contract
  bytes: 1071
  says: the admin is a 1,071-byte contract
  for:
  - notes
- id: admin-upgrade
  selector: '0x5b35fca1874083000a6ef64ff27c891f311282a9'
  fn: upgradeAndCall(address,address,bytes)
  says: the admin contract carries upgradeAndCall, so it can replace the implementation
  for:
  - notes
- id: admin-owner
  call: '0x5b35fca1874083000a6ef64ff27c891f311282a9'
  fn: owner()(address)
  is: '0x4fe78ef65bd8edded480efab030ba680646503c8'
  says: the admin contract's owner is 0x4fe78ef6
  for:
  - notes
- id: proxy-admin-only
  source: '0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 97
  - 101
  has: if (msg.sig != ITransparentUpgradeableProxy.upgradeToAndCall.selector) { revert ProxyDeniedAdminAccess();
    } else { _dispatchUpgradeToAndCall(); }
  says: only the admin can call upgradeToAndCall on the proxy
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned text returns nothing for an account with real code and still returns an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: eip-vouch
  ref: https://github.com/ethereum/EIPs/blob/78597b809ff30dec636687e60885710b3d227972/EIPS/eip-8151.md?plain=1
  says: the current draft lets an account with code vouch for one signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fe0ccc99-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author a-fe0ccc99 + two refuters agree: sYUSD proxy permit ECDSA-only, approve direct, vault holds
    11.5M YUSD'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the sYUSD proxy's permit is ECDSA-only, approve sets the same allowance directly, the vault holds about 11.5 million YUSD for 10.86 million shares, and nothing is locked."
  claims: "ccd9e09abf04a0b5e8b1d7423566312e40605b8ca78b9c2ac0f455f216e921af"
related: []
---

## What happens

sYUSD shares carry a permit, an approval signed off chain. It recovers with ECDSA and requires the owner. A holder whose account takes real code loses the permit unless its code vouches; approve works, and a delegation keeps permit. The vault holds 11,543,678 YUSD for 10,861,287 shares.

## Evidence

- [permit](https://etherscan.io/address/0xb0c63bb1667b6e9215aee562af2957739b2676fe#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the signature.
- [approve](https://etherscan.io/address/0xb0c63bb1667b6e9215aee562af2957739b2676fe#code) sets the caller's own allowance with no signature.
- [The proxy](https://etherscan.io/address/0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64#code) at the block: a permit from an account with no code is accepted, and one naming another owner is refused.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy whose EIP-1967 implementation slot names sYUSD at 0xb0c63bb1667b6e9215aee562af2957739b2676fe; permit runs with the proxy's own storage and domain separator. sYUSD inherits OpenZeppelin ERC20PermitUpgradeable and does not override permit: permit hashes owner, spender, value, the owner's nonce and the deadline into the EIP-712 digest, calls ECDSA.recover(hash, v, r, s), which reaches the ecrecover precompile (ECDSA.sol line 142), reverts with ERC2612InvalidSigner unless the recovered address equals owner (lines 67-69), then calls _approve(owner, spender, value) (line 71). ERC20Upgradeable.approve (lines 155-159) sets the allowance of _msgSender() with no signature. Under the pinned text an account with real code makes ecrecover return nothing, which ECDSA.recover turns into ECDSAInvalidSignature, so permit reverts for that holder; an EIP-7702 delegation still returns the address. The admin slot names 0x5b35fca1874083000a6ef64ff27c891f311282a9, a contract with upgradeAndCall owned by 0x4fe78ef65bd8edded480efab030ba680646503c8, so the proxy can be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's code has no isValidSignature selector and the verified source has no SignatureChecker; permit compares the recovered address with owner directly (lines 66-68).
- Ruled out: a second signed path: the only ecrecover in the 28 verified files is ECDSA.sol line 142, reached only from permit; withdraw, redeem, cooldown and unstake take no signature, and the cooldown functions require owner == msg.sender (sYUSD.sol 257-259, 277-279).
- Ruled out: a break with nobody migrating: the dossier holds no replay and no use leads for this row, and the recovery gives the precompile all remaining gas (60015afa, once in the code), so no fixed amount fails at activation.
- Ruled out: a closed path: permit is live at the block (a valid permit succeeds, a foreign one reverts ERC2612InvalidSigner), the code has no pause function, and the implementation can be upgraded.
- Ruled out: the current draft of the change (master, not the pinned text at 8194528a2ee9a4893a398a5871c470ab0ac3b09a) adds a vouch: an account with real code can make ecrecover return its address for one signature by writing a transient-storage slot from its own code. The pinned text has no such provision and this card reads the pinned text.
- Ruled out: the permit check's signer: a fresh key for 0x9e645abea675854c33d0ccfab6590fe36e9febf6, an address with no code and nonce 0; the signature is over the proxy's domain separator, so the digest can be recomputed and the signer recovered from the calldata.
- Ruled out: other addresses of this code: the row records one copy and the dossier found no other address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
