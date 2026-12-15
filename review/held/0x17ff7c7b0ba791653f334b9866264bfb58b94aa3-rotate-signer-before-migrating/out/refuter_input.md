# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Hashnote wrapped USDC owner must hand over its key before taking real code

Contract: WrappedToken 0x17ff7c7b0ba791653f334b9866264bfb58b94aa3 · project hashnote
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530#code)

Why this severity: Breaks only if the owner moves its account to real code; it can transfer ownership first.

What happens: A holder withdraws USDC from this wrapped token with the token owner's signature, recovered with ECDSA. If the owner's account takes real code, those withdrawals fail; an EIP-7702 delegation keeps working, and a fund admin can still withdraw for holders. Its supply is zero at this block.

What the team can do: Transfer ownership to a key that stays a plain account before moving the owner's account to real code.

Evidence:
- [_assertWithdrawSignature](https://etherscan.io/address/0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530#code) recovers the signer and reverts unless it is owner().
- [transferOwnership](https://etherscan.io/address/0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530#code) lets the owner, a plain account, name a new owner.

# Sentences of What happens

- what-1: A holder withdraws USDC from this wrapped token with the token owner's signature, recovered with ECDSA.  (checks: withdraw, recover, match, underlying)
- what-2: If the owner's account takes real code, those withdrawals fail; an EIP-7702 delegation keeps working, and a fund admin can still withdraw for holders.  (checks: match, fundadmin)
- what-3: Its supply is zero at this block.  (checks: supply)

# Other parts and their checks

- evidence-1: checks recover, match
- evidence-2: checks transfer, owner, owner-code
- justification: checks recover, match, transfer
- action: checks transfer, owner, owner-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "hashnote"}

# The author's checks, as run

- [ok] withdraw: withdraw requires the withdraw signature check before releasing underlying
    {"source": "0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530", "file": "src/core/coins/DepositWithdrawToken.sol", "lines": [154, 160], "has": "_assertWithdrawSignature(msg.sender, _amount, _v, _r, _s);"}
    found: src/core/coins/DepositWithdrawToken.sol lines 154-160: function withdraw(uint256 _amount, uint8 _v, bytes32 _r, bytes32 _s) external virtual nonReentrant returns (uint256) { _
- [ok] recover: the withdraw signature is recovered with ecrecover
    {"source": "0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530", "file": "src/core/coins/DepositWithdrawToken.sol", "line": 226, "has": "address recoveredAddress = ecrecover("}
    found: src/core/coins/DepositWithdrawToken.sol lines 226-226: address recoveredAddress = ecrecover(
- [ok] match: the recovered address must be the owner
    {"source": "0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530", "file": "src/core/coins/DepositWithdrawToken.sol", "line": 243, "has": "if (recoveredAddress == address(0) || recoveredAddress != owner()) revert InvalidSignature();"}
    found: src/core/coins/DepositWithdrawToken.sol lines 243-243: if (recoveredAddress == address(0) || recoveredAddress != owner()) revert InvalidSignature();
- [ok] fundadmin: a System_FundAdmin can withdraw for a holder without a signature
    {"source": "0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530", "file": "src/core/coins/DepositWithdrawToken.sol", "lines": [191, 201], "has": "return _withdrawTo(_from, _recipient, _amount);"}
    found: src/core/coins/DepositWithdrawToken.sol lines 191-201: function withdrawToFundAdminOnly(address _from, address _recipient, uint256 _amount) external virtual nonReentrant retur
- [ok] transfer: the owner can name a new owner
    {"source": "0x3c3ceed5b57e97e1a1ecaa173130485aad2f1530", "file": "lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol", "line": 74, "has": "function transferOwnership(address newOwner) public virtual onlyOwner {"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol lines 74-74: function transferOwnership(address newOwner) public virtual onlyOwner {
- [ok] owner: the owner whose signature withdrawals need
    {"call": "0x17ff7c7b0ba791653f334b9866264bfb58b94aa3", "fn": "owner()(address)", "is": "0x0e4e519691021d930072ff13c503a50626e31a8e"}
    found: 0x0e4e519691021d930072ff13c503a50626e31a8e
- [ok] owner-code: the owner is a plain account at the block
    {"code": "0x0e4e519691021d930072ff13c503a50626e31a8e", "is": "empty"}
    found: empty, 0 bytes
- [ok] supply: no wrapped tokens exist at the block
    {"call": "0x17ff7c7b0ba791653f334b9866264bfb58b94aa3", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] underlying: the underlying token is USDC
    {"call": "0x17ff7c7b0ba791653f334b9866264bfb58b94aa3", "fn": "underlying()(address)", "is": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"}
    found: 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
- [ok] usdc-held: the token holds no USDC at the block
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x17ff7c7b0ba791653f334b9866264bfb58b94aa3"], "is": "0"}
    found: 0
- [ok] name: the token names Hashnote on chain
    {"call": "0x17ff7c7b0ba791653f334b9866264bfb58b94aa3", "fn": "name()(string)", "is": "Hashnote Wrapped USD Coin"}
    found: Hashnote Wrapped USD Coin
