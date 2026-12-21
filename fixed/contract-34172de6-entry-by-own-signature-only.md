---
id: contract-34172de6-entry-by-own-signature-only
format: 2
title: Escrow buyer whose account takes real code can no longer claim it
status: candidate
severity: INFORMATIONAL
justification: A claim needs the buyer's own ECDSA signature; it breaks only if the buyer moves to real code.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34172de6041484eb90af6907d1c27b25959853e3'
  code: decompiled
  code_url: code/0xbfc56b13469a6137efc512797118467a60fc47042b97ddb8c60511787b95fd7a.sol
  copies: 64
  family: dcc3779a0e0d809ccac976451bd30f33
value:
  usd: 1805
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: claim-sel
  selector: '0x34172de6041484eb90af6907d1c27b25959853e3'
  fn: claim(address,bytes32,uint8,bytes32,bytes32)
  says: the code has the claim function
  for:
  - justification
  - what
- id: return-sel
  selector: '0x34172de6041484eb90af6907d1c27b25959853e3'
  fn: returnFunds()
  says: the code has returnFunds
  for:
  - what
- id: sig-string
  bytecode: '0x34172de6041484eb90af6907d1c27b25959853e3'
  has: 696e76616c696420636c61696d207369676e6174757265
  says: the code holds the revert 'invalid claim signature' of the signature check
  for:
  - evidence-1
  - justification
  - what
- id: oracle-const
  bytecode: '0x34172de6041484eb90af6907d1c27b25959853e3'
  has: 75d802b5ce522e8baf2a41a7be0fb2f0d69b930a
  says: the oracle address is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: return-string
  bytecode: '0x34172de6041484eb90af6907d1c27b25959853e3'
  has: 6f6e6c792073656c6c6572206f7220746865206f7261636c65
  says: returnFunds is open to the seller or the oracle
  for:
  - what
- id: allgas
  bytecode: '0x34172de6041484eb90af6907d1c27b25959853e3'
  has: 6000865af115801561
  says: the recovery call forwards all remaining gas
  for:
  - what
- id: unclaimed
  storage: '0x34172de6041484eb90af6907d1c27b25959853e3'
  slot: '0x0'
  is: 0
  says: no buyer is recorded
  for:
  - what
- id: expiry
  storage: '0x34172de6041484eb90af6907d1c27b25959853e3'
  slot: '0x2'
  is: '0x5c47418e'
  says: the expiry time is 2019-01-22
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x34172de6041484eb90af6907d1c27b25959853e3'
  is: '1000000000000000000'
  says: the escrow holds 1 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34172de6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified escrow (1 ETH): the buyer''s own ECDSA signature, submitted by a fixed oracle, records
    the buyer as claimant; a separate oracle-only call pays out, so PQ-21, not PQ-16. Claim never checks expiry
    (expired January 2019; no buyer set; returnFunds would refund the seller), so the path stays open. Re-rated
    from LOW to INFORMATIONAL PQ-21. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on checks that pass at the block: claim is oracle-only, records the named buyer only when ecrecover returns it, and forwards all gas; the escrow holds 1 ETH, is unclaimed and past its expiry, and returnFunds stays open. Registering by one's own signature with no direct path is PQ-21, an INFORMATIONAL migration notice."
  claims: "de2a6450d2281f09f4aaf44f81d5cd22b752ec9edacfa045b44c9e084c3f462e"
related: []
---

## What happens

This escrow holds 1 ETH; a buyer claims it by its own signature, which a fixed oracle account submits. A buyer whose account takes real code cannot claim; an EIP-7702 delegation keeps working. No buyer has claimed; it expired in January 2019, and the seller or oracle can return the funds.

## Evidence

- The [code](https://etherscan.io/address/0x34172de6041484eb90af6907d1c27b25959853e3#code) rejects a claim whose signature does not recover the named buyer, and accepts claims only from the oracle.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. claim(address,bytes32,uint8,bytes32,bytes32) (0xe30e1f4d) requires msg.sender to be the constant 0x75d802b5ce522e8baf2a41a7be0fb2f0d69b930a ('only the oracle can call this'), requires slot 0 (buyer) empty ('escrow already claimed'), recovers (v,r,s) over the given hash with ecrecover (all gas forwarded) and requires the result to equal the address argument ('invalid claim signature'), then stores it as buyer. 0x86d1a69f (oracle only, buyer set) selfdestructs to the buyer. returnFunds() (0x1eb5ea2e, seller or oracle, after the time in slot 2) selfdestructs to the seller in slot 1. No ERC-1271 path; no direct call lets a buyer register itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 64 addresses run this code.
- Ruled out: an ERC-1271 or caller path for the buyer: claim only accepts the oracle as sender and only a recovered signature as the buyer.
- Ruled out: fixed gas: the recovery call forwards all gas (GAS CALL).
- Ruled out: proxy: none read by the tool; the code has no delegatecall.

### Questions

- Who the intended buyer is, and whether the oracle service still submits claims: the oracle account last sent a transaction between blocks 12,000,000 and 20,000,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
