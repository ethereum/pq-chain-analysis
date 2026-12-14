---
id: safel2-b9e4ae7f-sender-gas-limits
format: 2
title: Safe transactions with tight gas limits fail once EIP-8151 raises recovery cost
status: confirmed
severity: LOW
justification: A sender's tight limit falls short once recovery costs more; the sender fixes it by raising its gas
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9e4ae7fbbf1fff122af72871295e050840e4db1'
  name: SafeL2
  code: verified
  code_url: https://etherscan.io/address/0x29fcb43b46531bca003ddc8fcb67ffe91900c762#code
  proxy_of: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  copies: 39586
  family: 9a69c84f36e5dc4b8bd01609501dd9e6
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: 'Re-estimate execTransaction gas limits under EIP-8151: one transaction''s limit falls short of the new
  recovery cost.'
evidence_level: executed
checks:
- id: delegate
  source: '0xb9e4ae7fbbf1fff122af72871295e050840e4db1'
  file: contracts/proxies/SafeProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call with all gas
  for:
  - evidence-1
  - justification
  - what
- id: slot0
  storage: '0xb9e4ae7fbbf1fff122af72871295e050840e4db1'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000029fcb43b46531bca003ddc8fcb67ffe91900c762'
  says: this Safe runs singleton 0x29fcb43b46531bca003ddc8fcb67ffe91900c762
  for:
  - notes
- id: version
  call: '0xb9e4ae7fbbf1fff122af72871295e050840e4db1'
  fn: VERSION()(string)
  args: []
  is: 1.4.1
  says: this Safe runs Safe 1.4.1
  for:
  - notes
- id: ecrecover
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: owner signatures with v 27 or 28 are recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 331
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered address must be an owner
  for:
  - notes
- id: gas-all
  bytecode: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  has: 840390855afa
  says: 'the singleton''s recovery STATICCALL is given GAS: no fixed gas amount'
  for:
  - evidence-1
  - justification
  - what
- id: gs013
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 207
  has: require(success || safeTxGas != 0 || gasPrice != 0, "GS013");
  says: with safeTxGas 0 and gasPrice 0 the inner call must succeed
  for:
  - notes
- id: threshold
  call: '0xb9e4ae7fbbf1fff122af72871295e050840e4db1'
  fn: getThreshold()(uint256)
  args: []
  is: '1'
  says: one owner signature is required
  for:
  - what
- id: owners
  call: '0xb9e4ae7fbbf1fff122af72871295e050840e4db1'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x9ce81707ac95442305DBD04E45bCf10e0Fe47989'
  - '0x02BdaCb2c3BAA8a12D3957f3bd8637d6d2b35f10'
  says: the Safe has two owners
  for:
  - what
- id: owner1-code
  code: '0x9ce81707ac95442305dbd04e45bcf10e0fe47989'
  is: empty
  says: the owner recovered in this Safe's transactions has no code
  for:
  - notes
- id: owner2-code
  code: '0x02bdacb2c3baa8a12d3957f3bd8637d6d2b35f10'
  is: empty
  says: the second owner has no code
  for:
  - notes
- id: tight-tx
  tx: '0xcca69e3dab7f1962fb8cccd8001704427e6af58e5352773fa77c93aed9db3674'
  to: '0xb9e4ae7fbbf1fff122af72871295e050840e4db1'
  ok: true
  says: this transaction to the Safe succeeded
  for:
  - action
  - evidence-2
  - what
- id: r-today
  replay: '0xcca69e3dab7f1962fb8cccd8001704427e6af58e5352773fa77c93aed9db3674'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-2
  - what
- id: r-8151
  replay: '0xcca69e3dab7f1962fb8cccd8001704427e6af58e5352773fa77c93aed9db3674'
  run: eip8151
  ok: false
  says: under EIP-8151 as sent, the transaction fails
  for:
  - evidence-2
  - justification
  - what
- id: r-more
  replay: '0xcca69e3dab7f1962fb8cccd8001704427e6af58e5352773fa77c93aed9db3674'
  run: eip8151_more_gas
  ok: true
  says: under EIP-8151 with 300,000 more gas the run passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  call: '0xb9e4ae7fbbf1fff122af72871295e050840e4db1'
  fn: isOwner(address)(bool)
  args:
  - '0xe4994082a0e7f38b565e6c5f4afd608de5eddfbb'
  is: 'false'
  says: the tight transaction's sender is not an owner
  for:
  - notes
- id: last
  tx: '0xb39bbace0c39a6b2f237e96676ec0d2c5c2628ac89e577461e8d7815aeef550a'
  to: '0xb9e4ae7fbbf1fff122af72871295e050840e4db1'
  ok: true
  says: this Safe's last traced transaction, block 26,392,218, succeeded
  for:
  - what
- id: inner-owner
  call: '0x5f2b6e70aa6a217e9ecd1ed7d0f8f38ce9a348a2'
  fn: isOwner(address)(bool)
  args:
  - '0xb9e4ae7fbbf1fff122af72871295e050840e4db1'
  is: 'true'
  says: this Safe is an owner of the Safe it approved a hash on
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b9e4ae7f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: check tight-tx: a tx check reads only `to` and the outcome, yet its says names limit 92,962 and
    use 92,014; it should say only that the transaction to the Safe succeeded; check r-more: a replay check reads
    only ok, yet its says names 95,114 used; it should say only that it passes with 300,000 more gas (card text
    itself holds: receipt 92,014/92,962, dossier more-gas run 95,114) (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept at LOW (PQ-18): SafeL2 1.4.1 transaction fails under EIP-8151 at its own gas limit and passes
    with more gas; no budget fixed in code. Refuter''s two objections (checks'' says named amounts they do not read)
    were fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d5451eb5b9841a6f84980d015588f22d5c7bb03facf1ada95cb6cc12870b4a45"
related: []
---

## What happens

This Safe acts when one of its two owners signs; it recovers the signature with ecrecover, given all gas. It is in use: its last traced transaction, in block 26,392,218, succeeded. One real transaction had a tight limit; replayed under EIP-8151 as sent it fails, and with more gas it passes.

## Evidence

- [execTransaction](https://etherscan.io/address/0x29fcb43b46531bca003ddc8fcb67ffe91900c762#code) recovers owner signatures with ecrecover, given all remaining gas; no amount is fixed.
- [A real transaction](https://etherscan.io/tx/0xcca69e3dab7f1962fb8cccd8001704427e6af58e5352773fa77c93aed9db3674) succeeded; replayed under EIP-8151 it fails as sent and passes with 300,000 more gas.

## Reviewer notes

### Mechanism

The proxy delegates every call to singleton 0x29fcb43b46531bca003ddc8fcb67ffe91900c762 (SafeL2 1.4.1) with all gas (SafeProxy.sol line 42). execTransaction (Safe.sol 139-215) bumps the nonce and calls checkSignatures (172); a v 27/28 signature goes to ecrecover (329), compiled as a STATICCALL given GAS, and must recover an owner (331). Line 197 (GS010) then requires gas for safeTxGas; with safeTxGas 0 and gasPrice 0 the inner call gets gasleft() - 2500 (203) and must succeed (207, GS013). The Safe needs 1 of 2 owners, both with no code. Tx 0xcca69e3d...3674 (block 26,342,415) was sent by 0xe4994082a0e7f38b565e6c5f4afd608de5eddfbb, not an owner, with safeTxGas 0, gasPrice 0 and one v=27 signature; it used nearly its whole gas limit. Under EIP-8151 as sent the replay fails; with 300,000 more gas it passes. The cold recovery of an account with no code costs more under EIP-8151, so the inner call runs short and GS013 or out-of-gas reverts it.

### Checks

- Header facts: this address alone, at block 26,438,999; 39,586 addresses run this code.
- Ruled out: a gas amount fixed in the code: the proxy delegates with gas() (SafeProxy.sol line 42) and the singleton's recovery STATICCALL takes GAS (bytecode 840390855afa; code hash 0xb1f926978a0f44a2c0ec8fe822418ae969bd8c3f18d61e5103100339894f81ff, as in the dossier).
- Ruled out: another signed step in 0xcca69e3d...3674: its inner call is approveHash on Safe 0x5f2b6e70aa6a217e9ecd1ed7d0f8f38ce9a348a2, of which this Safe is an owner; approveHash checks only msg.sender (Safe.sol 342-345 in 1.4.1; 0x5f2b6e70aa6a217e9ecd1ed7d0f8f38ce9a348a2 runs 1.3.0), so no other signature is checked.
- Ruled out: a lasting stop: this Safe's latest traced transactions 0xb39bbace0c39a6b2f237e96676ec0d2c5c2628ac89e577461e8d7815aeef550a and 0x358c4f21cafdaaddd1d044cf6f6391b3a0b2b73478e9f658de0126d643afa3da, sent by 0xd563e14b112df46d1db3a75d6d4970692d4515fb, set limits 139,461 and 139,443 and used 92,026 and 92,014; only the one transaction from 0xe4994082a0e7f38b565e6c5f4afd608de5eddfbb measured tight.
- Ruled out: copies: 39,586 addresses run this proxy code; this card is this address's own state and transaction.
- Ruled out: the owners' migration notice (signed shortcut lost for an owner whose account takes real code) is a separate issue, not folded here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
