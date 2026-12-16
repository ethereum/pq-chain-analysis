# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Minting stops for buyers if the signer's account takes real code

Contract: TropyverseLand 0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.

What happens: Buyers mint TropyverseLand NFTs with an ECDSA signature from a stored signer key the owner can replace. If the signer's account takes real code, public minting reverts until the owner sets a new key; an EIP-7702 delegation still works. The sale is active and no tokens have been minted yet.

What the team can do: Replace the signer key with setSignerAddress before the signer's account takes real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4#code) recovers the signer with ECDSA and requires it to equal the stored signer address; both public mint functions call it.
- [The owner](https://etherscan.io/address/0xba2c54bb9859e3fcfef965bc851a0edee6141f42) can replace the signer key with setSignerAddress.
- The stored [signer account](https://etherscan.io/address/0xabaf95265227261607d3c6ec197756557f3522b1) holds an EIP-7702 delegation; the sale is active and no tokens have been minted.

# Sentences of What happens

- what-1: Buyers mint TropyverseLand NFTs with an ECDSA signature from a stored signer key the owner can replace.  (checks: ecdsa, compare, stored, setter, owner, owner-code, owner-nonce)
- what-2: If the signer's account takes real code, public minting reverts until the owner sets a new key; an EIP-7702 delegation still works.  (checks: ecdsa, ecrecover, empty, throw, mint, mint2, setter, owner, owner-code, owner-nonce, signer-code)
- what-3: The sale is active and no tokens have been minted yet.  (checks: sale, supply, guards)

# Other parts and their checks

- evidence-1: checks ecdsa, compare, stored, mint, mint2
- evidence-2: checks setter, owner, owner-code, owner-nonce
- evidence-3: checks signer, signer-code, sale, supply
- justification: checks ecdsa, ecrecover, signer-code, setter, owner, owner-code, owner-nonce
- action: checks setter, owner, owner-code, owner-nonce, signer-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: verifySignature recovers the signer address with ECDSA
    {"source": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "file": "contracts/TropyverseLand.sol", "lines": [2135, 2157], "has": "address signer = ECDSA.recover(message, _signature);"}
    found: contracts/TropyverseLand.sol lines 2135-2157: function verifySignature( address _receiver, string[] memory _assets, uint256 price, string memory _nonce, bytes calldat
- [ok] compare: the recovered address must equal the stored signer address
    {"source": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "file": "contracts/TropyverseLand.sol", "line": 2153, "has": "_receiver != address(0) && signer == signerAddress"}
    found: contracts/TropyverseLand.sol lines 2153-2153: _receiver != address(0) && signer == signerAddress,
- [ok] stored: the signer address is kept in contract storage
    {"source": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "file": "contracts/TropyverseLand.sol", "line": 1827, "has": "address signerAddress;"}
    found: contracts/TropyverseLand.sol lines 1827-1827: address signerAddress;
- [ok] ecrecover: the recovery uses the ecrecover precompile
    {"source": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "file": "contracts/TropyverseLand.sol", "line": 1561, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: contracts/TropyverseLand.sol lines 1561-1561: address signer = ecrecover(hash, v, r, s);
- [ok] empty: an empty ecrecover result is treated as an invalid signature
    {"source": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "file": "contracts/TropyverseLand.sol", "lines": [1561, 1565], "has": "if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: contracts/TropyverseLand.sol lines 1561-1565: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] throw: an invalid signature reverts the call
    {"source": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "file": "contracts/TropyverseLand.sol", "lines": [1413, 1418], "has": "revert(\"ECDSA: invalid signature\");"}
    found: contracts/TropyverseLand.sol lines 1413-1418: function _throwError(RecoverError error) private pure { if (error == RecoverError.NoError) { return; // no error: do not
- [ok] mint: mint checks the signer's signature before minting
    {"source": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "file": "contracts/TropyverseLand.sol", "lines": [2045, 2054], "has": "function mint( string[] memory _assets, string memory _nonce, bytes calldata _signature ) external payable mintCompliance(_assets) { require(!usedNonce[_nonce], INVALID_SIGNATURE); require( verifySignature(msg.sender, _assets, msg.value, _nonce, _signature),"}
    found: contracts/TropyverseLand.sol lines 2045-2054: function mint( string[] memory _assets, string memory _nonce, bytes calldata _signature ) external payable mintComplianc
- [ok] mint2: mintWithCommission checks the signer's signature before minting
    {"source": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "file": "contracts/TropyverseLand.sol", "lines": [2071, 2082], "has": "function mintWithCommission( string[] memory _assets, address _recruiter, address _agent, string memory _nonce, bytes calldata _signature ) external payable mintCompliance(_assets) { require(!usedNonce[_nonce], INVALID_SIGNATURE); require( verifySignature(msg.sender, _assets, msg.value, _nonce, _signature),"}
    found: contracts/TropyverseLand.sol lines 2071-2082: function mintWithCommission( string[] memory _assets, address _recruiter, address _agent, string memory _nonce, bytes ca
- [ok] guards: minting requires the public sale to be active and supply below the cap
    {"source": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "file": "contracts/TropyverseLand.sol", "lines": [1863, 1880], "has": "require(publicSaleActive == true, PUBLIC_SALE_NOT_ACTIVE);"}
    found: contracts/TropyverseLand.sol lines 1863-1880: // this function checks number of minted lands by one wallet address modifier mintCompliance(string[] memory _assets) { 
- [ok] setter: only the owner can replace the stored signer key
    {"source": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "file": "contracts/TropyverseLand.sol", "lines": [1999, 2002], "has": "function setSignerAddress(address _signer) public onlyOwner { require(signerAddress != _signer, SET_SIGNER_ERROR); signerAddress = _signer; }"}
    found: contracts/TropyverseLand.sol lines 1999-2002: function setSignerAddress(address _signer) public onlyOwner { require(signerAddress != _signer, SET_SIGNER_ERROR); signe
- [ok] owner: the owner that can call setSignerAddress
    {"call": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "fn": "owner()(address)", "is": "0xba2c54bb9859e3fcfef965bc851a0edee6141f42"}
    found: 0xba2c54bb9859e3fcfef965bc851a0edee6141f42
- [ok] owner-code: the owner is an externally owned account, not a contract
    {"code": "0xba2c54bb9859e3fcfef965bc851a0edee6141f42", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent transactions and is a live account
    {"nonce": "0xba2c54bb9859e3fcfef965bc851a0edee6141f42", "min": 1}
    found: 78
- [ok] signer: the stored signer key at the block is 0xabaf95265227261607d3c6ec197756557f3522b1
    {"call": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "fn": "getSignerAddress()(address)", "from": "0xba2c54bb9859e3fcfef965bc851a0edee6141f42", "is": "0xabaf95265227261607d3c6ec197756557f3522b1"}
    found: 0xabaf95265227261607d3c6ec197756557f3522b1
- [ok] signer-code: the signer account holds an EIP-7702 delegation, not real code
    {"code": "0xabaf95265227261607d3c6ec197756557f3522b1", "is": "delegation", "target": "0x0727ca41efc85f75cef26ee48f825893b4836786"}
    found: delegation, 23 bytes, delegated to 0x0727ca41efc85f75cef26ee48f825893b4836786
- [ok] sale: the public sale is active
    {"call": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "fn": "publicSaleActive()(bool)", "is": true}
    found: True
- [ok] supply: no tokens have been minted
    {"call": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] cap: the supply cap leaves room to mint
    {"call": "0x2b4e9c4215ac377fdb0eec1e413a421227f55ba4", "fn": "MAX_SUPPLY()(uint256)", "is": 2100}
    found: 2100
