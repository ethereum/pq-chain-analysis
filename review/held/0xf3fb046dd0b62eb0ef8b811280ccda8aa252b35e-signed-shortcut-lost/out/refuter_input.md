# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
plsCYPH holders whose accounts take real code lose permit

Contract: PlsCYPHToken 0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x7106003caba9a49d8098b67b49d8b95c3ff66126#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The plsCYPH token takes a holder's approval by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its permit domain is the token's name and version, written at initialization, plus the chain ID.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x7106003caba9a49d8098b67b49d8b95c3ff66126#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7106003caba9a49d8098b67b49d8b95c3ff66126#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: The plsCYPH token takes a holder's approval by ECDSA-signed permit or by a direct approve call.  (checks: permit-fn, approve-fn, permit-body, approve-body, supply, decimals, symbol)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: recover, match, no-1271, no-1271-legacy)
- what-3: Its permit domain is the token's name and version, written at initialization, plus the chain ID.  (checks: domain, domain-init, domain-build)

# Other parts and their checks

- evidence-1: checks permit-body, recover, match, no-1271, no-1271-legacy
- evidence-2: checks approve-fn, approve-body
- justification: checks recover, match, approve-fn
- action: checks approve-fn, approve-body
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-fn: the code has the permit function
    {"selector": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "has": "1626ba7e", "absent": true}
    found: absent in 7,759 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "has": "20c13b0b", "absent": true}
    found: absent in 7,759 bytes
- [ok] no-pause: the code has no pause selector
    {"selector": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "fn": "pause()", "absent": true}
    found: 0x8456cb59 absent
- [ok] permit-body: permit is defined here
    {"source": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "file": "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 47, "has": "function permit("}
    found: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 47-47: function permit(
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "file": "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 64, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 64-64: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: the recovered address must be the holder
    {"source": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "file": "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 65, "has": "if (signer != owner) {"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 65-65: if (signer != owner) {
- [ok] ecrecover-call: the recovery is the ecrecover precompile, called with the gas the caller gives it
    {"source": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 190, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 190-190: address signer = ecrecover(hash, v, r, s);
- [ok] approve-body: approve is a direct call of the holder
    {"source": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "file": "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol", "line": 143, "has": "function approve(address spender, uint256 value)"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol lines 143-143: function approve(address spender, uint256 value) public virtual returns (bool) {
- [ok] domain-build: the domain separator is built from the name and version, the chain ID and the token's own address
    {"source": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "file": "lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/EIP712Upgradeable.sol", "line": 89, "has": "keccak256(abi.encode(TYPE_HASH, _EIP712NameHash(), _EIP712VersionHash(), block.chainid, address(this)))"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/EIP712Upgradeable.sol lines 89-89: return keccak256(abi.encode(TYPE_HASH, _EIP712NameHash(), _EIP712VersionHash(), block.chainid, address(this)));
- [ok] domain-init: the domain's name and version are written by the initialization-only function, which nothing else calls
    {"source": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "file": "lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/EIP712Upgradeable.sol", "lines": [71, 74], "has": "$._name = name;"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/EIP712Upgradeable.sol lines 71-74: function __EIP712_init_unchained(string memory name, string memory version) internal onlyInitializing { EIP712Storage st
- [ok] upgrade-gate: only the default admin role can upgrade the contract, the one path that could change the domain's name or version
    {"source": "0x7106003caba9a49d8098b67b49d8b95c3ff66126", "file": "src/PlsCYPHToken.sol", "line": 47, "has": "function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE)"}
    found: src/PlsCYPHToken.sol lines 47-47: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) { }
- [ok] supply: the token has a supply at this address: it is in use here
    {"call": "0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e", "fn": "totalSupply()(uint256)", "is": 1222480768573919485846495}
    found: 1222480768573919485846495
- [ok] decimals: the token uses 18 decimals, so the supply reads as 1,222,480.77 plsCYPH
    {"call": "0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e", "fn": "decimals()(uint8)", "is": 18}
    found: 18
- [ok] symbol: the token's symbol is plsCYPH
    {"call": "0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e", "fn": "symbol()(string)", "is": "plsCYPH"}
    found: plsCYPH
- [ok] domain: the permit domain as read at the block: the token's name and version, chain 1, this proxy, no salt, no extensions
    {"call": "0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e", "fn": "eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])", "is": ["0x0f", "Plutus CYPH", "1", "1", "0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e", "0x0000000000000000000000000000000000000000000000000000000000000000", []]}
    found: 0x0f, Plutus CYPH, 1, 1, 0xf3fb046dd0b62eb0ef8b811280ccda8aa252b35e, 0x0000000000000000000000000000000000000000000000000000000000000000, ()
