---
id: ribbits-81a92d11-fixed-signer
format: 2
title: Ribbits mints stop if its fixed notary key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81a92d1177e79c2db1af829094cb7b88f538d042'
  name: Ribbits
  code: verified
  code_url: https://etherscan.io/address/0x81a92d1177e79c2db1af829094cb7b88f538d042#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ed0e67a8daeb197a53d5f20ae82ad97e67998fb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the notary account free of real code (an EIP-7702 delegation still works), since this contract cannot
  replace its key.
evidence_level: source
checks:
- id: spin
  source: '0x81a92d1177e79c2db1af829094cb7b88f538d042'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol
  line: 36
  has: uint vrf = processVrfSigned(v, r, s, bytemap, nstamp, q);
  says: spinWheel requires a notarised signature before it mints
  for:
  - what
- id: recover
  source: '0x81a92d1177e79c2db1af829094cb7b88f538d042'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol
  line: 25
  has: address signer = ecrecover(prefixedHashMessage, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x81a92d1177e79c2db1af829094cb7b88f538d042'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol
  line: 26
  has: require(notary == signer, "Invalid Notarization");
  says: the recovered address must equal the stored notary, else the call reverts
  for:
  - evidence-1
  - what
- id: notary-src
  source: '0x81a92d1177e79c2db1af829094cb7b88f538d042'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol
  line: 11
  has: address notary = 0xF9C2Ba78aE44ba98888B0e9EB27EB63d576F261B;
  says: the notary is set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notary-slot
  storage: '0x81a92d1177e79c2db1af829094cb7b88f538d042'
  slot: '0x0'
  is: '0x000000000000000000000000f9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
  says: the notary at the block is still the one set at deployment
  for:
  - action
  - evidence-1
  - justification
- id: notary-eoa
  code: '0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
  is: empty
  says: the notary account has no code at the block
  for:
  - action
  - what
- id: notary-nonce
  nonce: '0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
  is: 682
  says: the notary key has sent 682 transactions, so it is live
  for:
  - action
- id: no-proxy
  storage: '0x81a92d1177e79c2db1af829094cb7b88f538d042'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no EIP-1967 implementation: the code cannot be upgraded'
  for:
  - action
  - justification
- id: supply
  call: '0x81a92d1177e79c2db1af829094cb7b88f538d042'
  fn: totalSupply()(uint256)
  is: 500
  says: 500 minted, below the 6,969 cap, so spinWheel is still open
  for:
  - what
- id: withdraw
  source: '0x81a92d1177e79c2db1af829094cb7b88f538d042'
  file: /Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol
  line: 49
  has: payable(0x7CD96081cD428232540757809Ce32fE3AD8a4320).transfer(balance);
  says: withdraw sends the balance to a fixed address without a signature
  for:
  - notes
- id: "who-sends"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 42
  has: "_safeMint(msg.sender, a);"
  says: "spinWheel acts for its sender: minters send it with the signature"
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
- who: r-81a92d11, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Study LOW to INFORMATIONAL, moved to fixed-signer: Ribbits spinWheel mints need a signature from
    the notary set at deployment (slot 0), and no function replaces it; the notary is keyless with 682 txs. devMint
    is spent; withdraw needs no signature, so nothing locks. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "89ef8dba414181747bb804566297e7d0e6f9e71ca8d23e70a04d785c7e8a7a38"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed spinWheel mint only; notary set in the declaration, no function writes it, not a proxy; no funds behind it; 11 checks ok."
  claims: "c94dc67ebe734c34517aea095897806a45847d0b75dcd4a70f9832cc221b57ce"
related: []
---

## What happens

Ribbits mints NFTs through spinWheel only with an ECDSA signature from a notary address set in its code. If that notary account takes real code, spinWheel reverts for everyone. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x81a92d1177e79c2db1af829094cb7b88f538d042#code) recovers the signer with ecrecover and requires it to equal the notary written at deployment.

## Reviewer notes

### Mechanism

spinWheel (Ribbits.sol line 36) calls processVrfSigned (StarLoop.sol lines 14-29), which hashes (q, bytemap, nstamp) with the Ethereum signed-message prefix, recovers the signer with ecrecover (line 25) and requires it to equal the storage variable notary (line 26), initialised at line 11 to 0xF9C2...261B and read in slot 0 at the block. No function of Ribbits, StarLoop, Ownable or ERC721A writes notary, and the contract is not a proxy, so the key cannot be replaced. The notary is an account without code and nonce 682 at the block. devMint is one-time and totalSupply is 500, so spinWheel is the only mint path left. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a notary with code: processVrfSigned has none (StarLoop.sol lines 14-29).
- Ruled out: a setter for the key: the verified sources declare no function that assigns notary; the row's claim that a function can replace it does not hold, so the root issue is the fixed signer.
- Ruled out: an upgrade path: the address is not a proxy (EIP-1967 implementation slot empty).
- Ruled out: locked funds: withdraw sends the ETH balance to a fixed address without any signature (Ribbits.sol lines 47-50), so a notary migration locks nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
