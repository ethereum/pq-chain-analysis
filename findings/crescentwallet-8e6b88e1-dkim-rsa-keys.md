---
id: crescentwallet-8e6b88e1-dkim-rsa-keys
format: 2
title: Crescent wallet adds owners on email RSA keys a quantum computer could break
status: confirmed
severity: MEDIUM
justification: A broken mail key adds owners; the fix needs a wallet upgrade to a new verifier and new keys from
  mail providers.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  name: CrescentWallet
  code: verified
  code_url: https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code
  proxy_of: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdd6c867f9267977fea8d33e375190f2044cb346e'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Upgrade the wallet to a post-quantum email check; until then the DKIMManager owner can clear RSA mail keys
  it stops trusting.
evidence_level: source
checks:
- id: modulus
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  line: 78
  has: bytes memory modulus = dkimManager.dkim(info.ds);
  says: addOwner reads the mail key for the email's domain from DKIMManager
  for:
  - action
  - evidence-1
  - what
- id: addowner
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  lines:
  - 80
  - 84
  has: require(IVerifier(dkimVerifier).verifier(owner, modulus, info), "Verification failed!");
  says: addOwner adds the owner when the DKIM verifier accepts the email against that key
  for:
  - evidence-1
  - justification
  - what
- id: nosig
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  lines:
  - 164
  - 173
  has: if (!isAddOwner) {
  says: a user operation calling addOwner skips the owner signature check
  for:
  - evidence-1
  - justification
  - what
- id: ownersig
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  line: 172
  has: 'require(owners[signatureAddress] > 0, "wallet: wrong signature");'
  says: every other user operation needs an owner's ECDSA signature
  for:
  - what
- id: noowners
  storage: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the owner list (slot 1, allOwner) is empty at the block
  for:
  - what
- id: verifierslot
  call: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  fn: dkimVerifier()(address)
  is: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  says: the wallet uses this DKIM verifier
  for:
  - evidence-2
- id: managerslot
  storage: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  slot: '0x4'
  is: '0x00000000000000000000000050c18f1e36174e8bc852bc7a240c968ac11fba07'
  says: the wallet reads mail keys from DKIMManager 0x50c18f1e (slot 4, dkimManager)
  for:
  - evidence-3
- id: rsa
  source: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  file: contracts/verify/DKIMVerifier.sol
  line: 43
  has: if (!sha256Verify(info.base, info.rb, info.e, modulus)) {
  says: the verifier requires an RSA SHA-256 signature under the given modulus
  for:
  - evidence-2
  - justification
  - what
- id: modexp
  source: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  file: contracts/verify/SolRsaVerify.sol
  line: 105
  has: pop(staticcall(sub(gas(), 2000), 5, add(input,0x20), inputlen, add(decipher,0x20), decipherlen))
  says: the RSA check uses the modexp precompile
  for:
  - evidence-2
- id: setter
  source: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  file: contracts/core/DKIMManager.sol
  lines:
  - 12
  - 13
  has: function upgradeDKIM(bytes memory name, bytes memory _dkim) public onlyOwner {
  says: the registry's owner sets or clears any mail key
  for:
  - action
  - evidence-3
  - what
- id: dkimowner
  call: '0x50c18f1e36174e8bc852bc7a240c968ac11fba07'
  fn: owner()(address)
  is: '0xfdac4435e163d98d6acaf2fc428c93356b8b29f9'
  says: the registry's owner at the block
  for:
  - action
  - evidence-3
  - what
- id: ownereoa
  code: '0xfdac4435e163d98d6acaf2fc428c93356b8b29f9'
  is: empty
  says: the registry's owner is an account without code
  for:
  - evidence-3
- id: ownernonce
  nonce: '0xfdac4435e163d98d6acaf2fc428c93356b8b29f9'
  is: 23
  says: the registry's owner has sent 23 transactions, a live key
  for:
  - notes
- id: upgrade
  source: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  file: contracts/core/CrescentWalletProxy.sol
  lines:
  - 33
  - 35
  has: require(msg.sender == _getAdmin());
  says: only the proxy's admin can switch the wallet's code
  for:
  - action
  - justification
- id: admin
  storage: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000dd6c867f9267977fea8d33e375190f2044cb346e'
  says: the proxy's admin is the EntryPoint the wallet trusts
  for:
  - action
  - justification
- id: epcall
  source: '0xdd6c867f9267977fea8d33e375190f2044cb346e'
  file: contracts/EntryPoint.sol
  line: 160
  has: 'address(op.getSender()).call{gas : op.callGas}(op.callData);'
  says: the EntryPoint calls the wallet with a validated user operation's callData
  for:
  - action
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8e6b88e1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 're-rated: MEDIUM PQ-10: owner additions trust RSA DKIM keys in an owner-run registry; fix needs an owner-signed
    upgrade; refuter agreed'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addOwner (CrescentWallet.sol:78-84) trusts DKIMVerifier's RSA modexp check (DKIMVerifier.sol:43) on DKIMManager keys; no setter, upgrade via owner-signed userOp; node reads match"
  claims: "5e704c43ccdef6e2c7d9e7e90c353d8e5f87c2b708037a1508a3585f0a4c1996"
- who: "skylenet:T-01a279ee-a373-77c4-ba6b-41a00411e77f, Anthropic Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addOwner (CrescentWallet.sol:78-80) skips owner sig (164-173) and trusts DKIMVerifier's RSA modexp check (DKIMVerifier.sol:43) on DKIMManager keys; node reads match"
  claims: "546153dc5746963a7ee4e6cabc2eabbf6f5ddcc85330b66885b52965a1ffbdef"
related: []
---

## What happens

This wallet adds an owner when an email's DKIM RSA signature verifies against a mail key from an owner-run registry, DKIMManager; that operation needs no owner signature. Whoever breaks a registered mail key could add an owner, whose signature then runs the wallet. It has no owners at this block.

## Evidence

- [addOwner](https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code) takes the mail key from DKIMManager and needs the DKIM verifier's yes; its user operation skips the owner signature.
- The [verifier](https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code) checks the email's RSA PKCS#1 SHA-256 signature against that key with the modexp precompile.
- [upgradeDKIM](https://etherscan.io/address/0x50c18f1e36174e8bc852bc7a240c968ac11fba07#code) lets the registry's owner, one account without code, set or clear any mail key.

## Reviewer notes

### Mechanism

A user operation whose callData starts with addOwner (0x350bddaa) skips the owner ECDSA check in _validateSignature (CrescentWallet.sol lines 164-173). The EntryPoint then calls addOwner (lines 74-85, onlyEntryPoint), which reads the modulus for info.ds from DKIMManager (line 78), requires it to be non-empty, and requires DKIMVerifier.verifier(owner, modulus, info) (line 80). The verifier (DKIMVerifier.sol lines 24-47) checks a Groth16 proof, the body hash, that the body contains the new owner's address, and an RSA PKCS#1 v1.5 SHA-256 signature over info.base with the stored modulus via modexp (SolRsaVerify.sol line 105). The added owner then signs user operations (line 172), which run exec, transfer, approve and the proxy's upgradeDelegate through the EntryPoint. dkimManager and dkimVerifier are set only in initialize (lines 54-58); no setter exists, so changing the verifier needs a proxy upgrade: upgradeDelegate requires msg.sender to be the EIP-1967 admin, the EntryPoint, so only a user operation signed by an owner can do it. Auto-update from the controller is off. DKIMManager.upgradeDKIM (onlyOwner) sets or clears a modulus; clearing it makes addOwner revert for that domain, which also blocks legitimate owner additions. The verifier only does RSA, so no new key there is post-quantum.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the proxy's auto-update from its controller 0x41c58a6ebef5769c53f1384dc99f48f220f2bd3f: getAutoUpdateImplementation() is false at the block, so the controller's owner cannot switch the code by itself.
- Ruled out: a setter for dkimVerifier or dkimManager: CrescentWallet has none; only initialize (lines 54-58) writes them.
- Ruled out: the verifier's Groth16 proof on BN254 is a separate issue of the verifier contract (filed apart), not this card.
- Ruled out: a holdings claim: the address holds 0 ETH; other tokens were not listed, so the card says nothing about holdings.

### History

- 2026-12-15: reported by casparschwa in discovery task #2817.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
