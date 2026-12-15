# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Babymallow's signed mint stops if its fixed signer key moves to real code

Contract: Babymallows 0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba#code)

Why this severity: Breaks only if the signer moves its account to real code; no function can replace that key.

What happens: Babymallow mints NFTs to a caller who burns LOVE and shows an ECDSA signature from one signer key set at deployment, which no function can replace. If that key's account takes real code, signed mints stop; an EIP-7702 delegation keeps working. Minting is closed at the block; the owner can reopen it.

What the team can do: Keep the mint signer key's account free of real code: no function can replace that key, so a new key needs a new deployment.

Evidence:
- [mint](https://etherscan.io/address/0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba#code) requires a signature of the signer written into the contract at deployment.
- [setSale](https://etherscan.io/address/0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba#code) lets the owner open or close minting; it is closed at the block.

# Sentences of What happens

- what-1: Babymallow mints NFTs to a caller who burns LOVE and shows an ECDSA signature from one signer key set at deployment, which no function can replace.  (checks: recover, signer-const, signer-slot, burn)
- what-2: If that key's account takes real code, signed mints stop; an EIP-7702 delegation keeps working.  (checks: recover, ecrecover)
- what-3: Minting is closed at the block; the owner can reopen it.  (checks: closed, setsale, owner)

# Other parts and their checks

- evidence-1: checks recover, signer-const, signer-slot
- evidence-2: checks setsale, closed, owner
- justification: checks recover, signer-const, signer-slot
- action: checks signer-const, recover
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: mint recovers the signature with ECDSA and requires it to be the stored signer
    {"source": "0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba", "file": "BabyMallows.sol", "line": 47, "has": "require(ECDSA.recover(keccak256(abi.encodePacked(msg.sender, _mintAmount)), _signature) == signer, \"Signature Invalid\");"}
    found: BabyMallows.sol lines 47-47: require(ECDSA.recover(keccak256(abi.encodePacked(msg.sender, _mintAmount)), _signature) == signer, "Signature Invalid");
- [ok] ecrecover: the recovery is the ecrecover precompile
    {"source": "0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba", "file": "ECDSA.sol", "line": 169, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: ECDSA.sol lines 169-169: address signer = ecrecover(hash, v, r, s);
- [ok] signer-const: the signer is set at deployment
    {"source": "0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba", "file": "BabyMallows.sol", "line": 20, "has": "address private signer = 0xeFB45a786C8A9fE6D53DdE0E3A4DB6aF54C73DA7;"}
    found: BabyMallows.sol lines 20-20: address private signer = 0xeFB45a786C8A9fE6D53DdE0E3A4DB6aF54C73DA7;
- [ok] signer-slot: the signer stored at the block is still the one set at deployment
    {"storage": "0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba", "slot": "0xc", "is": "0x000000000000000000000000efb45a786c8a9fe6d53dde0e3a4db6af54c73da7"}
    found: 0x000000000000000000000000efb45a786c8a9fe6d53dde0e3a4db6af54c73da7
- [ok] signer-code: the signer key's account has no code at the block
    {"code": "0xefb45a786c8a9fe6d53dde0e3a4db6af54c73da7", "is": "empty"}
    found: empty, 0 bytes
- [ok] burn: a mint burns the caller's LOVE tokens
    {"source": "0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba", "file": "BabyMallows.sol", "line": 49, "has": "loveContract.burn(msg.sender, _mintAmount * mintCost);"}
    found: BabyMallows.sol lines 49-49: loveContract.burn(msg.sender, _mintAmount * mintCost);
- [ok] closed: minting is closed at the block
    {"call": "0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba", "fn": "mint(uint256,bytes)()", "args": [1, "0x"], "reverts_with": "CLOSED"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: CLOSED', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000)
- [ok] setsale: the owner opens or closes minting with setSale
    {"source": "0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba", "file": "BabyMallows.sol", "lines": [79, 81], "has": "mintState = _saleState;"}
    found: BabyMallows.sol lines 79-81: function setSale(bool _saleState) external onlyOwner(){ mintState = _saleState; }
- [ok] owner: the owner at the block is a set account
    {"call": "0x10755dd4c5f31cf7ee841fcc65b94dc24c98c8ba", "fn": "owner()(address)", "is": "0x3a4d8af8f843f52ec9969f712e6e392752288e12"}
    found: 0x3a4d8af8f843f52ec9969f712e6e392752288e12
- [ok] owner-live: the owner's account has sent transactions
    {"nonce": "0x3a4d8af8f843f52ec9969f712e6e392752288e12", "min": 10}
    found: 10
