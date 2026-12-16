# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant redemption burn trusts a signer key that stops at real code

Contract: UserRedemption 0x8e43de2cbbd0624e1177e772d34f6edecdbecfef
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8e43de2cbbd0624e1177e772d34f6edecdbecfef#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.

What happens: Its burn accepts only an ECDSA signature from the signer in storage; if that account takes real code the signature is refused, while an EIP-7702 delegation still works. The owner can replace the signer with changeSigner. The path is dormant: the token it transfers has no code at the block.

What the team can do: Call changeSigner from the owner account to replace the signer before that signer's account takes real code.

Evidence:
- [burn](https://etherscan.io/address/0x8e43de2cbbd0624e1177e772d34f6edecdbecfef#code) recovers the signer with ECDSA and requires it to equal the signer kept in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x8e43de2cbbd0624e1177e772d34f6edecdbecfef#code) replaces the signer; only its owner [0x306d…a324](https://etherscan.io/address/0x306d96a3d28910693ae9ee8fb41fe660f98ca324), an account without code, can call it.
- The signer is [0x23e3…0830](https://etherscan.io/address/0x23e37184aba67f7f2865c94985d139f183f40830), an account without code; the token it transfers [0x5cb1…17b3](https://etherscan.io/address/0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3) has none at the block.

# Sentences of What happens

- what-1: Its burn accepts only an ECDSA signature from the signer in storage; if that account takes real code the signature is refused, while an EIP-7702 delegation still works.  (checks: recover, ecrecover, no-1271, no-1271-legacy, signer, signer-code, wrong-signer)
- what-2: The owner can replace the signer with changeSigner.  (checks: setter, owner, owner-code, owner-nonce, owner-only)
- what-3: The path is dormant: the token it transfers has no code at the block.  (checks: token, token-code, token-nonce, transfer, immutable-token, reqs-empty, burn-reverts, burn-stub)

# Other parts and their checks

- evidence-1: checks recover, ecrecover, no-1271, no-1271-legacy, signer
- evidence-2: checks setter, owner, owner-code, owner-only
- evidence-3: checks signer, signer-code, token, token-code
- justification: checks recover, setter, owner, owner-code, signer-code, token-code
- action: checks setter, owner, owner-code, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: burn compares the recovered signer with the stored signer
    {"source": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "file": "src/contracts/token/UserRedemption.sol", "line": 83, "has": "require(signer == recoverSigner(_hash, signature), \"invalid signer\");"}
    found: src/contracts/token/UserRedemption.sol lines 83-83: require(signer == recoverSigner(_hash, signature), "invalid signer");
- [ok] ecrecover: the signer is recovered with the ecrecover precompile, which forwards all gas
    {"source": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "file": "src/contracts/token/UserRedemption.sol", "line": 163, "has": "return ecrecover(messageHash, v, r, s);"}
    found: src/contracts/token/UserRedemption.sol lines 163-163: return ecrecover(messageHash, v, r, s);
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "has": "1626ba7e", "absent": true}
    found: absent in 5,289 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy isValidSignature selector
    {"bytecode": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "has": "20c13b0b", "absent": true}
    found: absent in 5,289 bytes
- [ok] setter: changeSigner replaces the signer and only the owner can call it
    {"source": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "file": "src/contracts/token/UserRedemption.sol", "lines": [103, 105], "has": "function changeSigner(address _signer) external onlyOwner { signer = _signer; }"}
    found: src/contracts/token/UserRedemption.sol lines 103-105: function changeSigner(address _signer) external onlyOwner { signer = _signer; }
- [ok] owner: the owner at the block is 0x306d…a324
    {"call": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "fn": "owner()(address)", "is": "0x306d96a3d28910693ae9ee8fb41fe660f98ca324"}
    found: 0x306d96a3d28910693ae9ee8fb41fe660f98ca324
- [ok] owner-code: the owner account has no code at the block
    {"code": "0x306d96a3d28910693ae9ee8fb41fe660f98ca324", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has never sent a transaction, so its key is presumed live
    {"nonce": "0x306d96a3d28910693ae9ee8fb41fe660f98ca324", "is": 0}
    found: 0
- [ok] signer: the stored signer at the block is 0x23e3…0830
    {"call": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "fn": "signer()(address)", "is": "0x23e37184aba67f7f2865c94985d139f183f40830"}
    found: 0x23e37184aba67f7f2865c94985d139f183f40830
- [ok] signer-code: the signer account has no code at the block
    {"code": "0x23e37184aba67f7f2865c94985d139f183f40830", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer account has never sent a transaction at the block
    {"nonce": "0x23e37184aba67f7f2865c94985d139f183f40830", "is": 0}
    found: 0
- [ok] token: the token it burns at the block is 0x5cb1…17b3
    {"call": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "fn": "token()(address)", "is": "0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3"}
    found: 0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3
- [ok] token-code: the token address has no code at the block
    {"code": "0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3", "is": "empty"}
    found: empty, 0 bytes
- [ok] token-nonce: the token address has never sent a transaction at the block
    {"nonce": "0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3", "is": 0}
    found: 0
- [ok] transfer: burn calls transferFrom on the token after the signature check
    {"source": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "file": "src/contracts/token/UserRedemption.sol", "line": 87, "has": "token.transferFrom(msg.sender, address(this), amount);"}
    found: src/contracts/token/UserRedemption.sol lines 87-87: token.transferFrom(msg.sender, address(this), amount);
- [ok] immutable-token: the token address is immutable and cannot be changed
    {"source": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "file": "src/contracts/token/UserRedemption.sol", "line": 18, "has": "IERC20 public immutable token;"}
    found: src/contracts/token/UserRedemption.sol lines 18-18: IERC20 public immutable token;
- [ok] reqs-empty: the request list (slot 7) is empty, so no burn has ever completed
    {"storage": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "slot": "0x0000000000000000000000000000000000000000000000000000000000000007", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] wrong-signer: a burn with a valid signature of another key reverts with invalid signer
    {"call": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "data": "0x259944d600000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419386576b69ddf88b0c13acc1c4af2a171105aeb0800e1331a9c82486f5acc3b92ddacd03d1c4d6812c34c912b68c524ec7db50b5fa6f1362fdc622bd9b23f4131c00000000000000000000000000000000000000000000000000000000000000", "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "reverts_with": "invalid signer"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: invalid signer', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000)
- [ok] burn-reverts: with the signer slot stubbed to the signing key, burn still reverts at the token call
    {"call": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "data": "0x259944d600000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419386576b69ddf88b0c13acc1c4af2a171105aeb0800e1331a9c82486f5acc3b92ddacd03d1c4d6812c34c912b68c524ec7db50b5fa6f1362fdc622bd9b23f4131c00000000000000000000000000000000000000000000000000000000000000", "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "override": {"0x8e43de2cbbd0624e1177e772d34f6edecdbecfef": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}}, "reverts": true}
    found: reverted (eth_call: {'data': '0x', 'code': 3, 'message': 'execution reverted'})
- [ok] burn-stub: with the signer slot stubbed and the token code stubbed, the same burn succeeds
    {"call": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "fn": "burn(uint256,string,bytes)()", "args": [1000, "", "0x9386576b69ddf88b0c13acc1c4af2a171105aeb0800e1331a9c82486f5acc3b92ddacd03d1c4d6812c34c912b68c524ec7db50b5fa6f1362fdc622bd9b23f4131c"], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "override": {"0x8e43de2cbbd0624e1177e772d34f6edecdbecfef": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}, "0x5cb1c8ef02873a4a131ed3e57b414fe07fb217b3": {"code": "0x600160005260206000f3"}}, "is": ""}
    found: 
- [ok] no-proxy: the EIP-1967 implementation slot is empty, so this address is not a proxy
    {"storage": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the runtime code has no upgradeTo function
    {"selector": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] owner-only: changeSigner from a non-owner reverts with the Ownable error
    {"call": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "data": "0xaad2b7230000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] fee-guard: burn rejects an amount below the fee, which the caller chooses
    {"source": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "file": "src/contracts/token/UserRedemption.sol", "line": 65, "has": "require(amount >= fee, \"fee less than minimum\");"}
    found: src/contracts/token/UserRedemption.sol lines 65-65: require(amount >= fee, "fee less than minimum");
- [ok] fee-bps: feeBPS is 20 at the block
    {"call": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "fn": "feeBPS()(uint256)", "is": 20}
    found: 20
- [ok] fee-flat: feeFlat is 100 at the block
    {"call": "0x8e43de2cbbd0624e1177e772d34f6edecdbecfef", "fn": "feeFlat()(uint256)", "is": 100}
    found: 100
