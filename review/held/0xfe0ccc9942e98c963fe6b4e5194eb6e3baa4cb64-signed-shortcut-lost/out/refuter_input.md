# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
sYUSD holders lose the permit shortcut when their accounts take real code

Contract: sYUSD 0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xb0c63bb1667b6e9215aee562af2957739b2676fe#code)

Why this severity: Breaks only if a holder's account takes real code; the holder still approves on chain by a direct call.

What happens: sYUSD shares carry a permit, an approval signed off chain. It recovers with ECDSA and requires the owner. A holder whose account takes real code loses the permit unless its code vouches; approve works, and a delegation keeps permit. The vault holds 11,543,678 YUSD for 10,861,287 shares.

What the team can do: Tell holders to approve spenders with a direct approve call before their accounts take real code; an EIP-7702 delegation keeps permit.

Evidence:
- [permit](https://etherscan.io/address/0xb0c63bb1667b6e9215aee562af2957739b2676fe#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the signature.
- [approve](https://etherscan.io/address/0xb0c63bb1667b6e9215aee562af2957739b2676fe#code) sets the caller's own allowance with no signature.
- [The proxy](https://etherscan.io/address/0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64#code) at the block: a permit from an account with no code is accepted, and one naming another owner is refused.

# Sentences of What happens

- what-1: sYUSD shares carry a permit, an approval signed off chain.  (checks: permit-selector, permit-recover, supply)
- what-2: It recovers with ECDSA and requires the owner.  (checks: permit-recover, ecrecover, domain)
- what-3: A holder whose account takes real code loses the permit unless its code vouches; approve works, and a delegation keeps permit.  (checks: permit-recover, recover-zero, recover-revert, eip, approve-source, approve-call, eip-vouch)
- what-4: The vault holds 11,543,678 YUSD for 10,861,287 shares.  (checks: assets, asset, supply)

# Other parts and their checks

- evidence-1: checks permit-recover, ecrecover, no-1271
- evidence-2: checks approve-source, approve-call
- evidence-3: checks permit-ok, permit-foreign, owner-code
- justification: checks permit-recover, no-1271, approve-source, approve-call, permit-foreign, eip
- action: checks approve-source, approve-call, eip
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] proxy-code: the address runs the 1,167-byte proxy code, not the token's logic
    {"code": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "is": "contract", "bytes": 1167}
    found: contract, 1,167 bytes
- [ok] impl-slot: the proxy's implementation slot names sYUSD at 0xb0c63bb1
    {"storage": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0xb0c63bb1667b6e9215aee562af2957739b2676fe"}
    found: 0x000000000000000000000000b0c63bb1667b6e9215aee562af2957739b2676fe
- [ok] domain: the permit domain is this proxy's own: Staked YUSD, version 1, chain 1
    {"call": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0x630eb3da136126c6a21fa89eaac79595261cbf60a4e6d683cf26dcd0a7e5febe"}
    found: 0x630eb3da136126c6a21fa89eaac79595261cbf60a4e6d683cf26dcd0a7e5febe
- [ok] permit-selector: the implementation's code carries permit
    {"selector": "0xb0c63bb1667b6e9215aee562af2957739b2676fe", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] permit-recover: permit recovers the signer with ECDSA and reverts unless it equals the owner
    {"source": "0xb0c63bb1667b6e9215aee562af2957739b2676fe", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "lines": [66, 68], "has": "address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer, owner);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 66-68: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer, owner);
- [ok] permit-approve: a valid permit sets the allowance of the owner named in the signature
    {"source": "0xb0c63bb1667b6e9215aee562af2957739b2676fe", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 71, "has": "_approve(owner, spender, value);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 71-71: _approve(owner, spender, value);
- [ok] ecrecover: the permit's ECDSA.recover reaches the ecrecover precompile
    {"source": "0xb0c63bb1667b6e9215aee562af2957739b2676fe", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 142, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-142: address signer = ecrecover(hash, v, r, s);
- [ok] recover-zero: a recovery that returns nothing becomes an invalid-signature error
    {"source": "0xb0c63bb1667b6e9215aee562af2957739b2676fe", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [142, 144], "has": "if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0));"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-144: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] recover-revert: ECDSA.recover reverts on that error, so permit stops
    {"source": "0xb0c63bb1667b6e9215aee562af2957739b2676fe", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 167, "has": "revert ECDSAInvalidSignature();"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 167-167: revert ECDSAInvalidSignature();
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"selector": "0xb0c63bb1667b6e9215aee562af2957739b2676fe", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] approve-source: approve sets the caller's own allowance with no signature
    {"source": "0xb0c63bb1667b6e9215aee562af2957739b2676fe", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol", "lines": [155, 159], "has": "function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(owner, spender, value); return true; }"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 155-159: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] approve-call: a direct approve from an account with no code returns true at the block
    {"call": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "fn": "approve(address,uint256)(bool)", "args": ["0x2222222222222222222222222222222222222222", 1000000], "from": "0x9e645abea675854c33d0ccfab6590fe36e9febf6", "is": true}
    found: True
- [ok] permit-ok: a permit signed by a fresh key for an owner with no code is accepted at the block
    {"call": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "data": "0xd505accf0000000000000000000000009e645abea675854c33d0ccfab6590fe36e9febf6000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b4029eefa8fb147212747ba3f0333cfb16d59020fb28ac20463b293730c5fdf6e725ada9a7f1738621db5904bee479dadd85c0ad23f382e49b2c1e842e1757f8a", "from": "0x9e645abea675854c33d0ccfab6590fe36e9febf6", "is": "0x"}
    found: 0x
- [ok] permit-foreign: a permit naming another owner is refused at the signer comparison
    {"call": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "data": "0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b632ca19ae75ce872233f70d7937fd3649943d11921ef2cd26dd35f2c22fb1c237ec0adad46580ea5e9ce36c74885d8ccee1a025e1b4399ce7d6026ecddad23de", "from": "0x9e645abea675854c33d0ccfab6590fe36e9febf6", "reverts_with": "0x4b800e46"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x4b800e460000000000000000000000009e645abea675854c33d0ccfab6590fe36e9febf6000000000000000000000000111111111)
- [ok] owner-code: the permit check's signer has no code at the block
    {"code": "0x9e645abea675854c33d0ccfab6590fe36e9febf6", "is": "empty"}
    found: empty, 0 bytes
- [ok] supply: 10,861,287 sYUSD shares are outstanding at the block
    {"call": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "fn": "totalSupply()(uint256)", "is": 10861287515914771374774829}
    found: 10861287515914771374774829
- [ok] assets: the vault holds 11,543,678 YUSD at the block
    {"call": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "fn": "totalAssets()(uint256)", "is": 11543678010030645257533056}
    found: 11543678010030645257533056
- [ok] asset: the vault's asset is YUSD at 0x4274cd72
    {"call": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "fn": "asset()(address)", "is": "0x4274cd7277c7bb0806bd5fe84b9adae466a8da0a"}
    found: 0x4274cd7277c7bb0806bd5fe84b9adae466a8da0a
- [ok] no-fixed-gas: the recovery gives the precompile all remaining gas, not a fixed amount
    {"bytecode": "0xb0c63bb1667b6e9215aee562af2957739b2676fe", "has": "60015afa"}
    found: present in 15,283 bytes
- [ok] no-pause: the code holds no pause function
    {"selector": "0xb0c63bb1667b6e9215aee562af2957739b2676fe", "fn": "paused()", "absent": true}
    found: 0x5c975abb absent
- [ok] admin-slot: the proxy's admin slot names 0x5b35fca1
    {"storage": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x5b35fca1874083000a6ef64ff27c891f311282a9"}
    found: 0x0000000000000000000000005b35fca1874083000a6ef64ff27c891f311282a9
- [ok] admin-code: the admin is a 1,071-byte contract
    {"code": "0x5b35fca1874083000a6ef64ff27c891f311282a9", "is": "contract", "bytes": 1071}
    found: contract, 1,071 bytes
- [ok] admin-upgrade: the admin contract carries upgradeAndCall, so it can replace the implementation
    {"selector": "0x5b35fca1874083000a6ef64ff27c891f311282a9", "fn": "upgradeAndCall(address,address,bytes)"}
    found: 0x9623609d present
- [ok] admin-owner: the admin contract's owner is 0x4fe78ef6
    {"call": "0x5b35fca1874083000a6ef64ff27c891f311282a9", "fn": "owner()(address)", "is": "0x4fe78ef65bd8edded480efab030ba680646503c8"}
    found: 0x4fe78ef65bd8edded480efab030ba680646503c8
- [ok] proxy-admin-only: only the admin can call upgradeToAndCall on the proxy
    {"source": "0xfe0ccc9942e98c963fe6b4e5194eb6e3baa4cb64", "file": "@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol", "lines": [97, 101], "has": "if (msg.sig != ITransparentUpgradeableProxy.upgradeToAndCall.selector) { revert ProxyDeniedAdminAccess(); } else { _dispatchUpgradeToAndCall(); }"}
    found: @openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol lines 97-101: if (msg.sig != ITransparentUpgradeableProxy.upgradeToAndCall.selector) { revert ProxyDeniedAdminAccess(); } else { _disp
- [skip] eip: the pinned text returns nothing for an account with real code and still returns an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [skip] eip-vouch: the current draft lets an account with code vouch for one signature
    {"ref": "https://github.com/ethereum/EIPs/blob/78597b809ff30dec636687e60885710b3d227972/EIPS/eip-8151.md?plain=1"}
    found: a written record, not re-run
