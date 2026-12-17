# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CBRL holders whose accounts take real code lose permit

Contract: BRC_ERC20 0x6df49a278d899e71a811a97bdeafd07890cafc57
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xaacf1e66b727554dfab4622902f0ad7e82d6db18#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The CBRL token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use at the block, with a supply of 27.109543 CBRL.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xaacf1e66b727554dfab4622902f0ad7e82d6db18#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xaacf1e66b727554dfab4622902f0ad7e82d6db18#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x6df49a278d899e71a811a97bdeafd07890cafc57#code) is in use at the block: symbol CBRL, totalSupply 27.109543, and its implementation slot holds the verified BRC_ERC20 code.

# Sentences of What happens

- what-1: The CBRL token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: symbol, supply, impl-slot, permit-fn, permit-body, recover, approve-fn, approve-body)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: recover, ecrecover, ecdsa-throw, match, no-1271, no-1271-legacy, no-1271-oz56)
- what-3: The token is in use at the block, with a supply of 27.109543 CBRL.  (checks: supply, decimals, symbol)

# Other parts and their checks

- evidence-1: checks permit-body, recover, match, no-1271, no-1271-legacy, no-1271-oz56
- evidence-2: checks approve-fn, approve-body, approve-live
- evidence-3: checks symbol, supply, decimals, impl-slot
- justification: checks recover, match, ecrecover, ecdsa-throw, approve-fn, approve-body
- action: checks recover, match, ecrecover, ecdsa-throw, approve-fn, approve-body
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"proxy_of": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18"}

# The author's checks, as run

- [ok] impl-slot: the proxy runs the BRC_ERC20 implementation 0xaacf1e66b727554dfab4622902f0ad7e82d6db18
    {"storage": "0x6df49a278d899e71a811a97bdeafd07890cafc57", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000aacf1e66b727554dfab4622902f0ad7e82d6db18"}
    found: 0x000000000000000000000000aacf1e66b727554dfab4622902f0ad7e82d6db18
- [ok] symbol: the token's symbol is CBRL
    {"call": "0x6df49a278d899e71a811a97bdeafd07890cafc57", "fn": "symbol()(string)", "is": "CBRL"}
    found: CBRL
- [ok] supply: the token has a supply of 27.109543 CBRL at 18 decimals: it is in use here
    {"call": "0x6df49a278d899e71a811a97bdeafd07890cafc57", "fn": "totalSupply()(uint256)", "is": 27109543000000000000}
    found: 27109543000000000000
- [ok] decimals: the token reports 18 decimals
    {"call": "0x6df49a278d899e71a811a97bdeafd07890cafc57", "fn": "decimals()(uint8)", "is": 18}
    found: 18
- [ok] zero-bal: the zero address holds none of the supply
    {"call": "0x6df49a278d899e71a811a97bdeafd07890cafc57", "fn": "balanceOf(address)(uint256)", "args": ["0x0000000000000000000000000000000000000000"], "is": 0}
    found: 0
- [ok] permit-fn: the code has the permit function
    {"selector": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-body: permit is defined here
    {"source": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 49, "has": "function permit("}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 49-49: function permit(
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 66, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 66-66: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: the recovered address must be the holder named in the call
    {"source": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 67, "has": "if (signer != owner) {"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 67-67: if (signer != owner) {
- [ok] permit-approve: a valid permit sets the holder's allowance for the spender
    {"source": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 71, "has": "_approve(owner, spender, value);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 71-71: _approve(owner, spender, value);
- [ok] ecrecover: the recovery is the ecrecover precompile
    {"source": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 142, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-142: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-throw: a zero recovery makes the call revert
    {"source": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [166, 167], "has": "revert ECDSAInvalidSignature();"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 166-167: } else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
- [ok] approve-body: approve sets the caller's own allowance with no signature
    {"source": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "file": "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol", "lines": [155, 158], "has": "_approve(owner, spender, value);"}
    found: @openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 155-158: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "has": "1626ba7e", "absent": true}
    found: absent in 10,265 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "has": "20c13b0b", "absent": true}
    found: absent in 10,265 bytes
- [ok] no-1271-oz56: the code holds no compiled ERC-1271 selector check
    {"bytecode": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "has": "630b135d3f60e11b", "absent": true}
    found: absent in 10,265 bytes
- [ok] permit-live: permit is reachable and rejects a signature that does not recover the holder
    {"call": "0x6df49a278d899e71a811a97bdeafd07890cafc57", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "args": ["0x1111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222", 1, 9999999999, 27, "0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000001"], "reverts_with": "0x4b800e46"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e460000000000000000000000005a5a38679ec58b5d538eeca0036c114c5180df310000000000000000000000)
- [ok] approve-live: a direct approve call succeeds without a signature
    {"call": "0x6df49a278d899e71a811a97bdeafd07890cafc57", "fn": "approve(address,uint256)(bool)", "args": ["0x2222222222222222222222222222222222222222", 1], "from": "0x1111111111111111111111111111111111111111", "is": true}
    found: True
- [ok] impl-supply: the implementation address holds no token supply of its own
    {"call": "0xaacf1e66b727554dfab4622902f0ad7e82d6db18", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
