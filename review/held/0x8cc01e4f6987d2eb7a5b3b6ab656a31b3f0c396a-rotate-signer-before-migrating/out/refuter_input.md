# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FOTS presale signer must rotate before its account takes real code

Contract: FOTS 0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the live owner can replace the signer first.

What happens: Presale mints need an ECDSA signature from one stored whitelist signer. If the signer's account takes real code, presale mints revert until the owner replaces the signer; an EIP-7702 delegation still works. The presale ended in April 2022; the public sale is active and the owner can reopen it.

What the team can do: Replace the whitelist signer with setWhitelistSigner before the signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a#code) checks each presale mint's signature with ECDSA against the stored whitelist signer, so presale buyers rely on that key.
- `setWhitelistSigner` is restricted to [the owner](https://etherscan.io/address/0xa737af60b85342fd850b6bd58d1206c44d85a101), a live account with no code, so the signer can be replaced.
- The presale window ended in April 2022 and the public sale is [active](https://etherscan.io/address/0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a#code); the owner can set a new presale window.

# Sentences of What happens

- what-1: Presale mints need an ECDSA signature from one stored whitelist signer.  (checks: ecdsa, presale, signer)
- what-2: If the signer's account takes real code, presale mints revert until the owner replaces the signer; an EIP-7702 delegation still works.  (checks: ecdsa, ecrecover, invalid, throw, revert, rotate, owner, ownercode, ownernonce, signercode)
- what-3: The presale ended in April 2022; the public sale is active and the owner can reopen it.  (checks: presale-state, presale-end, public-state, reopen, owner, ownercode, ownernonce)

# Other parts and their checks

- evidence-1: checks ecdsa, presale, signer
- evidence-2: checks rotate, owner, ownercode, ownernonce
- evidence-3: checks presale-state, presale-end, public-state, reopen
- justification: checks signercode, rotate, owner, ownercode, ownernonce
- action: checks rotate, owner, ownercode, ownernonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the presale signature is recovered with ECDSA and compared with the stored whitelist signer
    {"source": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "file": "contracts/Whitelist.sol", "line": 19, "has": "ECDSA.recover(messageDigest, sig) == whitelistSigner,"}
    found: contracts/Whitelist.sol lines 19-19: ECDSA.recover(messageDigest, sig) == whitelistSigner,
- [ok] presale: the presale mint applies the whitelist signature check
    {"source": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "file": "contracts/FOTS.sol", "lines": [51, 61], "has": "isSenderWhitelisted(hash, sig)"}
    found: contracts/FOTS.sol lines 51-61: function PresalesMint( uint256 qty, bytes32 hash, bytes calldata sig ) external payable nonReentrant isPreSalesActive is
- [ok] signer: the stored whitelist signer is set to this account
    {"call": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "fn": "whitelistSigner()(address)", "is": "0x9c07328b5dff39a3f10bef8dda26c289b0b7b22a"}
    found: 0x9c07328b5dff39a3f10bef8dda26c289b0b7b22a
- [ok] signercode: the whitelist signer has no code at the block, so its signatures recover today
    {"code": "0x9c07328b5dff39a3f10bef8dda26c289b0b7b22a", "is": "empty"}
    found: empty, 0 bytes
- [ok] ecrecover: the signature check uses the ecrecover precompile
    {"source": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 169, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 169-169: address signer = ecrecover(hash, v, r, s);
- [ok] invalid: a recovery that yields no address is an invalid signature
    {"source": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [170, 172], "has": "return (address(0), RecoverError.InvalidSignature);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 170-172: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
- [ok] throw: recover throws when tryRecover reports an error
    {"source": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [102, 106], "has": "_throwError(error);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 102-106: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [ok] revert: an invalid signature reverts the presale mint
    {"source": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] rotate: setWhitelistSigner replaces the stored signer and only the owner can call it
    {"source": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "file": "contracts/Whitelist.sol", "lines": [26, 28], "has": "function setWhitelistSigner(address signer) external onlyOwner"}
    found: contracts/Whitelist.sol lines 26-28: function setWhitelistSigner(address signer) external onlyOwner { whitelistSigner = signer; }
- [ok] owner: the owner account that can call setWhitelistSigner
    {"call": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "fn": "owner()(address)", "is": "0xa737af60b85342fd850b6bd58d1206c44d85a101"}
    found: 0xa737af60b85342fd850b6bd58d1206c44d85a101
- [ok] ownercode: the owner account has no code
    {"code": "0xa737af60b85342fd850b6bd58d1206c44d85a101", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent transactions, so it is a live account
    {"nonce": "0xa737af60b85342fd850b6bd58d1206c44d85a101", "min": 1}
    found: 283
- [ok] presale-state: the presale is not active at the block
    {"call": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "fn": "isPreSalesActivated()(bool)", "is": false}
    found: False
- [ok] presale-end: the presale window ended on 10 April 2022
    {"call": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "fn": "preSalesEndTime()(uint256)", "is": 1649628000}
    found: 1649628000
- [ok] public-state: the public sale is active at the block
    {"call": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "fn": "isPublicSalesActivated()(bool)", "is": true}
    found: True
- [ok] reopen: the owner can set a new presale window
    {"source": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "file": "contracts/PreSalesActivation.sol", "lines": [29, 31], "has": "function setPreSalesTime(uint256 _startTime, uint256 _endTime) external onlyOwner"}
    found: contracts/PreSalesActivation.sol lines 29-31: function setPreSalesTime(uint256 _startTime, uint256 _endTime) external onlyOwner
- [ok] supply: 204 tokens are minted at the block
    {"call": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "fn": "totalSupply()(uint256)", "is": 204}
    found: 204
- [ok] maxsupply: the collection cap is 5,000 tokens, so the cap is not reached
    {"call": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "fn": "MAX_SUPPLY()(uint256)", "is": 5000}
    found: 5000
- [ok] noerc1271: the ERC-1271 signature selector is absent from the runtime code
    {"bytecode": "0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a", "has": "0x1626ba7e", "absent": true}
    found: absent in 11,912 bytes
