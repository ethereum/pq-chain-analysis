# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFTSale never initialized; signer key must rotate before it takes code

Contract: NFTSale 0x8743f305d61afe7611dd029c75896eec99e11629
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#code)

Why this severity: Breaks only if the signer account takes real code after setup; the owner can set a new signer first.

What happens: This NFTSale is uninitialized: no owner or signer, no name or supply, no ETH. Anyone can initialize it and become owner with a signer they choose. Presale and token-phase requests then need that signer's ECDSA signature; the owner can set a new signer before it takes real code.

What the team can do: Before a signer account takes real code, set a new signer with setSigner; initialize the sale with a signer that can be replaced.

Evidence:
- [initialize](https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#code) is public with its initializer guards unset, so anyone can set up the sale with an owner and signer.
- [presale](https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#code) requires a signature recovering with ECDSA to the stored signer; setSigner is owner-only.
- [The sale](https://etherscan.io/address/0x8743f305d61afe7611dd029c75896eec99e11629#readContract) reports owner() and signer() zero, empty name and maxSupply 0.

# Sentences of What happens

- what-1: This NFTSale is uninitialized: no owner or signer, no name or supply, no ETH.  (checks: slot0, owner-zero, signer-zero, name-empty, max-supply, total-supply, eth-zero)
- what-2: Anyone can initialize it and become owner with a signer they choose.  (checks: init-open, init-source, owner-init, owner-write, init-sets-signer)
- what-3: Presale and token-phase requests then need that signer's ECDSA signature; the owner can set a new signer before it takes real code.  (checks: compare-presale, compare-phase, ecdsa-zero, ecdsa-revert, setter, signed-reverts)

# Other parts and their checks

- evidence-1: checks init-open, init-source, owner-init, init-sets-signer
- evidence-2: checks compare-presale, compare-phase, ecdsa-revert, setter
- evidence-3: checks owner-zero, signer-zero, name-empty, max-supply
- justification: checks init-open, compare-presale, setter, ecdsa-zero
- action: checks setter, init-open, init-sets-signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code: the address holds 22,233 bytes of contract code
    {"code": "0x8743f305d61afe7611dd029c75896eec99e11629", "is": "contract", "bytes": 22233}
    found: contract, 22,233 bytes
- [ok] init-slot: OpenZeppelin's initializer version slot reads 0: initialize was never called
    {"storage": "0x8743f305d61afe7611dd029c75896eec99e11629", "slot": "0x0", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] erc721a-slot: the ERC-721A initializer slot is zero: the token side was never initialized
    {"storage": "0x8743f305d61afe7611dd029c75896eec99e11629", "slot": "0xee151c8401928dc223602bb187aff91b9a56c7cae5476ef1b3287b085a16c85f", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner: owner() is the zero address: no owner exists to call setSigner
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer: the stored signer is the zero address: no signing key is set
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "signer()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] name: name() is empty: the token was never initialized
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "name()(string)", "is": ""}
    found: 
- [ok] max-supply: maxSupply() is 0: no supply was configured
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "maxSupply()(uint256)", "is": 0}
    found: 0
- [ok] total-supply: totalSupply() underflows to 2^256-1: the mint counter was never initialized
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "totalSupply()(uint256)", "is": 115792089237316195423570985008687907853269984665640564039457584007913129639935}
    found: 115792089237316195423570985008687907853269984665640564039457584007913129639935
- [ok] paused: paused() is false, not the paused state that initialize sets
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] eth: the address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8743f305d61afe7611dd029c75896eec99e11629"], "is": 0}
    found: 0
- [ok] compare-presale: presale requires the recovered signer to equal the stored signer
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "contracts/NFTSale.sol", "line": 626, "has": "require(recoveredSigner == signer, \"Unauthorized request\");"}
    found: contracts/NFTSale.sol lines 626-626: require(recoveredSigner == signer, "Unauthorized request");
- [ok] compare-phase: adminSetTokensPhase requires the recovered signer to equal the stored signer
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "contracts/NFTSale.sol", "line": 639, "has": "require(recoveredSigner == signer, \"Unauthorized request\");"}
    found: contracts/NFTSale.sol lines 639-639: require(recoveredSigner == signer, "Unauthorized request");
- [ok] ecdsa-zero: ecrecover returning the zero address is an error, never an accepted signer
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [139, 142], "has": "if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 139-142: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-revert: the ECDSA library reverts on an invalid signature
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [26, 27], "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 26-27: } else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");
- [ok] setter: setSigner replaces the signer and only the owner can call it
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "contracts/NFTSale.sol", "lines": [315, 317], "has": "function setSigner(address signer_) external onlyOwner"}
    found: contracts/NFTSale.sol lines 315-317: function setSigner(address signer_) external onlyOwner { signer = signer_; }
- [ok] init-source: initialize is guarded only by the initializerERC721A and initializer modifiers
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "contracts/NFTSale.sol", "lines": [121, 139], "has": "public initializerERC721A initializer"}
    found: contracts/NFTSale.sol lines 121-139: function initialize( string memory name_, string memory symbol_, uint256 maxSupply_, string memory prefix_, string memor
- [ok] init-open: initialize with valid arguments from an arbitrary caller succeeds at the block
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "data": "0x5bf6846e00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000045465737400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000354535400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017300000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dead", "is": "0x"}
    found: 0x
- [ok] signed-reverts: adminSetTokensPhase reverts on a zero signature: no signature is accepted while signer is zero
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "adminSetTokensPhase((uint256[],uint8[]),bytes)", "args": [[[], []], "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"], "reverts_with": "ECDSA: invalid signature"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001845)
- [ok] slot0: Initializable version slot 0 is zero: initialize was never called
    {"storage": "0x8743f305d61afe7611dd029c75896eec99e11629", "slot": "0x0", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner-zero: owner() is the zero address: no owner exists at the block
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer-zero: signer() is the zero address: no signing key is set at the block
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "signer()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] name-empty: name() is empty: the token was never initialized
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "name()(string)", "is": ""}
    found: 
- [ok] paused-false: paused() is false, not the paused state initialize sets
    {"call": "0x8743f305d61afe7611dd029c75896eec99e11629", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] eth-zero: the address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8743f305d61afe7611dd029c75896eec99e11629"], "is": 0}
    found: 0
- [ok] init-sets-signer: initialize writes its signer_ argument into the signer slot
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "contracts/NFTSale.sol", "line": 139, "has": "signer = signer_;"}
    found: contracts/NFTSale.sol lines 139-139: signer = signer_;
- [ok] owner-init: __Ownable_init gives ownership to the caller of initialize
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "lines": [33, 35], "has": "_transferOwnership(_msgSender());"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 33-35: function __Ownable_init_unchained() internal onlyInitializing { _transferOwnership(_msgSender()); }
- [ok] owner-write: the ownership transfer stores the new owner in the owner slot
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "lines": [83, 86], "has": "_owner = newOwner;"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 83-86: function _transferOwnership(address newOwner) internal virtual { address oldOwner = _owner; _owner = newOwner; emit Owne
- [ok] total-supply-src: totalSupply subtracts the start token id from the never-written mint counter
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "erc721a-upgradeable/contracts/ERC721AUpgradeable.sol", "lines": [150, 170], "has": "_currentIndex - _startTokenId();"}
    found: erc721a-upgradeable/contracts/ERC721AUpgradeable.sol lines 150-170: function totalSupply() public view virtual override returns (uint256 result) { // Counter underflow is impossible as `_b
- [ok] start-token-id: the start token id is 1, so an unset counter of 0 underflows totalSupply
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "contracts/NFTSale.sol", "lines": [602, 604], "has": "return 1;"}
    found: contracts/NFTSale.sol lines 602-604: function _startTokenId() internal pure override returns (uint256) { return 1; }
- [ok] withdraw-onlyowner: the only arbitrary-target call is withdraw's recipient_.call, guarded by onlyOwner
    {"source": "0x8743f305d61afe7611dd029c75896eec99e11629", "file": "contracts/NFTSale.sol", "lines": [418, 420], "has": "function withdraw(address recipient_) external onlyOwner"}
    found: contracts/NFTSale.sol lines 418-420: function withdraw(address recipient_) external onlyOwner { (bool success, ) = recipient_.call{value: address(this).balan
