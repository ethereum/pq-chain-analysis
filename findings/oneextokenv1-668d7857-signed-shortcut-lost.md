---
id: oneextokenv1-668d7857-signed-shortcut-lost
format: 2
title: 1ex token holders lose permit and signed votes if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed path stops for a holder whose account takes real code; direct approve and delegate
  stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x668d78571f124415581b38d32fa9a16f1aaa8417'
  name: OneExTokenV1
  code: verified
  code_url: https://etherscan.io/address/0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469#code
  proxy_of: '0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4f7273491c61b894706a859eb839f6197b3212b8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve and delegate by direct call, not permit or delegateBySig, once a holder's account takes real
  code.
evidence_level: source
checks:
- id: symbol
  call: '0x668d78571f124415581b38d32fa9a16f1aaa8417'
  fn: name()(string)
  is: 1ex token
  says: the token at this address is the 1ex token
  for:
  - what
- id: supply
  call: '0x668d78571f124415581b38d32fa9a16f1aaa8417'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 'the proxy is initialized and has a supply: it is in use here'
  for:
  - what
- id: paused
  call: '0x668d78571f124415581b38d32fa9a16f1aaa8417'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: admin-bal
  call: '0x668d78571f124415581b38d32fa9a16f1aaa8417'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9f9c3205806060620266b9a679b8c62be66862d4'
  is: '2278999999999999952131'
  says: the ProxyAdmin owner holds about 2,279 1ex
  for:
  - notes
- id: admin-role
  call: '0x668d78571f124415581b38d32fa9a16f1aaa8417'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9f9c3205806060620266b9a679b8c62be66862d4'
  is: true
  says: the same address holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: pa-owner
  call: '0x4f7273491c61b894706a859eb839f6197b3212b8'
  fn: owner()(address)
  is: '0x9f9c3205806060620266b9a679b8c62be66862d4'
  says: the ProxyAdmin's owner
  for:
  - notes
- id: permit-recover
  source: '0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469'
  file: contracts/contractV1.sol
  lines:
  - 3645
  - 3646
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner before approving
  for:
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469'
  file: contracts/contractV1.sol
  lines:
  - 3833
  - 3840
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA and moves the signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469'
  file: contracts/contractV1.sol
  lines:
  - 3325
  - 3328
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-src
  source: '0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469'
  file: contracts/contractV1.sol
  lines:
  - 3817
  - 3819
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469'
  fn: approve(address,uint256)
  says: the running code has approve
  for:
  - action
- id: delegate-fn
  selector: '0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469'
  fn: delegate(address)
  says: the running code has delegate
  for:
  - action
- id: no-1271
  bytecode: '0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-668d7857, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 1ex token proxy in use: permit and delegateBySig accept only the address ECDSA recovers, no ERC-1271
    path; approve and delegate stay open directly. Migration notice: INFORMATIONAL (PQ-19). Refuter agreed. Candidate:
    whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d1d2efec83d9b89ebb14ca0753c8f8a6419487fb132e9baaf07dc5c4596c6291"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover to equal owner before _approve (3645-3648) and delegateBySig delegates the recovered signer (3833-3840); approve and delegate use msg.sender and no ERC-1271 selector is present."
  claims: "d1d2efec83d9b89ebb14ca0753c8f8a6419487fb132e9baaf07dc5c4596c6291"
related: []
---

## What happens

The 1ex token lets holders approve spenders with a signed permit and move votes with delegateBySig; both accept only the address ECDSA recovers. A holder whose account takes real code loses both; direct approve and delegate keep working, and an EIP-7702 delegation still signs.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469#code) recover the holder with ECDSA; the code never asks the holder's account.
- [approve and delegate](https://etherscan.io/address/0x3a7370aaca4a88f24cc30d6f77c3c3763ab59469#code) act on the caller's own allowance and votes with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy for OneExTokenV1 (0x3a7370aa…), an OpenZeppelin upgradeable ERC-20 with Permit, Votes, Snapshot, Pausable and AccessControl. permit (contractV1.sol lines 3630-3649) builds the EIP-2612 digest, recovers the signer with ECDSAUpgradeable.recover (line 3645, Solidity ecrecover with all gas forwarded) and requires it to equal owner, then approves. delegateBySig (lines 3824-3840) recovers the signer (line 3833) and moves the signer's votes. Direct paths: approve (line 3325) uses msg.sender; delegate (lines 3817-3819) moves the caller's own votes. No ERC-1271 selector is in the implementation's code. The proxy is initialized and in use: totalSupply is 1e27 base units (1,000,000,000 1ex), and the token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: an unused proxy: totalSupply at this address is 1e27 and name() answers "1ex token".
- Ruled out: a break with nobody migrating: the recovery is Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: a pause blocking the direct paths: paused() is false at the block, and pause does not touch approve or delegate.
- Ruled out: the implementation 0x3a7370aa… as its own card: its constructor disables initializers, so it is not used alone (its own row).

### Questions

- Whose tokens are at stake: the ProxyAdmin owner 0x9f9c3205806060620266b9a679b8c62be66862d4 (which also holds DEFAULT_ADMIN_ROLE) holds only 2,279 of the 1,000,000,000 1ex, but without event logs it is not established whether the rest sits with outside holders or team wallets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
