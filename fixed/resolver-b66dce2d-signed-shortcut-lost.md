---
id: resolver-b66dce2d-signed-shortcut-lost
format: 2
title: Domain owners whose accounts take real code lose signed record updates
status: confirmed
severity: INFORMATIONAL
justification: An owner loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  name: Resolver
  code: verified
  code_url: https://etherscan.io/address/0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell domain owners that signed updates stop once their account takes real code; direct set and reconfigure
  calls keep working.
evidence_level: source
checks:
- id: recover
  source: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  file: browser/Resolver.sol
  line: 1190
  has: address signer = keccak256(abi.encodePacked(hash, address(this), nonce)).toEthSignedMessageHash().recover(signature);
  says: _validate recovers the signer of each signed call with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  file: browser/Resolver.sol
  lines:
  - 1191
  - 1198
  has: _registry.isApprovedOrOwner(
  says: the recovered signer must be approved or owner of the domain in the registry
  for:
  - evidence-1
  - justification
  - what
- id: setfor
  source: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  file: browser/Resolver.sol
  line: 1458
  has: function setFor(
  says: setFor is the signed way to set a record
  for:
  - what
- id: setfor-validate
  source: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  file: browser/Resolver.sol
  line: 1464
  has: _validate(keccak256(abi.encodeWithSelector(this.set.selector, key, value, tokenId)), tokenId, signature);
  says: setFor checks the signature of a set call, then sets the record
  for:
  - what
- id: set-direct
  source: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  file: browser/Resolver.sol
  line: 1447
  has: function set(string calldata key, string calldata value, uint256 tokenId) external whenApprovedOrOwner(tokenId)
  says: set is the direct call for the same act and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reconfigure-direct
  source: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  file: browser/Resolver.sol
  line: 1515
  has: function reconfigure(string[] memory keys, string[] memory values, uint256 tokenId) public whenApprovedOrOwner(tokenId)
  says: reconfigure is the direct call beside reconfigureFor
  for:
  - action
- id: mod
  source: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  file: browser/Resolver.sol
  line: 1356
  has: require(_registry.isApprovedOrOwner(msg.sender, tokenId), "SENDER_IS_NOT_APPROVED_OR_OWNER");
  says: direct calls ask the registry about the caller, with no signature
  for:
  - what
- id: no-1271
  selector: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the resolver has no ERC-1271 call to the signer
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the resolver has no legacy ERC-1271 call either
  for:
  - what
- id: registry
  call: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  fn: registry()(address)
  is: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  says: the registry this resolver asks
  for:
  - what
- id: registry-name
  call: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  fn: name()(string)
  is: .crypto
  says: the registry is the .crypto registry
  for:
  - what
- id: tx
  tx: '0xe18089123232e256540fdaceb666911b00e46d3d0a328464626ef0d7f5dfe501'
  to: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  ok: true
  says: a direct call (selector of set) to this resolver succeeded
  for:
  - action
  - evidence-2
- id: resolver-of
  call: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  fn: resolverOf(uint256)(address)
  args:
  - '0x8293da7016e18b33bab74361031f1c48d0d4c95913be60c57b0503f8adfbb99f'
  is: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  says: the domain set in that transaction resolves through this contract
  for:
  - evidence-2
- id: owner-of
  call: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  fn: ownerOf(uint256)(address)
  args:
  - '0x8293da7016e18b33bab74361031f1c48d0d4c95913be60c57b0503f8adfbb99f'
  is: '0x539561f61b5f6750f551aa3f7ff7e29aedbdca1d'
  says: that domain is owned by the account that sent the transaction
  for:
  - evidence-2
- id: direct-owner
  call: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  fn: isApprovedOrOwner(address,uint256)(bool)
  args:
  - '0x539561f61b5f6750f551aa3f7ff7e29aedbdca1d'
  - '0x8293da7016e18b33bab74361031f1c48d0d4c95913be60c57b0503f8adfbb99f'
  is: true
  says: the registry accepts that owner for direct calls
  for:
  - evidence-2
- id: owner-eoa
  code: '0x539561f61b5f6750f551aa3f7ff7e29aedbdca1d'
  is: empty
  says: that domain owner is a plain account today
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b66dce2d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Domain owners whose accounts take real code lose signed record updates. This resolver lets a .crypto
    domain''s owner change its records by a relayed ECDSA signature, or by calling the resolver directly. An owner
    whose account takes real code can no longer use the signed way; an EIP-7702 delegation keeps working. Tell domain
    owners that signed updates stop once their account takes real code; direct set and reconfigure INFORMATIONAL
    PQ-19 (confirmed), moved from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

This resolver lets a .crypto domain's owner change its records by a relayed ECDSA signature, or by calling the resolver directly. An owner whose account takes real code can no longer use the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [_validate](https://etherscan.io/address/0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842#code) recovers the signer with ECDSA and asks the registry if it may act for the domain.
- [A direct set call](https://etherscan.io/tx/0xe18089123232e256540fdaceb666911b00e46d3d0a328464626ef0d7f5dfe501) by a domain's owner, with no signature, succeeded here in 2026.

## Reviewer notes

### Mechanism

setFor, setManyFor, reconfigureFor and resetFor each call _validate (lines 1187-1201), which hashes the call with this address and a per-domain nonce, recovers the signer with ECDSA (line 1190) and requires the registry's isApprovedOrOwner(signer, tokenId) to be true. There is no ERC-1271 path, so a signer with real code cannot be asked. The same acts are open by direct call to set, setMany, reconfigure and reset, which require the registry's isApprovedOrOwner(msg.sender, tokenId) (line 1356). Under EIP-8151 the recovery returns no address for an owner whose account has real code, so the signed functions refuse it; the direct calls still accept it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and _validate only recovers.
- Ruled out: a stored key (PQ-17): nothing is stored to rotate; the recovered address is compared with the domain's owner or approved operator in the registry. The old row copied another contract's note about a pool permission manager, which does not apply here.
- Ruled out: a signature held by another party and checked later (PQ-15): _validate checks and uses the signature in the same call.
- Ruled out: a fixed gas amount (PQ-14) or a sender gas limit (PQ-18): the recovery is a plain ECDSA.recover; no gas figure is set in the source.
- Ruled out: another copy: the study lists one address for this code, and this card is about it alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
