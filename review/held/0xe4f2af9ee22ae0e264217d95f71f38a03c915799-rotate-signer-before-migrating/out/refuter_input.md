# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Savings book stops distributing if its signer moves to real code

Contract: VACPrivateSavingBook 0xe4f2af9ee22ae0e264217d95f71f38a03c915799
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe4f2af9ee22ae0e264217d95f71f38a03c915799#code)

Why this severity: Breaks only if the signer's account takes real code; the admin can install a new signer first.

What happens: This savings book sends USDT to its cash-flow contract when an operator presents an ECDSA signature from one stored signer key. If the signer's account takes real code, distributions stop until the admin sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Replace the signer with updateSigner before the signer's account moves to real code.

Evidence:
- [distrubute](https://etherscan.io/address/0xe4f2af9ee22ae0e264217d95f71f38a03c915799#code) requires the ECDSA-recovered address to equal the stored signer; the admin replaces it with updateSigner.
- It holds no USDT and has distributed nothing to its current [cash-flow contract](https://etherscan.io/address/0x1582018eff5f6101ab20cd4a3834539e3cf3a2f5).
- The [admin](https://etherscan.io/address/0xab219949c71b82d96366819e9d649ec8a5e0003e) is an account without code that has sent 148 transactions; it can also withdraw tokens directly.

# Sentences of What happens

- what-1: This savings book sends USDT to its cash-flow contract when an operator presents an ECDSA signature from one stored signer key.  (checks: recover, operatoronly, signer, usd)
- what-2: If the signer's account takes real code, distributions stop until the admin sets a new signer; an EIP-7702 delegation keeps working.  (checks: recover, setter, setteradmin, admin)

# Other parts and their checks

- evidence-1: checks recover, setter, setteradmin
- evidence-2: checks usdtbal, cfnonce, cfdist, cashflow
- evidence-3: checks admin, admincount, admincode, adminnonce, withdraw
- justification: checks recover, setter, setteradmin, admin
- action: checks setter, setteradmin, admin, admincode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: distrubute requires the ECDSA-recovered address of the prefixed hash to equal the stored signer
    {"source": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "file": "VACPrivateSavingBook.sol", "lines": [2382, 2387], "has": ".recover(signature)"}
    found: VACPrivateSavingBook.sol lines 2382-2387: require( signer == prepareHash(cashFlow, amount, expiry) .toEthSignedMessageHash() .recover(signature), "d: I S"
- [ok] operatoronly: only an operator can call distrubute
    {"source": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "file": "VACPrivateSavingBook.sol", "line": 2380, "has": "external onlyRole(OPERATOR_ROLE)"}
    found: VACPrivateSavingBook.sol lines 2380-2380: ) external onlyRole(OPERATOR_ROLE) onlyValidAmt(amount) returns (bool) {
- [ok] setter: _updateSigner stores a new signer
    {"source": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "file": "VACPrivateSavingBook.sol", "lines": [2349, 2352], "has": "signer = account;"}
    found: VACPrivateSavingBook.sol lines 2349-2352: function _updateSigner(address account) internal onlyValidEoaAddr(account) { emit UpdateSigner(signer, account); signer 
- [ok] setteradmin: updateSigner, callable by the admin role, replaces the signer
    {"source": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "file": "VACPrivateSavingBook.sol", "lines": [2298, 2302], "has": "external onlyRole(DEFAULT_ADMIN_ROLE)"}
    found: VACPrivateSavingBook.sol lines 2298-2302: function updateSigner( address account ) external onlyRole(DEFAULT_ADMIN_ROLE) { _updateSigner(account); }
- [ok] withdraw: the admin can withdraw ETH or any ERC-20 without a signature
    {"source": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "file": "VACPrivateSavingBook.sol", "lines": [2314, 2332], "has": "SafeERC20.safeTransfer(IERC20(token), to, amount);"}
    found: VACPrivateSavingBook.sol lines 2314-2332: function withdraw( address token, address to, uint256 amount ) external onlyRole(DEFAULT_ADMIN_ROLE) onlyValidAddr(to) o
- [ok] signer: the stored signer at the block
    {"call": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "fn": "signer()(address)", "is": "0x8f106cA6FFE07d63D3fea1d4568B3d3FDcF285De"}
    found: 0x8f106ca6ffe07d63d3fea1d4568b3d3fdcf285de
- [ok] usd: the token it distributes is USDT
    {"call": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "fn": "usd()(address)", "is": "0xdAC17F958D2ee523a2206206994597C13D831ec7"}
    found: 0xdac17f958d2ee523a2206206994597c13d831ec7
- [ok] cashflow: the current cash-flow contract
    {"call": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "fn": "cashFlow()(address)", "is": "0x1582018eFf5F6101aB20cD4a3834539e3Cf3a2f5"}
    found: 0x1582018eff5f6101ab20cd4a3834539e3cf3a2f5
- [ok] admincount: one account holds the admin role
    {"call": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": "1"}
    found: 1
- [ok] admin: the admin that can call updateSigner and withdraw
    {"call": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0"], "is": "0xaB219949c71B82d96366819e9d649Ec8A5E0003E"}
    found: 0xab219949c71b82d96366819e9d649ec8a5e0003e
- [ok] admincode: the admin is an account without code
    {"code": "0xab219949c71b82d96366819e9d649ec8a5e0003e", "is": "empty"}
    found: empty, 0 bytes
- [ok] adminnonce: the admin has sent 148 transactions
    {"nonce": "0xab219949c71b82d96366819e9d649ec8a5e0003e", "is": 148}
    found: 148
- [ok] usdtbal: it holds no USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xe4f2af9ee22ae0e264217d95f71f38a03c915799"], "is": "0"}
    found: 0
- [ok] cfnonce: no distribution has been made to the current cash-flow contract
    {"call": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "fn": "nonce(address)(uint256)", "args": ["0x1582018eFf5F6101aB20cD4a3834539e3Cf3a2f5"], "is": "0"}
    found: 0
- [ok] cfdist: nothing has been distributed to the current cash-flow contract
    {"call": "0xe4f2af9ee22ae0e264217d95f71f38a03c915799", "fn": "distrubutedAmount(address)(uint256)", "args": ["0x1582018eFf5F6101aB20cD4a3834539e3Cf3a2f5"], "is": "0"}
    found: 0
