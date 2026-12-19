---
id: reservetoken-6927a8dc-signed-shortcut-lost
format: 2
title: Signed vote delegation stops for RSRV holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses signed delegation only by moving its account to real code; delegate stays open to
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1'
  name: ReserveToken
  code: verified
  code_url: https://etherscan.io/address/0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1#code
  copies: 1
  admin: '0x8453211eb10ba64226ea98540bc244fdbdcb40c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code, and to call delegate directly
  instead.
evidence_level: source
checks:
- id: sig-ecdsa
  source: '0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1'
  file: browser/Reserve.sol
  lines:
  - 929
  - 934
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover, checks it is non-zero, its nonce and the expiry, then
    delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1'
  file: browser/Reserve.sol
  lines:
  - 880
  - 882
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: symbol
  call: '0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1'
  fn: symbol()(string)
  is: RSRV
  says: the token's symbol is RSRV
  for:
  - what
- id: supply
  call: '0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: mint
  source: '0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1'
  file: browser/Reserve.sol
  lines:
  - 786
  - 788
  has: function mint(address to, uint amount) public onlyMinter {
  says: minters can mint tokens
  for:
  - what
- id: add-minter
  source: '0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1'
  file: browser/Reserve.sol
  lines:
  - 796
  - 798
  has: function addMinter(address account) public onlyOwner {
  says: the owner can add minters
  for:
  - what
- id: owner-live
  call: '0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1'
  fn: owner()(address)
  is: '0x8453211eb10ba64226ea98540bc244fdbdcb40c7'
  says: the owner is set to a non-zero address
  for:
  - what
- id: owner-nonce
  nonce: '0x8453211eb10ba64226ea98540bc244fdbdcb40c7'
  is: 27
  says: the owner account has sent 27 transactions
  for:
  - what
- id: no-paused
  selector: '0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1'
  fn: paused()
  absent: true
  says: the runtime code has no paused() selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6927a8dc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Reserve RSRV delegateBySig ECDSA-only (lines 929-934), delegate open (880-882);
    supply 0, live owner can add minters. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reservetoken-6927a8dc-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "d7157bd48e463b669e3a91905cb1726396445cd5937f1959e529a680ad0fc2fd"
related: []
---

## What happens

The RSRV token lets a holder delegate its votes by an ECDSA-signed message or by calling delegate. No tokens exist at the block; the owner can add minters who mint. A holder whose account takes real code loses signed delegation and keeps delegate; EIP-7702 delegations keep working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x6927a8dc4cc391f1d9cbf6a091c2570572bca9c1#code) delegates for whoever ECDSA recovers; delegate needs no signature.

## Reviewer notes

### Mechanism

delegateBySig (browser/Reserve.sol, lines 893-934) builds an EIP-712 digest over delegatee, nonce and expiry, calls ecrecover, requires a non-zero result, the signer's next nonce and an unexpired expiry, then delegates the recovered signer's votes. There is no ERC-1271 branch and no pause; those three requires are the only guards. delegate (lines 880-882) does the same for msg.sender with no signature. totalSupply is 0 at block 26,438,999. mint (lines 786-788) is open to minters, and addMinter (lines 796-798) is onlyOwner; owner() is 0x8453211eb10ba64226ea98540bc244fdbdcb40c7, an account with an EIP-7702 delegation and nonce 27, so it is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig has none (lines 929-934).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a signature held and relied on later by another party: delegateBySig uses the signature in the same call.
- Ruled out: a pause: the runtime code has no paused() selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
