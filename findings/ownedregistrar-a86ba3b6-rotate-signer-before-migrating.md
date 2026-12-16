---
id: ownedregistrar-a86ba3b6-rotate-signer-before-migrating
format: 2
title: Registrar keys must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a registrar's account takes real code; the authoriser can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  name: OwnedRegistrar
  code: verified
  code_url: https://etherscan.io/address/0xa86ba3b6d83139a49b649c05dbb69e0726db69cf#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Unset each registrar key and register a new one with setRegistrar before that account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  file: OwnedRegistrar.sol
  line: 265
  has: address registrar = ecrecover(sighash, v, r, s);
  says: the registrar signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  file: OwnedRegistrar.sol
  line: 266
  has: require(registrars[registrarId][registrar]);
  says: the recovered registrar must be a stored registrar for that id
  for:
  - evidence-1
  - justification
  - what
- id: only-transactor
  source: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  file: OwnedRegistrar.sol
  line: 259
  has: public onlyRole("transactor")
  says: associateWithSig requires the caller to hold the transactor role
  for:
  - evidence-1
  - what
- id: sets
  source: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  file: OwnedRegistrar.sol
  lines:
  - 268
  - 274
  has: ens.setSubnodeOwner(node, label, address(this));
  says: the contract sets the subnode owner and owner in ENS
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  file: OwnedRegistrar.sol
  lines:
  - 249
  - 257
  has: function setRegistrar(uint id, address registrar) public onlyRole("authoriser")
  says: setRegistrar writes a registrar key and is callable by the authoriser
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unset
  source: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  file: OwnedRegistrar.sol
  line: 254
  has: function unsetRegistrar(uint id, address registrar) public onlyRole("authoriser")
  says: unsetRegistrar clears a registrar key and is callable by the authoriser
  for:
  - evidence-2
  - what
- id: multicall
  source: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  file: OwnedRegistrar.sol
  line: 281
  has: require(address(this).delegatecall(calls[i]));
  says: multicall delegatecalls this contract with the caller's msg.sender
  for:
  - notes
- id: authoriser-role
  call: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  fn: hasRole(address,string)(bool)
  args:
  - '0x765b1171c917d842b7536de3155d709f3428c981'
  - authoriser
  is: true
  says: the authoriser account holds the authoriser role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authoriser-code
  code: '0x765b1171c917d842b7536de3155d709f3428c981'
  is: empty
  says: the authoriser account has no code at the block
  for:
  - notes
- id: transactor-role
  call: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  fn: hasRole(address,string)(bool)
  args:
  - '0x48a25f46ae53a3c35c941daad91f22d0b57a83e5'
  - transactor
  is: true
  says: the transactor account holds the transactor role at the block
  for:
  - evidence-3
- id: transactor-code
  code: '0x48a25f46ae53a3c35c941daad91f22d0b57a83e5'
  is: empty
  says: the transactor account has no code at the block
  for:
  - notes
- id: registrar-set
  call: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  fn: registrars(uint256,address)(bool)
  args:
  - 9999
  - '0x2693d5df1854bd01524f0c0e7b559124e6aa72b5'
  is: true
  says: registrar 0x2693...72b5 is set for id 9999 at the block
  for:
  - evidence-3
- id: registrar-code
  code: '0x2693d5df1854bd01524f0c0e7b559124e6aa72b5'
  is: empty
  says: the stored registrar account has no code at the block
  for:
  - notes
- id: registrar-nonce
  nonce: '0x2693d5df1854bd01524f0c0e7b559124e6aa72b5'
  is: 0
  says: the stored registrar account has never sent a transaction
  for:
  - notes
- id: zero-registrar
  call: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  fn: registrars(uint256,address)(bool)
  args:
  - 9999
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address zero is not a registered registrar for id 9999
  for:
  - what
- id: ens
  call: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  fn: ens()(address)
  is: '0x314159265dd8dbb310642f98f50c066173c1259b'
  says: the contract uses the ENS registry at 0x3141...259b
  for:
  - evidence-3
- id: ens-node
  call: '0x314159265dd8dbb310642f98f50c066173c1259b'
  fn: owner(bytes32)(address)
  args:
  - '0xb6168d4e6a16769316251939e18834097d5b028bd14398823528e541ac0caa3a'
  is: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  says: the contract owns the luxe node in the ENS registry at the block
  for:
  - evidence-3
- id: no1271a
  selector: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime bytecode
  for:
  - notes
- id: no1271b
  selector: '0xa86ba3b6d83139a49b649c05dbb69e0726db69cf'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime bytecode
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a86ba3b6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): OwnedRegistrar acts on an ENS-style registrar
    signature from the stored registrar key, which the live authoriser EOA can replace with setRegistrar/unsetRegistrar.
    At block 26,438,999 the registrar 0x2693d5df... is set for id 9999 and has no code (nonce 0), zero is not registered,
    and the contract owns the luxe node on its ENS registry; no ERC-1271 path. A signer account taking real code
    stops recovering until replaced, a 7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: associateWithSig recovers ecrecover and requires a stored registrar replaceable by authoriser-only setRegistrar/unsetRegistrar; transactor and registrar set, contract owns luxe node; no ERC-1271."
  claims: "bec8ebad83afeab3da62962a5762a000224f7c304d245879d1437dbec3417abb"
related: []
---

## What happens

This ENS registrar sets subdomain owners from a transactor's call with a stored registrar's signature. The authoriser can remove a registrar key and set another. A registrar account that takes real code is refused until its key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- [associateWithSig](https://etherscan.io/address/0xa86ba3b6d83139a49b649c05dbb69e0726db69cf#code) recovers the signer with ecrecover and requires a stored registrar (lines 259-277).
- [setRegistrar and unsetRegistrar](https://etherscan.io/address/0xa86ba3b6d83139a49b649c05dbb69e0726db69cf#code) are callable by the authoriser (lines 249-257).
- At block 26,438,999 the [transactor](https://etherscan.io/address/0x48a25f46ae53a3c35c941daad91f22d0b57a83e5) holds its role, registrar id 9999 is set, and the contract owns the luxe node, so the path is live.

## Reviewer notes

### Mechanism

associateWithSig is gated by onlyRole("transactor") (OwnedRegistrar.sol line 259). It builds subnode = keccak256(abi.encode(node, label)), requires nonce == nonces[subnode] and increments it, hashes abi.encode(subnode, owner, nonce), recovers registrar = ecrecover(sighash, v, r, s), and requires registrars[registrarId][registrar] (lines 260-266). It then sets the subnode owner and resolver in ENS and the subnode owner to owner (lines 268-274). setRegistrar and unsetRegistrar write registrars[id][registrar] and are onlyRole("authoriser") (lines 249-257). At block 26,438,999 the transactor 0x48a25f46ae53a3c35c941daad91f22d0b57a83e5 has no code and nonce 4,871, the authoriser 0x765b1171c917d842b7536de3155d709f3428c981 has no code and nonce 22, registrars(9999, 0x2693d5df1854bd01524f0c0e7b559124e6aa72b5) is true, and ENS owner of namehash('luxe') is this contract, so the path is live. Under EIP-8151 ecrecover returns empty for a registrar with real code, so registrars[registrarId][0] is checked; it is false, so the call reverts until the authoriser registers a replacement key. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: associateWithSig uses ecrecover directly (lines 264-266), and both ERC-1271 selectors (0x1626ba7e and 0x20c13b0b) are absent from the runtime bytecode.
- Ruled out: Closed or dormant: at block 26,438,999 the transactor role is held by 0x48a25f46ae53a3c35c941daad91f22d0b57a83e5 (no code, nonce 4,871), the authoriser role by 0x765b1171c917d842b7536de3155d709f3428c981 (no code, nonce 22), registrars(9999, 0x2693d5df1854bd01524f0c0e7b559124e6aa72b5) is true, and the contract owns the luxe node in ENS, so the path is live.
- Ruled out: Failed recovery: a zero recovered address is not accepted, since registrars(id, 0) is false for ids 9999, 455, 113 and 49.
- Ruled out: Direct alternative: the registrar cannot bypass the signature path, because associateWithSig is gated by onlyRole("transactor") (line 259); multicall delegatecalls this contract and keeps msg.sender (line 281).
- Ruled out: Registrar set: four RegistrarAdded entries appear in 2018 logs (ids 9999, 455, 113 and 49); the id 9999 entry 0x2693d5df1854bd01524f0c0e7b559124e6aa72b5 is true at the block and its address has no code and nonce 0. Logs after 2018 were not scanned, so the card claims only the entries checked.
- Ruled out: No replay in the dossier for this family; evidence level is source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
