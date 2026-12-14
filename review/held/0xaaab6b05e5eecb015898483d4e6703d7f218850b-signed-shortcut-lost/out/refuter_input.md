# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
UCD holders whose accounts take real code lose permit

Contract: UCDTokenUpgradeable 0xaaab6b05e5eecb015898483d4e6703d7f218850b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x5f09c660036021d7e916df47234c24a2536c3a72#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; a direct approve call still works.

What happens: The UCD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit unless its own code vouches for that signature; an EIP-7702 delegation keeps working. The token has 5,222.7 UCD outstanding.

What the team can do: Tell UCD holders that permit stops once their account takes real code, and that a direct approve call still sets the same allowance.

Evidence:
- [permit](https://etherscan.io/address/0x5f09c660036021d7e916df47234c24a2536c3a72#code) recovers the signer with ECDSA and reverts unless it is the holder; the token never asks the holder's account.
- [approve](https://etherscan.io/address/0x5f09c660036021d7e916df47234c24a2536c3a72#code) sets the caller's own allowance without a signature.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ca3b09a/EIPS/eip-8151.md) returns no address for an account with real code; an EIP-7702 delegation still recovers.

# Sentences of What happens

- what-1: The UCD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: name, symbol, permit-fn, permit-recover, permit-match, approve-fn, approve-body, permit-ok)
- what-2: A holder whose account takes real code loses permit unless its own code vouches for that signature; an EIP-7702 delegation keeps working.  (checks: permit-recover, permit-match, ecrecover, ecrecover-zero, permit-none, no-1271, no-1271-legacy, eip8151, eip8151-vouch)
- what-3: The token has 5,222.7 UCD outstanding.  (checks: supply, symbol)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-match, no-1271, no-1271-legacy
- evidence-2: checks approve-body, permit-approve, approve-fn
- evidence-3: checks eip8151
- justification: checks permit-match, eip8151, approve-body, permit-approve
- action: checks permit-match, eip8151, approve-body, permit-approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] impl-slot: the proxy's implementation slot names 0x5f09c660036021d7e916df47234c24a2536c3a72, the code read here
    {"storage": "0xaaab6b05e5eecb015898483d4e6703d7f218850b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x5f09c660036021d7e916df47234c24a2536c3a72"}
    found: 0x0000000000000000000000005f09c660036021d7e916df47234c24a2536c3a72
- [ok] initialized: the proxy's initializable slot reads 2, so the token was initialized at this address
    {"storage": "0xaaab6b05e5eecb015898483d4e6703d7f218850b", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x02"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] name: the token's name at this address is Ultimate Collateral Dollar
    {"call": "0xaaab6b05e5eecb015898483d4e6703d7f218850b", "fn": "name()(string)", "is": "Ultimate Collateral Dollar"}
    found: Ultimate Collateral Dollar
- [ok] symbol: the token's symbol is UCD
    {"call": "0xaaab6b05e5eecb015898483d4e6703d7f218850b", "fn": "symbol()(string)", "is": "UCD"}
    found: UCD
- [ok] supply: the token has 5,222.7 UCD outstanding at this address
    {"call": "0xaaab6b05e5eecb015898483d4e6703d7f218850b", "fn": "totalSupply()(uint256)", "is": "5222736589773723927016"}
    found: 5222736589773723927016
- [ok] self-balance: this address holds none of its own token
    {"call": "0xaaab6b05e5eecb015898483d4e6703d7f218850b", "fn": "balanceOf(address)(uint256)", "args": ["0xaaab6b05e5eecb015898483d4e6703d7f218850b"], "is": "0"}
    found: 0
- [ok] permit-fn: the implementation dispatches permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
    {"selector": "0x5f09c660036021d7e916df47234c24a2536c3a72", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the implementation dispatches a direct approve(address,uint256)
    {"selector": "0x5f09c660036021d7e916df47234c24a2536c3a72", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-recover: permit recovers the signer with ECDSA
    {"source": "0x5f09c660036021d7e916df47234c24a2536c3a72", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 64, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 64-64: address signer = ECDSA.recover(hash, v, r, s);
- [ok] permit-match: permit reverts unless the recovered address is the owner named in the call
    {"source": "0x5f09c660036021d7e916df47234c24a2536c3a72", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "lines": [65, 67], "has": "if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 65-67: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
- [ok] permit-approve: permit sets the allowance through the same internal call that approve uses
    {"source": "0x5f09c660036021d7e916df47234c24a2536c3a72", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 69, "has": "_approve(owner, spender, value);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 69-69: _approve(owner, spender, value);
- [ok] approve-body: approve sets the caller's own allowance and needs no signature
    {"source": "0x5f09c660036021d7e916df47234c24a2536c3a72", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol", "lines": [143, 147], "has": "address owner = _msgSender(); _approve(owner, spender, value);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 143-147: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] ecrecover: the recovery is the ecrecover precompile
    {"source": "0x5f09c660036021d7e916df47234c24a2536c3a72", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] ecrecover-zero: a recovery that gives no address is an invalid signature
    {"source": "0x5f09c660036021d7e916df47234c24a2536c3a72", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [149, 151], "has": "if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 149-151: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
- [ok] gas: the recovery calls the precompile with GAS, not a fixed amount
    {"bytecode": "0x5f09c660036021d7e916df47234c24a2536c3a72", "has": "60015afa15612ffc57600051"}
    found: present in 13,849 bytes
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x5f09c660036021d7e916df47234c24a2536c3a72", "has": "1626ba7e", "absent": true}
    found: absent in 13,849 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy isValidSignature selector
    {"bytecode": "0x5f09c660036021d7e916df47234c24a2536c3a72", "has": "20c13b0b", "absent": true}
    found: absent in 13,849 bytes
- [ok] permit-ok: a valid permit signed by a plain account executes at this address at the block
    {"call": "0xaaab6b05e5eecb015898483d4e6703d7f218850b", "data": "0xd505accf000000000000000000000000dcf76869edd500147438dff0dc6dfcade8980853000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001c58fc5b5e5043603396d3c1a957d7a5c959e305f0458c18c977d228a044761b95455a914bf95e2b504bc4452c7b194a093791fb5b04de382096d1ed20a6636ace", "is": "0x"}
    found: 0x
- [ok] permit-none: a permit whose recovery gives no address reverts with ECDSAInvalidSignature
    {"call": "0xaaab6b05e5eecb015898483d4e6703d7f218850b", "data": "0xd505accf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0xf645eedf"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf645eedf'})
- [skip] eip8151: the change returns no address for an account with real code and still returns an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md?plain=1"}
    found: a written record, not re-run
- [ok] upgrade-gate: an upgrade of the proxy must come from the admin module
    {"source": "0x5f09c660036021d7e916df47234c24a2536c3a72", "file": "src/ucd/UCDToken.sol", "lines": [324, 327], "has": "function _authorizeUpgrade(address newImplementation) internal override onlyAdminModule"}
    found: src/ucd/UCDToken.sol lines 324-327: function _authorizeUpgrade(address newImplementation) internal override onlyAdminModule
- [ok] admin-module: the admin module the upgrade gate names is set to 0x0023b71b586795ee5fa4e83e384345c1ec8bb946
    {"call": "0xaaab6b05e5eecb015898483d4e6703d7f218850b", "fn": "adminModule()(address)", "is": "0x0023b71b586795ee5fa4e83e384345c1ec8bb946"}
    found: 0x0023b71b586795ee5fa4e83e384345c1ec8bb946
- [ok] admin-module-code: the admin module holds contract code at the block
    {"code": "0x0023b71b586795ee5fa4e83e384345c1ec8bb946", "is": "contract"}
    found: contract, 170 bytes
- [skip] eip8151-vouch: the current draft lets an account with code vouch for one signature
    {"ref": "https://github.com/ethereum/EIPs/blob/78597b809ff30dec636687e60885710b3d227972/EIPS/eip-8151.md?plain=1"}
    found: a written record, not re-run
