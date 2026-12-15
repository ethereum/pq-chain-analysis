# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Claim key signatures stop counting once its account takes real code

Contract: ForeignSwap 0x12e54c7408ac4d8885070ed7b379fe615e71c2d1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x3e6aea7bf4eff3dbab596c19101a336063c5ea54#code)

Why this severity: Claims signed by the stored key stop counting if its account takes real code.

What happens: claimFromForeign requires a signature that ECDSA recovers to the stored signer address. That signer's account holds no code and has sent 44 transactions.

What the team can do: Stop relying on the stored key for claims before its account takes real code.

Evidence:
- [check](https://etherscan.io/address/0x3e6aea7bf4eff3dbab596c19101a336063c5ea54#code) compares the ECDSA-recovered address with signerAddress.

# Sentences of What happens

- what-1: claimFromForeign requires a signature that ECDSA recovers to the stored signer address.  (checks: ecdsa, claim)
- what-2: That signer's account holds no code and has sent 44 transactions.  (checks: signer, signercode, signernonce)

# Other parts and their checks

- evidence-1: checks ecdsa
- justification: checks ecdsa, claim, signer, signercode
- action: checks ecdsa, signer, signercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"name": "ForeignSwap", "proxy_of": "0x3e6aea7bf4eff3dbab596c19101a336063c5ea54", "upgradeable": "yes", "admin": "0x8541e85fe86c6340682cfe135d6fce3cb5bddc65"}

# The author's checks, as run

- [ok] name: the contract is named ForeignSwap
    {"source": "0x3e6aea7bf4eff3dbab596c19101a336063c5ea54", "file": "/home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol", "line": 17, "has": "contract ForeignSwap is IForeignSwap, Initializable, AccessControlUpgradeable {"}
    found: /home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol lines 17-17: contract ForeignSwap is IForeignSwap, Initializable, AccessControlUpgradeable {
- [ok] ecdsa: check recovers the signature with ECDSA and compares it with signerAddress
    {"source": "0x3e6aea7bf4eff3dbab596c19101a336063c5ea54", "file": "/home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol", "lines": [153, 160], "has": "return ECDSAUpgradeable.recover(messageHash, signature) == signerAddress;"}
    found: /home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol lines 153-160: function check(uint256 amount, bytes memory signature) public view returns (bool) { bytes32 messageHash = getMessageHash
- [ok] claim: claimFromForeign requires check to pass
    {"source": "0x3e6aea7bf4eff3dbab596c19101a336063c5ea54", "file": "/home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol", "lines": [187, 190], "has": "check(amount, signature),"}
    found: /home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol lines 187-190: require( check(amount, signature), "CLAIM: cannot claim because signature is not correct" );
- [ok] signer: the stored signer address
    {"call": "0x12e54c7408ac4d8885070ed7b379fe615e71c2d1", "fn": "signerAddress()(address)", "is": "0x849d89FfA8F91fF433A3A1D23865d15C8495Cc7B"}
    found: 0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b
- [ok] signercode: the signer's account holds no code
    {"code": "0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the signer has sent 44 transactions
    {"nonce": "0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b", "is": 44}
    found: 44
- [ok] implslot: the proxy's implementation slot names the implementation
    {"storage": "0x12e54c7408ac4d8885070ed7b379fe615e71c2d1", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000003e6aea7bf4eff3dbab596c19101a336063c5ea54"}
    found: 0x0000000000000000000000003e6aea7bf4eff3dbab596c19101a336063c5ea54
- [ok] adminslot: the proxy's admin slot names its admin
    {"storage": "0x12e54c7408ac4d8885070ed7b379fe615e71c2d1", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x0000000000000000000000008541e85fe86c6340682cfe135d6fce3cb5bddc65"}
    found: 0x0000000000000000000000008541e85fe86c6340682cfe135d6fce3cb5bddc65
- [ok] upgrade: the proxy's upgradeTo is restricted by ifAdmin
    {"source": "0x12e54c7408ac4d8885070ed7b379fe615e71c2d1", "file": "contracts/proxy/AdminUpgradeabilityProxy.sol", "line": 88, "has": "function upgradeTo(address newImplementation) external ifAdmin {"}
    found: contracts/proxy/AdminUpgradeabilityProxy.sol lines 88-88: function upgradeTo(address newImplementation) external ifAdmin {
