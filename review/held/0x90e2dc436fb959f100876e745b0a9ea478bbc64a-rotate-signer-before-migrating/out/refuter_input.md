# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
AuraClaims voucher signer must be replaced before its account takes real code

Contract: AuraClaims 0x90e2dc436fb959f100876e745b0a9ea478bbc64a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x90e2dc436fb959f100876e745b0a9ea478bbc64a#code)

Why this severity: Works until the signer's account takes real code; the owner can replace the stored key first.

What happens: AuraClaims pays AURA to the wallet named in a voucher signed by its stored signer key. claim recovers the signer with ECDSA and compares it with that key. If the signer's account takes real code, claims revert until the owner sets a new signer. It holds 501.7 million AURA and has paid no claims.

What the team can do: Set a new voucher signer with setSigner before the current signer's account takes real code; an EIP-7702 delegation still works.

Evidence:
- [claim](https://etherscan.io/address/0x90e2dc436fb959f100876e745b0a9ea478bbc64a#code) recovers each voucher's signer with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x90e2dc436fb959f100876e745b0a9ea478bbc64a#code) lets the owner replace the stored signer; the owner is an account without code that has sent transactions.
- The contract holds 501,723,258.44 [AURA](https://etherscan.io/address/0xd36fdadd0a665da51af215e58abb852e976aed4f#readContract) and totalRedeemed reads 0.

# Sentences of What happens

- what-1: AuraClaims pays AURA to the wallet named in a voucher signed by its stored signer key.  (checks: claim, token, symbol, stored, ecdsa)
- what-2: claim recovers the signer with ECDSA and compares it with that key.  (checks: ecdsa, stored)
- what-3: If the signer's account takes real code, claims revert until the owner sets a new signer.  (checks: ecdsa, claim, signer, signer-code, setter, onlyowner, owner, owner-code, owner-nonce)
- what-4: It holds 501.7 million AURA and has paid no claims.  (checks: balance, token, symbol, total-redeemed)

# Other parts and their checks

- evidence-1: checks ecdsa, stored, claim
- evidence-2: checks setter, onlyowner, owner, owner-code, owner-nonce
- evidence-3: checks token, symbol, balance, total-redeemed
- justification: checks ecdsa, signer-code, setter, onlyowner, owner, owner-code, owner-nonce
- action: checks setter, onlyowner, owner, owner-code, owner-nonce, signer, signer-code, ecdsa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] stored: the trusted signer is one address kept in contract storage
    {"source": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "file": "contracts/AuraClaims.sol", "line": 38, "has": "address public signer;"}
    found: contracts/AuraClaims.sol lines 38-38: address public signer;
- [ok] ecdsa: claim recovers each voucher signer with ECDSA and requires it to equal the stored signer
    {"source": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "file": "contracts/AuraClaims.sol", "line": 88, "has": "if (ECDSA.recover(digest(id, to, amount), signature) != signer) revert BadSignature();"}
    found: contracts/AuraClaims.sol lines 88-88: if (ECDSA.recover(digest(id, to, amount), signature) != signer) revert BadSignature();
- [ok] claim: claim pays the voucher amount to the named wallet after the signature check
    {"source": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "file": "contracts/AuraClaims.sol", "lines": [85, 98], "has": "token.safeTransfer(to, amount);"}
    found: contracts/AuraClaims.sol lines 85-98: function claim(bytes32 id, address to, uint256 amount, bytes calldata signature) external { if (used[id]) revert Already
- [ok] digest: the signed digest covers the voucher id, the wallet and the amount
    {"source": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "file": "contracts/AuraClaims.sol", "lines": [74, 76], "has": "return _hashTypedDataV4(keccak256(abi.encode(VOUCHER_TYPEHASH, id, to, amount)));"}
    found: contracts/AuraClaims.sol lines 74-76: function digest(bytes32 id, address to, uint256 amount) public view returns (bytes32) { return _hashTypedDataV4(keccak25
- [ok] setter: setSigner, onlyOwner, replaces the stored voucher signer
    {"source": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "file": "contracts/AuraClaims.sol", "lines": [67, 71], "has": "signer = signer_;"}
    found: contracts/AuraClaims.sol lines 67-71: function setSigner(address signer_) external onlyOwner { if (signer_ == address(0)) revert ZeroAddress(); signer = signe
- [ok] onlyowner: onlyOwner requires the caller to be owner()
    {"source": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "file": "@openzeppelin/contracts/access/Ownable.sol", "lines": [63, 67], "has": "if (owner() != _msgSender()) {"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 63-67: function _checkOwner() internal view virtual { if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSend
- [ok] ecrecover: ECDSA.recover reads the signer through the ecrecover precompile
    {"source": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 190, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 190-190: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-zero: ECDSA rejects a zero recovery and reverts with ECDSAInvalidSignature
    {"source": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [190, 192], "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 190-192: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] owner: the owner at the block is 0xc0f852991c8f43aab761f5131b8967698007d2de
    {"call": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "fn": "owner()(address)", "is": "0xC0f852991C8f43Aab761F5131b8967698007D2de"}
    found: 0xc0f852991c8f43aab761f5131b8967698007d2de
- [ok] owner-code: the owner account has no code at the block
    {"code": "0xc0f852991c8f43aab761f5131b8967698007d2de", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent 12 transactions, so its key is live
    {"nonce": "0xc0f852991c8f43aab761f5131b8967698007d2de", "is": 12}
    found: 12
- [ok] pending: no ownership transfer is pending at the block
    {"call": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "fn": "pendingOwner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer: the stored voucher signer at the block is 0x8eff61cf1d44c86c0c2594111d758f4e32337ab2
    {"call": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "fn": "signer()(address)", "is": "0x8eFF61CF1D44c86c0c2594111D758F4e32337ab2"}
    found: 0x8eff61cf1d44c86c0c2594111d758f4e32337ab2
- [ok] signer-slot: storage slot 4 holds the signer 0x8eff61cf1d44c86c0c2594111d758f4e32337ab2
    {"storage": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "slot": "0x4", "is": "0x0000000000000000000000008eff61cf1d44c86c0c2594111d758f4e32337ab2"}
    found: 0x0000000000000000000000008eff61cf1d44c86c0c2594111d758f4e32337ab2
- [ok] signer-code: the signer account has no code at the block, so its vouchers recover today
    {"code": "0x8eff61cf1d44c86c0c2594111d758f4e32337ab2", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer has sent 4 transactions, so its key is live
    {"nonce": "0x8eff61cf1d44c86c0c2594111d758f4e32337ab2", "is": 4}
    found: 4
- [ok] token: the claim token is 0xd36fdadd0a665da51af215e58abb852e976aed4f
    {"call": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "fn": "token()(address)", "is": "0xd36fdadd0a665Da51AF215e58abb852E976AEd4F"}
    found: 0xd36fdadd0a665da51af215e58abb852e976aed4f
- [ok] symbol: the token's symbol is AURA
    {"call": "0xd36fdadd0a665da51af215e58abb852e976aed4f", "fn": "symbol()(string)", "is": "AURA"}
    found: AURA
- [ok] decimals: the token has 18 decimals
    {"call": "0xd36fdadd0a665da51af215e58abb852e976aed4f", "fn": "decimals()(uint8)", "is": 18}
    found: 18
- [ok] balance: the contract holds 501,723,258.44 AURA at the block
    {"call": "0xd36fdadd0a665da51af215e58abb852e976aed4f", "fn": "balanceOf(address)(uint256)", "args": ["0x90e2dc436fb959f100876e745b0a9ea478bbc64a"], "is": 501723258441314008572956972}
    found: 501723258441314008572956972
- [ok] total-redeemed: no voucher has paid out tokens at the block
    {"call": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "fn": "totalRedeemed()(uint256)", "is": 0}
    found: 0
- [ok] eth: the contract holds 0 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x90e2dc436fb959f100876e745b0a9ea478bbc64a"], "is": 0}
    found: 0
- [ok] code: the address holds a 4,066-byte contract, not a delegation
    {"code": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "is": "contract", "bytes": 4066}
    found: contract, 4,066 bytes
- [ok] eip1967: the EIP-1967 implementation slot is zero, so this is not a proxy
    {"storage": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no1271: the contract has no ERC-1271 isValidSignature(bytes32,bytes) selector
    {"selector": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271legacy: the contract has no legacy isValidSignature(bytes,bytes) selector
    {"selector": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] gasall: the ecrecover call forwards all remaining gas with GAS STATICCALL
    {"bytecode": "0x90e2dc436fb959f100876e745b0a9ea478bbc64a", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 4,066 bytes
