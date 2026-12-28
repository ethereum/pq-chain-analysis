---
id: spacepiethdistributor-dbefa11a-fixed-signer
format: 2
title: Token claims stop if the fixed signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbefa11a2b2104dd345fc85cc473e3472a9561a3'
  name: SpacePiETHDistributor
  code: verified
  code_url: https://etherscan.io/address/0xdbefa11a2b2104dd345fc85cc473e3472a9561a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc20ac9aca988d4a0639ed2d847e06b0a0ed26961'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, withdraw the tokens and fund a new distributor with another
  signer.
evidence_level: source
checks:
- id: recover
  source: '0xdbefa11a2b2104dd345fc85cc473e3472a9561a3'
  file: SpacePiETHDistributor.sol
  lines:
  - 1405
  - 1406
  has: if (_signer != signer) revert InvalidSignature();
  says: claim recovers the signer with ECDSA and reverts unless it is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xdbefa11a2b2104dd345fc85cc473e3472a9561a3'
  file: SpacePiETHDistributor.sol
  line: 1357
  has: address public immutable signer;
  says: the signer is an immutable fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xdbefa11a2b2104dd345fc85cc473e3472a9561a3'
  file: SpacePiETHDistributor.sol
  line: 1410
  has: IERC20(token).safeTransfer(account, perUserClaimLimit);
  says: a valid claim sends the fixed per-claim amount to the caller
  for:
  - what
- id: withdraw
  source: '0xdbefa11a2b2104dd345fc85cc473e3472a9561a3'
  file: SpacePiETHDistributor.sol
  lines:
  - 1415
  - 1417
  has: IERC20(token).safeTransfer(msg.sender, IERC20(token).balanceOf(address(this)));
  says: the owner can withdraw the whole token balance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner
  call: '0xdbefa11a2b2104dd345fc85cc473e3472a9561a3'
  fn: owner()(address)
  is: '0xc20ac9aca988d4a0639ed2d847e06b0a0ed26961'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-live
  nonce: '0xc20ac9aca988d4a0639ed2d847e06b0a0ed26961'
  is: 16
  says: the owner has sent 16 transactions, a live key
  for:
  - what
- id: signer
  call: '0xdbefa11a2b2104dd345fc85cc473e3472a9561a3'
  fn: signer()(address)
  is: '0x7e8d8163620c4637b862e8f53c49f6bbadd8e8ec'
  says: the signer the contract checks
  for:
  - what
- id: signer-code
  code: '0x7e8d8163620c4637b862e8f53c49f6bbadd8e8ec'
  is: empty
  says: the signer's account has no code at the block, so it signs today
  for:
  - what
- id: token
  call: '0xdbefa11a2b2104dd345fc85cc473e3472a9561a3'
  fn: token()(address)
  is: '0x69b14e8d3cebfdd8196bfe530954a0c226e5008e'
  says: the token the distributor pays out
  for:
  - what
- id: symbol
  call: '0x69b14e8d3cebfdd8196bfe530954a0c226e5008e'
  fn: symbol()(string)
  is: SpacePi
  says: the paid token's symbol is SpacePi
  for:
  - what
- id: balance
  call: '0x69b14e8d3cebfdd8196bfe530954a0c226e5008e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdbefa11a2b2104dd345fc85cc473e3472a9561a3'
  is: 0
  says: the distributor holds none of the token at the block
  for:
  - what
- id: "who-sends"
  source: "0xdbefa11a2b2104dd345fc85cc473e3472a9561a3"
  file: "SpacePiETHDistributor.sol"
  line: 1396
  has: "address account = msg.sender;"
  says: "claim acts for its sender: claimants send it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-dbefa11a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: claims fail only if the immutable signer moves to real code; the owner withdraws
    every token without a signature.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ECDSA against the immutable signer; withdraw is owner-only with no signature; the owner has 16 transactions and the contract holds 0 tokens"
  claims: "f7d732a8b9647956837365ca17e71b7c31ba9a77df91f5acd4928bc0b65dfe1d"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A claim is a free airdrop of the owner's own tokens, a refused act; the owner (live, nonce 16) withdraws the balance without a signature; the signer is immutable; all 12 checks pass."
  claims: "4f7ef45aaa78aa931b95b5e6d196cd970717af09ec12c95d29b2bfd0165f14c1"
related: []
---

## What happens

This distributor pays a fixed amount of SpacePi token to a caller with an ECDSA signature from one key set at deployment. Nobody can replace that key; if its account takes real code, claims fail. Claimants cannot make it vouch. It holds no tokens now; the owner can refill or withdraw it.

## Evidence

- [claim](https://etherscan.io/address/0xdbefa11a2b2104dd345fc85cc473e3472a9561a3#code) recovers the signer with ECDSA and reverts unless it equals the immutable signer.
- [withdraw](https://etherscan.io/address/0xdbefa11a2b2104dd345fc85cc473e3472a9561a3#code) lets the owner take every token the contract holds, without a signature.

## Reviewer notes

### Mechanism

claim(index, signature) (lines 1395-1413) hashes index, msg.sender, chain id and the contract address, recovers the address with ECDSA.recover over the eth-signed message hash (line 1405) and reverts with InvalidSignature unless it equals signer (line 1406). signer is immutable (line 1357), set in the constructor, which also refused a contract signer at deployment; there is no setter and the contract is not a proxy, so only a new deployment changes the key. On success it marks the index and transfers perUserClaimLimit (6.5e18 base units of a 9-decimal token) to the caller. withdraw (lines 1415-1418), owner only, sends the whole token balance to the owner. At the block the signer 0x7e8d8163620c4637b862e8f53c49f6bbadd8e8ec has no code and nonce 0; the owner 0xc20ac9aca988d4a0639ed2d847e06b0a0ed26961 is an account without code that has sent 16 transactions; the contract holds 0 of the token. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claim has only ECDSA.recover and an equality test (lines 1405-1406).
- Ruled out: a function that replaces the signer: signer is immutable (line 1357) and the contract has no proxy or upgrade path.
- Ruled out: funds locked: withdraw lets the owner, a live account, take the whole balance without any signature (lines 1415-1418), and the balance is 0 at the block.
- Ruled out: a fixed gas amount: the recovery uses the Solidity ecrecover builtin (line 1204), which forwards the gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
