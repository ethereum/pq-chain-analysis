# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FracturedApes presale minting stops if its fixed signer takes real code

Contract: FracturedApesNFT 0x2d4eba7c029078a70b82ae87d42fd97e48784a96
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2d4eba7c029078a70b82ae87d42fd97e48784a96#code)

Why this severity: If the fixed whitelist signer's account takes real code, presale minting fails and no function can replace the key.

What happens: Presale minting needs a signature from one signer key set at deployment, with no way to change it. 270 of 10,000 NFTs are minted and public minting is enabled; presale is off, but the owner can switch back. If the signer's account takes real code, presale fails; an EIP-7702 delegation still works.

What the team can do: Have the signer's holder keep that account free of real code, or keep presale off with setOnlyWhitelisted(false).

Evidence:
- The [verified source](https://etherscan.io/address/0x2d4eba7c029078a70b82ae87d42fd97e48784a96#code) recovers each presale signature with ECDSA and requires the stored signer.
- The stored signer [0x61d8…6c60](https://etherscan.io/address/0x61d81fc1b6979bb9abe8a0375f3aa43791236c60) is set in the constructor; no function can replace it.
- The [owner](https://etherscan.io/address/0xd5d436317591659f1c0801ebe5cae27eecc9ff08) can switch presale on or off; public minting is open now.

# Sentences of What happens

- what-1: Presale minting needs a signature from one signer key set at deployment, with no way to change it.  (checks: recover-sig, signer-check, presale-mod, signer-decl, signer-write, signer-ctor)
- what-2: 270 of 10,000 NFTs are minted and public minting is enabled; presale is off, but the owner can switch back.  (checks: total-supply, max-supply, paused, only-whitelisted, set-whitelisted, owner, owner-live, mint-public)
- what-3: If the signer's account takes real code, presale fails; an EIP-7702 delegation still works.  (checks: ecrecover, empty-recover, revert-msg, recover-sig, signer-check)

# Other parts and their checks

- evidence-1: checks recover-sig, signer-check, ecrecover, presale-mod
- evidence-2: checks signer-write, signer-ctor, signer-decl, signer-slot, signer-code
- evidence-3: checks owner, owner-live, set-whitelisted, only-whitelisted, paused, mint-public
- justification: checks recover-sig, signer-check, ecrecover, empty-recover, signer-write, signer-ctor
- action: checks signer-write, signer-ctor, set-whitelisted, owner, owner-live
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover-sig: each presale signature is recovered with the ECDSA library
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "line": 705, "has": "address signer = messageHash.recover(signature);"}
    found: FracturedApesNFT.sol lines 705-705: address signer = messageHash.recover(signature);
- [ok] signer-check: the recovered address must equal the stored signer
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "line": 707, "has": "require(signer == _signer, \"Invalid whitelist signature\");"}
    found: FracturedApesNFT.sol lines 707-707: require(signer == _signer, "Invalid whitelist signature");
- [ok] ecrecover: the ECDSA library recovers through the ecrecover precompile
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "line": 293, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: FracturedApesNFT.sol lines 293-293: address signer = ecrecover(hash, v, r, s);
- [ok] empty-recover: an empty recovery becomes an invalid-signature error
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "lines": [294, 296], "has": "if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: FracturedApesNFT.sol lines 294-296: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
- [ok] revert-msg: recover reverts when the recovery is empty
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "line": 147, "has": "revert(\"ECDSA: invalid signature\");"}
    found: FracturedApesNFT.sol lines 147-147: revert("ECDSA: invalid signature");
- [ok] presale-mod: presaleMint applies the whitelist-signature modifier
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "line": 1510, "has": "isValidWhitelistSignature(signature)"}
    found: FracturedApesNFT.sol lines 1510-1510: isValidWhitelistSignature(signature)
- [ok] presale-mode: presaleMint only runs while onlyWhitelisted is true
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "line": 1513, "has": "require(onlyWhitelisted, \"Public mode is active\");"}
    found: FracturedApesNFT.sol lines 1513-1513: require(onlyWhitelisted, "Public mode is active");
- [ok] signer-decl: the signer is an internal storage variable
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "line": 696, "has": "address internal _signer;"}
    found: FracturedApesNFT.sol lines 696-696: address internal _signer;
- [ok] signer-write: the signer is written in the constructor
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "lines": [698, 700], "has": "constructor(address signer) { _signer = signer; }"}
    found: FracturedApesNFT.sol lines 698-700: constructor(address signer) { _signer = signer; }
- [ok] signer-ctor: the contract constructor fixes the signer to 0x61d8...6c60
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "line": 1491, "has": "Whitelisted(0x61D81fc1B6979BB9ABe8A0375f3AA43791236c60)"}
    found: FracturedApesNFT.sol lines 1491-1491: constructor() ERC721("FracturedApes", "FAPE") Whitelisted(0x61D81fc1B6979BB9ABe8A0375f3AA43791236c60) {
- [ok] signer-slot: storage slot 7 holds the signer at the block
    {"storage": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "slot": "0x7", "is": "0x00000000000000000000000061d81fc1b6979bb9abe8a0375f3aa43791236c60"}
    found: 0x00000000000000000000000061d81fc1b6979bb9abe8a0375f3aa43791236c60
- [ok] signer-code: the signer's account has no code at the block
    {"code": "0x61d81fc1b6979bb9abe8a0375f3aa43791236c60", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-1271: the runtime code has no ERC-1271 selector
    {"bytecode": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "has": "1626ba7e", "absent": true}
    found: absent in 12,259 bytes
- [ok] no-1271-legacy: the runtime code has no legacy ERC-1271 selector
    {"bytecode": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "has": "20c13b0b", "absent": true}
    found: absent in 12,259 bytes
- [ok] total-supply: 270 NFTs are minted at the block
    {"call": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "fn": "totalSupply()(uint256)", "is": 270}
    found: 270
- [ok] max-supply: the collection cap is 10,000
    {"call": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "fn": "maxSupply()(uint256)", "is": 10000}
    found: 10000
- [ok] paused: the contract is not paused at the block
    {"call": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] only-whitelisted: public mint mode is on and presale mode is off at the block
    {"call": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "fn": "onlyWhitelisted()(bool)", "is": false}
    found: False
- [ok] owner: the owner at the block is 0xd5d4...ff08
    {"call": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "fn": "owner()(address)", "is": "0xd5d436317591659f1c0801ebe5cae27eecc9ff08"}
    found: 0xd5d436317591659f1c0801ebe5cae27eecc9ff08
- [ok] owner-live: the owner account has sent 207 transactions and is live
    {"nonce": "0xd5d436317591659f1c0801ebe5cae27eecc9ff08", "is": 207}
    found: 207
- [ok] owner-code: the owner is an account without code
    {"code": "0xd5d436317591659f1c0801ebe5cae27eecc9ff08", "is": "empty"}
    found: empty, 0 bytes
- [ok] set-whitelisted: the owner can switch presale mode on or off
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "lines": [1614, 1616], "has": "function setOnlyWhitelisted(bool _state) public onlyOwner"}
    found: FracturedApesNFT.sol lines 1614-1616: function setOnlyWhitelisted(bool _state) public onlyOwner { onlyWhitelisted = _state; }
- [ok] owner-only: owner-only functions require the owner to call
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "lines": [425, 427], "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: FracturedApesNFT.sol lines 425-427: modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner"); _;
- [ok] mint-public: public mint needs no signature and runs when presale mode is off
    {"source": "0x2d4eba7c029078a70b82ae87d42fd97e48784a96", "file": "FracturedApesNFT.sol", "lines": [1522, 1524], "has": "function mint(uint256 _mintAmount) public payable mintCompliance(_mintAmount) { require(!paused, \"The contract is paused!\"); require(!onlyWhitelisted, \"Presale mode is active\");"}
    found: FracturedApesNFT.sol lines 1522-1524: function mint(uint256 _mintAmount) public payable mintCompliance(_mintAmount) { require(!paused, "The contract is paused
- [ok] eth-balance: the contract's ETH balance at the block is 0
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2d4eba7c029078a70b82ae87d42fd97e48784a96"], "is": 0}
    found: 0
- [ok] signer-nonce: the signer account has never sent a transaction at the block
    {"nonce": "0x61d81fc1b6979bb9abe8a0375f3aa43791236c60", "is": 0}
    found: 0
