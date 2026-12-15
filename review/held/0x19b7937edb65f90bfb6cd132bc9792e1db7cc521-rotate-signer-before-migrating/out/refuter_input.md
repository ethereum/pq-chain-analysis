# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Album claims stop if the backend signer key moves to real code

Contract: MetamorphicGG 0x19b7937edb65f90bfb6cd132bc9792e1db7cc521
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x19b7937edb65f90bfb6cd132bc9792e1db7cc521#code)

Why this severity: Nothing breaks unless the backend signer moves to real code; the owner can replace that key first.

What happens: This NFT contract mints an album to a caller who presents an ECDSA signature from one stored backend signer key. If that key's account takes real code, claims fail until the owner sets a new key; an EIP-7702 delegation keeps working. No album has been minted yet, out of a cap of 10.

What the team can do: Replace the backend signer with setBackendSigner before moving that key's account to real code.

Evidence:
- [claimAlbum](https://etherscan.io/address/0x19b7937edb65f90bfb6cd132bc9792e1db7cc521#code) requires the recovered address to equal the stored backendSigner.
- [setBackendSigner](https://etherscan.io/address/0x19b7937edb65f90bfb6cd132bc9792e1db7cc521#code) lets the owner, a plain account, replace that key.

# Sentences of What happens

- what-1: This NFT contract mints an album to a caller who presents an ECDSA signature from one stored backend signer key.  (checks: ecdsa, signer)
- what-2: If that key's account takes real code, claims fail until the owner sets a new key; an EIP-7702 delegation keeps working.  (checks: ecdsa, setter, owner)
- what-3: No album has been minted yet, out of a cap of 10.  (checks: supply, cap)

# Other parts and their checks

- evidence-1: checks ecdsa, signer
- evidence-2: checks setter, owner, ownereoa, ownercode
- justification: checks ecdsa, setter, owner, ownereoa, ownercode
- action: checks setter, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: claimAlbum recovers the signature with ECDSA and requires it to equal the stored backendSigner
    {"source": "0x19b7937edb65f90bfb6cd132bc9792e1db7cc521", "file": "contracts/MetamorphicGG.sol", "lines": [255, 259], "has": ".recover(_signature) == backendSigner,"}
    found: contracts/MetamorphicGG.sol lines 255-259: require( keccak256(abi.encode(nonce, _msgSender())) .toEthSignedMessageHash() .recover(_signature) == backendSigner, "in
- [ok] cap: at most 10 albums exist
    {"source": "0x19b7937edb65f90bfb6cd132bc9792e1db7cc521", "file": "contracts/MetamorphicGG.sol", "line": 51, "has": "uint256 public constant MAX_SUPPLY = 10;"}
    found: contracts/MetamorphicGG.sol lines 51-51: uint256 public constant MAX_SUPPLY = 10;
- [ok] setter: setBackendSigner, owner only, replaces the backend signer
    {"source": "0x19b7937edb65f90bfb6cd132bc9792e1db7cc521", "file": "contracts/MetamorphicGG.sol", "lines": [365, 367], "has": "backendSigner = newAddress;"}
    found: contracts/MetamorphicGG.sol lines 365-367: function setBackendSigner(address newAddress) external onlyOwner { backendSigner = newAddress; }
- [ok] signer: the backend signer key at the block
    {"call": "0x19b7937edb65f90bfb6cd132bc9792e1db7cc521", "fn": "backendSigner()(address)", "is": "0xABCD747b0E10950506e18c4B898F5F2c658C5583"}
    found: 0xabcd747b0e10950506e18c4b898f5f2c658c5583
- [ok] owner: the owner that can replace the backend signer
    {"call": "0x19b7937edb65f90bfb6cd132bc9792e1db7cc521", "fn": "owner()(address)", "is": "0x73a6715ebe475f7e4e0ef108d4470ab0e3e81a68"}
    found: 0x73a6715ebe475f7e4e0ef108d4470ab0e3e81a68
- [ok] ownereoa: the owner is an account that has sent 50 transactions
    {"nonce": "0x73a6715ebe475f7e4e0ef108d4470ab0e3e81a68", "is": 50}
    found: 50
- [ok] supply: no album has been minted at the block
    {"call": "0x19b7937edb65f90bfb6cd132bc9792e1db7cc521", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] ownercode: the owner has no code: a plain account
    {"code": "0x73a6715ebe475f7e4e0ef108d4470ab0e3e81a68", "is": "empty"}
    found: empty, 0 bytes
