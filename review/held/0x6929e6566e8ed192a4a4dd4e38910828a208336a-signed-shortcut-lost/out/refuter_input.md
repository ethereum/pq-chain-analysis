# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WalletFriendlyERC20 holders whose accounts take real code lose permit

Contract: WalletFriendlyERC20 0x6929e6566e8ed192a4a4dd4e38910828a208336a
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: This token names itself Tether (symbol USDT); Tether's own token, Tether USD, has the same symbol. It lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code) sets the caller's own allowance without a signature; a simulated approve returns true.
- [name and symbol](https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code) read Tether and USDT; Tether's own token at another address is named Tether USD with the same symbol.

# Sentences of What happens

- what-1: This token names itself Tether (symbol USDT); Tether's own token, Tether USD, has the same symbol.  (checks: name, symbol, tether-name, tether-symbol)
- what-2: It lets a holder approve a spender with an ECDSA-signed permit or a direct approve call.  (checks: permit-fn, permit-body, recover, match, approve-fn, approve-body, permit-own, approve-own)
- what-3: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.  (checks: recover, match, ecrecover, ecrecover-zero, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks permit-fn, permit-body, recover, match, ecrecover, ecrecover-zero, no-1271, no-1271-legacy
- evidence-2: checks approve-fn, approve-body, approve-own
- evidence-3: checks name, symbol, tether-name, tether-symbol
- justification: checks recover, match, ecrecover, ecrecover-zero, no-1271, no-1271-legacy, approve-fn, approve-body, approve-own, permit-own
- action: checks recover, match, ecrecover, ecrecover-zero, approve-fn, approve-body, approve-own, permit-own
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "has": "1626ba7e", "absent": true}
    found: absent in 5,013 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "has": "20c13b0b", "absent": true}
    found: absent in 5,013 bytes
- [ok] permit-fn: the code has the EIP-2612 permit entry point
    {"selector": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-body: permit builds the EIP-712 digest with the holder's nonce, recovers the signer and sets the allowance
    {"source": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "file": "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol", "lines": [42, 65], "has": "function permit("}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol lines 42-65: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s ) public
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "file": "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 59, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol lines 59-59: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: the recovered address must equal the holder named in the call
    {"source": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "file": "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 60, "has": "if (signer != owner) {"}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol lines 60-60: if (signer != owner) {
- [ok] ecrecover: the recovery calls the ecrecover precompile
    {"source": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] ecrecover-zero: an empty answer from the precompile becomes an invalid-signature revert
    {"source": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [149, 151], "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 149-151: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
- [ok] approve-body: approve takes the caller as the allowance owner, with no signature
    {"source": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "file": "@openzeppelin/contracts/token/ERC20/ERC20.sol", "lines": [120, 124], "has": "address owner = _msgSender();"}
    found: @openzeppelin/contracts/token/ERC20/ERC20.sol lines 120-124: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] permit-own: a permit for a fresh codeless account, signed by its own key, succeeds at the block
    {"call": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "data": "0xd505accf000000000000000000000000e70a159bb4d2c1eddf3c733916296f3c1472e10e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c4a38b050c637b47460dbe949b49f4d55fa44eeafeaced892290358957eca70db7b2a9c5362c5ff8160dfed0332abc684a411cd06c944e5b7f3be2d91a733cdca", "is": "0x"}
    found: 0x
- [ok] permit-foreign: a permit naming another holder reverts with ERC2612InvalidSigner
    {"call": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "data": "0xd505accf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c4a38b050c637b47460dbe949b49f4d55fa44eeafeaced892290358957eca70db7b2a9c5362c5ff8160dfed0332abc684a411cd06c944e5b7f3be2d91a733cdca", "reverts_with": "0x4b800e46"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e46000000000000000000000000d0f3fe55890790b66021316a8c21f7172e6e26010000000000000000000000)
- [ok] approve-own: a direct approve from an account returns true without a signature
    {"call": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000cafE", "1"], "from": "0x000000000000000000000000000000000000bEEF", "is": true}
    found: True
- [ok] name: the token's name is Tether
    {"call": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "fn": "name()(string)", "is": "Tether"}
    found: Tether
- [ok] symbol: the token's symbol is USDT
    {"call": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "fn": "symbol()(string)", "is": "USDT"}
    found: USDT
- [ok] tether-name: Tether's own token at this address is named Tether USD
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "name()(string)", "is": "Tether USD"}
    found: Tether USD
- [ok] tether-symbol: Tether's own token carries the same symbol USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "symbol()(string)", "is": "USDT"}
    found: USDT
- [ok] supply: the token has a supply at this address
    {"call": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "fn": "totalSupply()(uint256)", "is": 1000000000000000000}
    found: 1000000000000000000
- [ok] zero-balance: the zero address holds none of the supply
    {"call": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "fn": "balanceOf(address)(uint256)", "args": ["0x0000000000000000000000000000000000000000"], "is": 0}
    found: 0
- [ok] code: the address runs its own 5,013-byte contract code
    {"code": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "is": "contract", "bytes": 5013}
    found: contract, 5,013 bytes
- [ok] impl-slot: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x6929e6566e8ed192a4a4dd4e38910828a208336a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
