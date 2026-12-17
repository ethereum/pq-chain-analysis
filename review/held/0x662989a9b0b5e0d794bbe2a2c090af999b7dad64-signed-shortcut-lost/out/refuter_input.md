# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
UKRAINE permit and signed delegation stop for accounts with real code

Contract: Ukraine 0x662989a9b0b5e0d794bbe2a2c090af999b7dad64
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#code)

Why this severity: Holders with real code lose the signed permit and delegation; direct approve and delegate remain, nothing is locked.

What happens: A UKRAINE holder sets an allowance by signed permit or approve, and delegates votes by signed delegateBySig or delegate. Permit and delegateBySig recover the signer with ecrecover; an account with real code loses both, approve and delegate still work, and an EIP-7702 delegation keeps them.

What the team can do: Tell holders that permit and delegateBySig fail once their account takes real code; approve and delegate by direct call still work.

Evidence:
- [permit](https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#code) recovers the holder with ECDSA and requires the result to equal the owner argument.
- The [verified source](https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#code) shows delegateBySig recovering the signer with ECDSA; approve and delegate need no signature.
- At the block [totalSupply](https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#readContract) reads 44,000,000 UKRAINE and the contract is not a proxy and has no upgrade function.

# Sentences of What happens

- what-1: A UKRAINE holder sets an allowance by signed permit or approve, and delegates votes by signed delegateBySig or delegate.  (checks: permit-recover, permit-approve, permit-code, delegate-recover, delegate-call, delegate-code, approve, delegate)
- what-2: Permit and delegateBySig recover the signer with ecrecover; an account with real code loses both, approve and delegate still work, and an EIP-7702 delegation keeps them.  (checks: permit-recover, permit-check, delegate-recover, delegate-call, ecrecover, approve, delegate, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-check, permit-code, ecrecover
- evidence-2: checks delegate-recover, delegate-call, delegate-code, approve, delegate, no-1271, no-1271-legacy
- evidence-3: checks supply, no-proxy, no-upgrade
- justification: checks permit-recover, permit-check, delegate-recover, approve, delegate
- action: checks permit-recover, permit-check, delegate-recover, approve, delegate
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-recover: permit recovers the signer of the EIP-712 permit with ECDSA
    {"source": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "file": "draft-ERC20Permit.sol", "line": 56, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol lines 56-56: address signer = ECDSA.recover(hash, v, r, s);
- [ok] permit-check: permit reverts unless the recovered address is the owner named in the call
    {"source": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "file": "draft-ERC20Permit.sol", "line": 57, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: @openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol lines 57-57: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] permit-approve: permit sets the owner's allowance after the check
    {"source": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "file": "draft-ERC20Permit.sol", "line": 59, "has": "_approve(owner, spender, value);"}
    found: @openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol lines 59-59: _approve(owner, spender, value);
- [ok] permit-code: the deployed code dispatches permit
    {"selector": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] delegate-recover: delegateBySig recovers the signer of the EIP-712 delegation with ECDSA
    {"source": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "file": "ERC20Votes.sol", "lines": [142, 147], "has": "address signer = ECDSA.recover("}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol lines 142-147: address signer = ECDSA.recover( _hashTypedDataV4(keccak256(abi.encode(_DELEGATION_TYPEHASH, delegatee, nonce, expiry))),
- [ok] delegate-call: delegateBySig delegates the recovered signer's votes
    {"source": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "file": "ERC20Votes.sol", "line": 149, "has": "_delegate(signer, delegatee);"}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol lines 149-149: _delegate(signer, delegatee);
- [ok] delegate-code: the deployed code dispatches delegateBySig
    {"selector": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xc3cda520 present
- [ok] delegate: delegate sets the caller's own delegation with no signature
    {"source": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "file": "ERC20Votes.sol", "lines": [126, 128], "has": "_delegate(_msgSender(), delegatee);"}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol lines 126-128: function delegate(address delegatee) public virtual override { _delegate(_msgSender(), delegatee); }
- [ok] approve: approve sets the caller's own allowance with no signature
    {"source": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "file": "ERC20.sol", "lines": [136, 139], "has": "address owner = _msgSender();"}
    found: @openzeppelin/contracts/token/ERC20/ERC20.sol lines 136-139: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
- [ok] ecrecover: the recover helper calls the ecrecover precompile
    {"source": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "file": "ECDSA.sol", "line": 169, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 169-169: address signer = ecrecover(hash, v, r, s);
- [ok] no-1271: the code has no ERC-1271 single-hash signature check
    {"selector": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the code has no legacy ERC-1271 signature check
    {"selector": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] supply: the token's total supply at the block is 44,000,000 UKRAINE
    {"call": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "fn": "totalSupply()(uint256)", "is": "44000000000000000000000000"}
    found: 44000000000000000000000000
- [ok] no-proxy: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgrade function
    {"selector": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] gas: the ecrecover call forwards all remaining gas, not a fixed amount
    {"bytecode": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "has": "6020604051602081039080840390855afa"}
    found: present in 8,782 bytes
- [ok] held: the contract holds 21,996,545 UKRAINE for airdrop claims at the block
    {"call": "0x662989a9b0b5e0d794bbe2a2c090af999b7dad64", "fn": "balanceOf(address)(uint256)", "args": ["0x662989a9b0b5e0d794bbe2a2c090af999b7dad64"], "is": "21996545000000000000000000"}
    found: 21996545000000000000000000
