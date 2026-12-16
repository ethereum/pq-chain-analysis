# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FoxGame's future signer must be rotated before that account takes real code

Contract: FoxGame 0x2c47390b827708cfbb1f7460e8168925bfa8987d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2c47390b827708cfbb1f7460e8168925bfa8987d#code)

Why this severity: Nothing runs yet; once initialized, a signer whose account takes real code is refused until the owner replaces its key.

What happens: FoxGame's claim function releases staked NFTs and mints $CARROT only with an ECDSA signature from its stored signer. It was never initialized: owner and signer are unset, and it holds no ETH. Anyone can initialize it, become owner and set a signer; a signer whose account takes real code is refused.

What the team can do: Set a signer whose account stays free of real code; replace it with setSignVerifier before it moves (EIP-7702 delegations keep working).

Evidence:
- The [verified source](https://etherscan.io/address/0x2c47390b827708cfbb1f7460e8168925bfa8987d#code) recovers the claim signature with ECDSA and compares it with the stored signer, which only the owner can replace.
- The [contract](https://etherscan.io/address/0x2c47390b827708cfbb1f7460e8168925bfa8987d#code) was never initialized: owner and signer are unset, initialize succeeds for any caller, and it holds no ETH.

# Sentences of What happens

- what-1: FoxGame's claim function releases staked NFTs and mints $CARROT only with an ECDSA signature from its stored signer.  (checks: claim-requires, claim-mint, claim-unstake, ecdsa-recover, ecrecover-op, signer-field)
- what-2: It was never initialized: owner and signer are unset, and it holds no ETH.  (checks: init-flag, init-open, owner-zero, signer-zero, signer-slot-load, eth-zero)
- what-3: Anyone can initialize it, become owner and set a signer; a signer whose account takes real code is refused.  (checks: init-public, init-open, init-owner, owner-write, set-signer, set-signer-gated, ecdsa-recover, ecrecover-op)

# Other parts and their checks

- evidence-1: checks claim-requires, ecdsa-recover, ecrecover-op, set-signer, signer-slot-load, signer-slot-store
- evidence-2: checks init-flag, init-open, owner-zero, signer-zero, eth-zero
- justification: checks init-open, init-flag, owner-zero, ecdsa-recover, ecrecover-op, set-signer
- action: checks init-public, init-open, init-owner, set-signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] signer-field: the contract keeps one signer address in storage
    {"source": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "file": "contracts/FoxGame.sol", "line": 105, "has": "address private signVerifier;"}
    found: contracts/FoxGame.sol lines 105-105: address private signVerifier;
- [ok] ecdsa-recover: isValidSignature recovers the signature with ECDSA and compares it with the stored signer
    {"source": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "file": "contracts/FoxGame.sol", "lines": [160, 163], "has": "return ECDSAUpgradeable.recover(message, sig) == signVerifier;"}
    found: contracts/FoxGame.sol lines 160-163: function isValidSignature(address recipient, bool membership, uint48 expiration, uint256 seed, bytes memory sig) public 
- [ok] ecrecover-op: the ECDSA library calls the ecrecover precompile
    {"source": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "line": 170, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 170-170: address signer = ecrecover(hash, v, r, s);
- [ok] claim-requires: the claim function requires a valid signer signature for the caller
    {"source": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "file": "contracts/FoxGame.sol", "line": 264, "has": "require(isValidSignature(msg.sender, membership, expiration, seed, sig), \"invalid signature\");"}
    found: contracts/FoxGame.sol lines 264-264: require(isValidSignature(msg.sender, membership, expiration, seed, sig), "invalid signature");
- [ok] claim-mint: the claim function mints the reward token to the caller
    {"source": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "file": "contracts/FoxGame.sol", "line": 280, "has": "foxCarrot.mint(msg.sender, reward);"}
    found: contracts/FoxGame.sol lines 280-280: foxCarrot.mint(msg.sender, reward);
- [ok] claim-unstake: unstaking sends the staked NFT back to the caller
    {"source": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "file": "contracts/FoxGame.sol", "line": 317, "has": "foxNFT.safeTransferFrom(address(this), msg.sender, tokenId, \"\");"}
    found: contracts/FoxGame.sol lines 317-317: foxNFT.safeTransferFrom(address(this), msg.sender, tokenId, "");
- [ok] set-signer: only the owner can replace the signer with setSignVerifier
    {"source": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "file": "contracts/FoxGame.sol", "lines": [565, 567], "has": "function setSignVerifier(address verifier) external onlyOwner { signVerifier = verifier; }"}
    found: contracts/FoxGame.sol lines 565-567: function setSignVerifier(address verifier) external onlyOwner { signVerifier = verifier; }
- [ok] set-signer-gated: setSignVerifier reverts for a caller other than the owner
    {"call": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "fn": "setSignVerifier(address)()", "args": ["0x0000000000000000000000000000000000000001"], "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f)
- [ok] init-public: initialize is public and guarded only by the initializer modifier
    {"source": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "file": "contracts/FoxGame.sol", "line": 129, "has": "function initialize() public initializer {"}
    found: contracts/FoxGame.sol lines 129-129: function initialize() public initializer {
- [ok] init-open: initialize() succeeds from an arbitrary caller at the block
    {"call": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "data": "0x8129fc1c", "from": "0x000000000000000000000000000000000000dead", "is": "0x"}
    found: 0x
- [ok] init-flag: the initializer flag in slot 0 is clear, so the contract was never initialized
    {"storage": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "slot": 0, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-owner: the initializer passes its caller to the owner setter
    {"source": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "line": 34, "has": "_setOwner(_msgSender());"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 34-34: _setOwner(_msgSender());
- [ok] owner-write: the owner setter stores the new owner in the owner slot
    {"source": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "line": 74, "has": "_owner = newOwner;"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 74-74: _owner = newOwner;
- [ok] owner-zero: owner() returns the zero address: no owner is set
    {"call": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer-zero: the signer slot at 0xcd is zero: no signer is set
    {"storage": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "slot": 205, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] signer-slot-load: isValidSignature loads the signer from storage slot 0xcd
    {"bytecode": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "has": "60cd54"}
    found: present in 16,884 bytes
- [ok] signer-slot-store: setSignVerifier writes the new signer into storage slot 0xcd
    {"bytecode": "0x2c47390b827708cfbb1f7460e8168925bfa8987d", "has": "60cd80546001600160a01b031916"}
    found: present in 16,884 bytes
- [ok] eth-zero: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2c47390b827708cfbb1f7460e8168925bfa8987d"], "is": 0}
    found: 0
