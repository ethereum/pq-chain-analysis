---
id: fomoensresolver-80b18eec-rotate-signer-before-migrating
format: 2
title: dotfomo.eth resolver stops if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a listed key's account moves to real code; the owner can list a replacement
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80b18eec2e725980e029c20c21ca0f52ff081bec'
  name: FomoEnsResolver
  code: verified
  code_url: https://etherscan.io/address/0x80b18eec2e725980e029c20c21ca0f52ff081bec#code
  copies: 2
  family: 805c3b540bb6a7237da3ee6397bb4b2f
  upgradeable: 'no'
  admin: '0x974f63a188bd8a1760038e2de7d3a568faed8898'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner enable a replacement key with setSigners before a listed key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x80b18eec2e725980e029c20c21ca0f52ff081bec'
  file: src/FomoEnsResolver.sol
  line: 62
  has: address signer = ECDSA.recover(
  says: the answer's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: trust
  source: '0x80b18eec2e725980e029c20c21ca0f52ff081bec'
  file: src/FomoEnsResolver.sol
  line: 63
  has: if (!signers[signer]) revert UntrustedSigner(signer);
  says: the recovered address must be on the signer list, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x80b18eec2e725980e029c20c21ca0f52ff081bec'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - what
- id: setter
  source: '0x80b18eec2e725980e029c20c21ca0f52ff081bec'
  file: src/FomoEnsResolver.sol
  lines:
  - 41
  - 44
  has: function setSigners(address[] calldata list, bool allowed) external onlyOwner {
  says: the owner sets or clears any address on the signer list
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x80b18eec2e725980e029c20c21ca0f52ff081bec'
  fn: owner()(address)
  is: '0x974f63a188bd8a1760038e2de7d3a568faed8898'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x974f63a188bd8a1760038e2de7d3a568faed8898'
  is: empty
  says: the owner's account has no code, so it can send the setSigners call
  for:
  - evidence-3
  - what
- id: ens
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x3a023bed9b185ef82ee81227298c2de4219357fc59a421ef07e7ebb331235655'
  is: '0x80b18eec2e725980e029c20c21ca0f52ff081bec'
  says: the ENS registry names this contract as the resolver of dotfomo.eth (that hash)
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: dotfomo.eth resolver stops if its signer''s account takes real code. This resolver for dotfomo.eth
    returns a name''s answer when a key on its signer list signs it with ECDSA. A listed key whose account moves
    to real code stops counting; an EIP-7702 delegation keeps working. The owner can list a replacement key with
    setSigners. Have the owner enable a replacement key with setSigners before a listed key''s account moves to
    real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter unsure, objections kept as the
    reader''s notes, none a failing part: key-state: could not enumerate listed signers.'
related: []
---

## What happens

This resolver for dotfomo.eth returns a name's answer when a key on its signer list signs it with ECDSA. A listed key whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The owner can list a replacement key with setSigners.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x80b18eec2e725980e029c20c21ca0f52ff081bec#code) recovers the signer with ECDSA and reverts unless that address is on the list.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e#readContract) names this contract as the resolver of dotfomo.eth.
- [setSigners](https://etherscan.io/address/0x80b18eec2e725980e029c20c21ca0f52ff081bec#code) lets the owner, an account with no code, add or remove listed keys.

## Reviewer notes

### Mechanism

resolve (FomoEnsResolver.sol, lines 52-55) always reverts with OffchainLookup; the wallet fetches a signed answer from the gateway and calls resolveWithProof (lines 59-65). That decodes (result, expires, signature), rejects an expired answer, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 148) and returns the result only if signers[signer] is true. There is one recover and no ERC-1271 branch, and one listed key is enough (no quorum). setSigners (lines 41-44) is onlyOwner and sets or clears any address. At the block the owner is an account with no code that has sent 7 transactions; it started an Ownable2Step transfer to pendingOwner 0xb2bd...3c4a in block 26270179 (the only call in 90 days), not yet accepted. That pending owner is also the ENS owner of dotfomo.eth.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: resolveWithProof (lines 59-65) has none.
- Ruled out: a direct path without a signature: resolve never returns an answer, so every answer needs a signature.
- Ruled out: recoveries in the dossier: the scanner saw none, and the only call in 90 days was the ownership transfer; answers are read by wallets through eth_call, which leaves no transaction.
- Ruled out: a rated fault: no fixed gas amount (the recover is library code in this contract) and nothing here fails under the change with nobody migrating.
- Ruled out: the other address with the same code: not read for this card; its own state is its own row.
- Ruled out: signers(owner) and signers(pendingOwner) are both false at the block, so those two accounts are not listed keys.

### Questions

- Which keys are on the signer list at the block? `signers` is a mapping with no way to list it; only the SignersSet events of this address (topic 0 of SignersSet(address[],bool)) show who was added or removed. Until that is read, it is not shown that any key is listed, or that its account is not already real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
