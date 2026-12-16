---
id: crescentwallet-8e6b88e1-groth16-proof
format: 2
title: Crescent wallet lets a BN254 zero-knowledge proof add its owners
status: confirmed
severity: MEDIUM
justification: A forged BN254 proof adds an owner; replacing the proof check takes a proxy upgrade that a wallet
  owner signs.
category: classical-exposure
pattern: PQ-7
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
action: Stop sending funds to this wallet; its proof check changes only by a proxy upgrade that an owner signs.
evidence_level: source
checks:
- id: addowner
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  line: 80
  has: require(IVerifier(dkimVerifier).verifier(owner, modulus, info), "Verification failed!");
  says: addOwner requires the verifier to accept the proof and signature
  for:
  - evidence-1
  - justification
  - what
- id: push
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  lines:
  - 83
  - 84
  has: allOwner.push(owner);
  says: addOwner then records the new owner
  for:
  - evidence-1
  - what
- id: verifier-set
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  lines:
  - 54
  - 57
  has: dkimVerifier = _dkimVerifier;
  says: the verifier address is written in initialize
  for:
  - evidence-1
  - justification
- id: verifier
  call: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  fn: dkimVerifier()(address)
  is: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  says: the wallet's verifier is DKIMVerifier 0xe69307f1
  for:
  - evidence-1
  - what
- id: zkp
  source: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  file: contracts/verify/DKIMVerifier.sol
  line: 31
  has: if (!verifyProof(info.a, info.b, info.c, input)) {
  says: the verifier first checks a Groth16 proof
  for:
  - evidence-2
  - justification
  - what
- id: pairing
  source: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  file: contracts/verify/verifier.sol
  line: 111
  has: staticcall(sub(gas(), 2000), 8,
  says: the proof's pairing check calls the BN254 pairing precompile
  for:
  - evidence-2
  - what
- id: rsa
  source: '0xe69307f1d9dabe82dd78d39aec547d140c44a126'
  file: contracts/verify/DKIMVerifier.sol
  line: 43
  has: if (!sha256Verify(info.base, info.rb, info.e, modulus)) {
  says: it also checks an RSA signature against the stored modulus
  for:
  - evidence-2
  - what
- id: sig
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  lines:
  - 169
  - 172
  has: 'require(owners[signatureAddress] > 0, "wallet: wrong signature");'
  says: operations other than addOwner need the signature of a stored owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: exec
  source: '0x14f8d1dec1c3a2f814b718bb0569668a5625c83d'
  file: contracts/core/CrescentWallet.sol
  lines:
  - 109
  - 110
  has: function execFromEntryPoint(address dest, uint256 value, bytes calldata func) external onlyEntryPoint {
  says: a validated operation can call any target with value
  for:
  - what
- id: upgrade
  source: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  file: contracts/core/CrescentWalletProxy.sol
  lines:
  - 33
  - 35
  has: require(msg.sender == _getAdmin());
  says: only the proxy's admin can change the implementation
  for:
  - action
  - evidence-3
  - justification
- id: admin
  call: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  fn: entryPoint()(address)
  is: '0xdd6c867f9267977fea8d33e375190f2044cb346e'
  says: the wallet's EntryPoint is the same address as the proxy's admin
  for:
  - evidence-3
- id: ep-call
  source: '0xdd6c867f9267977fea8d33e375190f2044cb346e'
  file: contracts/EntryPoint.sol
  line: 160
  has: 'address(op.getSender()).call{gas : op.callGas}(op.callData);'
  says: the EntryPoint calls the wallet only with a user operation's callData
  for:
  - action
  - evidence-3
  - justification
- id: owners
  storage: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  slot: '0x1'
  is: '0'
  says: the owner list (allOwner, slot 1) is empty at the block
  for:
  - evidence-3
- id: nonce
  call: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  fn: nonce()(uint256)
  is: '0'
  says: the wallet has executed no signed operation
  for:
  - notes
- id: auto
  call: '0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7'
  fn: getAutoUpdateImplementation()(bool)
  is: 'false'
  says: the proxy does not follow the controller's implementation
  for:
  - notes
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
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 're-rated: MEDIUM PQ-7: owner additions accept a BN254 Groth16 proof; fix is an owner-signed proxy upgrade;
    refuter agreed after HIGH to MEDIUM'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addOwner (CrescentWallet.sol:80-84) pushes an owner once DKIMVerifier's Groth16 check (precompile 8, verifier.sol:111) passes; dkimVerifier has no setter and upgradeDelegate needs the EntryPoint"
  claims: "ff7f348277c148653b711d7ef623cb1f6c2de434eb391fd5cba31965846f65d6"
- who: "skylenet:T-01a279ee-a373-77c4-ba6b-41a00411e77f, Anthropic Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addOwner (CrescentWallet.sol:80-84) pushes an owner once DKIMVerifier's Groth16 check (verifier.sol:111, precompile 8) passes; dkimVerifier has no setter, upgradeDelegate needs EntryPoint"
  claims: "e306dcc4cbdf91c0223a2662e39115316f395f4ce999ccc241355e05e358dae9"
related: []
---

## What happens

This wallet adds an owner when its verifier accepts a Groth16 proof, checked on the BN254 curve, together with an email's RSA signature. Owners move the wallet's funds through signed operations. A false proof that the check accepts adds an owner.

## Evidence

- [addOwner](https://etherscan.io/address/0x14f8d1dec1c3a2f814b718bb0569668a5625c83d#code) adds an owner once the verifier returns true; the verifier is set only when the wallet is set up.
- [The verifier](https://etherscan.io/address/0xe69307f1d9dabe82dd78d39aec547d140c44a126#code) checks the Groth16 proof with the BN254 pairing precompile before the RSA signature.
- [upgradeDelegate](https://etherscan.io/address/0x8e6b88e156f00dbbc92032dbb3b99c430f0623f7#code) answers only the EntryPoint; other operations need an owner's signature, and the wallet has no owner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (CrescentWalletProxy) running CrescentWallet 0x14f8d1de; the proxy's admin and the wallet's entryPoint are both EntryPoint 0xdd6c867f. addOwner (CrescentWallet.sol lines 74-85) is callable only by the EntryPoint; it reads the DKIM modulus from DKIMManager 0x50c18f1e, calls dkimVerifier.verifier(owner, modulus, info) and, when it returns true, pushes the owner. DKIMVerifier 0xe69307f1 (DKIMVerifier.sol lines 24-47) first runs verifyProof, a Groth16 verifier whose pairing check calls precompile 8 (BN254), then checks the body hash, that the body contains the owner's address, and the RSA PKCS#1 signature against the modulus. Owners act through user operations: _validateSignature (lines 162-174) recovers an ECDSA signature and requires a stored owner for every call except addOwner; execFromEntryPoint moves funds. dkimVerifier is written only in initialize (line 57); no setter exists. Replacing it needs a new implementation: upgradeDelegate on the proxy requires msg.sender == admin (the EntryPoint), and the EntryPoint calls the wallet only with a user operation's callData after validateUserOp, so an upgrade needs an owner's signature. At the block the owner list is empty (slot 1, allOwner length, is 0), the wallet's user-operation counter nonce() is 0, auto-update is off and the wallet holds 0 ETH. The fix is a proxy upgrade signed by an owner, whom the wallet's user adds through the email path: a contract upgrade, MEDIUM.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an auto-update to the controller's implementation: getAutoUpdateImplementation is false and setAutoUpdateImplementation also requires the EntryPoint as caller (CrescentWalletProxy.sol lines 38-40).
- Ruled out: a setter for dkimVerifier: CrescentWallet has none; it is written only in initialize.
- Ruled out: the RSA DKIM key registry (DKIMManager 0x50c18f1e, owner 0xfdac4435) is a separate issue of an outside issuer's signature and is not rated here.

### History

- 2026-12-15: reported by casparschwa in discovery task #2817.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
