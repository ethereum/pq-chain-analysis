# The card, as a reader sees it

[MEDIUM] At risk without a quantum computer · confirmed  (as of 2026-11-18)
Crescent wallet adds owners on email RSA keys a quantum computer could break

Contract: CrescentWallet 0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7
Found by: eip-8151-impact · Trusts RSA signatures from an outside issuer (email, passport, identity), which a quantum computer could forge.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code)

Why this severity: A broken mail key adds owners; the fix needs a wallet upgrade to a new verifier and new keys from mail providers.

What happens: This wallet adds an owner when an email's DKIM RSA signature verifies against a mail key from an owner-run registry, DKIMManager; that operation needs no owner signature. Whoever breaks a registered mail key could add an owner, whose signature then runs the wallet. It has no owners at this block.

What the team can do: Upgrade the wallet to a post-quantum email check; until then the DKIMManager owner can clear RSA mail keys it stops trusting.

Evidence:
- [addOwner](https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code) takes the mail key from DKIMManager and needs the DKIM verifier's yes; its user operation skips the owner signature.
- The [verifier](https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code) checks the email's RSA PKCS#1 SHA-256 signature against that key with the modexp precompile.
- [upgradeDKIM](https://etherscan.io/address/0x50c18f1e36174e8bc852bc7a240c968ac11fba07#code) lets the registry's owner, one account without code, set or clear any mail key.

# Sentences of What happens

- what-1: This wallet adds an owner when an email's DKIM RSA signature verifies against a mail key from an owner-run registry, DKIMManager; that operation needs no owner signature.  (checks: modulus, addowner, nosig, rsa, setter, dkimowner)
- what-2: Whoever breaks a registered mail key could add an owner, whose signature then runs the wallet. It has no owners at this block.  (checks: addowner, ownersig, noowners)

# Other parts and their checks

- evidence-1: checks modulus, addowner, nosig
- evidence-2: checks verifierslot, rsa, modexp
- evidence-3: checks managerslot, setter, dkimowner, ownereoa
- justification: checks addowner, nosig, rsa, upgrade, admin
- action: checks upgrade, admin, epcall, setter, dkimowner, modulus
- pattern PQ-10, severity MEDIUM, impact funds-loss, evidence level source

# The author's checks, as run

- [ok] modulus: addOwner reads the mail key for the email's domain from DKIMManager
    {"source": "0x14f8d1dec1c3a2f814b718bb0569668a5625c83d", "file": "contracts/core/CrescentWallet.sol", "line": 78, "has": "bytes memory modulus = dkimManager.dkim(info.ds);"}
    found: contracts/core/CrescentWallet.sol lines 78-78: bytes memory modulus = dkimManager.dkim(info.ds);
- [ok] addowner: addOwner adds the owner when the DKIM verifier accepts the email against that key
    {"source": "0x14f8d1dec1c3a2f814b718bb0569668a5625c83d", "file": "contracts/core/CrescentWallet.sol", "lines": [80, 84], "has": "require(IVerifier(dkimVerifier).verifier(owner, modulus, info), \"Verification failed!\");"}
    found: contracts/core/CrescentWallet.sol lines 80-84: require(IVerifier(dkimVerifier).verifier(owner, modulus, info), "Verification failed!"); require(allOwner.length < type(
- [ok] nosig: a user operation calling addOwner skips the owner signature check
    {"source": "0x14f8d1dec1c3a2f814b718bb0569668a5625c83d", "file": "contracts/core/CrescentWallet.sol", "lines": [164, 173], "has": "if (!isAddOwner) {"}
    found: contracts/core/CrescentWallet.sol lines 164-173: bool isAddOwner = bytes4(userOp.callData) == 0x350bddaa; if (userOp.initCode.length != 0 && !isAddOwner) { revert("walle
- [ok] ownersig: every other user operation needs an owner's ECDSA signature
    {"source": "0x14f8d1dec1c3a2f814b718bb0569668a5625c83d", "file": "contracts/core/CrescentWallet.sol", "line": 172, "has": "require(owners[signatureAddress] > 0, \"wallet: wrong signature\");"}
    found: contracts/core/CrescentWallet.sol lines 172-172: require(owners[signatureAddress] > 0, "wallet: wrong signature");
- [ok] noowners: the owner list (slot 1, allOwner) is empty at the block
    {"storage": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "slot": "0x1", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] verifierslot: the wallet uses this DKIM verifier
    {"call": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "fn": "dkimVerifier()(address)", "is": "0xe69307f1d9dabe82dd78d39aec547d140c44a126"}
    found: 0xe69307f1d9dabe82dd78d39aec547d140c44a126
- [ok] managerslot: the wallet reads mail keys from DKIMManager 0x50c18f1e (slot 4, dkimManager)
    {"storage": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "slot": "0x4", "is": "0x00000000000000000000000050c18f1e36174e8bc852bc7a240c968ac11fba07"}
    found: 0x00000000000000000000000050c18f1e36174e8bc852bc7a240c968ac11fba07
- [ok] rsa: the verifier requires an RSA SHA-256 signature under the given modulus
    {"source": "0xe69307f1d9dabe82dd78d39aec547d140c44a126", "file": "contracts/verify/DKIMVerifier.sol", "line": 43, "has": "if (!sha256Verify(info.base, info.rb, info.e, modulus)) {"}
    found: contracts/verify/DKIMVerifier.sol lines 43-43: if (!sha256Verify(info.base, info.rb, info.e, modulus)) {
- [ok] modexp: the RSA check uses the modexp precompile
    {"source": "0xe69307f1d9dabe82dd78d39aec547d140c44a126", "file": "contracts/verify/SolRsaVerify.sol", "line": 105, "has": "pop(staticcall(sub(gas(), 2000), 5, add(input,0x20), inputlen, add(decipher,0x20), decipherlen))"}
    found: contracts/verify/SolRsaVerify.sol lines 105-105: pop(staticcall(sub(gas(), 2000), 5, add(input,0x20), inputlen, add(decipher,0x20), decipherlen))
- [ok] setter: the registry's owner sets or clears any mail key
    {"source": "0x50c18f1e36174e8bc852bc7a240c968ac11fba07", "file": "contracts/core/DKIMManager.sol", "lines": [12, 13], "has": "function upgradeDKIM(bytes memory name, bytes memory _dkim) public onlyOwner {"}
    found: contracts/core/DKIMManager.sol lines 12-13: function upgradeDKIM(bytes memory name, bytes memory _dkim) public onlyOwner { allDkim[name] = _dkim;
- [ok] dkimowner: the registry's owner at the block
    {"call": "0x50c18f1e36174e8bc852bc7a240c968ac11fba07", "fn": "owner()(address)", "is": "0xfdac4435e163d98d6acaf2fc428c93356b8b29f9"}
    found: 0xfdac4435e163d98d6acaf2fc428c93356b8b29f9
- [ok] ownereoa: the registry's owner is an account without code
    {"code": "0xfdac4435e163d98d6acaf2fc428c93356b8b29f9", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the registry's owner has sent 23 transactions, a live key
    {"nonce": "0xfdac4435e163d98d6acaf2fc428c93356b8b29f9", "is": 23}
    found: 23
- [ok] upgrade: only the proxy's admin can switch the wallet's code
    {"source": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "file": "contracts/core/CrescentWalletProxy.sol", "lines": [33, 35], "has": "require(msg.sender == _getAdmin());"}
    found: contracts/core/CrescentWalletProxy.sol lines 33-35: function upgradeDelegate(address newDelegateAddress) public { require(msg.sender == _getAdmin()); _upgradeTo(newDelegate
- [ok] admin: the proxy's admin is the EntryPoint the wallet trusts
    {"storage": "0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x000000000000000000000000dd6c867f9267977fea8d33e375190f2044cb346e"}
    found: 0x000000000000000000000000dd6c867f9267977fea8d33e375190f2044cb346e
- [ok] epcall: the EntryPoint calls the wallet with a validated user operation's callData
    {"source": "0xdd6c867f9267977fea8d33e375190f2044cb346e", "file": "contracts/EntryPoint.sol", "line": 160, "has": "address(op.getSender()).call{gas : op.callGas}(op.callData);"}
    found: contracts/EntryPoint.sol lines 160-160: (bool success,bytes memory result) = address(op.getSender()).call{gas : op.callGas}(op.callData);
