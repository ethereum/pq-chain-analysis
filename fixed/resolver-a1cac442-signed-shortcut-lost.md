---
id: resolver-a1cac442-signed-shortcut-lost
format: 2
title: Domain owners whose accounts take real code lose signed record updates
status: confirmed
severity: INFORMATIONAL
justification: Owners whose accounts take real code lose only the signed shortcut; they still update records by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  name: Resolver
  project: unstoppable-domains
  code: verified
  code_url: https://etherscan.io/address/0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d#code
  copies: 2
  family: bf212c56e0f88861219e6615e4e853fa
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell domain owners to update records by direct call once their accounts take real code; an EIP-7702 delegation
  keeps signing.
evidence_level: source
checks:
- id: setfor
  source: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  file: Resolver.sol
  lines:
  - 1509
  - 1517
  has: _validate(keccak256(abi.encodeWithSelector(this.set.selector, key, value, tokenId)), tokenId, signature);
  says: setFor writes a record after _validate accepts the signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  file: Resolver.sol
  line: 1270
  has: address signer = keccak256(abi.encodePacked(hash, address(this), nonce)).toEthSignedMessageHash().recover(signature);
  says: _validate recovers the signer of the call's hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  file: Resolver.sol
  lines:
  - 1271
  - 1277
  has: _registry.isApprovedOrOwner(
  says: the recovered signer must be the domain's owner or approved in the registry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  file: Resolver.sol
  line: 1216
  has: return ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never calls the final ERC-1271 function
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never calls the legacy ERC-1271 function
  for:
  - evidence-1
  - what
- id: set
  source: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  file: Resolver.sol
  lines:
  - 1497
  - 1500
  has: require(_registry.isApprovedOrOwner(msg.sender, tokenId));
  says: set writes a record when the caller is the domain's owner or approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setmany
  source: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  file: Resolver.sol
  lines:
  - 1535
  - 1542
  has: require(_registry.isApprovedOrOwner(msg.sender, tokenId));
  says: setMany writes several records when the caller is the domain's owner or approved
  for:
  - evidence-2
- id: direct
  call: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  data: '0x47c81699000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0af71e24fc7c0066d6cc8a1d4138aea2becfdd0bb9e8f68deddbb86a1394f01550000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017900000000000000000000000000000000000000000000000000000000000000'
  from: '0x7398568970ccaf251cb5692bdf3a240211784f6e'
  is: 0x
  says: the domain's owner can call set directly at the block
  for:
  - evidence-2
  - what
- id: direct-code
  call: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  data: '0x47c81699000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0af71e24fc7c0066d6cc8a1d4138aea2becfdd0bb9e8f68deddbb86a1394f01550000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017900000000000000000000000000000000000000000000000000000000000000'
  from: '0x7398568970ccaf251cb5692bdf3a240211784f6e'
  override:
    '0x7398568970ccaf251cb5692bdf3a240211784f6e':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 0x
  says: with real code placed at the owner's address, its direct set call still succeeds
  for:
  - action
  - justification
  - what
- id: stranger
  call: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  data: '0x47c81699000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0af71e24fc7c0066d6cc8a1d4138aea2becfdd0bb9e8f68deddbb86a1394f01550000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017900000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: any other caller is refused
  for:
  - evidence-2
- id: registry
  call: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  fn: registry()(address)
  is: '0xD1E5b0FF1287aA9f9A268759062E4Ab08b9Dacbe'
  says: the resolver reads the registry at 0xd1e5
  for:
  - what
- id: resolver-of
  call: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  fn: resolverOf(uint256)(address)
  args:
  - '79355964165937877356185166474463227952673545481826123165086958057882045579605'
  is: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  says: a domain of the registry points to this resolver at the block
  for:
  - what
- id: signed-tx
  tx: '0x643be19e83add67c20f302b0f96d8f2bbc8c7b7a715d16657ce6a89b079b215b'
  to: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  ok: true
  says: a setManyFor call to this resolver succeeded
  for:
  - evidence-3
- id: team
  ref: https://github.com/unstoppabledomains/resolution/blob/8f9fb66c8c33d541b44f4dbff8033e65654fb34f/src/config/uns-config.json#L66-L71
  says: Unstoppable Domains' own config lists this address as a legacy Resolver beside the .crypto registry 0xd1e5
  for:
  - project
  - what
- id: bal-1
  call: '0x426ca1ea2406c07d75db9585f22781c096e3d0e0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  is: '3200000000000'
  says: a token reports a balance for this address
  for:
  - notes
- id: bal-2
  call: '0xc92e74b131d7b1d46e60e07f3fae5d8877dd03f0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  is: '3200000000000'
  says: a token reports a balance for this address
  for:
  - notes
- id: bal-3
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  is: '130700000'
  says: a token reports a balance for this address
  for:
  - notes
- id: bal-4
  call: '0x9cb151054ab13fa715f170c731a9705236e0a537'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  is: '1'
  says: an NFT contract reports one token held by this address
  for:
  - notes
- id: len65
  source: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  file: Resolver.sol
  lines:
  - 1180
  - 1182
  has: if (signature.length != 65) {
  says: a signature not 65 bytes long recovers the zero address
  for:
  - notes
- id: nonce
  source: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  file: Resolver.sol
  lines:
  - 1267
  - 1280
  has: _nonces[tokenId] += 1;
  says: _validate uses and then increases the domain's nonce, with no other guard
  for:
  - notes
- id: presetfor
  source: '0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d'
  file: Resolver.sol
  lines:
  - 1452
  - 1470
  has: function resetFor(uint256 tokenId, bytes calldata signature) external {
  says: setPreset and reset have signed twins setPresetFor and resetFor that call _validate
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
- who: r-a1cac442, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-19: legacy Unstoppable Domains resolver; each signed record write has a direct counterpart the
    owner keeps after migrating; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setFor/setManyFor recover via ecrecover with no 1271 branch (Resolver.sol:1270,1216); set works from owner with code (direct-code); no guard on _validate, path live"
  claims: "7dbe0c72b173bc341402a8e5aaa9e97b64bc720bf774fa9239f44e6837cbcd7b"
related: []
---

## What happens

This legacy Unstoppable Domains resolver keeps text records of .crypto domains, and a domain still points to it. Its live signed calls take only an ECDSA signature of the domain's owner or approved account; one whose account takes real code loses them, while direct calls still work.

## Evidence

- [setFor](https://etherscan.io/address/0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d#code) recovers the signer with ECDSA and requires the registry to call it the domain's owner or approved; there is no ERC-1271 branch.
- [set and setMany](https://etherscan.io/address/0xa1cac442be6673c49f8e74ffc7c4fd746f3cbd0d#code) let the owner or an approved account write the same records directly.
- [A signed setManyFor call](https://etherscan.io/tx/0x643be19e83add67c20f302b0f96d8f2bbc8c7b7a715d16657ce6a89b079b215b) succeeded at this resolver.

## Reviewer notes

### Mechanism

setFor, setManyFor, setPresetFor and resetFor call _validate, which hashes the call with this address and the domain's nonce, recovers the signer with ECDSA (ecrecover; a signature not 65 bytes long recovers nothing) and requires the .crypto registry's isApprovedOrOwner(signer, tokenId); the nonce then increases. No pause, flag or window guards these functions, so the path is live. set, setMany, setPreset and reset do the same writes when msg.sender is the owner or approved. The resolver reads the .crypto registry, and a domain of that registry still has this resolver at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in this code, and _validate has no code-size branch (lines 1267-1280).
- Ruled out: a lost act: a call of set from the domain's owner with real code placed at its address succeeds at the block, so the direct path stays open after migrating.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call in Solidity, which forwards the gas it needs.
- Ruled out: four token contracts report a nonzero balance for this address (bal-1 to bal-4); the card states no holdings and no exit path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
