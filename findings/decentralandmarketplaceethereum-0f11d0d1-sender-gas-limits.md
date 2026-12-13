---
id: decentralandmarketplaceethereum-0f11d0d1-sender-gas-limits
format: 2
title: Decentraland marketplace trades estimated before EIP-8151 run out of gas
status: candidate
severity: LOW
justification: A real trade sent with a tight gas limit runs out of gas under EIP-8151; re-estimating the limit
  fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f11d0d1671519683bd48abf3dbe779e300941cd'
  name: DecentralandMarketplaceEthereum
  project: decentraland
  code: verified
  code_url: https://etherscan.io/address/0x0f11d0d1671519683bd48abf3dbe779e300941cd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9a6ebe7e2a7722f8200d0ffb63a1f6406a0d7dce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 99
impact: liveness
action: Tell trade senders to re-estimate gas limits under EIP-8151; a real trade sent with a tight limit runs out
  of gas.
evidence_level: executed
checks:
- id: team
  source: '0x0f11d0d1671519683bd48abf3dbe779e300941cd'
  file: src/marketplace/DecentralandMarketplaceEthereum.sol
  line: 16
  has: Decentraland Marketplace contract for the Ethereum network assets
  says: the verified source names Decentraland as the marketplace's team
  for:
  - project
- id: accept
  source: '0x0f11d0d1671519683bd48abf3dbe779e300941cd'
  file: src/marketplace/Marketplace.sol
  line: 51
  has: function accept(Trade[] calldata _trades) external whenNotPaused nonReentrant
  says: 'accept is external: anyone can submit a signed trade, and the caller is the buyer'
  for:
  - evidence-1
  - what
- id: verify
  source: '0x0f11d0d1671519683bd48abf3dbe779e300941cd'
  file: src/marketplace/Marketplace.sol
  line: 121
  has: _verifySignature(_hashTrade(_trade), _trade.signature, _signer);
  says: each trade's signature is checked over its EIP-712 digest
  for:
  - evidence-1
  - what
- id: sigcheck
  source: '0x0f11d0d1671519683bd48abf3dbe779e300941cd'
  file: src/common/Signatures.sol
  line: 66
  has: SignatureChecker.isValidSignatureNow(_signer, _hashTypedDataV4(_typeHash), _signature)
  says: the seller's signature is checked with SignatureChecker
  for:
  - evidence-1
  - what
- id: tryrecover
  source: '0x0f11d0d1671519683bd48abf3dbe779e300941cd'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: 'the recovery is the ecrecover precompile, given all remaining gas: no amount is fixed in code'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: resend
  source: '0x0f11d0d1671519683bd48abf3dbe779e300941cd'
  file: src/marketplace/Marketplace.sol
  lines:
  - 110
  - 116
  has: signatureUses[hashedTradeWithSigner]++;
  says: a trade's use is recorded only after its signature check, so a failed send leaves it unused
  for:
  - what
- id: tx
  tx: '0x150df24ad247e83b2bc66753cd02d8e97dab8b707daf833797d74e3100e8378e'
  to: '0x0f11d0d1671519683bd48abf3dbe779e300941cd'
  ok: true
  says: a real accept sent directly to this address succeeds today (limit 298,511, used 285,438)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: traded
  logs: '0x0f11d0d1671519683bd48abf3dbe779e300941cd'
  topic: '0x71dc7036c75ab7570a8b79d4a452c5a4d3ac4fdf0b2cc58d518d979f0ec557ff'
  from: 26437980
  to: 26437980
  count: 1
  has: 21103f779e3e69dcadfc78c0d472ad6cc591fa7b
  says: in that block this marketplace accepted one trade, the one signed by 0x2110...1fA7B
  for:
  - evidence-2
- id: r-today
  replay: '0x150df24ad247e83b2bc66753cd02d8e97dab8b707daf833797d74e3100e8378e'
  run: today
  ok: true
  says: replayed today the trade reproduces its receipt (285,438 gas)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x150df24ad247e83b2bc66753cd02d8e97dab8b707daf833797d74e3100e8378e'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 298,511 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  code: '0xbf38f4174b1e86fb6baac287209bbc7b0524f9d9'
  is: empty
  says: the trade's sender is a plain account that sets its own gas limit
  for:
  - action
- id: signer
  code: '0x21103f779e3e69dcadfc78c0d472ad6cc591fa7b'
  is: empty
  says: the seller has no code, so the recovery returns it under both rules
  for:
  - notes
- id: paused
  call: '0x0f11d0d1671519683bd48abf3dbe779e300941cd'
  fn: paused()(bool)
  is: false
  says: the marketplace is not paused at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 charges 3,100 more for a cold successful recovery
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f11d0d1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW, PQ-18 (breaks at activation), a candidate because no eip8151_more_gas run exists. The trade
    0x150df24a calls this address alone with one accept, one signature and empty external checks, so its own ECDSA
    recovery is the only signature check; the receipt''s 285,438 used is net of a refund and an eth_call bisection
    puts the least passing limit at 298,017 (494 spare), under the 3,100 a cold recovery adds. The refuter agreed;
    its notes: the tx check''s says should not be read as the margin, the title reads broader than the one trade,
    and the trade''s expiry (2026-12-20) bounds ''can be resent''. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accept's only signature check is this contract's ecrecover given all gas; the tx succeeds today and its EIP-8151 replay runs out of gas at the 298,511 limit; sender and seller have no code"
  claims: "f74f9a37032c4808712072c780dbcd1bdc3114762ff0ea42e8749cb5f589f6f6"
related: []
---

## What happens

This marketplace accepts signed trades: a seller signs one, a buyer submits it, and each trade takes one ECDSA recovery. Under EIP-8151 a recovery costs up to 3,100 gas more, so a real trade sent with a tight limit runs out of gas; the trade stays unused and can be resent with a higher limit.

## Evidence

- [accept](https://etherscan.io/address/0x0f11d0d1671519683bd48abf3dbe779e300941cd#code) checks each trade's seller signature with SignatureChecker and ECDSA.tryRecover, which calls the ecrecover precompile.
- [This trade](https://etherscan.io/tx/0x150df24ad247e83b2bc66753cd02d8e97dab8b707daf833797d74e3100e8378e) succeeds today and runs out of gas replayed under EIP-8151 at its 298,511 gas limit.

## Reviewer notes

### Mechanism

accept(Trade[]) (Marketplace.sol 51-59) takes a caller-supplied trade list; _verifyTrade (98-117) hashes each trade and calls _verifyTradeSignature (120-122), which calls _verifySignature (Signatures.sol 65-69): SignatureChecker.isValidSignatureNow (OZ SignatureChecker.sol 22-27) runs ECDSA.tryRecover first, whose ecrecover (ECDSA.sol 142) is the precompile call, given all remaining gas; the code fixes no amount. Tx 0x150df24a (block 26,437,980) sends one accept here from 0xBf38...f9D9 (no code): one trade, one 65-byte signature by 0x2110...1fA7B (no code), no external checks, so this contract's recovery is the only signature check in it. Limit 298,511; the receipt's 285,438 is net of a refund (an eth_call bisection at block 26,437,979 needs 298,017), so the spare gas is under the 3,100 a cold recovery adds. The replay reproduces today's receipt and runs out of gas under EIP-8151 at the limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery is Solidity's ecrecover builtin (ECDSA.sol 142), given all remaining gas, and the scan records no gas constant for it.
- Ruled out: code at the seller: 0x2110...1fA7B has none at the block, so EIP-8151 still returns it; the failure is the higher price, not a missing recovery (the replay with code at the seller reverts early, a different run).
- Ruled out: a second signature check in the transaction: it calls this address alone (tx check), its calldata holds one trade with one signature and no external checks, and its logs are the LAND and MANA transfers plus this contract's Traded event.
- Ruled out: another address running this code: the row's copies count is 1, so this address alone is in use.
- Ruled out: the sender's limit as the cause: the EIP-8151 run stops exactly at the 298,511 limit, out of gas; no replay with more gas is on record, so that a higher limit passes rests on the code forwarding all gas and stays a question.
- Ruled out: a seller migration notice: a seller whose account takes real code is still accepted through ERC-1271, which SignatureChecker tries after ECDSA (SignatureChecker.sol 22-27).

### Questions

- No replay of this transaction with more gas (run eip8151_more_gas) is on record: does it pass with 300,000 more gas? The card rests on the recovery getting all remaining gas, not a fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
