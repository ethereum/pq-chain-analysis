---
id: fsctoken-2aacd1ed-signed-shortcut-lost
format: 2
title: FSC token holders lose signed transfers once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses signed transfers but keeps the direct transfer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6'
  name: FSCToken
  code: verified
  code_url: https://etherscan.io/address/0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6#code
  copies: 2
  family: 1b9b891783fbd01238bfc9afb6404a52
  upgradeable: 'no'
  admin: '0x9e48ea7c326178b5e206fda4bcf2b63bfd4dae4e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Send FSC with transfer, not a signed transfer, before moving a holder account to real code.
evidence_level: source
checks:
- id: recover-call
  source: '0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6'
  file: .sol
  line: 161
  has: address from = recover(hashedTx, _signature);
  says: transferPreSigned takes the sender of the transfer from the recovered signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6'
  file: .sol
  line: 162
  has: require(from != address(0));
  says: a recovery that returns the zero address makes the signed transfer revert
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6'
  file: .sol
  line: 210
  has: return ecrecover(hash, v, r, s);
  says: recover asks the ecrecover precompile for the signer
  for:
  - evidence-1
  - what
- id: direct
  source: '0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6'
  file: .sol
  lines:
  - 88
  - 91
  has: _transfer(msg.sender, _to, _value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: symbol
  call: '0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6'
  fn: symbol()(string)
  is: FSC
  says: the token's symbol is FSC
  for:
  - what
- id: owner
  call: '0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6'
  fn: owner()(address)
  is: '0x9e48ea7c326178b5e206fda4bcf2b63bfd4dae4e'
  says: the owner at the block
  for:
  - what
- id: supply
  call: '0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6'
  fn: totalSupply()(uint256)
  is: 100000000000000
  says: the total supply at the block
  for:
  - what
- id: owner-bal
  call: '0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e48ea7c326178b5e206fda4bcf2b63bfd4dae4e'
  is: 100000000000000
  says: the owner holds the whole supply
  for:
  - what
- id: owner-code
  code: '0x9e48ea7c326178b5e206fda4bcf2b63bfd4dae4e'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2aacd1ed1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Four S Coin (FSC): transferPreSigned takes the ecrecover result as the sender, no ERC-1271 path;
    plain transfer stays open; the owner (no code) holds the whole supply: PQ-19 INFORMATIONAL notice. Refuter agreed.
    No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferPreSigned takes the sender from ecrecover and requires it nonzero (.sol:161-162, 210); transfer is the direct twin (88-91); owner, a codeless account, holds all supply, so the path is live"
  claims: "a76caef0dba2c5f47f0b456b418b3b86ff55356401d0fa38cb25ca5bac6d1d60"
related: []
---

## What happens

Four S Coin (FSC) lets a holder move tokens by a signed transfer that anyone submits, or by calling transfer itself. At the block the owner, an account without code, holds the whole supply. A holder whose account takes real code loses the signed transfer; an EIP-7702 delegation keeps working.

## Evidence

- [transferPreSigned](https://etherscan.io/address/0x2aacd1ed01f4d3bf9cc7d8614cee970b207c5af6#code) takes the sender from ecrecover and needs it nonzero; transfer moves the caller's own tokens.

## Reviewer notes

### Mechanism

transferPreSigned (lines 150-171) hashes the token, recipient, value, fee and nonce, takes the sender from recover (lines 188-212), which calls ecrecover after checking length and v, requires a nonzero address, then debits value and fee from that address. Under EIP-8151 ecrecover returns nothing for an account with real code, so recover gives the zero address and the call reverts at line 162. transfer (lines 88-91) moves the caller's own tokens with no signature, and approve with transferFrom stays open too. There is no ERC-1271 path. The contract has no pause, so the signed path stays open for every holder without real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature selector.
- Ruled out: a rated issue: the signature is checked in the same call that moves the tokens, so no party has acted on it beforehand; ecrecover is reached through Solidity's precompile call with no fixed gas amount in the source.
- Ruled out: a closed path: transferPreSigned has no pause, phase or owner gate (lines 150-171).
- Ruled out: copies: the study's copy table lists one more address deployed by the same deployer with this code; it is its own row, and no proxy or delegate runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
