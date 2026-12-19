---
id: roamcouch-1ffb8490-fixed-signer
format: 2
title: Roamcouch Graffiti Kimono mints stop if the verification key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key moves to real code; the key is a constant nobody can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ffb8490828512e8a3e6c2e62e4882e8440b558d'
  name: Roamcouch
  project: genetic-chain
  code: verified
  code_url: https://etherscan.io/address/0x1ffb8490828512e8a3e6c2e62e4882e8440b558d#code
  copies: 1
  admin: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the verification key free of real code while kimonos remain, or move mints to a new contract.
evidence_level: source
checks:
- id: const
  source: '0x1ffb8490828512e8a3e6c2e62e4882e8440b558d'
  file: contracts/GeneticChain721.sol
  line: 41
  has: address constant private _signer = 0xA1A02a3A32B31C065FFf50d8ac7770B6e0CbB343;
  says: the signer is a constant
  for:
  - action
  - justification
  - what
- id: recover
  source: '0x1ffb8490828512e8a3e6c2e62e4882e8440b558d'
  file: contracts/GeneticChain721.sol
  line: 121
  has: return msgHash.recover(signature) == signer;
  says: ECDSA recovery compared with the signer
  for:
  - evidence-1
  - justification
  - what
- id: gates
  source: '0x1ffb8490828512e8a3e6c2e62e4882e8440b558d'
  file: contracts/GeneticChain721.sol
  lines:
  - 138
  - 140
  has: require(validateSigner(msgHash, signature, _signer), "invalid sig");
  says: token id checks then signature check
  for:
  - evidence-1
- id: onlymint
  source: '0x1ffb8490828512e8a3e6c2e62e4882e8440b558d'
  file: contracts/GeneticChain721.sol
  line: 148
  has: _safeMint(msg.sender, tokenId);
  says: the one mint call sits in secureMint
  for:
  - what
- id: supply
  call: '0x1ffb8490828512e8a3e6c2e62e4882e8440b558d'
  fn: totalSupply()(uint256)
  is: '41'
  says: 41 minted
  for:
  - action
  - what
- id: max
  call: '0x1ffb8490828512e8a3e6c2e62e4882e8440b558d'
  fn: maxSupply()(uint256)
  is: '115'
  says: 115 maximum
  for:
  - what
- id: signercode
  code: '0xa1a02a3a32b31c065fff50d8ac7770b6e0cbb343'
  is: empty
  says: the signer has no code today
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-1ffb8490, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RoamCouch (GeneticChain project #16, from the source and baseTokenURI): minting needs a signer
    fixed in the code (no code today); 41 of 115 minted, so 74 can never be minted if that account takes code: a
    migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
related: []
---

## What happens

Each kimono is minted only through secureMint, which needs a signature from a verification key fixed in the code. 41 of 115 are minted; if that key's account takes real code, nobody can mint the rest.

## Evidence

- [secureMint](https://etherscan.io/address/0x1ffb8490828512e8a3e6c2e62e4882e8440b558d#code) checks the token id, then requires the recovered address to equal the constant signer.

## Reviewer notes

### Mechanism

secureMint (GeneticChain721.sol, lines 131-149) hashes this contract, msg.sender, tokenId and redeemCode, requires the token unminted and 1 <= tokenId <= 115, then requires ECDSA.recover(hash, signature) == _signer, a constant (line 41). No setter exists and no other function mints; owner functions only set metadata URIs. The signer has no code and nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the signer: validateSigner only compares the ECDSA recovery (line 121).
- Ruled out: an owner mint: Roamcouch.sol has only URI setters.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
