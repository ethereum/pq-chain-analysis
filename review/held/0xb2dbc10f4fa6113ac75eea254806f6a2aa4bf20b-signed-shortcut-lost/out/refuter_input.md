# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY Treehouse ETH holders lose permit when their accounts take real code

Contract: PendleTreeHouseETHSY 0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x37db381b273f865ecd3ae11948ea2e788ec0c7c3#code)

Why this severity: Only a holder whose account takes real code loses permit; a direct approve still sets the same allowance.

What happens: SY Treehouse ETH is a share token: 54.54 shares outstanding, and it holds 54.54 tETH. A holder can approve a spender by ECDSA permit instead of a transaction. A holder whose account takes real code loses permit; a direct approve still works. An EIP-7702 delegation keeps working.

What the team can do: Tell holders that a permit signature stops working once their account takes real code, and that a direct approve still sets the allowance.

Evidence:
- [permit](https://etherscan.io/address/0x37db381b273f865ecd3ae11948ea2e788ec0c7c3#code) recovers the signer with ECDSA and requires it to be the holder; the code never asks the holder's account.
- [A permit](https://etherscan.io/address/0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b#writeContract) signed by the account it names is accepted; one naming another account is refused.
- [approve](https://etherscan.io/address/0x37db381b273f865ecd3ae11948ea2e788ec0c7c3#code) sets the caller's own allowance with no signature; 54.54 shares are outstanding.

# Sentences of What happens

- what-1: SY Treehouse ETH is a share token: 54.54 shares outstanding, and it holds 54.54 tETH.  (checks: name, supply, teth)
- what-2: A holder can approve a spender by ECDSA permit instead of a transaction.  (checks: permit-src, permit-sel, permit-ok, permit-foreign)
- what-3: A holder whose account takes real code loses permit; a direct approve still works.  (checks: approve-src, approve, no-1271, eip)
- what-4: An EIP-7702 delegation keeps working.  (checks: eip, permit-src)

# Other parts and their checks

- evidence-1: checks permit-src, no-1271, no-1271-legacy
- evidence-2: checks permit-ok, permit-foreign, permit-nonce
- evidence-3: checks approve-src, approve, supply
- justification: checks permit-src, approve-src, approve
- action: checks permit-src, approve-src, approve, eip
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] name: the token at this address is named SY Treehouse ETH
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "fn": "name()(string)", "is": "SY Treehouse ETH"}
    found: SY Treehouse ETH
- [ok] supply: 54.54 shares are outstanding at this address
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "fn": "totalSupply()(uint256)", "is": 54539822986191441773}
    found: 54539822986191441773
- [ok] teth: the proxy holds 54.54 tETH, the yield token it takes deposits in
    {"call": "0xd11c452fc99cf405034ee446803b6f6c1f6d5ed8", "fn": "balanceOf(address)(uint256)", "args": ["0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b"], "is": 54539822986191441773}
    found: 54539822986191441773
- [ok] paused: transfers are not paused at the block
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] impl-slot: the EIP-1967 implementation slot names 0x37db381b273f865ecd3ae11948ea2e788ec0c7c3
    {"storage": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3"}
    found: 0x00000000000000000000000037db381b273f865ecd3ae11948ea2e788ec0c7c3
- [ok] admin-slot: the EIP-1967 admin slot names 0xa28c08f165116587d4f3e708743b4dee155c5e64
    {"storage": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0xa28c08f165116587d4f3e708743b4dee155c5e64"}
    found: 0x000000000000000000000000a28c08f165116587d4f3e708743b4dee155c5e64
- [ok] admin-owner: the proxy admin is a contract whose owner is 0x8119EC16F0573B7dAc7C0CB94EB504FB32456ee1
    {"call": "0xa28c08f165116587d4f3e708743b4dee155c5e64", "fn": "owner()(address)", "is": "0x8119EC16F0573B7dAc7C0CB94EB504FB32456ee1"}
    found: 0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1
- [ok] impl-unused: the implementation itself holds no state: its totalSupply is zero
    {"call": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] impl-owner: the implementation was never initialized: its owner is zero
    {"call": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] permit-sel: the implementation's code carries permit
    {"selector": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-sel: the implementation's code carries approve
    {"selector": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-src: permit recovers the signer with ECDSA, requires it to be the holder, and sets the allowance
    {"source": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "file": "contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol", "lines": [51, 54], "has": "address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, \"ERC20Permit: invalid signature\"); _approve(owner, spender, value);"}
    found: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol lines 51-54: address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature"); _approve(owne
- [ok] approve-src: approve sets the caller's own allowance and takes no signature
    {"source": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "file": "contracts/sy/contracts/core/erc20/PendleERC20Upg.sol", "lines": [144, 146], "has": "function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(); _approve(owner, spender, amount);"}
    found: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol lines 144-146: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(
- [ok] ecdsa-src: an empty recovery is an error: the library never accepts it as a signer
    {"source": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [139, 141], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 139-141: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-revert: an empty recovery reverts, so permit cannot fall back to accepting it
    {"source": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector, so a holder's account is never asked
    {"bytecode": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "has": "1626ba7e", "absent": true}
    found: absent in 20,375 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector either
    {"bytecode": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "has": "20c13b0b", "absent": true}
    found: absent in 20,375 bytes
- [ok] permit-ok: a permit whose signature is the named account's own is accepted here today
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "data": "0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c81ef1458c53bb6eec84f9d1ad02d9860577d9f1a1a8d2439e27111c6a631a9c35e1ba0fbbddae93bcbbe894192993e3183f1966635f73a9ee40b766f34339f94", "is": "0x"}
    found: 0x
- [ok] permit-nonce: the signing account's permit nonce is zero, which is the nonce the accepted permit carries
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "fn": "nonces(address)(uint256)", "args": ["0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf"], "is": 0}
    found: 0
- [ok] permit-foreign: a permit whose signature is not the named holder's is refused
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "data": "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001", "reverts_with": "ERC20Permit: invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC20Permit: invalid signature', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000)
- [ok] approve: approve from an address with no signature sets that caller's allowance and returns true
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000bEEF", 1], "from": "0x000000000000000000000000000000000000dEaD", "is": true}
    found: True
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] deposit-src: deposit takes the tokens from the caller, with no signature
    {"source": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "file": "contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol", "line": 55, "has": "_transferIn(tokenIn, msg.sender, amountTokenToDeposit);"}
    found: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol lines 55-55: _transferIn(tokenIn, msg.sender, amountTokenToDeposit);
- [ok] redeem-src: redeem burns the caller's own shares, with no signature
    {"source": "0x37db381b273f865ecd3ae11948ea2e788ec0c7c3", "file": "contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol", "line": 80, "has": "_burn(msg.sender, amountSharesToRedeem);"}
    found: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol lines 80-80: _burn(msg.sender, amountSharesToRedeem);
- [ok] holder-1-bal: one contract holds 22.71 of the shares
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "fn": "balanceOf(address)(uint256)", "args": ["0x06c055753e37356b463813a288b2b0931b024dd4"], "is": 22706513142641361026}
    found: 22706513142641361026
- [ok] holder-1-name: that holder is the contract named YT Treehouse ETH 29MAY2025
    {"call": "0x06c055753e37356b463813a288b2b0931b024dd4", "fn": "name()(string)", "is": "YT Treehouse ETH 29MAY2025"}
    found: YT Treehouse ETH 29MAY2025
- [ok] holder-2-bal: another contract holds 27.68 of the shares
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "fn": "balanceOf(address)(uint256)", "args": ["0x8ccaec55fee95e7edb6cf334182999c611b36db6"], "is": 27678410343247678393}
    found: 27678410343247678393
- [ok] holder-2-name: that holder is the contract named YT Treehouse ETH 8JAN2026
    {"call": "0x8ccaec55fee95e7edb6cf334182999c611b36db6", "fn": "name()(string)", "is": "YT Treehouse ETH 8JAN2026"}
    found: YT Treehouse ETH 8JAN2026
- [ok] holder-3-bal: a smaller account holds 0.20 of the shares
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "fn": "balanceOf(address)(uint256)", "args": ["0x8270400d528c34e1596ef367eedec99080a1b592"], "is": 202556770648022194}
    found: 202556770648022194
- [ok] holder-4-bal: a smaller account holds 0.59 of the shares
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "fn": "balanceOf(address)(uint256)", "args": ["0x46f3ffe05e9e93ecee7a792fe9035c03b8fef95a"], "is": 588272104683441775}
    found: 588272104683441775
- [ok] holder-5-bal: a smaller account holds 0.35 of the shares
    {"call": "0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b", "fn": "balanceOf(address)(uint256)", "args": ["0x94e6d3066c0f0fd8191a090ef83275e2ce91e94e"], "is": 351772147704044896}
    found: 351772147704044896
