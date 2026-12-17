# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Spiral holders whose accounts take real code lose permit

Contract: Spiral 0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The Spiral token lets a holder set an allowance with a signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No SPR exists at the block, so no holder relies on it today; governance can still name a vault and mint.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb#code) recovers the signer with the ecrecover precompile and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb#code) sets the caller's own allowance with no signature; neither ERC-1271 selector is in the code.

# Sentences of What happens

- what-1: The Spiral token lets a holder set an allowance with a signed permit or a direct approve call.  (checks: name, permit-def, approve-def)
- what-2: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.  (checks: permit-recover, ecdsa-call, ecdsa-zero, match, no-1271, no-1271-legacy, no-1271-shifted)
- what-3: No SPR exists at the block, so no holder relies on it today; governance can still name a vault and mint.  (checks: supply, symbol, governance, gov-code, gov-nonce, set-vault, mint-gated)

# Other parts and their checks

- evidence-1: checks permit-fn, permit-recover, ecdsa-call, match
- evidence-2: checks approve-fn, approve-def, approve-caller, no-1271, no-1271-legacy, no-1271-shifted
- justification: checks permit-recover, match, approve-def, supply
- action: checks permit-recover, match, approve-def, approve-caller, gov-nonce
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-def: permit is the signed path: it takes the holder, the spender, the value and a signature
    {"source": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "file": "@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol", "line": 49, "has": "function permit("}
    found: @openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol lines 49-49: function permit(
- [ok] permit-recover: permit recovers the signer from the signature with ECDSA
    {"source": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "file": "@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol", "line": 64, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol lines 64-64: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: the recovered address must equal the holder named in the call, or permit reverts
    {"source": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "file": "@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol", "line": 65, "has": "require(signer == owner,"}
    found: @openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol lines 65-65: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] ecdsa-call: the recovery is the ecrecover precompile
    {"source": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 157, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 157-157: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-zero: a recovery that returns no address is treated as an invalid signature, so permit reverts
    {"source": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [158, 160], "has": "signer == address(0)"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 158-160: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
- [ok] approve-def: approve is the direct path to the same allowance
    {"source": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "file": "@openzeppelin/contracts/token/ERC20/ERC20.sol", "line": 136, "has": "function approve(address spender, uint256 amount)"}
    found: @openzeppelin/contracts/token/ERC20/ERC20.sol lines 136-136: function approve(address spender, uint256 amount) public virtual override returns (bool) {
- [ok] approve-caller: approve sets the caller's own allowance, with no signature
    {"source": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "file": "@openzeppelin/contracts/token/ERC20/ERC20.sol", "line": 137, "has": "address owner = _msgSender();"}
    found: @openzeppelin/contracts/token/ERC20/ERC20.sol lines 137-137: address owner = _msgSender();
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector, in plain or compiled two-step form
    {"bytecode": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "has": "1626ba7e", "absent": true}
    found: absent in 7,230 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy isValidSignature(bytes,bytes) selector
    {"bytecode": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "has": "20c13b0b", "absent": true}
    found: absent in 7,230 bytes
- [ok] no-1271-shifted: the compiled two-step form of the ERC-1271 selector constant is not in the runtime code either
    {"bytecode": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "has": "0b135d3f", "absent": true}
    found: absent in 7,230 bytes
- [ok] permit-fn: the deployed code has the permit function
    {"selector": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the deployed code has approve
    {"selector": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] supply: no SPR exists at this address at the block
    {"call": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] name: the token's name is Spiral
    {"call": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "fn": "name()(string)", "is": "Spiral"}
    found: Spiral
- [ok] symbol: the token's symbol is SPR
    {"call": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "fn": "symbol()(string)", "is": "SPR"}
    found: SPR
- [ok] governance: the governance key is 0xf57fe26b1986BD8c69EFd65A806377E523aCE6ed
    {"call": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "fn": "governance()(address)", "is": "0xf57fe26b1986BD8c69EFd65A806377E523aCE6ed"}
    found: 0xf57fe26b1986bd8c69efd65a806377e523ace6ed
- [ok] gov-code: the governance key is an account with no code
    {"code": "0xf57fe26b1986bd8c69efd65a806377e523ace6ed", "is": "empty"}
    found: empty, 0 bytes
- [ok] gov-nonce: the governance key has sent 23 transactions, so it is a live key
    {"nonce": "0xf57fe26b1986bd8c69efd65a806377e523ace6ed", "is": 23}
    found: 23
- [ok] set-vault: only governance can name a vault
    {"source": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "file": "Contracts/Token/Spiral.sol", "lines": [44, 46], "has": "require(msg.sender == governance, \"!governance\");"}
    found: Contracts/Token/Spiral.sol lines 44-46: function setVault(address _vault, bool _status) external { require(msg.sender == governance, "!governance"); isVault[_va
- [ok] mint-gated: only a named vault can mint
    {"source": "0x10101011c3d00ba6f9d1fc3fd818b80dbdaa74eb", "file": "Contracts/Token/Spiral.sol", "lines": [13, 15], "has": "require(isVault[msg.sender], \"!vault\");"}
    found: Contracts/Token/Spiral.sol lines 13-15: function mint(address account_, uint256 amount_) external { require(isVault[msg.sender], "!vault"); _mint(account_, amou
