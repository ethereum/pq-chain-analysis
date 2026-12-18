---
id: token-1e9707b3-signed-shortcut-lost
format: 2
title: ETF holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x1e9707b33f3bedffec86378ed543666b9adb1915#code
  copies: 3
  family: 4a0c377a51a0ac8f2e5a21d03e5c5319
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code; a direct approve keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  source: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  file: Token.sol
  line: 70
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: match
  source: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  file: Token.sol
  line: 93
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: sets
  source: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  file: Token.sol
  line: 94
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the allowance for the recovered holder
  for:
  - notes
- id: approve-body
  source: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  file: Token.sol
  line: 30
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - what
- id: no-1271-legacy
  bytecode: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-3
  - what
- id: supply
  call: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: name
  call: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  fn: name()(string)
  is: Ethereum ETF
  says: the token's name is Ethereum ETF
  for:
  - what
- id: symbol
  call: '0x1e9707b33f3bedffec86378ed543666b9adb1915'
  fn: symbol()(string)
  is: ETF
  says: the token's symbol is ETF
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
- who: r-1e9707b3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token (Ethereum ETF) at 0x1e9707b33f3bedffec86378ed543666b9adb1915: permit recovers the signer
    with ecrecover and requires it to equal the owner (Token.sol lines 70, 93); approve (line 30) sets the caller''s
    own allowance. LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes real code loses only permit;
    approve still works. At block 26,438,999 totalSupply is 1e27 and the sole holder is the Arbitrum L1 ERC20 gateway.
    The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Token permit recovers the signer with ecrecover and requires it to equal the owner (lines 70, 93), while approve sets the caller's own allowance (line 30); the PQ-19 migration notice holds."
  claims: "aeacce70f2da221f065c5261c35a0d2d658a6a14f51874c22acee25703c7aceb"
related: []
---

## What happens

The Ethereum ETF token lets a holder set a spender's allowance with an ECDSA signature (permit) or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Direct approve still works, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x1e9707b33f3bedffec86378ed543666b9adb1915#code) recovers the signer with ECDSA and requires it to equal the holder.
- [approve](https://etherscan.io/address/0x1e9707b33f3bedffec86378ed543666b9adb1915#code) sets the caller's own allowance and takes no signature.
- [The code](https://etherscan.io/address/0x1e9707b33f3bedffec86378ed543666b9adb1915#code) has no ERC-1271 isValidSignature selector; permit only recovers the signer with ECDSA.

## Reviewer notes

### Mechanism

permit (Token.sol, lines 59-97) hashes the EIP-712 Permit message with nonces[owner]++ and calls ecrecover at line 70; line 93 requires the recovered address to be non-zero and equal to owner, and line 94 sets allowance[recoveredAddress][spender]. approve (Token.sol, lines 29-33) sets allowance[msg.sender][spender] directly with no signature. Neither isValidSignature selector is in the runtime code, so the holder's account is never asked. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so permit stops working for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed-gas signature check: the bytecode makes its STATICCALL to 0x01 after GAS (offsets 0xa08-0xa09), not with a constant below 6,100.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the bytecode and permit has no such branch (Token.sol, lines 59-97).
- Ruled out: another signed function: permit is the only function in the source that calls ecrecover.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000 base units; 2 other addresses run this code and are not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
