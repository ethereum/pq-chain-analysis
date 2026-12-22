# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Presale signer key cannot be replaced once its account takes real code

Contract: HerPreSale 0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0
Found by: ecrecover-caller-census · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0#code)

Why this severity: Stops every purchase if the fixed signer takes real code; no function here can replace that signer.

Not fixed by the amended EIP-8151: third-party

What happens: Buyers send a signature from one signer key, set at deployment, to buy presale places. The owner cannot change that key. If the signer's account takes real code, every purchase reverts, and the buyer cannot make that account vouch. The sale runs at this block, and the contract holds no ETH.

What the team can do: Deploy a new presale with a new signer key before the signer's account takes real code; this one cannot change its signer.

Evidence:
- [The purchase's signature check](https://etherscan.io/address/0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0#code) compares the recovered address with the stored signer.
- [The signer's address](https://etherscan.io/address/0x1c2bfa53ae78433a443e6aaf460a066d14b2e730) has no code and has sent no transaction at this block.
- [The sale](https://etherscan.io/address/0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0#code) had 13 buyers and 26 units at this block.

# Sentences of What happens

- what-1: Buyers send a signature from one signer key, set at deployment, to buy presale places.  (checks: sig, ctor, signer-view)
- what-2: The owner cannot change that key.  (checks: withdraw, setprice, ctor)
- what-3: If the signer's account takes real code, every purchase reverts, and the buyer cannot make that account vouch.  (checks: sig, recover-path, no-signer-result, revert-msg)
- what-4: The sale runs at this block, and the contract holds no ETH.  (checks: signer-code, signer-nonce, sale-units, sale-buyers, balance)

# Other parts and their checks

- evidence-1: checks sig, ctor
- evidence-2: checks signer-code, signer-nonce
- evidence-3: checks sale-units, sale-buyers
- justification: checks ctor, withdraw, setprice, signer-code
- action: checks ctor, setprice
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] sig: the purchase recovers the buyer's signature and compares it with the stored signer address
    {"source": "0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0", "file": "contracts/her/HerPreSale.sol", "line": 37, "has": "keccak256(abi.encodePacked(user)).toEthSignedMessageHash().recover(v, r, s) == signerAddress,"}
    found: contracts/her/HerPreSale.sol lines 37-37 (the run's source cache): keccak256(abi.encodePacked(user)).toEthSignedMessageHash().recover(v, r, s) == signerAddress,
- [ok] ctor: the signer address is written in the constructor
    {"source": "0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0", "file": "contracts/her/HerPreSale.sol", "line": 25, "has": "signerAddress = signer_;"}
    found: contracts/her/HerPreSale.sol lines 25-25 (the run's source cache): signerAddress = signer_;
- [ok] withdraw: the owner's withdrawal function
    {"source": "0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0", "file": "contracts/her/HerPreSale.sol", "line": 52, "has": "function withdraw(uint256 amount, address receiver) external onlyOwner {"}
    found: contracts/her/HerPreSale.sol lines 52-52 (the run's source cache): function withdraw(uint256 amount, address receiver) external onlyOwner {
- [ok] setprice: the owner's price function changes only the price
    {"source": "0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0", "file": "contracts/her/HerPreSale.sol", "lines": [57, 59], "has": "function setPrice(uint256 price) external onlyOwner { wlPrice = price; }"}
    found: contracts/her/HerPreSale.sol lines 57-59 (the run's source cache): function setPrice(uint256 price) external onlyOwner { wlPrice = price; }
- [ok] signer-view: the stored signer address at the block is 0x1c2bfa53ae78433a443e6aaf460a066d14b2e730
    {"call": "0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0", "fn": "signerAddress()(address)", "is": "0x1c2bfa53ae78433a443e6aaf460a066d14b2e730"}
    found: 0x1c2bfa53ae78433a443e6aaf460a066d14b2e730
- [ok] recover-path: the recover overload reverts when tryRecover reports an error
    {"source": "0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [189, 190], "has": "(address recovered, RecoverError error) = tryRecover(hash, v, r, s); _throwError(error);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 189-190 (the run's source cache): (address recovered, RecoverError error) = tryRecover(hash, v, r, s); _throwError(error);
- [ok] no-signer-result: a recovery that returns no address is reported as an invalid signature
    {"source": "0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [171, 174], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 171-174 (the run's source cache): address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] revert-msg: the invalid-signature error reverts with ECDSA: invalid signature
    {"source": "0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [26, 27], "has": "else if (error == RecoverError.InvalidSignature) { revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 26-27 (the run's source cache): } else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");
- [ok] signer-code: the signer's account has no code at the block
    {"code": "0x1c2bfa53ae78433a443e6aaf460a066d14b2e730", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer's account has sent no transaction at the block
    {"nonce": "0x1c2bfa53ae78433a443e6aaf460a066d14b2e730", "is": 0}
    found: 0
- [ok] sale-units: the sale has sold 26 units at the block (preSaleCounter)
    {"storage": "0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0", "slot": 4, "is": "0x1a"}
    found: 0x000000000000000000000000000000000000000000000000000000000000001a
- [ok] sale-buyers: 13 addresses have bought at the block (preSaleAddress)
    {"storage": "0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0", "slot": 5, "is": "0xd"}
    found: 0x000000000000000000000000000000000000000000000000000000000000000d
- [ok] balance: the contract holds 0 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe5aa6c1501f61fc381bdb91c9c147a92a35ad8e0"], "is": "0"}
    found: 0
