# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
ENS resolver rejects gateway answers if its signer moves to real code

Contract: NameflickENSResolver 0x1a801add97b35b17ba9968986ceacd2cd6e74834
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1a801add97b35b17ba9968986ceacd2cd6e74834#code)

Why this severity: Breaks only if a signer moves its account to real code; the owner can add a new signer and remove the old one first.

What happens: This ENS resolver sends name lookups to an offchain gateway and accepts an answer only if a key in its signer list signed it with ECDSA. If a signer's account takes real code, its answers stop verifying; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer with addSigners and remove the old one before moving a signer's account to real code.

Evidence:
- [resolveWithProof](https://etherscan.io/address/0x1a801add97b35b17ba9968986ceacd2cd6e74834#code) recovers the gateway's ECDSA signature and requires the signer to be in the owner-managed list.

# Sentences of What happens

- what-1: This ENS resolver sends name lookups to an offchain gateway and accepts an answer only if a key in its signer list signed it with ECDSA.  (checks: recover, allow, url, signer-on, signer-nocode)
- what-2: If a signer's account takes real code, its answers stop verifying; an EIP-7702 delegation keeps working.  (checks: recover, ecrecover, allow)

# Other parts and their checks

- evidence-1: checks recover, allow, add, remove
- justification: checks recover, allow, add, remove, owner
- action: checks add, remove, owner, ownercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the gateway's response signature is recovered with ECDSA
    {"source": "0x1a801add97b35b17ba9968986ceacd2cd6e74834", "file": "contracts/SignatureVerifier.sol", "line": 49, "has": "address signer = ECDSA.recover("}
    found: contracts/SignatureVerifier.sol lines 49-49: address signer = ECDSA.recover(
- [ok] ecrecover: the recovery uses the ecrecover precompile
    {"source": "0x1a801add97b35b17ba9968986ceacd2cd6e74834", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] allow: resolveWithProof accepts the answer only if the recovered address is in the signer list
    {"source": "0x1a801add97b35b17ba9968986ceacd2cd6e74834", "file": "contracts/NameflickENSResolver.sol", "line": 387, "has": "require(signers[signer], \"SignatureVerifier: Invalid sigature\");"}
    found: contracts/NameflickENSResolver.sol lines 387-387: require(signers[signer], "SignatureVerifier: Invalid sigature");
- [ok] add: the owner can add signers
    {"source": "0x1a801add97b35b17ba9968986ceacd2cd6e74834", "file": "contracts/NameflickENSResolver.sol", "line": 165, "has": "function addSigners(address[] memory _signers) external onlyOwner {"}
    found: contracts/NameflickENSResolver.sol lines 165-165: function addSigners(address[] memory _signers) external onlyOwner {
- [ok] remove: the owner can remove signers
    {"source": "0x1a801add97b35b17ba9968986ceacd2cd6e74834", "file": "contracts/NameflickENSResolver.sol", "line": 176, "has": "function removeSigners(address[] memory _signers) external onlyOwner {"}
    found: contracts/NameflickENSResolver.sol lines 176-176: function removeSigners(address[] memory _signers) external onlyOwner {
- [ok] owner: the owner who can edit the signer list
    {"call": "0x1a801add97b35b17ba9968986ceacd2cd6e74834", "fn": "owner()(address)", "is": "0x4f9e155945009828f6d6b10bad350b5e1c128650"}
    found: 0x4f9e155945009828f6d6b10bad350b5e1c128650
- [ok] ownercode: the owner is an account without code
    {"code": "0x4f9e155945009828f6d6b10bad350b5e1c128650", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner account has sent transactions
    {"nonce": "0x4f9e155945009828f6d6b10bad350b5e1c128650", "min": 48}
    found: 48
- [ok] url: the gateway URL clients are sent to
    {"call": "0x1a801add97b35b17ba9968986ceacd2cd6e74834", "fn": "urls(uint256)(string)", "args": [0], "is": "https://nameflick-beta.0xflick.com/{sender}/{data}"}
    found: https://nameflick-beta.0xflick.com/{sender}/{data}
- [ok] signer-added: the resolver added this signer at deployment
    {"logs": "0x1a801add97b35b17ba9968986ceacd2cd6e74834", "topic": "0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7", "from": 16756958, "to": 16756958, "has": "cbc456bce65a8d5c7c77b8a952fce051cfc2db8b"}
    found: 1 logs in blocks 16,756,958 to 16,756,958, the last in block 16,756,958
- [ok] signer-on: it is a signer at the block
    {"call": "0x1a801add97b35b17ba9968986ceacd2cd6e74834", "fn": "signers(address)(bool)", "args": ["0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b"], "is": true}
    found: True
- [ok] signer-nocode: the signer has no code at the block
    {"code": "0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b", "is": "empty"}
    found: empty, 0 bytes
