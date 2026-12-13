---
id: flooptoken-2bbd1d5c-signed-shortcut-lost
format: 2
title: FLOOP holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for a holder that moves to real code; direct transfer and approve
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e'
  name: FloopToken
  code: verified
  code_url: https://etherscan.io/address/0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 187
impact: liveness
action: Approve and transfer by direct call once an account takes real code; its permits and signed transfers no
  longer work.
evidence_level: source
checks:
- id: permit
  source: '0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e'
  file: Floop/Floop.sol
  lines:
  - 219
  - 220
  has: require(recovered != address(0) && recovered == owner, "invalid signature");
  says: permit sets an allowance only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa
  source: '0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e'
  file: Floop/Floop.sol
  lines:
  - 249
  - 254
  has: require(recovered == from, "invalid signature");
  says: transferWithAuthorization moves from's tokens only when ecrecover returns from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rwa
  source: '0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e'
  file: Floop/Floop.sol
  lines:
  - 280
  - 285
  has: require(recovered == from, "invalid signature");
  says: receiveWithAuthorization moves from's tokens only when ecrecover returns from
  for:
  - evidence-1
  - what
- id: transfer
  source: '0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e'
  file: Floop/Floop.sol
  lines:
  - 134
  - 136
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e'
  file: Floop/Floop.sol
  lines:
  - 139
  - 141
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balances
  source: '0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e'
  file: Floop/Floop.sol
  lines:
  - 96
  - 100
  has: balances[msg.sender] = supply;
  says: the tokens are holders' balances, minted once to the deployer
  for:
  - whose
- id: no1271
  selector: '0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 selector, so no holder is asked through ERC-1271
  for:
  - what
- id: noproxy
  storage: '0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2bbd1d5c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FloopToken (verified, no owner, not a proxy): permit and the EIP-3009 transfers check ECDSA only,
    no ERC-1271; direct transfer and approve stay open. PQ-19, INFORMATIONAL (re-rated from LOW), confirmed. Refuter
    agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Floop.sol:219-220), transferWithAuthorization (249-250) and receiveWithAuthorization (280-281) need ecrecover == holder; transfer/approve (134-141) act for msg.sender"
  claims: "e0b4c9a6b16ad40057fb58e60123752037d3a2382a0ee4514ab055977e8ecc1f"
related: []
---

## What happens

The Floop token lets a holder approve by permit and move tokens by signed transfer authorizations, each checked with ECDSA only. A holder whose account takes real code loses these signed paths; transfer and approve by direct call keep working, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit and the signed transfers](https://etherscan.io/address/0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e#code) accept a signature only if ecrecover returns the holder's address.
- [transfer and approve](https://etherscan.io/address/0x2bbd1d5cd4263115ff1bd88e0912c54c5f92455e#code) act for the caller itself and take no signature.

## Reviewer notes

### Mechanism

permit (lines 212-222) recovers the EIP-712 digest with ecrecover and requires the result to equal owner before setting the allowance. transferWithAuthorization (230-255) and receiveWithAuthorization (260-286) require ecrecover to return from before moving from's tokens; cancelAuthorization (288-296) needs the same. Under EIP-8151 ecrecover returns nothing for an account with real code, so these four paths refuse that holder. transfer (134-137) and approve (139-142) act for msg.sender without a signature, so the holder keeps both acts by calling directly. The token has no owner, no pause and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source calls no isValidSignature and the runtime code holds no 0x1626ba7e selector.
- Ruled out: a proxy or unused implementation: the EIP-1967 implementation slot is empty and the dossier lists 187 calls in the 90 days to the block.
- Ruled out: a path closed for good: the token has no pause, owner or switch on these functions (lines 212-296).
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas to the precompile, and the dossier lists no replay of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
