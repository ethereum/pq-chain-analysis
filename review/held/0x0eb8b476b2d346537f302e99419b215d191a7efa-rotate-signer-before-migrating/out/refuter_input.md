# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Offchain ENS resolver stops resolving if its gateway signers take real code

Contract: OffchainResolver 0x0eb8b476b2d346537f302e99419b215d191a7efa
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code)

Why this severity: Breaks only if a gateway key moves to real code; the owner can add a new key and remove the old one.

What happens: This ENS resolver accepts an off-chain gateway's answer only when a key on its stored signer list signed it with ECDSA. If a listed key's account moves to real code, its answers stop counting; an EIP-7702 delegation keeps working. The owner can add and remove keys.

What the team can do: Add a new gateway signing key with setSigners, and sign with it, before a listed signer's account moves to real code.

Evidence:
- [resolveWithProof](https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code) recovers the gateway's signature with ECDSA and requires the signer to be on the stored list.
- [setSigners and removeSigner](https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code) let the owner change the list; [the deployment listed two keys](https://etherscan.io/tx/0xd844d4b63bf514aed7de6151682a8d255d856b9808551167802f28cb18e8fc51).

# Sentences of What happens

- what-1: This ENS resolver accepts an off-chain gateway's answer only when a key on its stored signer list signed it with ECDSA.  (checks: url, ecdsa, ecrecover, allow)
- what-2: If a listed key's account moves to real code, its answers stop counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, allow)
- what-3: The owner can add and remove keys.  (checks: rotate, remove, owner)

# Other parts and their checks

- evidence-1: checks ecdsa, allow
- evidence-2: checks rotate, remove, deploy, newsigners
- justification: checks ecdsa, allow, rotate, remove, owner, owner-live
- action: checks rotate, owner, owner-live, signer-1, signer-2
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the gateway response's signer is recovered with ECDSA
    {"source": "0x0eb8b476b2d346537f302e99419b215d191a7efa", "file": "mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/SignatureVerifier.sol", "line": 27, "has": "address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);"}
    found: mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/SignatureVerifier.sol lines 27-27: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
- [ok] ecrecover: the recovery calls the ecrecover precompile, which EIP-8151 changes
    {"source": "0x0eb8b476b2d346537f302e99419b215d191a7efa", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 142, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-142: address signer = ecrecover(hash, v, r, s);
- [ok] allow: resolveWithProof accepts the answer only if the recovered signer is on the stored list
    {"source": "0x0eb8b476b2d346537f302e99419b215d191a7efa", "file": "mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol", "lines": [98, 101], "has": "signers[signer],"}
    found: mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol lines 98-101: (address signer, bytes memory result) = SignatureVerifier.verify(extraData, response); require( signers[signer], "Signat
- [ok] rotate: the owner can add keys to the signer list
    {"source": "0x0eb8b476b2d346537f302e99419b215d191a7efa", "file": "mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol", "lines": [128, 131], "has": "function setSigners(address[] calldata _signers) external onlyOwner {"}
    found: mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol lines 128-131: function setSigners(address[] calldata _signers) external onlyOwner { for(uint i = 0; i < _signers.length; i++) { signer
- [ok] remove: the owner can remove a key from the signer list
    {"source": "0x0eb8b476b2d346537f302e99419b215d191a7efa", "file": "mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol", "lines": [140, 141], "has": "function removeSigner(address _signer) external onlyOwner {"}
    found: mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol lines 140-141: function removeSigner(address _signer) external onlyOwner { signers[_signer] = false;
- [ok] owner: the owner at the block
    {"call": "0x0eb8b476b2d346537f302e99419b215d191a7efa", "fn": "owner()(address)", "args": [], "is": "0xc2a442dc163daecd8eb36fd060389d9a358ebb64"}
    found: 0xc2a442dc163daecd8eb36fd060389d9a358ebb64
- [ok] owner-live: the owner account has sent 6 transactions: a live key
    {"nonce": "0xc2a442dc163daecd8eb36fd060389d9a358ebb64", "min": 6}
    found: 6
- [ok] signer-1: the first gateway key is on the signer list at the block
    {"call": "0x0eb8b476b2d346537f302e99419b215d191a7efa", "fn": "signers(address)(bool)", "args": ["0xb9e7de28c2e6c8f3c29fc0e061485a34c5864614"], "is": true}
    found: True
- [ok] signer-2: the second gateway key is on the signer list at the block
    {"call": "0x0eb8b476b2d346537f302e99419b215d191a7efa", "fn": "signers(address)(bool)", "args": ["0xfbf1c84653574103358ab8b04ea70470146f8f7f"], "is": true}
    found: True
- [ok] signer-1-code: the first gateway key has no code at the block
    {"code": "0xb9e7de28c2e6c8f3c29fc0e061485a34c5864614", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-2-code: the second gateway key has no code at the block
    {"code": "0xfbf1c84653574103358ab8b04ea70470146f8f7f", "is": "empty"}
    found: empty, 0 bytes
- [ok] url: the resolver points clients to an off-chain gateway
    {"call": "0x0eb8b476b2d346537f302e99419b215d191a7efa", "fn": "url()(string)", "args": [], "is": "https://payfra.me/resolver/{sender}/{data}.json"}
    found: https://payfra.me/resolver/{sender}/{data}.json
- [ok] deploy: the creation transaction of this resolver succeeded
    {"tx": "0xd844d4b63bf514aed7de6151682a8d255d856b9808551167802f28cb18e8fc51", "ok": true}
    found: block 19,496,327, to None, succeeded
- [ok] newsigners: the NewSigners log of the creation block lists the gateway keys
    {"logs": "0x0eb8b476b2d346537f302e99419b215d191a7efa", "topic": "0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7", "from": 19496327, "to": 19496327, "count": 1, "has": "b9e7de28c2e6c8f3c29fc0e061485a34c5864614"}
    found: 1 logs in blocks 19,496,327 to 19,496,327, the last in block 19,496,327
