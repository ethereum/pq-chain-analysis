# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Claim signer key is set at setup and changes only by upgrade

Contract: MoverNFT1v2 0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xcf55b32955abece275cd67406e1da6815b33da71#code)

Why this severity: Signatures from the stored key stop counting if its account takes real code; only an upgrade replaces the key.

What happens: Claims mint an NFT when the signature recovers to the stored key. The stored key is set in initialize. Its account holds no code and has sent transactions. The claim limit reads 5341 and 75 are claimed.

What the team can do: Have the proxy admin upgrade to code with a new key before moving the stored key's account to real code.

Evidence:
- [claimNFTToAddress](https://etherscan.io/address/0xcf55b32955abece275cd67406e1da6815b33da71#code) requires the recovered signer to equal the stored key.

# Sentences of What happens

- what-1: Claims mint an NFT when the signature recovers to the stored key.  (checks: claim, ecdsa, recover)
- what-2: The stored key is set in initialize. Its account holds no code and has sent transactions. The claim limit reads 5341 and 75 are claimed.  (checks: init, key, keycode, keynonce, limit, claimed)

# Other parts and their checks

- evidence-1: checks ecdsa, recover
- justification: checks ecdsa, recover, init, upgrade
- action: checks upgrade, adminslot
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"name": "MoverNFT1v2", "proxy_of": "0xcf55b32955abece275cd67406e1da6815b33da71", "upgradeable": "yes", "admin": "0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466"}

# The author's checks, as run

- [ok] name: the contract is named MoverNFT1v2
    {"source": "0xcf55b32955abece275cd67406e1da6815b33da71", "file": "MoverNFT1v2.sol", "line": 2247, "has": "contract MoverNFT1v2 is Initializable"}
    found: MoverNFT1v2.sol lines 2247-2247: contract MoverNFT1v2 is Initializable, ContextUpgradeable, AccessControlEnumerableUpgradeable, ERC721EnumerableUpgradeab
- [ok] claim: claimNFTToAddress takes a receiver and a signature
    {"source": "0xcf55b32955abece275cd67406e1da6815b33da71", "file": "MoverNFT1v2.sol", "line": 2379, "has": "function claimNFTToAddress(address receiver, bytes memory sig) public {"}
    found: MoverNFT1v2.sol lines 2379-2379: function claimNFTToAddress(address receiver, bytes memory sig) public {
- [ok] ecdsa: the recovered signer must equal the stored key
    {"source": "0xcf55b32955abece275cd67406e1da6815b33da71", "file": "MoverNFT1v2.sol", "lines": [2383, 2385], "has": "require(signer == _custodian, \"wrong signature\");"}
    found: MoverNFT1v2.sol lines 2383-2385: bytes32 message = prefixed(keccak256(abi.encodePacked(receiver))); address signer = recoverSigner(message, sig); require
- [ok] recover: the recovery function returns ecrecover's result
    {"source": "0xcf55b32955abece275cd67406e1da6815b33da71", "file": "MoverNFT1v2.sol", "lines": [2459, 2476], "has": "return ecrecover(message, v, r, s);"}
    found: MoverNFT1v2.sol lines 2459-2476: function recoverSigner(bytes32 message, bytes memory sig) internal pure returns (address) { uint8 v; bytes32 r; bytes32 
- [ok] init: initialize stores the key
    {"source": "0xcf55b32955abece275cd67406e1da6815b33da71", "file": "MoverNFT1v2.sol", "lines": [2253, 2256], "has": "_custodian = custodian;"}
    found: MoverNFT1v2.sol lines 2253-2256: function initialize(string memory name, string memory symbol, string memory baseTokenURI, address custodian, address erc
- [ok] upgrade: the proxy's upgradeTo is for the admin
    {"source": "0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1", "file": "AdminUpgradeabilityProxy.sol", "line": 405, "has": "function upgradeTo(address newImplementation) external ifAdmin {"}
    found: AdminUpgradeabilityProxy.sol lines 405-405: function upgradeTo(address newImplementation) external ifAdmin {
- [ok] implslot: the implementation slot holds the implementation address
    {"storage": "0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000cf55b32955abece275cd67406e1da6815b33da71"}
    found: 0x000000000000000000000000cf55b32955abece275cd67406e1da6815b33da71
- [ok] adminslot: the admin slot holds the admin address
    {"storage": "0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x0000000000000000000000009d2efa062ab5b3cef05ec569fa5f6d8044c03466"}
    found: 0x0000000000000000000000009d2efa062ab5b3cef05ec569fa5f6d8044c03466
- [ok] key: the storage slot holding the stored key reads this address
    {"storage": "0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1", "slot": "0x1f5", "is": "0x0000000000000000000000004c18d1af4261dbb9e497e3dd883024e5eb51272b"}
    found: 0x0000000000000000000000004c18d1af4261dbb9e497e3dd883024e5eb51272b
- [ok] keycode: the stored key's account holds no code
    {"code": "0x4c18d1af4261dbb9e497e3dd883024e5eb51272b", "is": "empty"}
    found: empty, 0 bytes
- [ok] keynonce: the stored key's account has sent transactions
    {"nonce": "0x4c18d1af4261dbb9e497e3dd883024e5eb51272b", "min": 1102}
    found: 1102
- [ok] limit: the claim limit
    {"call": "0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1", "fn": "_claimLimit()(uint256)", "is": 5341}
    found: 5341
- [ok] claimed: the claims so far
    {"call": "0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1", "fn": "_totalClaimed()(uint256)", "is": 75}
    found: 75
