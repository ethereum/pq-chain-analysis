---
id: token-010db87c-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation stops, once a holder's account takes real code; direct delegate() keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x010db87cbf1444b9de89c3cf04297317fb484bfa'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x3e8c48b46c5752f40c6772520f03a4d8eda49706#code
  proxy_of: '0x3e8c48b46c5752f40c6772520f03a4d8eda49706'
  copies: 42
  family: 0aa773caf2c703976c3b2a1767a53d42
  upgradeable: 'yes'
  admin: '0x82f717106b7404c9f2b94b392ec1d9b4b7271b69'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate with a direct delegate() call, not a signature, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x3e8c48b46c5752f40c6772520f03a4d8eda49706'
  file: src/lib/token/ERC721Votes.sol
  line: 167
  has: address recoveredAddress = ecrecover(digest, _v, _r, _s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3e8c48b46c5752f40c6772520f03a4d8eda49706'
  file: src/lib/token/ERC721Votes.sol
  line: 170
  has: if (recoveredAddress == address(0) || recoveredAddress != _from) revert INVALID_SIGNATURE();
  says: the recovered address must equal the delegating holder
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3e8c48b46c5752f40c6772520f03a4d8eda49706'
  file: src/lib/token/ERC721Votes.sol
  lines:
  - 133
  - 135
  has: _delegate(msg.sender, _to);
  says: delegate() lets the holder delegate its own votes by a direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-direct
  selector: '0x3e8c48b46c5752f40c6772520f03a4d8eda49706'
  fn: delegate(address)
  says: the running implementation has delegate(address)
  for:
  - evidence-2
- id: votes
  source: '0x3e8c48b46c5752f40c6772520f03a4d8eda49706'
  file: src/lib/token/ERC721Votes.sol
  line: 192
  has: _moveDelegateVotes(prevDelegate, _to, balanceOf(_from));
  says: delegation moves the holder's own voting weight
  for:
  - whose
- id: name
  call: '0x010db87cbf1444b9de89c3cf04297317fb484bfa'
  fn: name()(string)
  is: Happy Friday
  says: the token is initialized and named Happy Friday
  for:
  - what
- id: supply
  call: '0x010db87cbf1444b9de89c3cf04297317fb484bfa'
  fn: totalSupply()(uint256)
  is: '36'
  says: 36 tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-010db87c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Happy Friday Nouns Builder DAO token, an initialized EIP-1967 proxy (implementation 0x3e8c48b4) with
    36 tokens: delegateBySig checks the signature with ecrecover only (lines 167-170), and a holder can delegate
    directly with delegate() (lines 133-135). A holder whose account takes real code loses only the signed path:
    PQ-19, INFORMATIONAL. The recipe passed it as an idle copy; the address is in use itself (its own supply and
    state). Refuter agreed on every part. Project left empty: the source names no team. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover and requires the holder (ERC721Votes.sol:167-170); delegate() is the direct twin (selector present); proxy initialized as Happy Friday with 36 tokens"
  claims: "c07d341710301328eaeabba320aca27c474c906894df27f35aa71ef47c742757"
related: []
---

## What happens

This Happy Friday DAO token (36 tokens) lets a holder delegate its votes by a signature anyone submits, or by calling delegate() itself. The signature is checked with ECDSA only, so a holder whose account takes real code loses the signed path; the direct call and an EIP-7702 delegation keep working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x3e8c48b46c5752f40c6772520f03a4d8eda49706#code) recovers the signer with ecrecover and requires it to equal the delegating holder.
- [delegate](https://etherscan.io/address/0x3e8c48b46c5752f40c6772520f03a4d8eda49706#code) lets the holder move its own votes by a direct call, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to the Token implementation 0x3e8c48b4. delegateBySig (ERC721Votes.sol, lines 144-174) builds the EIP-712 Delegation digest with the holder's nonce, recovers it with ecrecover (line 167) and reverts unless the recovered address is nonzero and equals _from (line 170); it then calls _delegate(_from, _to), which moves balanceOf(_from) votes to the new delegate (line 192). delegate(address) (lines 133-135) does the same for msg.sender with no signature. Under EIP-8151 a holder whose account has real code no longer recovers, so only the signed path stops; nothing is locked. The token is initialized and in use: name Happy Friday, totalSupply 36, owner the DAO treasury 0x82f71710 (auction().treasury()).

### Checks

- Header facts: this address alone, at block 26,438,999; 42 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature, and ecrecover appears only at ERC721Votes.sol line 167.
- Ruled out: an unused implementation: the address is an initialized proxy with name Happy Friday and totalSupply 36 at the block.
- Ruled out: a breakage with nobody migrating: ecrecover is called through Solidity's builtin, which forwards all gas, and the dossier lists no replay of this code.
- Ruled out: the 41 other addresses running the same implementation are not judged here; each in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
