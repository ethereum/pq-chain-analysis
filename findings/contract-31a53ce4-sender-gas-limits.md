---
id: contract-31a53ce4-sender-gas-limits
format: 2
title: Wegens NFT calls with today's tight gas limits revert under EIP-8151
status: candidate
severity: LOW
justification: A real call reverts under EIP-8151 at its sender's gas limit; the code fixes no gas amount, so senders
  can fix it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  code: decompiled
  code_url: code/0xd5bc851730a6d39c029e438572ed95cf908ef21abd8a73a6cd38d167c780ae85.sol
  proxy_of: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  copies: 2
  family: 06d3918388a179d5f0ad732210be0f40
  upgradeable: 'yes'
  admin: '0x9a1624365327bc41be80ffac25ee272637ca7362'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1840
impact: liveness
action: Re-estimate gas limits for calls to this contract under EIP-8151 instead of reusing today's estimates.
evidence_level: executed
checks:
- id: name
  call: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  fn: name()(string)
  is: Wegens
  says: the contract's name on chain is Wegens
  for:
  - what
- id: recover-all-gas
  bytecode: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with GAS, all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxy-all-gas
  source: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy forwards all gas to the implementation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx
  tx: '0x9950c39b07eb8ce70aa8036ad0e732138a9d2e82e5a7b2d35c474a5274bca368'
  to: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  ok: true
  says: a real call to this address succeeded on chain
  for:
  - evidence-1
  - what
- id: replay-today
  replay: '0x9950c39b07eb8ce70aa8036ad0e732138a9d2e82e5a7b2d35c474a5274bca368'
  run: today
  ok: true
  says: the fork engine reproduces the success under today's rules
  for:
  - evidence-1
  - justification
  - what
- id: replay-8151
  replay: '0x9950c39b07eb8ce70aa8036ad0e732138a9d2e82e5a7b2d35c474a5274bca368'
  run: eip8151
  ok: false
  says: under EIP-8151, with the sender's own gas limit, the same transaction reverts
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57g-31a53ce4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Wegens NFT proxy: proxy and implementation forward all remaining gas, including to ecrecover; the
    real claim 0x9950c39b succeeds today and reverts under EIP-8151 after 344,884 of its 349,826 gas, the remainder
    about the 1/64 the proxy keeps, so the cause is the sender''s gas limit. LOW, PQ-18, kept. No more-gas replay
    in the dossier, so ''more gas fixes it'' rests on the arithmetic and the card stays a candidate naming no figure.
    Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: proxy forwards gas() and implementation recovers with GAS STATICCALL, no fixed amount; replays from the dossier not in the published record"
  claims: "15750d21728a5104ef1ff70f42ab7d95f1dcdc3a86745ad4a24df8a077cfb387"
related: []
---

## What happens

The Wegens NFT contract recovers a signature with ecrecover in the call its users send, and passes all remaining gas to that recovery. A real call that succeeded on chain reverts when replayed under EIP-8151 with the gas limit its sender chose.

## Evidence

- [This transaction](https://etherscan.io/tx/0x9950c39b07eb8ce70aa8036ad0e732138a9d2e82e5a7b2d35c474a5274bca368) succeeded on chain and reverts when replayed under EIP-8151 with the same gas limit.
- The [contract's code](https://etherscan.io/address/0x3bdfe8e35e6c879ada528c707e02d28d2728a67a#code) gives the signature recovery all remaining gas, and its proxy forwards all gas to that code.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose fallback delegatecalls the implementation with gas() (Proxy.sol line 31). The implementation (unverified) recovers a signature through the ecrecover precompile with GAS STATICCALL at offset 0x2942, so it fixes no gas amount. Real calls use selector 0xaca828ec; the decompiler shows it as a signed claim that checks the caller against the signed data, which is only a lead. Transaction 0x9950c39b (gas limit 349,826) used 342,060 gas; replayed under EIP-8151 it reverts after 344,884, about 4,900 below its limit, which fits the implementation running out of gas inside the proxy's delegatecall while the proxy keeps 1/64. In that run the signer 0x43c2e385 has no code, and the run with that signer delegated reverts at the same gas, so the higher recovery price is the only change that applies.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a constant gas amount given to the precompile: the only ecrecover STATICCALL is preceded by GAS (implementation bytecode), and the proxy delegatecall uses gas().
- Ruled out: a failure caused by the signer having code: in the plain EIP-8151 run the signer 0x43c2e385 has no code (nonce 0), and the delegated-signer run reverts at the same gas 344,884.
- Ruled out: the second replay 0x2be7491d (same sender, gas limit 349,813, used 342,048) behaves the same: ok today, reverts under EIP-8151; not cited separately.
- Ruled out: the replay with the signer holding real code reverts early (57,709 gas): that is the separate rotate-signer notice on this contract, not this card.

### Questions

- No replay with a higher gas limit is in the dossier: does 0x9950c39b07eb8ce70aa8036ad0e732138a9d2e82e5a7b2d35c474a5274bca368 succeed under EIP-8151 with 300,000 more gas (run eip8151_more_gas), and how much more gas than today does it use? Until then, that more gas fixes it rests on the code forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
