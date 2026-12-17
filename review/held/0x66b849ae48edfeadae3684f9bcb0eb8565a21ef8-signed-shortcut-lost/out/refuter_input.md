# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
RAAC vault permit stops working for accounts with real code

Contract: raac_vault 0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#code)

Why this severity: Holders whose accounts take real code lose the signed permit; approve by direct call remains, nothing is locked.

What happens: The RAAC vault issues ERC-4626 shares. A holder sets an allowance by signed permit or by direct approve. Permit recovers the signer with ECDSA, so a holder whose account takes real code loses permit while approve still works; an EIP-7702 delegation keeps it. At the block 0.01 shares are outstanding.

What the team can do: Tell holders that permit fails once their account takes real code; approve by direct call still works.

Evidence:
- [permit](https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#code) recovers the signer with ECDSA and requires the result to equal the owner argument.
- [approve](https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#code) sets the caller's own allowance with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8#readContract) reads 0.01 shares and totalAssets reads 0.01 of the asset; the vault is not a proxy and has no upgrade function.

# Sentences of What happens

- what-1: The RAAC vault issues ERC-4626 shares. A holder sets an allowance by signed permit or by direct approve.  (checks: share-token, permit-approve, permit-code, approve, approve-def, approve-code, approve-works)
- what-2: Permit recovers the signer with ECDSA, so a holder whose account takes real code loses permit while approve still works; an EIP-7702 delegation keeps it.  (checks: permit-recover, permit-check, ecrecover, ecdsa-revert, approve, no-1271, no-1271-legacy, approve-works)
- what-3: At the block 0.01 shares are outstanding.  (checks: supply)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-check, ecrecover, permit-code
- evidence-2: checks approve, approve-def, approve-code, approve-works
- evidence-3: checks supply, total-assets, no-proxy, no-upgrade
- justification: checks permit-recover, permit-check, ecrecover, approve, no-1271, no-1271-legacy, approve-works
- action: checks permit-recover, permit-check, approve, approve-works
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] share-token: the vault implements ERC-4626
    {"source": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "file": "src/modules/erc4626.vy", "line": 85, "has": "implements: IERC4626"}
    found: src/modules/erc4626.vy lines 85-85: implements: IERC4626
- [ok] permit-recover: permit recovers the signer of the EIP-712 permit with ECDSA
    {"source": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "file": "lib/pypi/snekmate/tokens/erc20.vy", "line": 380, "has": "signer: address = ecdsa._recover_vrs(hash, convert(v, uint256), convert(r, uint256), convert(s, uint256))"}
    found: lib/pypi/snekmate/tokens/erc20.vy lines 380-380: signer: address = ecdsa._recover_vrs(hash, convert(v, uint256), convert(r, uint256), convert(s, uint256))
- [ok] permit-check: permit reverts unless the recovered address is the owner named in the call
    {"source": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "file": "lib/pypi/snekmate/tokens/erc20.vy", "line": 381, "has": "assert signer == owner, \"erc20: invalid signature\""}
    found: lib/pypi/snekmate/tokens/erc20.vy lines 381-381: assert signer == owner, "erc20: invalid signature"
- [ok] permit-approve: permit sets the owner's allowance after the check
    {"source": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "file": "lib/pypi/snekmate/tokens/erc20.vy", "line": 383, "has": "self._approve(owner, spender, amount)"}
    found: lib/pypi/snekmate/tokens/erc20.vy lines 383-383: self._approve(owner, spender, amount)
- [ok] permit-code: the deployed code dispatches permit
    {"selector": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] ecrecover: the recover helper calls the ecrecover precompile
    {"source": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "file": "lib/pypi/snekmate/utils/ecdsa.vy", "line": 134, "has": "signer: address = ecrecover(hash, v, r, s)"}
    found: lib/pypi/snekmate/utils/ecdsa.vy lines 134-134: signer: address = ecrecover(hash, v, r, s)
- [ok] ecdsa-revert: an empty recovery result reverts the permit call
    {"source": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "file": "lib/pypi/snekmate/utils/ecdsa.vy", "line": 135, "has": "assert signer != empty(address), \"ecdsa: invalid signature\""}
    found: lib/pypi/snekmate/utils/ecdsa.vy lines 135-135: assert signer != empty(address), "ecdsa: invalid signature"
- [ok] approve: approve sets the caller's own allowance with no signature
    {"source": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "file": "lib/pypi/snekmate/tokens/erc20.vy", "line": 259, "has": "self._approve(msg.sender, spender, amount)"}
    found: lib/pypi/snekmate/tokens/erc20.vy lines 259-259: self._approve(msg.sender, spender, amount)
- [ok] approve-def: approve takes only a spender and an amount, no signature
    {"source": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "file": "lib/pypi/snekmate/tokens/erc20.vy", "line": 234, "has": "def approve(spender: address, amount: uint256) -> bool:"}
    found: lib/pypi/snekmate/tokens/erc20.vy lines 234-234: def approve(spender: address, amount: uint256) -> bool:
- [ok] approve-code: the deployed code dispatches approve
    {"selector": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] no-1271: the code has no ERC-1271 single-hash signature check
    {"selector": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the code has no legacy ERC-1271 signature check
    {"selector": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] gas: the ecrecover call is made with GAS, forwarding all remaining gas
    {"bytecode": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "has": "6020610160608060e060015afa"}
    found: present in 12,682 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgrade function
    {"selector": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] supply: the vault's total supply at the block is 0.01 shares
    {"call": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "fn": "totalSupply()(uint256)", "is": "10000000000000000"}
    found: 10000000000000000
- [ok] total-assets: the vault's total assets at the block are 0.01 of its asset
    {"call": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "fn": "totalAssets()(uint256)", "is": "10000000000000000"}
    found: 10000000000000000
- [ok] approve-works: approve succeeds from an ordinary caller at the block
    {"call": "0x66b849ae48edfeadae3684f9bcb0eb8565a21ef8", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000dEaD", "1"], "from": "0x1111111111111111111111111111111111111111", "is": true}
    found: True
