# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
stUSDe permits stop working for holders whose accounts take real code

Contract: StakedUSDeV2 0x6bf967288ffef9420b142fb97ccf236584bac41d
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code)

Why this severity: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.

What happens: This stUSDe vault token lets holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. At the block the vault has 384.96 stUSDe outstanding and holds 384.96 USDe.

What the team can do: Tell holders whose accounts take real code to approve spenders by calling approve directly.

Evidence:
- [permit](https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code) recovers the signer with ECDSA and requires it to be the holder.
- [approve](https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code) sets the caller's allowance with no signature; a holder with real code can still call it.
- The [vault](https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code) has 384.96 stUSDe outstanding and holds 384.96 USDe at the block.

# Sentences of What happens

- what-1: This stUSDe vault token lets holders approve a spender by an ECDSA-signed permit or by calling approve.  (checks: symbol, erc4626, permit-selector, permit-recover, approve, permit-ok, approve-eoa)
- what-2: A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.  (checks: permit-recover, ecdsa-precompile, ecdsa-zero, ecdsa-throw, no-1271, no-1271-legacy, approve, approve-code)
- what-3: At the block the vault has 384.96 stUSDe outstanding and holds 384.96 USDe.  (checks: supply, asset-bal, asset)

# Other parts and their checks

- evidence-1: checks permit-selector, permit-recover, ecdsa-precompile, ecdsa-zero, ecdsa-throw, no-1271, permit-ok, permit-wrong
- evidence-2: checks approve, approve-eoa, approve-code
- evidence-3: checks symbol, supply, asset, asset-bal
- justification: checks permit-recover, ecdsa-precompile, ecdsa-zero, no-1271, approve, approve-code
- action: checks permit-recover, approve, approve-eoa, approve-code
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] erc4626: the contract inherits ERC20Permit and ERC4626
    {"source": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "file": "StakedUSDe.sol", "line": 20, "has": "contract StakedUSDe is Context, AccessControl, Ownable, ReentrancyGuard, ERC20Permit, ERC4626, IStakedUSDe {"}
    found: contracts/StakedUSDe.sol lines 20-20: contract StakedUSDe is Context, AccessControl, Ownable, ReentrancyGuard, ERC20Permit, ERC4626, IStakedUSDe {
- [ok] permit-selector: the runtime code has the permit function
    {"selector": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] permit-recover: permit recovers the signer with ECDSA, requires it to equal the owner and sets the allowance
    {"source": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "file": "ERC20Permit.sol", "lines": [64, 67], "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 64-67: address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature"); _approve(owne
- [ok] ecdsa-precompile: ECDSA.tryRecover calls the ecrecover builtin with all remaining gas
    {"source": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "file": "ECDSA.sol", "line": 139, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 139-139: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-zero: a zero recovery is reported as InvalidSignature
    {"source": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "file": "ECDSA.sol", "lines": [140, 142], "has": "return (address(0), RecoverError.InvalidSignature);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 140-142: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
- [ok] ecdsa-throw: recover reverts with ECDSA: invalid signature on a zero recovery
    {"source": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "file": "ECDSA.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] no-1271: the runtime code has no ERC-1271 isValidSignature selector
    {"selector": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the runtime code has no legacy isValidSignature selector
    {"selector": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] approve: approve sets the caller's allowance with no signature
    {"source": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "file": "ERC20.sol", "lines": [136, 140], "has": "_approve(owner, spender, amount);"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol lines 136-140: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
- [ok] approve-eoa: a direct approve call from an account without code succeeds at the block
    {"call": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000beef", 1000], "from": "0x308f8AeB820458232732298227beB0dF7d0253C3", "is": true}
    found: True
- [ok] approve-code: a direct approve call from an account with code succeeds at the block
    {"call": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000beef", 1000], "from": "0x308f8AeB820458232732298227beB0dF7d0253C3", "override": {"0x308f8aeb820458232732298227beb0df7d0253c3": {"code": "0x00"}}, "is": true}
    found: True
- [ok] permit-ok: a valid signature by an account without code is accepted at the block
    {"call": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x308f8AeB820458232732298227beB0dF7d0253C3", "0x000000000000000000000000000000000000beef", 1000, 2000000000, 27, "0xda84969341e8eb3dfcd9a8c4806b617f3573d931927e47915a44c5709bd6a3f3", "0x70ab1d086568d88bd3d6db7ab4f9ee3f98fb95040b649d338a1d0734797aa95e"], "from": "0x1111111111111111111111111111111111111111", "is": "0x"}
    found: 
- [ok] permit-wrong: a signature by another key is refused
    {"call": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x000000000000000000000000000000000000dEaD", "0x000000000000000000000000000000000000beef", 1000, 2000000000, 27, "0xda84969341e8eb3dfcd9a8c4806b617f3573d931927e47915a44c5709bd6a3f3", "0x70ab1d086568d88bd3d6db7ab4f9ee3f98fb95040b649d338a1d0734797aa95e"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "ERC20Permit: invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC20Permit: invalid signature', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000)
- [ok] permit-zero: a zero recovery reverts with ECDSA: invalid signature
    {"call": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x308f8AeB820458232732298227beB0dF7d0253C3", "0x000000000000000000000000000000000000beef", 1000, 2000000000, 0, "0xda84969341e8eb3dfcd9a8c4806b617f3573d931927e47915a44c5709bd6a3f3", "0x70ab1d086568d88bd3d6db7ab4f9ee3f98fb95040b649d338a1d0734797aa95e"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "ECDSA: invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ECDSA: invalid signature', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)
- [ok] symbol: the token's symbol is stUSDe
    {"call": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "symbol()(string)", "is": "stUSDe"}
    found: stUSDe
- [ok] name: the token's name is Staked USDe
    {"call": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "name()(string)", "is": "Staked USDe"}
    found: Staked USDe
- [ok] asset: the vault's asset is the token at 0x8191dc3053fe4564c17694cb203663d3c07b8960
    {"call": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "asset()(address)", "is": "0x8191DC3053Fe4564c17694cB203663d3C07B8960"}
    found: 0x8191dc3053fe4564c17694cb203663d3c07b8960
- [ok] supply: 384.96 stUSDe exist at the block
    {"call": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "totalSupply()(uint256)", "is": "384962243560000000000"}
    found: 384962243560000000000
- [ok] asset-bal: the vault holds 384.96 of its USDe asset at the block
    {"call": "0x8191dc3053fe4564c17694cb203663d3c07b8960", "fn": "balanceOf(address)(uint256)", "args": ["0x6bf967288ffef9420b142fb97ccf236584bac41d"], "is": "384962243560000000000"}
    found: 384962243560000000000
- [ok] owner: the owner is 0x3aa3fd1b762cac519d405297ce630bed30430b00
    {"call": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "owner()(address)", "is": "0x3Aa3Fd1B762CaC519D405297CE630beD30430b00"}
    found: 0x3aa3fd1b762cac519d405297ce630bed30430b00
- [ok] owner-code: the owner is an account without code at the block
    {"code": "0x3aa3fd1b762cac519d405297ce630bed30430b00", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-pause: the runtime code has no pause function
    {"selector": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "pause()", "absent": true}
    found: 0x8456cb59 absent
- [ok] no-proxy: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the runtime code has no upgrade function
    {"selector": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] no-upgrade-call: the runtime code has no upgradeToAndCall function
    {"selector": "0x6bf967288ffef9420b142fb97ccf236584bac41d", "fn": "upgradeToAndCall(address,bytes)", "absent": true}
    found: 0x4f1ef286 absent
