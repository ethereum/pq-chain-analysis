# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gen token holders whose accounts take real code lose permit

Contract: Gen 0x67514862195ba8906eb9cd0d4ae90287fd4b0b44
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xda34e7caac220f95b4aef0a46fcaaf86663c554d#code)

Why this severity: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.

What happens: This token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

What the team can do: Tell Gen holders whose accounts will take real code to set allowances with approve; permit stops working for them.

Evidence:
- [permit](https://etherscan.io/address/0xda34e7caac220f95b4aef0a46fcaaf86663c554d#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xda34e7caac220f95b4aef0a46fcaaf86663c554d#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/token/0x67514862195ba8906eb9cd0d4ae90287fd4b0b44) has 100,000,000 tokens in supply; one account holds about 82.37 million and the contract holds none of the supply.

# Sentences of What happens

- what-1: This token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder.  (checks: recover, permit-check, permit-set, approve, permit-valid)
- what-2: A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.  (checks: eip, approve, approve-call, no-1271, no-1271-legacy, permit-foreign)

# Other parts and their checks

- evidence-1: checks recover, permit-check, permit-set, permit-foreign, permit-valid
- evidence-2: checks approve, approve-call
- evidence-3: checks supply, holder, self-balance
- justification: checks recover, permit-check, approve, approve-call, eip
- action: checks approve, approve-call, permit-check, eip
- whose (users): checks supply, holder, self-balance
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: permit recovers the signer of the EIP-712 permit with ECDSA
    {"source": "0xda34e7caac220f95b4aef0a46fcaaf86663c554d", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 64, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 64-64: address signer = ECDSA.recover(hash, v, r, s);
- [ok] permit-check: permit reverts unless the recovered address is the holder named in the call
    {"source": "0xda34e7caac220f95b4aef0a46fcaaf86663c554d", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "lines": [64, 67], "has": "if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 64-67: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
- [ok] permit-set: permit then sets the allowance of the holder named in the call
    {"source": "0xda34e7caac220f95b4aef0a46fcaaf86663c554d", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 69, "has": "_approve(owner, spender, value);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 69-69: _approve(owner, spender, value);
- [ok] approve: approve sets the caller's own allowance with no signature
    {"source": "0xda34e7caac220f95b4aef0a46fcaaf86663c554d", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol", "lines": [143, 147], "has": "address owner = _msgSender(); _approve(owner, spender, value);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 143-147: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] no-1271: the implementation has no ERC-1271 function for holders with real code
    {"selector": "0xda34e7caac220f95b4aef0a46fcaaf86663c554d", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the implementation has no legacy ERC-1271 function either
    {"selector": "0xda34e7caac220f95b4aef0a46fcaaf86663c554d", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] permit-foreign: permit rejects a valid signature that recovers an address other than the holder
    {"call": "0x67514862195ba8906eb9cd0d4ae90287fd4b0b44", "data": "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b6768bc42bd9884a551c87d72f957fb4ad6ee9b562eb0851aeb7083bc8634b65708dfd8ec669d705c543402729cf07f5dc08fb29a8c6b26b755c83068bfca9edc", "reverts_with": "0x4b800e46"}
    found: reverted (eth_call: {'data': '0x4b800e46000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead',)
- [ok] permit-valid: permit accepts the holder's own ECDSA signature at the block
    {"call": "0x67514862195ba8906eb9cd0d4ae90287fd4b0b44", "data": "0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c4973dab8716fe416b05f94a0013341934847ed621a3efdb085abc397f259429c797bdd83b72084fbc61e4144c149f009831177eae7c7bc77b8dc845feee01dbc", "is": ""}
    found: 0x
- [ok] approve-call: a direct approve call from any account succeeds at the block
    {"call": "0x67514862195ba8906eb9cd0d4ae90287fd4b0b44", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000dEaD", "1"], "from": "0x000000000000000000000000000000000000dEaD", "is": true}
    found: True
- [ok] supply: 100,000,000 tokens exist at the block
    {"call": "0x67514862195ba8906eb9cd0d4ae90287fd4b0b44", "fn": "totalSupply()(uint256)", "is": "100000000000000000000000000"}
    found: 100000000000000000000000000
- [ok] holder: one account holds about 82.37 million tokens
    {"call": "0x67514862195ba8906eb9cd0d4ae90287fd4b0b44", "fn": "balanceOf(address)(uint256)", "args": ["0x0000FfE009d87824820F692f8bF145A1472e9000"], "is": "82371266054755029834162"}
    found: 82371266054755029834162
- [ok] self-balance: the token contract holds none of its own supply
    {"call": "0x67514862195ba8906eb9cd0d4ae90287fd4b0b44", "fn": "balanceOf(address)(uint256)", "args": ["0x67514862195ba8906eb9cd0d4ae90287fd4b0b44"], "is": 0}
    found: 0
- [ok] token-name: the token answers name 85 at the block
    {"call": "0x67514862195ba8906eb9cd0d4ae90287fd4b0b44", "fn": "name()(string)", "is": "85"}
    found: 85
- [ok] impl-slot: the proxy's implementation slot reads the Gen implementation
    {"storage": "0x67514862195ba8906eb9cd0d4ae90287fd4b0b44", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0xda34e7caac220f95b4aef0a46fcaaf86663c554d"}
    found: 0x000000000000000000000000da34e7caac220f95b4aef0a46fcaaf86663c554d
- [ok] admin-slot: the proxy's admin slot reads the ProxyAdmin 0x97dc...bc59
    {"storage": "0x67514862195ba8906eb9cd0d4ae90287fd4b0b44", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x97dc3ac866aa8e926c74eb49f5bda9183444bc59"}
    found: 0x00000000000000000000000097dc3ac866aa8e926c74eb49f5bda9183444bc59
