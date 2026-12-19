---
id: contract-049a6f30-signed-shortcut-lost
format: 2
title: Wallet's owner or manager withdraws its AAVE directly, no signature needed
status: candidate
severity: INFORMATIONAL
justification: The signed ERC-1271 path stops, but the owner or manager already withdraws all tokens directly; nothing
  locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  code: bytecode
  code_url: https://etherscan.io/address/0x049a6f30a91cdad18473739a69f957175acb83d3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x595744b06ee5df7c88b65ef5894fae36f2fc4a59'
value:
  usd: 55874
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell the owner that signed Permit2 transfers stop once its account takes real code; withdrawTokens keeps
  moving funds out directly.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  fn: isValidSignature(bytes32,bytes)
  says: the ERC-1271 function is in the code
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  has: 60015afa15610e
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  has: 0d1a565b1603610aef57630b135d3f60e11b
  says: the recovered address is compared with slot 0 and the magic value 0x1626ba7e is returned on a match
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  fn: owner()(address)
  is: '0x595744b06ee5df7c88b65ef5894fae36f2fc4a59'
  says: the owner key
  for:
  - what
- id: owner-eoa
  code: '0x595744b06ee5df7c88b65ef5894fae36f2fc4a59'
  is: empty
  says: the owner is an ECDSA key with no code
  for:
  - what
- id: mgr
  storage: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  slot: '0x1'
  is: '0x000000000000000000000000da01030801473ab96af1b6121251bad6f9dcb114'
  says: slot 1 holds the manager
  for:
  - notes
- id: mgr-eoa
  nonce: '0xda01030801473ab96af1b6121251bad6f9dcb114'
  min: 87
  says: the manager is a live key
  for:
  - notes
- id: aave-bal
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x049a6f30a91cdad18473739a69f957175acb83d3'
  is: '298635418250867788858'
  says: the wallet holds about 298.6 AAVE
  for:
  - what
  - whose
- id: aave-p2
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: allowance(address,address)(uint256)
  args:
  - '0x049a6f30a91cdad18473739a69f957175acb83d3'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: Permit2 may spend all of the wallet's AAVE
  for:
  - what
- id: withdraw-owner
  call: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  data: '0x5ecb16cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  from: '0x595744b06ee5df7c88b65ef5894fae36f2fc4a59'
  is: 0x
  says: the owner can call withdrawTokens directly to move out the AAVE, no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-mgr
  call: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  data: '0x5ecb16cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  from: '0xda01030801473ab96af1b6121251bad6f9dcb114'
  is: 0x
  says: the manager can call withdrawTokens directly too
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-other
  call: '0x049a6f30a91cdad18473739a69f957175acb83d3'
  data: '0x5ecb16cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x1f6078af'
  says: anyone else is refused
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-049a6f30-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Wallet''s owner or manager withdraws its AAVE directly, no signature needed. This wallet answers
    ERC-1271 with ECDSA against its owner; withdrawTokens lets the owner or manager pull a token out directly, no
    signature. If the owner''s account takes real code, only the signature path stops; the owner or manager still
    call withdrawTokens to move out the AAVE: nothing locks. Tell the owner that signed Permit2 transfers stop once
    its account takes real code; withdrawTokens keeps INFORMATIONAL PQ-19 (candidate), moved from the old unrated
    entry. Refuter agreed.'
related: []
---

## What happens

This wallet answers ERC-1271 with ECDSA against its owner; withdrawTokens lets the owner or manager pull a token out directly, no signature. If the owner's account takes real code, only the signature path stops; the owner or manager still call withdrawTokens to move out the AAVE: nothing locks.

## Evidence

- [Bytecode](https://etherscan.io/address/0x049a6f30a91cdad18473739a69f957175acb83d3#code) recovers with ecrecover in isValidSignature; withdrawTokens succeeds for the owner or manager and reverts for anyone else.

## Reviewer notes

### Mechanism

Unverified code; the decompiled reading is a lead. isValidSignature (0x1626ba7e) recovers the signature with the ecrecover precompile and returns the magic value only when it equals slot 0, the owner 0x5957...4a59 (no code), which lets Permit2 move the wallet's AAVE on a signed order. withdrawTokens(address[]) (selector 0x5ecb16cd) checks msg.sender against the owner or the manager (slot 1, 0xda01...) and, if authorized, transfers each named token's full balance to msg.sender; a simulated call succeeds from the owner and from the manager and reverts (CustomError 0x1f6078af) from any other address. Under EIP-8151 an owner with real code no longer recovers, so the ERC-1271 signature path fails, but the owner or manager can still call withdrawTokens directly to move out the 298.6 AAVE with no signature at all.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: withdrawTokens moves the full AAVE balance to the caller and a simulated call from the owner or the manager succeeds.
- Ruled out: an ERC-1271 path refusing a code-holding owner being the only loss: the direct withdrawTokens call does the same act.
- Ruled out: quantum forgery of the owner key: the first-study card on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
