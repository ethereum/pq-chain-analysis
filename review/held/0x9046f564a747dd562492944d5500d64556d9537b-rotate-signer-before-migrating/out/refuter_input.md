# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LRDClaim stops accepting its verifier key once that signer takes real code

Contract: LRDClaim 0x9046f564a747dd562492944d5500d64556d9537b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9046f564a747dd562492944d5500d64556d9537b#code)

Why this severity: Works until the verifier account takes real code; the owner can replace the stored key with changeVerifier.

What happens: LRDClaim releases LRD from its bank wallet on a signature by its stored verifier key. When the verifier account takes real code, ecrecover returns nothing and exchanges revert until the owner replaces the key. At this block the bank holds no LRD, so exchanges fail; the owner can change the bank.

What the team can do: Replace the verifier key with changeVerifier before the verifier account takes real code; an EIP-7702 delegation still works.

Evidence:
- The [verified source](https://etherscan.io/address/0x9046f564a747dd562492944d5500d64556d9537b#code) recovers the signer with ecrecover and requires it to equal the verifier stored for that id.
- [changeVerifier](https://etherscan.io/address/0x9046f564a747dd562492944d5500d64556d9537b#code) and addVerifier are owner-only and replace or add a stored verifier key.
- At the block the stored verifier [0x68d2…](https://etherscan.io/address/0x68d239c712b88a862168c561ee144a870f72135d) has no code and the bank wallet holds 0 LRD.

# Sentences of What happens

- what-1: LRDClaim releases LRD from its bank wallet on a signature by its stored verifier key.  (checks: stored, ecdsa, compare, banktransfer, lrd, symbol)
- what-2: When the verifier account takes real code, ecrecover returns nothing and exchanges revert until the owner replaces the key.  (checks: ecdsa, compare, change, setverifier, onlyowner, owner, ownercode, ownersafe, ownerthreshold, verifier, verifiercode)
- what-3: At this block the bank holds no LRD, so exchanges fail; the owner can change the bank.  (checks: amount, balancecheck, bank, lrd, lrdbal, changebank, onlyowner, owner, ownercode, ownersafe, ownerthreshold)

# Other parts and their checks

- evidence-1: checks stored, ecdsa, compare
- evidence-2: checks change, setverifier, add, addset, onlyowner
- evidence-3: checks verifier, verifiercode, bank, lrd, lrdbal
- justification: checks ecdsa, compare, change, setverifier, onlyowner, owner, ownercode, ownersafe, ownerthreshold
- action: checks change, setverifier, onlyowner, owner, ownercode, ownersafe, ownerthreshold, verifier, verifiercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] stored: exchangeLrd loads the stored verifier record for the given verifier id
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 987, "has": "VerifierParams storage params = verifierParams[_verifierKey];"}
    found: LRDClaim.sol lines 987-987: VerifierParams storage params = verifierParams[_verifierKey];
- [ok] ecdsa: the signer is recovered with the ecrecover precompile
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 996, "has": "address recover = ecrecover(hash, _v, _r, _s);"}
    found: LRDClaim.sol lines 996-996: address recover = ecrecover(hash, _v, _r, _s);
- [ok] compare: the recovered address must equal the stored verifier
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 998, "has": "require(recover == params.verifier, \"Lrd: Verification failed about exchangeLrd\");"}
    found: LRDClaim.sol lines 998-998: require(recover == params.verifier, "Lrd: Verification failed about exchangeLrd");
- [ok] amount: the exchange amount must be positive
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 985, "has": "require(_amount > 0, \"Lrd: Amount to exchange should be greater than 0\");"}
    found: LRDClaim.sol lines 985-985: require(_amount > 0, "Lrd: Amount to exchange should be greater than 0");
- [ok] balancecheck: the bank wallet must hold enough LRD for the exchange
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 1003, "has": "require(_token.balanceOf(bank) >= _amount, \"Lrd: There is not enough balance to export\");"}
    found: LRDClaim.sol lines 1003-1003: require(_token.balanceOf(bank) >= _amount, "Lrd: There is not enough balance to export");
- [ok] banktransfer: the contract sends LRD from the bank wallet to the caller
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "lines": [1002, 1004], "has": "_token.safeTransferFrom(bank, msg.sender, _amount);"}
    found: LRDClaim.sol lines 1002-1004: IERC20 _token = IERC20(lrd); require(_token.balanceOf(bank) >= _amount, "Lrd: There is not enough balance to export"); _
- [ok] change: changeVerifier is owner-only
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 1063, "has": "function changeVerifier(uint256 _verifierKey, address _verifier, bool _statu, uint256 _cdTime, uint256 _maxWithdrawNum, uint256 _totalWithdrawAmount) external onlyOwner"}
    found: LRDClaim.sol lines 1063-1063: function changeVerifier(uint256 _verifierKey, address _verifier, bool _statu, uint256 _cdTime, uint256 _maxWithdrawNum, 
- [ok] setverifier: changeVerifier writes the new verifier address into the stored record
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 1069, "has": "params.verifier = _verifier;"}
    found: LRDClaim.sol lines 1069-1069: params.verifier = _verifier;
- [ok] add: addVerifier is owner-only
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 1091, "has": "function addVerifier(address _verifier, uint256 _cdTime, uint256 _maxWithdrawNum, uint256 _totalWithdrawAmount) external onlyOwner"}
    found: LRDClaim.sol lines 1091-1091: function addVerifier(address _verifier, uint256 _cdTime, uint256 _maxWithdrawNum, uint256 _totalWithdrawAmount) external
- [ok] addset: addVerifier writes the new verifier address into a new stored record
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 1098, "has": "params.verifier = _verifier;"}
    found: LRDClaim.sol lines 1098-1098: params.verifier = _verifier;
- [ok] changebank: changeBank lets the owner point the contract at another bank wallet
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 1108, "has": "function changeBank(address _bank) external onlyOwner"}
    found: LRDClaim.sol lines 1108-1108: function changeBank(address _bank) external onlyOwner {
- [ok] onlyowner: the onlyOwner guard requires the caller to be owner()
    {"source": "0x9046f564a747dd562492944d5500d64556d9537b", "file": "LRDClaim.sol", "line": 145, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: LRDClaim.sol lines 145-145: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] owner: the owner at the block is 0x7f5d1e62c5fbbebf384de9cda9204e3c60761046
    {"call": "0x9046f564a747dd562492944d5500d64556d9537b", "fn": "owner()(address)", "is": "0x7f5d1e62c5fbbebf384de9cda9204e3c60761046"}
    found: 0x7f5d1e62c5fbbebf384de9cda9204e3c60761046
- [ok] ownercode: the owner is a contract
    {"code": "0x7f5d1e62c5fbbebf384de9cda9204e3c60761046", "is": "contract"}
    found: contract, 171 bytes
- [ok] ownersafe: the owner contract is a Gnosis Safe version 1.3.0
    {"call": "0x7f5d1e62c5fbbebf384de9cda9204e3c60761046", "fn": "VERSION()(string)", "is": "1.3.0"}
    found: 1.3.0
- [ok] ownerthreshold: the owner Safe requires 3 confirmations
    {"call": "0x7f5d1e62c5fbbebf384de9cda9204e3c60761046", "fn": "getThreshold()(uint256)", "is": 3}
    found: 3
- [ok] verifier: verifier id 1 holds 0x68d239c712b88a862168c561ee144a870f72135d and is active
    {"call": "0x9046f564a747dd562492944d5500d64556d9537b", "fn": "verifierParams(uint256)(address,bool,uint256,uint256,uint256)", "args": [1], "is": ["0x68d239c712b88a862168c561ee144a870f72135d", true, 86400, 1000000, 1000000000000000000000000]}
    found: 0x68d239c712b88a862168c561ee144a870f72135d, True, 86400, 1000000, 1000000000000000000000000
- [ok] verifiercode: the stored verifier account has no code at the block
    {"code": "0x68d239c712b88a862168c561ee144a870f72135d", "is": "empty"}
    found: empty, 0 bytes
- [ok] bank: the bank wallet at the block is 0x486cc3d84a2da9747ee2914666c3981927b963c6
    {"call": "0x9046f564a747dd562492944d5500d64556d9537b", "fn": "bank()(address)", "is": "0x486cc3d84a2da9747ee2914666c3981927b963c6"}
    found: 0x486cc3d84a2da9747ee2914666c3981927b963c6
- [ok] lrd: the LRD token contract is 0xa83e93de372654fb9278bd018a0ac2b4e69f157f
    {"call": "0x9046f564a747dd562492944d5500d64556d9537b", "fn": "lrd()(address)", "is": "0xa83e93de372654fb9278bd018a0ac2b4e69f157f"}
    found: 0xa83e93de372654fb9278bd018a0ac2b4e69f157f
- [ok] lrdbal: the bank wallet holds 0 LRD at the block
    {"call": "0xa83e93de372654fb9278bd018a0ac2b4e69f157f", "fn": "balanceOf(address)(uint256)", "args": ["0x486cc3d84a2da9747ee2914666c3981927b963c6"], "is": 0}
    found: 0
- [ok] symbol: the token's symbol is LRD
    {"call": "0xa83e93de372654fb9278bd018a0ac2b4e69f157f", "fn": "symbol()(string)", "is": "LRD"}
    found: LRD
- [ok] eth: the contract holds 0 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9046f564a747dd562492944d5500d64556d9537b"], "is": 0}
    found: 0
- [ok] code: the address is a plain contract of 10,915 bytes, not a delegation
    {"code": "0x9046f564a747dd562492944d5500d64556d9537b", "is": "contract", "bytes": 10915}
    found: contract, 10,915 bytes
- [ok] eip1967: the EIP-1967 implementation slot is zero; the address is not a proxy
    {"storage": "0x9046f564a747dd562492944d5500d64556d9537b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no1271: the contract has no ERC-1271 isValidSignature(bytes32,bytes) selector
    {"selector": "0x9046f564a747dd562492944d5500d64556d9537b", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271legacy: the contract has no legacy isValidSignature(bytes,bytes) selector
    {"selector": "0x9046f564a747dd562492944d5500d64556d9537b", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] gasall: the ecrecover call forwards all remaining gas with GAS STATICCALL
    {"bytecode": "0x9046f564a747dd562492944d5500d64556d9537b", "has": "6020604051602081039080840390855afa"}
    found: present in 10,915 bytes
