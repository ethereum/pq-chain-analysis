---
id: contract-53ae726f-rotate-signer-before-migrating
format: 2
title: NAV Oracle refuses new prices if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573'
  code: bytecode
  code_url: https://etherscan.io/address/0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573#code
  proxy_of: '0x4c4f263d3515a027cc919b909f8da39f2bfbde36'
  copies: 1
  upgradeable: 'yes'
  admin: '0x37565f0f23a77763a6dfcace181658e77bb27c80'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new price signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: desc
  call: '0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573'
  fn: description()(string)
  is: NAV Oracle
  says: the contract describes itself as NAV Oracle
  for:
  - what
- id: sel-update
  bytecode: '0x4c4f263d3515a027cc919b909f8da39f2bfbde36'
  has: 6316b5fc0c
  says: the implementation dispatches the signed price update function 0x16b5fc0c
  for:
  - what
- id: ecrecover
  bytecode: '0x4c4f263d3515a027cc919b909f8da39f2bfbde36'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: badsig-str
  bytecode: '0x4c4f263d3515a027cc919b909f8da39f2bfbde36'
  has: 4e41564f7261636c653a4261645369676e6174757265
  says: the implementation carries the revert reason NAVOracle:BadSignature for a recovered address that is not
    the signer
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x4c4f263d3515a027cc919b909f8da39f2bfbde36'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: update-bad
  call: '0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573'
  data: '0x16b5fc0c00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000006a48f92200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: NAVOracle:BadSignature
  says: an update from an unrelated sender, signed by another key, passes the other guards and is refused at the
    signer comparison
  for:
  - evidence-1
  - what
- id: signer
  call: '0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573'
  fn: signer()(address)
  is: '0xdd0c8409b3f9172824e67b686962c5cde70d943b'
  says: the stored price signer
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xdd0c8409b3f9172824e67b686962c5cde70d943b'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xdd0c8409b3f9172824e67b686962c5cde70d943b'
  min: 177
  says: the signer's account has sent transactions
  for:
  - notes
- id: owner
  call: '0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573'
  fn: owner()(address)
  is: '0x37565f0f23a77763a6dfcace181658e77bb27c80'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x37565f0f23a77763a6dfcace181658e77bb27c80'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: sel-set
  selector: '0x4c4f263d3515a027cc919b909f8da39f2bfbde36'
  fn: setSigner(address)
  says: the implementation has setSigner
  for:
  - action
- id: set-owner
  call: '0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x37565f0f23a77763a6dfcace181658e77bb27c80'
  is: 0x
  says: setSigner called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: setSigner from anyone else reverts OwnableUnauthorizedAccount
  for:
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573'
  fn: paused()(bool)
  is: false
  says: the oracle is not paused
  for:
  - what
- id: round
  call: '0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573'
  fn: roundId()(uint80)
  is: 14
  says: 14 price rounds have been stored
  for:
  - what
- id: updated
  call: '0x53ae726fbcac89fcabce8cbbd0ebd10a4ca69573'
  fn: updatedAt()(uint256)
  is: 1783167265
  says: the latest price was stored at timestamp 1783167265 (2026-07-04)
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
- who: r-53ae726f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the feed is dormant (newest of its 14 prices is about 137 days before the block, over
    six times its 21-day maxDelay) and the card must say so, e.g. ''It is not paused, but no price has been posted
    for months; its 14 rounds stopped well past its 21-day maximum delay.'' (the card was edited after this answer)'
- who: reader-65, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NAV Oracle: prices need the stored signer''s ECDSA signature; the owner replaces it; candidate
    on bytecode. PQ-17 migration notice, INFORMATIONAL (was LOW): breaks only if the key holder moves its account
    to real code; the key can be replaced first. Correction from the refuter: the card now states the last price
    is from July 2026. Check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers with ECDSA against the stored signer, a call by another key reverts BadSignature, setSigner owner-only; the card states the feed is stale"
  claims: "560f85f57120370b77095ece55aede7ec66eaf62aa3ba52d50e8fa55137709d2"
related: []
---

## What happens

This NAV Oracle takes a price from any sender bringing an ECDSA signature of its one stored signer key. If that account takes real code, new prices are refused; a 7702 delegation keeps working. The owner can replace the signer. It is not paused, but its last price dates from July 2026.

## Evidence

- The [contract's code](https://etherscan.io/address/0x4c4f263d3515a027cc919b909f8da39f2bfbde36#code) recovers the price signature with ECDSA and refuses any signer but the stored one.
- The stored [signer](https://etherscan.io/address/0xdd0c8409b3f9172824e67b686962c5cde70d943b) has no code; only the [owner](https://etherscan.io/address/0x37565f0f23a77763a6dfcace181658e77bb27c80) can replace it with setSigner.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified UUPS implementation (OpenZeppelin Ownable, Pausable, ECDSA). Selector 0x16b5fc0c takes (answer, timestamp, signature) with no caller check: it requires not paused, timestamp above updatedAt and not in the future, answer above zero, builds an EIP-712 digest, recovers it with ECDSA (a STATICCALL to the precompile with all remaining gas), compares the result with the signer stored in slot 0 (bits 8 to 167) and reverts NAVOracle:BadSignature on a mismatch; otherwise it stores the round and increments roundId. A recovery that returns nothing reverts ECDSAInvalidSignature. setSigner (0x6c19e783) is onlyOwner and refuses the zero address. No function sets the answer without the signature; the owner can also upgrade the implementation. At block 26,438,999 the signer 0xdd0c...943b has no code and nonce 177, the owner 0x3756...7c80 has no code and nonce 187, roundId is 14 and updatedAt is 1783167265 (2026-07-04), about four and a half months before the block; maxDelay is 1,814,400 seconds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature(bytes32,bytes) selector and only one other STATICCALL (proxiableUUID in the upgrade path).
- Ruled out: a fixed gas amount for the recovery: the call to the precompile passes GAS, all remaining gas.
- Ruled out: a key that is unset or already a contract: signer() returns an address with no code and nonce 177.
- Ruled out: a closed path: paused() is false, and the update function has no caller check (a simulated update from an unrelated address reaches the signer comparison and reverts NAVOracle:BadSignature).
- Ruled out: who reads this oracle: the dossier lists no dependents and no check here shows any; the oracle holds no ETH or priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
