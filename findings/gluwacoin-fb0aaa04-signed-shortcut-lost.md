---
id: gluwacoin-fb0aaa04-signed-shortcut-lost
format: 2
title: Gluwacoin holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed path, and only by moving its account to real code; transfer still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  name: Gluwacoin
  label: 'Gluwacoin: USD-G Token'
  code: verified
  code_url: https://etherscan.io/address/0xfb0aaa0432112779d9ac483d9d5e3961ece18eec#code
  copies: 3
  family: 7167e6d48e95ddaeec0fa7f87e65a7b3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell USD-G holders whose accounts will take real code to move tokens with the plain transfer; signed transfers
  and reserves fail for them.
evidence_level: source
checks:
- id: validate
  source: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  file: Gluwacoin.sol
  lines:
  - 288
  - 299
  has: require(_signer == _from, "Invalid signature");
  says: validateSignature reverts unless the address ECDSA recovers is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  file: ECDSA.sol
  line: 90
  has: return ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with all remaining gas
  for:
  - evidence-1
  - what
- id: signed-transfer
  source: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  file: Gluwacoin.sol
  lines:
  - 148
  - 168
  has: validateSignature(hash, _from, _nonce, _sig);
  says: the signed transfer moves the named holder's tokens after validateSignature
  for:
  - justification
  - what
- id: reserve
  source: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  file: Gluwacoin.sol
  lines:
  - 227
  - 245
  has: validateSignature(hash, _from, _nonce, _sig);
  says: reserve sets aside the named holder's tokens after validateSignature
  for:
  - action
  - what
- id: direct-transfer
  source: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  file: Gluwacoin.sol
  lines:
  - 135
  - 146
  has: _balances[msg.sender] = _balances[msg.sender].subtract(_value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  fn: totalSupply()(uint256)
  is: '560737908244909127648016'
  says: about 560,738 USD-G (18 decimals) are in supply at the block
  for:
  - what
- id: recent-signed
  logs: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  topic: '0x2af71f10069c28afc67c3752e87e0e4616a97948d33c8f404a856c0c334b3e01'
  from: 26437000
  to: 26438999
  count: 0
  says: no NonceUsed event, so no signed transfer or reserve, in blocks 26,437,000 to 26,438,999
  for:
  - what
- id: last-window
  logs: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  topic: '0x2af71f10069c28afc67c3752e87e0e4616a97948d33c8f404a856c0c334b3e01'
  from: 13628001
  to: 13630000
  count: 1
  says: one NonceUsed event, a signed call, in blocks 13,628,001 to 13,630,000
  for:
  - evidence-3
  - what
- id: old-tx
  tx: '0x1519877e132ec7c3630e328a506e98f91489066a2f84b461acc5ca0f1e2b321a'
  to: '0xfb0aaa0432112779d9ac483d9d5e3961ece18eec'
  ok: true
  says: this transaction to the token succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb0aaa04, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Gluwacoin signed transfer and reserve are ECDSA-only, plain transfer
    open; the refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6e68836588b7234813c21d1cd339df54bbc781b1cd0fcbbeba9aeb88b06b3a4d"
related: []
---

## What happens

Gluwacoin moves tokens by transfer, or by signed transfer or reserve if ECDSA recovers the holder. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps it. It is dormant (no signed use in the last 2,000 blocks); any holder of the 560,738 tokens can still use it.

## Evidence

- [validateSignature](https://etherscan.io/address/0xfb0aaa0432112779d9ac483d9d5e3961ece18eec#code) recovers the signer with ECDSA and reverts unless it is the holder named in the call.
- [transfer](https://etherscan.io/address/0xfb0aaa0432112779d9ac483d9d5e3961ece18eec#code) moves the caller's own tokens with no signature.
- [A signed reserve](https://etherscan.io/tx/0x1519877e132ec7c3630e328a506e98f91489066a2f84b461acc5ca0f1e2b321a) went through at block 13,630,000.

## Reviewer notes

### Mechanism

transfer(from,to,value,fee,nonce,sig) (Gluwacoin.sol lines 148-168) and reserve (lines 227-245) hash their arguments with the token's address and call validateSignature (lines 288-299), which recovers the signer of the eth_sign hash with ECDSA.recover (ECDSA.sol, ecrecover at line 90, all remaining gas) and requires it to equal _from, then marks the nonce used and emits NonceUsed. There is no ERC-1271 branch and neither isValidSignature selector is in the runtime code. Under EIP-8151 ecrecover returns nothing for a holder with real code, recover yields no match and both signed functions revert for that holder. transfer(to,value) (lines 135-146) and approve/transferFrom move the same balance by direct call. execute (lines 247-269) completes an existing reservation without re-checking the signature, so active reservations are not voided. At block 26,438,999 totalSupply is 560,737.9 USD-G; no NonceUsed or Transfer event in blocks 26,437,000-26,438,999; a NonceUsed event at block 13,630,000 from a reserve call.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: validateSignature has none (lines 288-299) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount.
- Ruled out: a signature re-checked later: execute completes a stored reservation from its executor without recovering again, and reclaim needs no signature.
- Ruled out: an unused implementation: not a proxy, and 560,737.9 USD-G are in supply at this address.
- Ruled out: other copies of this code (the family has 3 addresses) are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
