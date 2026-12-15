# The card, as a reader sees it

[MEDIUM] At risk without a quantum computer · confirmed  (as of 2026-11-18)
Crescent wallet lets a BN254 zero-knowledge proof add its owners

Contract: CrescentWallet 0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7
Found by: eip-8151-impact · Trusts zero-knowledge proofs whose setup a quantum computer could break, so false proofs would pass.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code)

Why this severity: A forged BN254 proof adds an owner; replacing the proof check takes a proxy upgrade that a wallet owner signs.

What happens: This wallet adds an owner when its verifier accepts a Groth16 proof, checked on the BN254 curve, together with an email's RSA signature. Owners move the wallet's funds through signed operations. A false proof that the check accepts adds an owner.

What the team can do: Stop sending funds to this wallet; its proof check changes only by a proxy upgrade that an owner signs.

Evidence:
- [addOwner](https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code) adds an owner once the verifier returns true; the verifier is set only when the wallet is set up.
- [The verifier](https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code) checks the Groth16 proof with the BN254 pairing precompile before the RSA signature.
- [upgradeDelegate](https://etherscan.io/address/0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7#code) answers only the EntryPoint; other operations need an owner's signature, and the wallet has no owner.

# Sentences of What happens

- what-1: This wallet adds an owner when its verifier accepts a Groth16 proof, checked on the BN254 curve, together with an email's RSA signature.  (checks: addowner, push, zkp, pairing, rsa, verifier)
- what-2: Owners move the wallet's funds through signed operations.  (checks: sig, exec)
- what-3: A false proof that the check accepts adds an owner.  (checks: addowner, push)

# Other parts and their checks

- evidence-1: checks addowner, push, verifier-set, verifier
- evidence-2: checks zkp, pairing, rsa
- evidence-3: checks upgrade, admin, ep-call, sig, owners
- justification: checks addowner, zkp, upgrade, ep-call, sig, verifier-set
- action: checks upgrade, ep-call, sig
- pattern PQ-7, severity MEDIUM, impact funds-loss, evidence level source

# The author's checks, as run

- [ok] addowner: addOwner requires the verifier to accept the proof and signature
    {"source": "0x14f8d1dec1c3a2f814b718bb0569668a5625c83d", "file": "contracts/core/CrescentWallet.sol", "line": 80, "has": "require(IVerifier(dkimVerifier).verifier(owner, modulus, info), \"Verification failed!\");"}
    found: contracts/core/CrescentWallet.sol lines 80-80: require(IVerifier(dkimVerifier).verifier(owner, modulus, info), "Verification failed!");
- [ok] push: addOwner then records the new owner
    {"source": "0x14f8d1dec1c3a2f814b718bb0569668a5625c83d", "file": "contracts/core/CrescentWallet.sol", "lines": [83, 84], "has": "allOwner.push(owner);"}
    found: contracts/core/CrescentWallet.sol lines 83-84: allOwner.push(owner); owners[owner] = index;
- [ok] verifier-set: the verifier address is written in initialize
    {"source": "0x14f8d1dec1c3a2f814b718bb0569668a5625c83d", "file": "contracts/core/CrescentWallet.sol", "lines": [54, 57], "has": "dkimVerifier = _dkimVerifier;"}
    found: contracts/core/CrescentWallet.sol lines 54-57: function initialize(address anEntryPoint, address dkim, address _dkimVerifier) external initializer { _entryPoint = Entr
- [ok] verifier: the wallet's verifier is DKIMVerifier 0xe69307f1
    {"call": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "fn": "dkimVerifier()(address)", "is": "0xe69307f1d9dabe82dd78d39aec547d140c44a126"}
    found: 0xe69307f1d9dabe82dd78d39aec547d140c44a126
- [ok] zkp: the verifier first checks a Groth16 proof
    {"source": "0xe69307f1d9dabe82dd78d39aec547d140c44a126", "file": "contracts/verify/DKIMVerifier.sol", "line": 31, "has": "if (!verifyProof(info.a, info.b, info.c, input)) {"}
    found: contracts/verify/DKIMVerifier.sol lines 31-31: if (!verifyProof(info.a, info.b, info.c, input)) {
- [ok] pairing: the proof's pairing check calls the BN254 pairing precompile
    {"source": "0xe69307f1d9dabe82dd78d39aec547d140c44a126", "file": "contracts/verify/verifier.sol", "line": 111, "has": "staticcall(sub(gas(), 2000), 8,"}
    found: contracts/verify/verifier.sol lines 111-111: success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)
- [ok] rsa: it also checks an RSA signature against the stored modulus
    {"source": "0xe69307f1d9dabe82dd78d39aec547d140c44a126", "file": "contracts/verify/DKIMVerifier.sol", "line": 43, "has": "if (!sha256Verify(info.base, info.rb, info.e, modulus)) {"}
    found: contracts/verify/DKIMVerifier.sol lines 43-43: if (!sha256Verify(info.base, info.rb, info.e, modulus)) {
- [ok] sig: operations other than addOwner need the signature of a stored owner
    {"source": "0x14f8d1dec1c3a2f814b718bb0569668a5625c83d", "file": "contracts/core/CrescentWallet.sol", "lines": [169, 172], "has": "require(owners[signatureAddress] > 0, \"wallet: wrong signature\");"}
    found: contracts/core/CrescentWallet.sol lines 169-172: if (!isAddOwner) { bytes32 hash = requestId.toEthSignedMessageHash(); address signatureAddress = hash.recover(userOp.sig
- [ok] exec: a validated operation can call any target with value
    {"source": "0x14f8d1dec1c3a2f814b718bb0569668a5625c83d", "file": "contracts/core/CrescentWallet.sol", "lines": [109, 110], "has": "function execFromEntryPoint(address dest, uint256 value, bytes calldata func) external onlyEntryPoint {"}
    found: contracts/core/CrescentWallet.sol lines 109-110: function execFromEntryPoint(address dest, uint256 value, bytes calldata func) external onlyEntryPoint { _call(dest, valu
- [ok] upgrade: only the proxy's admin can change the implementation
    {"source": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "file": "contracts/core/CrescentWalletProxy.sol", "lines": [33, 35], "has": "require(msg.sender == _getAdmin());"}
    found: contracts/core/CrescentWalletProxy.sol lines 33-35: function upgradeDelegate(address newDelegateAddress) public { require(msg.sender == _getAdmin()); _upgradeTo(newDelegate
- [ok] admin: the wallet's EntryPoint is the same address as the proxy's admin
    {"call": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "fn": "entryPoint()(address)", "is": "0xdd6c867f9267977fea8d33e375190f2044cb346e"}
    found: 0xdd6c867f9267977fea8d33e375190f2044cb346e
- [ok] ep-call: the EntryPoint calls the wallet only with a user operation's callData
    {"source": "0xdd6c867f9267977fea8d33e375190f2044cb346e", "file": "contracts/EntryPoint.sol", "line": 160, "has": "address(op.getSender()).call{gas : op.callGas}(op.callData);"}
    found: contracts/EntryPoint.sol lines 160-160: (bool success,bytes memory result) = address(op.getSender()).call{gas : op.callGas}(op.callData);
- [ok] owners: the owner list (allOwner, slot 1) is empty at the block
    {"storage": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "slot": "0x1", "is": "0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] nonce: the wallet has executed no signed operation
    {"call": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "fn": "nonce()(uint256)", "is": "0"}
    found: 0
- [ok] auto: the proxy does not follow the controller's implementation
    {"call": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "fn": "getAutoUpdateImplementation()(bool)", "is": "false"}
    found: False
