# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Solarr Square mints stop if the owner address comes to hold real code

Contract: SolaNFT721 0x3f1c82409e404a13c3d0b3148d0c236ae683adc6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3f1c82409e404a13c3d0b3148d0c236ae683adc6#code)

Why this severity: Nothing breaks unless the owner address takes real code, and the holder can move the key first by a direct call.

What happens: Minting a Solarr Square token needs the stored owner's signature to verify. No token has been minted. The owner account already holds an EIP-7702 delegation, which the change still recovers. If the owner address ever holds real code, minting stops until ownership moves to an ordinary account.

What the team can do: Keep ownership on accounts with no code or a delegation, so the owner's signature still recovers under the change.

Evidence:
- The [mint entry](https://etherscan.io/address/0x3f1c82409e404a13c3d0b3148d0c236ae683adc6#code) recovers the signature with ECDSA and requires it to equal the stored owner address.
- The [owner key](https://etherscan.io/address/0x3f1c82409e404a13c3d0b3148d0c236ae683adc6#code) is handed on by a direct call, and the owner account carries only an EIP-7702 delegation.

# Sentences of What happens

- what-1: Minting a Solarr Square token needs the stored owner's signature to verify.  (checks: verify, mint, name)
- what-2: No token has been minted.  (checks: supply, init, counter)
- what-3: The owner account already holds an EIP-7702 delegation, which the change still recovers.  (checks: signer-delegation, owner-val, signer-nonce)
- what-4: If the owner address ever holds real code, minting stops until ownership moves to an ordinary account.  (checks: verify, rotate)

# Other parts and their checks

- evidence-1: checks verify
- evidence-2: checks rotate, signer-delegation
- justification: checks verify, rotate
- action: checks rotate, signer-delegation
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] verify: each mint signature is recovered with ECDSA and must equal the stored owner address
    {"source": "0x3f1c82409e404a13c3d0b3148d0c236ae683adc6", "file": "contracts/SolaNFT721.sol", "line": 818, "has": "require(owner == ecrecover("}
    found: contracts/SolaNFT721.sol lines 818-818: require(owner == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v, sign.r, sign.s
- [ok] mint: the mint entry verifies the signed payload and mints the new token to the caller
    {"source": "0x3f1c82409e404a13c3d0b3148d0c236ae683adc6", "file": "contracts/SolaNFT721.sol", "lines": [830, 838], "has": "function createCollectible("}
    found: contracts/SolaNFT721.sol lines 830-838: function createCollectible(string memory tokenURI, uint256 fee, Sign memory sign) external isAccountWhitelisted(msg.send
- [ok] rotate: the owner can hand the stored key to a new address by a direct call, with no signature needed
    {"source": "0x3f1c82409e404a13c3d0b3148d0c236ae683adc6", "file": "contracts/SolaNFT721.sol", "line": 809, "has": "function transferOwnership(address newOwner) external onlyOwner"}
    found: contracts/SolaNFT721.sol lines 809-809: function transferOwnership(address newOwner) external onlyOwner returns(bool){
- [ok] init: the mint counter starts at 1 in the constructor
    {"source": "0x3f1c82409e404a13c3d0b3148d0c236ae683adc6", "file": "contracts/SolaNFT721.sol", "line": 793, "has": "tokenCounter = 1;"}
    found: contracts/SolaNFT721.sol lines 793-793: tokenCounter = 1;
- [ok] name: the collection's name, for readers
    {"call": "0x3f1c82409e404a13c3d0b3148d0c236ae683adc6", "fn": "name()(string)", "is": "Solarr Square"}
    found: Solarr Square
- [ok] owner-val: the stored owner address whose signature the mint requires
    {"call": "0x3f1c82409e404a13c3d0b3148d0c236ae683adc6", "fn": "owner()(address)", "is": "0x044e4f41b7388d1cd10befa890563366e12c33c8"}
    found: 0x044e4f41b7388d1cd10befa890563366e12c33c8
- [ok] supply: no token exists at the block
    {"call": "0x3f1c82409e404a13c3d0b3148d0c236ae683adc6", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] counter: the mint counter still sits at the constructor's starting value, so no mint ever succeeded
    {"call": "0x3f1c82409e404a13c3d0b3148d0c236ae683adc6", "fn": "tokenCounter()(uint256)", "is": 1}
    found: 1
- [ok] signer-delegation: the owner account carries an EIP-7702 delegation designator, the code form the change still recovers
    {"code": "0x044e4f41b7388d1cd10befa890563366e12c33c8", "is": "delegation", "target": "0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0"}
    found: delegation, 23 bytes, delegated to 0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0
- [ok] signer-nonce: the owner account sends its own transactions, an ordinary account
    {"nonce": "0x044e4f41b7388d1cd10befa890563366e12c33c8", "is": 97}
    found: 97
- [ok] whitelist-live: the whitelist contract the mint path asks is live code at the block
    {"code": "0x044febda75f2a87c735bfdbe22eef5ea14a49711", "is": "contract"}
    found: contract, 991 bytes
- [ok] owner-whitelisted: the whitelist accepts the owner address as a caller, so the mint path is open
    {"call": "0x044febda75f2a87c735bfdbe22eef5ea14a49711", "fn": "isAccountWhitelisted(address)(bool)", "args": ["0x044e4f41b7388d1cd10befa890563366e12c33c8"], "is": true}
    found: True
