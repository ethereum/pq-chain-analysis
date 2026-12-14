# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Elara staging ElUSD holders lose permit once their accounts take real code

Contract: ElUSD 0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c · project elara-finance
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29#code)

Why this severity: Only the signed permit stops for a holder whose account takes real code; approve by direct call still works.

What happens: Elara Staging USD is an ERC-20 token; this proxy runs the ElUSD implementation. Permit sets an allowance from the holder's ECDSA signature, which must recover to the holder. A holder whose account takes real code loses permit; approve by direct call works, and an EIP-7702 delegation keeps permit.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29#code) recovers the signer with ECDSA, requires it to equal the holder, then sets the allowance; no branch asks the holder's account.
- [approve](https://etherscan.io/address/0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29#code) sets the caller's own allowance with no signature.
- [the proxy](https://etherscan.io/address/0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c#code) runs that code, is initialized and not paused, with 3,113,777,060,908,620,784 base units issued.

# Sentences of What happens

- what-1: Elara Staging USD is an ERC-20 token; this proxy runs the ElUSD implementation.  (checks: name, proxy, code, sel-permit, supply, sel-approve)
- what-2: Permit sets an allowance from the holder's ECDSA signature, which must recover to the holder.  (checks: permit, ecdsa, sel-permit)
- what-3: A holder whose account takes real code loses permit; approve by direct call works, and an EIP-7702 delegation keeps permit.  (checks: permit, ecdsa, approve)

# Other parts and their checks

- evidence-1: checks permit, ecdsa, no-1271, no-1271-legacy
- evidence-2: checks approve
- evidence-3: checks code, proxy, init, name, paused, supply
- justification: checks permit, approve
- action: checks permit, approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "elara-finance"}

# The author's checks, as run

- [ok] proxy: the proxy's implementation slot holds the ElUSD implementation
    {"storage": "0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29"}
    found: 0x0000000000000000000000000f5175fc7dc72cb8d72b80a506dad4c714c01d29
- [ok] code: the address is a 163-byte contract, an ERC-1967 proxy
    {"code": "0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c", "is": "contract", "bytes": 163}
    found: contract, 163 bytes
- [ok] init: the proxy is already initialized, so this address is the live token
    {"call": "0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c", "fn": "initialize(address,string,string)", "args": ["0x366338122acE94a3835511b81387A2C807172e95", "X", "Y"], "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0xf92ee8a9', 'code': 3})
- [ok] name: the token is named Elara Staging USD
    {"call": "0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c", "fn": "name()(string)", "is": "Elara Staging USD"}
    found: Elara Staging USD
- [ok] supply: the supply is 3,113,777,060,908,620,784 base units
    {"call": "0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c", "fn": "totalSupply()(uint256)", "is": "3113777060908620784"}
    found: 3113777060908620784
- [ok] paused: the token is not paused
    {"call": "0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] authority: the token names an access manager as its authority
    {"call": "0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c", "fn": "authority()(address)", "is": "0x366338122acE94a3835511b81387A2C807172e95"}
    found: 0x366338122ace94a3835511b81387a2c807172e95
- [ok] domain: permit's EIP-712 domain is set, so a holder can sign a permit now
    {"call": "0x9c45701620d8ce4ebd5213faa2b4bf725fe2bd9c", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0x4707ec41da85742cadf3eb3c19b730930504e8add811889e2bddab97f3ea935b"}
    found: 0x4707ec41da85742cadf3eb3c19b730930504e8add811889e2bddab97f3ea935b
- [ok] permit: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
    {"source": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "file": "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "lines": [64, 69], "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 64-69: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _app
- [ok] ecdsa: ECDSA.recover calls the ecrecover precompile
    {"source": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] approve: approve sets the caller's own allowance with no signature
    {"source": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "file": "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol", "lines": [143, 147], "has": "_approve(owner, spender, value);"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol lines 143-147: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] sel-permit: the implementation's runtime code has permit
    {"selector": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] sel-approve: the implementation's runtime code has approve
    {"selector": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "has": "1626ba7e", "absent": true}
    found: absent in 9,654 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "has": "20c13b0b", "absent": true}
    found: absent in 9,654 bytes
- [ok] team: the verified source names Elara Finance as its team
    {"source": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "file": "contracts/token/ElUSD.sol", "line": 20, "has": "security@elara.finance"}
    found: contracts/token/ElUSD.sol lines 20-20: /// @custom:security-contact security@elara.finance
- [ok] upgrade: upgrades are authorized by the access manager, so an upgrade path exists
    {"source": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "file": "contracts/base/ElaraBase.sol", "line": 108, "has": "function _authorizeUpgrade(address) internal override restricted {}"}
    found: contracts/base/ElaraBase.sol lines 108-108: function _authorizeUpgrade(address) internal override restricted {}
- [ok] init-permit: the initializer sets the permit domain from the token name
    {"source": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "file": "contracts/token/ElUSD.sol", "lines": [57, 61], "has": "__ERC20Permit_init(_name);"}
    found: contracts/token/ElUSD.sol lines 57-61: function initialize(address _accessManager, string memory _name, string memory _symbol) external initializer { __ERC20_i
- [ok] impl-name: the implementation holds no token name of its own
    {"call": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "fn": "name()(string)", "is": ""}
    found: 
- [ok] impl-supply: the implementation holds no supply of its own
    {"call": "0x0f5175fc7dc72cb8d72b80a506dad4c714c01d29", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
