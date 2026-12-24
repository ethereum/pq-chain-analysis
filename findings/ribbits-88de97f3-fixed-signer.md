---
id: ribbits-88de97f3-fixed-signer
format: 2
title: Ribbits minting stops if its notary key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88de97f33a442ff748e29badd502617100023a42'
  name: Ribbits
  code: verified
  code_url: https://etherscan.io/address/0x88de97f33a442ff748e29badd502617100023a42#code
  copies: 1
  upgradeable: 'no'
  admin: '0xea32a9c1d0ffae2b168c6f64843dabd72df8eac5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the notary account free of real code; only a new deployment can trust another key.
evidence_level: source
checks:
- id: recover
  source: '0x88de97f33a442ff748e29badd502617100023a42'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol
  line: 23
  has: require(notary == ecrecover(msgHash, v, r, s), "Invalid Notarization");
  says: the recovered address must equal the stored notary
  for:
  - evidence-1
  - justification
  - what
- id: notarydecl
  source: '0x88de97f33a442ff748e29badd502617100023a42'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol
  line: 11
  has: address notary = 0xF9C2Ba78aE44ba98888B0e9EB27EB63d576F261B;
  says: the notary is a state variable set at deployment; no function writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notaryslot
  storage: '0x88de97f33a442ff748e29badd502617100023a42'
  slot: '0x0'
  is: '0x000000000000000000000000f9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
  says: the notary stored at the block is 0xf9c2...261b
  for:
  - action
  - justification
  - what
- id: notarycode
  code: '0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
  is: empty
  says: the notary account has no code at the block
  for:
  - justification
  - what
- id: spin
  source: '0x88de97f33a442ff748e29badd502617100023a42'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol
  line: 35
  has: uint vrf = processVrfSigned(v, r, s, bytemap, nstamp, q);
  says: spinWheel checks the notary signature before it mints
  for:
  - evidence-2
  - what
- id: devmint
  source: '0x88de97f33a442ff748e29badd502617100023a42'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol
  line: 22
  has: require(totalMinted == 0, "One Time Function");
  says: devMint works only while nothing is minted
  for:
  - evidence-2
  - what
- id: supply
  call: '0x88de97f33a442ff748e29badd502617100023a42'
  fn: totalSupply()(uint256)
  args: []
  is: '24'
  says: 24 tokens are minted at the block, so devMint is spent
  for:
  - evidence-2
  - what
- id: notarynonce
  nonce: '0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
  is: 682
  says: the notary account has sent 682 transactions by the block
  for:
  - justification
- id: who-sends
  source: '0x88de97f33a442ff748e29badd502617100023a42'
  file: '/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol'
  line: 41
  has: '_safeMint(msg.sender, a);'
  says: 'spinWheel gives the result to its sender, who brings the signature'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-88de97f3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17 (fixed-signer): Ribbits spinWheel, the only mint path left, checks notary
    == ecrecover (StarLoop.sol line 23) against a notary fixed at deployment (slot 0) with no setter and no ERC-1271;
    the notary is a live key with no code. Refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: spinWheel (Ribbits.sol:35) needs ecrecover to equal notary (StarLoop.sol:23), a slot-0 variable set at deployment (line 11) that no function writes; devMint spent at supply 24"
  claims: "9ba90000b4d5a50497abf3e45cae545ce19cf108d41ebee48f82885c0bf2bd06"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "2ffedda2b251ed608c5ec9c1ed1e95274386f6c4e877ebd8812c098e356fe910"
related: []
---

## What happens

Ribbits mints its NFTs through spinWheel, which needs a signature of one notary key, recovered with ECDSA. The notary is set at deployment and no function replaces it. If the notary's account takes real code, every spin fails. Minters can't make the key vouch; an EIP-7702 delegation still works.

## Evidence

- [processVrfSigned](https://etherscan.io/address/0x88de97f33a442ff748e29badd502617100023a42#code) requires the ECDSA-recovered address to equal the stored notary.
- [spinWheel](https://etherscan.io/address/0x88de97f33a442ff748e29badd502617100023a42#code) checks that signature before it mints; the one-time devMint is spent (24 minted).

## Reviewer notes

### Mechanism

spinWheel (Ribbits.sol, line 35) calls processVrfSigned (StarLoop.sol, lines 14-26), which hashes q, bytemap and nstamp, requires ecrecover of (v, r, s) to equal the stored notary (line 23) and the timestamp to be within expiry of nstamp (line 24), then mints a tokens to the caller (Ribbits.sol line 41). notary is a plain state variable initialised at deployment (StarLoop.sol line 11, slot 0 holds 0xf9c2...261b at the block); no function in any source file writes it, and the contract is not a proxy. devMint works only while totalSupply is 0 (line 22); totalSupply is 24 at the block, so spinWheel is the only mint path. Under EIP-8151 ecrecover returns nothing for a notary with real code, the comparison fails and every spin reverts. The notary has no code at the block and has sent 682 transactions. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the notary: only lines 11 and 23 of StarLoop.sol name it; Ribbits, Ownable and ERC721A have no function that writes slot 0, so this is a fixed signer, not a key that can be rotated.
- Ruled out: an ERC-1271 or code-size path: processVrfSigned uses the bare ecrecover only (line 23).
- Ruled out: a closed path: no pause, supply 24 is below MAX_PLAYS 6969, and the notary account is live (nonce 682, no code).
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all available gas, so nothing breaks with nobody migrating.
- Ruled out: funds stuck: the address holds 0 ETH at the block, and withdraw is an owner call that needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
