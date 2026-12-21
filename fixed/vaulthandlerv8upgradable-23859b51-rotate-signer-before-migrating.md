---
id: vaulthandlerv8upgradable-23859b51-rotate-signer-before-migrating
format: 2
title: 'VaultHandlerV8Upgradable: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a listed signer moves to real code, and the owner can list another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23859b51117dbfbcdef5b757028b18d7759a4460'
  name: VaultHandlerV8Upgradable
  code: verified
  code_url: https://etherscan.io/address/0x10980d8f4542ebee4ef972fd909eee3d472294e9#code
  proxy_of: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe276578235fb10f4d02a070be48a1503a98fd256'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: List a new signing key with addWitness before a listed signer's account moves to real code, then remove
  the old key.
evidence_level: source
checks:
- id: claim-gate
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 94
  - 96
  has: require(witnesses[signer], 'Not Witnessed');
  says: claimWithSignedPrice goes on only when the recovered signer is on the stored signer list
  for:
  - evidence-1
  - justification
  - what
- id: claim-hash
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 367
  - 370
  has: return getAddressFromSignatureHash(keccak256(abi.encodePacked(_nftAddress, _payment, _price, _msgSender(),
    _tokenId, _nonce)), signature);
  says: the claim's signer is recovered from a hash of the collection, payment, price, caller, token and nonce
  for:
  - evidence-1
  - what
- id: recover-helper
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 348
  - 351
  has: address addressFromSig = recoverSigner(_hash, signature);
  says: the helper hands the hash and signature to recoverSigner
  for:
  - evidence-1
  - what
- id: recover-split
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 403
  - 425
  has: return recoverSigner2(hash, v, r, s);
  says: recoverSigner splits a 65-byte signature and calls recoverSigner2
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  line: 430
  has: address addr = ecrecover(prefixedHash, v, r, s);
  says: the signer comes from a bare ecrecover with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: mint-gate
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 243
  - 246
  has: require(witnesses[signer], 'Not Witnessed');
  says: mintRouter mints only when the recovered signer is on the signer list
  for:
  - what
- id: buy-path
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 185
  - 186
  has: mintRouter(_nftAddress, _to, _tokenId, _nonce, _amount, signer, serialNumber);
  says: buyWithSignedPrice passes the recovered signer to mintRouter
  for:
  - what
- id: old-claim
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 90
  - 92
  has: revert("Use claimWithSignedPrice");
  says: the old claim without a signature always reverts
  for:
  - what
- id: nonce-guard
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  line: 97
  has: require(!usedNonces[_nonce], 'Nonce already used');
  says: each signature carries a nonce that is used once
  for:
  - what
- id: registered-guard
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 125
  - 126
  has: internal isRegisteredContract(_nftAddress) { IClaimed claimer = IClaimed(registeredOfType[6][0]);
  says: a claim needs a registered collection and the first registered claim registry
  for:
  - what
- id: setter
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 340
  - 342
  has: function addWitness(address _witness) public onlyOwner { witnesses[_witness] = true;
  says: addWitness, an owner function, puts a key on the signer list
  for:
  - action
  - evidence-3
  - justification
  - what
- id: remover
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 344
  - 346
  has: function removeWitness(address _witness) public onlyOwner { witnesses[_witness] = false;
  says: removeWitness, an owner function, takes a key off the signer list
  for:
  - action
  - evidence-3
- id: owner-mod
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/IsBypassable.sol
  lines:
  - 13
  - 15
  has: require(owner() == _msgSender() || _canBypass, "Not owner or able to bypass");
  says: onlyOwner lets in the owner, or a caller with a bypass rule while bypass is switched on
  for:
  - evidence-3
- id: bypass-off
  call: '0x23859b51117dbfbcdef5b757028b18d7759a4460'
  fn: byPassable()(bool)
  is: false
  says: bypass rules are switched off on this contract at the block
  for:
  - evidence-3
  - justification
- id: owner
  call: '0x23859b51117dbfbcdef5b757028b18d7759a4460'
  fn: owner()(address)
  is: '0x2272ecf43a7481088fa2d4ba9109804ed5a31901'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: listed
  call: '0x23859b51117dbfbcdef5b757028b18d7759a4460'
  fn: witnesses(address)(bool)
  args:
  - '0x2272ecf43a7481088fa2d4ba9109804ed5a31901'
  is: true
  says: the owner's key is on the signer list at the block
  for:
  - action
  - evidence-2
  - what
- id: zero-unlisted
  call: '0x23859b51117dbfbcdef5b757028b18d7759a4460'
  fn: witnesses(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address, what a failed recovery returns, is not on the signer list
  for:
  - what
- id: signer-no-code
  code: '0x2272ecf43a7481088fa2d4ba9109804ed5a31901'
  is: empty
  says: the listed key, which is also the owner, is an account without code
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  has: 1626ba7e
  absent: true
  says: the running code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  has: 0b135d3f
  absent: true
  says: the running code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  has: 20c13b0b
  absent: true
  says: the running code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: claim-tx
  tx: '0x5efb4578d2df8a3be5e9a810ec6c04a7830697b177660f51122848ad21639aaa'
  to: '0x23859b51117dbfbcdef5b757028b18d7759a4460'
  ok: true
  says: a claimWithSignedPrice call to this contract succeeded at block 26,422,063
  for:
  - evidence-2
  - what
- id: collection
  call: '0x23859b51117dbfbcdef5b757028b18d7759a4460'
  fn: registeredContracts(address)(uint256)
  args:
  - '0x184ddb67e2ef517f6754f055b56905f2a9b29b6a'
  is: 2
  says: the collection of that claim is still registered here at the block
  for:
  - what
- id: registry
  call: '0x23859b51117dbfbcdef5b757028b18d7759a4460'
  fn: getAllRegisteredContractsOfType(uint256)(address[])
  args:
  - 6
  is:
  - '0xb8d6eb76dabea5b238e999b3145775e54412b2d2'
  says: one claim registry is registered here at the block
  for:
  - what
- id: registry-accepts
  call: '0xb8d6eb76dabea5b238e999b3145775e54412b2d2'
  data: '0x9e96a260000000000000000000000000184ddb67e2ef517f6754f055b56905f2a9b29b6a000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x23859b51117dbfbcdef5b757028b18d7759a4460'
  is: 0x
  says: the claim registry accepts a simulated claim record sent by this contract at the block
  for:
  - what
- id: collection-bypass
  call: '0x184ddb67e2ef517f6754f055b56905f2a9b29b6a'
  fn: byPassable()(bool)
  is: true
  says: that collection has its bypass rules switched on at the block
  for:
  - what
- id: burn-rule
  call: '0x184ddb67e2ef517f6754f055b56905f2a9b29b6a'
  fn: byPassableFunction(address,bytes4)(bool)
  args:
  - '0x23859b51117dbfbcdef5b757028b18d7759a4460'
  - '0x42966c68'
  is: true
  says: that collection lets this contract call burn(uint256) at the block
  for:
  - what
- id: batch-gate
  source: '0x10980d8f4542ebee4ef972fd909eee3d472294e9'
  file: contracts/VaultHandlerV8Upgradable.sol
  lines:
  - 105
  - 106
  has: require(witnesses[signer], 'Not Witnessed');
  says: batchClaimWithSignedPrice makes the same test of the recovered signer against the signer list
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23859b51, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VaultHandlerV8Upgradable proxy: claims and purchases need a bare-ecrecover signature from a key
    on a stored signer list (no ERC-1271 path); the owner, a key without code that is itself listed, changes the
    list with addWitness and removeWitness. The claim path is live at the block: a signed claim succeeded at block
    26,422,063 and its guards were read again at the card''s block; the buy functions'' state was not read and the
    card does not claim it. PQ-17 INFORMATIONAL: list a new key before a listed signer''s account takes real code.
    No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims and buys require a bare-ecrecover signer on the stored list (lines 94-96, 243-246, 430); the owner changes the list; no ERC-1271; claim path stated live from a real claim and its guards"
  claims: "930a14b5947b693927f3e492f6a4b86d54c20ca2763889c294bd4589dfa7f380"
related: []
---

## What happens

Vault holders claim and buyers mint here only with an ECDSA signature from a key on the contract's signer list. A listed key whose account takes real code is refused; an EIP-7702 delegation keeps working. The claim path is live, and the owner can list a new key with addWitness.

## Evidence

- [claimWithSignedPrice](https://etherscan.io/address/0x10980d8f4542ebee4ef972fd909eee3d472294e9#code) recovers the signer with ecrecover and requires it to be on the signer list; the account is never asked.
- A [signed claim](https://etherscan.io/tx/0x5efb4578d2df8a3be5e9a810ec6c04a7830697b177660f51122848ad21639aaa) succeeded through this contract; the owner's key is on the list and its account has no code.
- [addWitness and removeWitness](https://etherscan.io/address/0x10980d8f4542ebee4ef972fd909eee3d472294e9#code) change the list; bypass rules are switched off, so only the owner can call them.

## Reviewer notes

### Mechanism

claimWithSignedPrice (VaultHandlerV8Upgradable.sol, line 94) hashes the collection, payment token, price, caller, token id and nonce (line 369), recovers the signer through recoverSigner and a bare ecrecover (lines 349, 424, 430) and requires witnesses[signer] (line 96); batchClaimWithSignedPrice does the same (line 106). The three buy functions pass the recovered signer to mintRouter or mintRouterBulk, which make the same test (lines 244, 265). Under EIP-8151 ecrecover returns nothing for an account with real code, and the zero address is not listed. At the block: the owner 0x2272ecf43a7481088fa2d4ba9109804ed5a31901 is listed as a signer and has no code; bypass rules are off here, so addWitness and removeWitness (lines 340-346) are the owner's alone (its toggleBypassability and addBypassRule could let another caller in). Guards of the claim path: an unused nonce (line 97); a registered collection (line 125; 0x184ddb67e2ef517f6754f055b56905f2a9b29b6a is, type 2); a claim registry (line 126; 0xb8d6eb76dabea5b238e999b3145775e54412b2d2), which accepts a record from this contract in a simulated call; that collection has its bypass on with a burn rule for this contract. A claim through that collection succeeded at block 26,422,063; its signature recovers to the owner's key (recomputed from the calldata). The owner can close the path with removeWitness or unregisterContract and reopen it with addWitness or registerContract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: the source has no isValidSignature, the running code holds none of 1626ba7e, 0b135d3f, 20c13b0b, and recoverSigner2 is a bare ecrecover (line 430).
- Ruled out: a direct path without a signature: claim(address,uint256) reverts (line 91); the owner's own mint (line 293) needs no signature.
- Ruled out: the key unset or a contract: 0x2272ecf4 is listed and has no code; the zero address is not listed.
- Ruled out: the path closed or dormant: a signed claim succeeded at block 26,422,063, and each guard of that claim was read again at the card's block.
- Ruled out: breaking with nobody migrating: ecrecover gets all remaining gas (line 430). The study's replay of this transaction is under the implementation's row, not in this row's dossier, so none is cited.
- Ruled out: not established and not claimed: other keys on the signer list (a mapping, and no event is emitted for it); whether a collection lets this contract mint (the buy functions' state); who controls the proxy admin; what tokens the address holds; the team (line 65 points to emblemvault.io, a lead only).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
