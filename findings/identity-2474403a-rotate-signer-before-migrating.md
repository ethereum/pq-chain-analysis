---
id: identity-2474403a-rotate-signer-before-migrating
format: 2
title: Identity claim signers stop counting once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Its claims stop verifying once a signing key's account takes real code; its managers can add a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2474403a9644b8bc88e860a1c9143c85fa6f3393'
  name: Identity
  code: verified
  code_url: https://etherscan.io/address/0x2474403a9644b8bc88e860a1c9143c85fa6f3393#code
  copies: 73
  family: 9cbe8b6f54ece20443dd8873e55b5929
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Add a claim key held by an ordinary account with addKey before a key that signs this identity's claims moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2474403a9644b8bc88e860a1c9143c85fa6f3393'
  file: lib/solidity/contracts/Identity.sol
  line: 563
  has: address recoveredAddress = ecrecover(dataHash, va, ra, sa);
  says: the claim signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: accept
  source: '0x2474403a9644b8bc88e860a1c9143c85fa6f3393'
  file: lib/solidity/contracts/Identity.sol
  has: if (keyHasPurpose(hashedAddr, 3)) {
  says: isClaimValid accepts the claim when the recovered address's key has the claim purpose
  line: 524
  for:
  - evidence-1
  - justification
  - what
- id: mgmt
  source: '0x2474403a9644b8bc88e860a1c9143c85fa6f3393'
  file: lib/solidity/contracts/Identity.sol
  line: 489
  has: if (purpose == 1 || purpose == _purpose) return true;
  says: a management key also counts for any purpose, the claim purpose included
  for:
  - evidence-1
  - justification
  - what
- id: addkey
  source: '0x2474403a9644b8bc88e860a1c9143c85fa6f3393'
  file: lib/solidity/contracts/Identity.sol
  lines:
  - 181
  - 186
  has: function addKey(bytes32 _key, uint256 _purpose, uint256 _type) public delegatedOnly onlyManager
  says: a manager adds a key with any purpose
  for:
  - action
  - justification
  - what
- id: removekey
  source: '0x2474403a9644b8bc88e860a1c9143c85fa6f3393'
  file: lib/solidity/contracts/Identity.sol
  lines:
  - 275
  - 280
  has: function removeKey(bytes32 _key, uint256 _purpose) public delegatedOnly onlyManager
  says: a manager removes a key's purpose
  for:
  - what
- id: onlymanager
  source: '0x2474403a9644b8bc88e860a1c9143c85fa6f3393'
  file: lib/solidity/contracts/Identity.sol
  lines:
  - 28
  - 30
  has: require(msg.sender == address(this) || keyHasPurpose(keccak256(abi.encode(msg.sender)), 1)
  says: managers are recognised by the calling address, not by a signature
  for:
  - action
  - justification
  - what
- id: live
  storage: '0x2474403a9644b8bc88e860a1c9143c85fa6f3393'
  slot: 6
  is: '0x0000000000000000000000000000000000000000000000000000000000000101'
  says: the identity is initialized and accepts calls (not a library copy)
  for:
  - notes
- id: keys1
  call: '0x2474403a9644b8bc88e860a1c9143c85fa6f3393'
  fn: getKeysByPurpose(uint256)(bytes32[])
  args:
  - 1
  is:
  - '0x2cf1418f04d0e9a3e15f82e1912127a436eb07a9f5375aa7260ca2f1afde74a2'
  - '0x6b3ff8425739faa57e8422a9b791b44d4113572c754b128806209d2273154b78'
  - '0x2bbbf647eca5ed1b4a79ee0f8397fd88b0c2c18fcbc88d4721a99feeb1edca0e'
  says: three management keys are set
  for:
  - evidence-2
- id: keys3
  call: '0x2474403a9644b8bc88e860a1c9143c85fa6f3393'
  fn: getKeysByPurpose(uint256)(bytes32[])
  args:
  - 3
  is: []
  says: no key holds only the claim purpose
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2474403a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ONCHAINID Identity (deployed directly, initialized): isClaimValid accepts claim or management
    keys only by ecrecover, no ERC-1271; managers act by msg.sender, and a manager without code can addKey/removeKey,
    so a signing key can be replaced. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isClaimValid recovers with raw ecrecover (Identity.sol:563) and checks keyHasPurpose(...,3) (524, 489); onlyManager addKey/removeKey work by msg.sender; keys and slot 6 match on node"
  claims: "b9f2aca53d1588b7b595df47cd3968229813dc4d9d2cb7ecd91fd3cf925772d0"
related: []
---

## What happens

This identity's isClaimValid accepts a signed claim when the recovered signer holds a claim or management key here. A key whose account takes real code no longer recovers, so its claims fail; an EIP-7702 delegation keeps working. Managers still act by direct call and can add or remove keys.

## Evidence

- [isClaimValid](https://etherscan.io/address/0x2474403a9644b8bc88e860a1c9143c85fa6f3393#code) recovers the signer with ecrecover and accepts it if that address holds a claim or management key.
- The [identity](https://etherscan.io/address/0x2474403a9644b8bc88e860a1c9143c85fa6f3393#readContract) has three management keys and no claim key.

## Reviewer notes

### Mechanism

isClaimValid (Identity.sol lines 505-529) hashes the identity, topic and data with the eth_sign prefix, recovers the signer with getRecoveredAddress (raw ecrecover, line 563) and returns true when keyHasPurpose(keccak256(abi.encode(recovered)), 3) holds; keyHasPurpose (lines 477-493) also returns true for a management key (purpose 1). Under EIP-8151 an account with real code recovers nothing, so claims signed by such a key fail. addKey (lines 181-210) and removeKey (lines 275-321) are onlyManager, which checks msg.sender's own management key (lines 28-31), so managers keep control by direct calls after moving and can install a new claim key. The address is a direct deployment, initialized and interactable (slot 6 = 0x0101), with three management keys and no claim key at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 73 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: getRecoveredAddress and isClaimValid have none (lines 505-566).
- Ruled out: unused implementation: slot 6 holds _initialized and _canInteract both set (0x0101), and the identity holds three management keys, so it is a live identity, not a library copy.
- Ruled out: a rated rechecked signature: the identity's managers can already invalidate every claim a key signed by removing that key, without migrating, so moving adds nothing others could not lose anyway.
- Ruled out: nothing breaks with nobody migrating: the recovery forwards all gas (Solidity ecrecover) and no replay is listed for this code.
- Ruled out: who relies on this identity's signed claims: no check shows another contract treating it as a claim issuer; the claim it holds was issued by another address (0x8dc6ae3ec023cd9a998c0522cd4f77842d85f145), which is not affected by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
