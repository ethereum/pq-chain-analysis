---
id: contract-b9313ff5-sender-gas-limits
format: 2
title: Signed token trades sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A real trade with a tight gas limit fails under the change; the check gets all gas, so the sender's
  limit decides.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  code: decompiled
  code_url: code/0x9b1fa34923198997851d050688628c1761e5b5ff785805970b2c239ae51c729f.sol
  proxy_of: '0x2aa5eccd58a90fc5454b2395f7a3a8bdc79b9982'
  copies: 2
  family: 67a2d77b2e2be9821866ad0447d09618
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Re-estimate the gas limit of signed trade transactions under EIP-8151 instead of reusing today's estimates.
evidence_level: executed
checks:
- id: domain
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b9313ff552b942ec3d8a996af7c522c95c7cbc9f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000d525741546f6b656e547261646500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the contract's EIP-712 domain name on chain is RWATokenTrade
  for:
  - what
- id: role
  call: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xcd1a9872ae7bcb0e8df5fed98b4849bdbe5c371c'
  is: true
  says: the address real trades recover holds SIGNER_ROLE
  for:
  - what
- id: signercode
  replay: '0xdd570c346be4f1865e3e4d118e6373469571b50d31191072010254adba0830ad'
  run: eip8151_signer_code
  ok: false
  says: the trade reverts when the signer's account has real code, so it depends on the recovered signature
  for:
  - what
- id: usdc
  logs: '0xe5ad00445f419dd050dede75575bb763160ab17c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26433216
  to: 26433216
  has: 38bfa57f5fe5fa06763acad1a4606d3b8ba0de76
  says: in the trade's block USDC moves from the trade's sender
  for:
  - what
  - whose
- id: tdis
  logs: '0xec5838915365e89b8ea4c8f1882c7b7d4b9ee805'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26433216
  to: 26433216
  has: 38bfa57f5fe5fa06763acad1a4606d3b8ba0de76
  says: in the trade's block tDIS moves to the trade's sender
  for:
  - what
  - whose
- id: tx
  tx: '0xdd570c346be4f1865e3e4d118e6373469571b50d31191072010254adba0830ad'
  to: '0xb9313ff552b942ec3d8a996af7c522c95c7cbc9f'
  ok: true
  says: the trade was sent to this contract and succeeded
  for:
  - evidence-1
- id: today
  replay: '0xdd570c346be4f1865e3e4d118e6373469571b50d31191072010254adba0830ad'
  run: today
  ok: true
  says: replayed under today's rules the trade succeeds as in its receipt
  for:
  - evidence-1
  - justification
  - what
- id: eip8151
  replay: '0xdd570c346be4f1865e3e4d118e6373469571b50d31191072010254adba0830ad'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with its sender's gas limit the trade fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0x2aa5eccd58a90fc5454b2395f7a3a8bdc79b9982'
  has: 606082015282805260015afa
  says: the call to the recovery precompile 0x01 is a STATICCALL given all remaining gas (GAS), not a constant
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9313ff5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: RWATokenTrade proxy whose trade recovers the SIGNER_ROLE key''s signature with all remaining gas;
    real trade 0xdd570c34 (limit 434,528) fails under EIP-8151 late, out of gas, on its sender''s limit: PQ-18,
    LOW. Candidate: no more-gas replay. Refuter agreed (gas left at the revert is about 1/64 of what the proxy forwards);
    no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allgas shows the recovery gets all gas; trade 0xdd570c34 succeeded and its replay fails late under EIP-8151 at the sender's 434,528 limit"
  claims: "f7271d0b6911ec9dc533f40160b13512d549e3e77c85c82b166fc3aa4d7f821a"
related: []
---

## What happens

This trade contract (RWATokenTrade) gives buyers tDIS tokens for USDC on a quote signed by its signer role, checked with ECDSA. A real trade sent with a tight gas limit fails when replayed under EIP-8151. The check gets all remaining gas, so the sender's limit decides.

## Evidence

- [This trade](https://etherscan.io/tx/0xdd570c346be4f1865e3e4d118e6373469571b50d31191072010254adba0830ad) succeeded, and fails when replayed under EIP-8151 with its sender's gas limit.
- The [contract's code](https://etherscan.io/address/0x2aa5eccd58a90fc5454b2395f7a3a8bdc79b9982#code) calls the signature check with all remaining gas, not a fixed amount.

## Reviewer notes

### Mechanism

Unverified UUPS implementation 0x2aa5...9982 behind an ERC-1967 proxy; read from bytecode and a decompiler. The trade function (selector 0x801e6da3) takes a quote (nonce, amounts, tDIS and USDC, deadline, salt) with an ECDSA signature and a second signed attestation that the SanityCheckOracle 0x4d54...ebbe checks. The only call to the precompile in the implementation is PUSH1 0x01 GAS STATICCALL, so it gets all remaining gas. Real trades recover 0xcd1a...371c, which holds SIGNER_ROLE at the block and has no code. In tx 0xdd570c34 the sender gave 434,528 gas and the receipt used 402,739 (after refunds). The study's replay under EIP-8151 reverts after using 428,281 gas, near the limit, while the run with code at the signer reverts early (108,740); with an EIP-7702 delegation at the signer it fails at the same 428,281, so the signer's code is not the cause. The oracle's log comes first in the receipt, so its check runs early; a refusal there would also revert early. The trade also calls the RWATokenManager 0x3bad...aac8, which mints tDIS.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the only STATICCALL to the precompile in the implementation is preceded by GAS (bytecode 606082015282805260015afa), so the code fixes no amount itself.
- Ruled out: code at the signer: 0xcd1a...371c has no code at the block, and the replay with an EIP-7702 delegation there fails exactly as the plain EIP-8151 run, at the gas limit.
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: the signer key as a migration notice: it is a role that can be reassigned; that is the separate rotate-signer-before-migrating row of this address and is not folded into this card.
- Ruled out: other copies: the study counts one more address with the same code, not named in the dossier; this card is about this address only.

### Questions

- No replay of 0xdd570c346be4f1865e3e4d118e6373469571b50d31191072010254adba0830ad with more gas is recorded; that a higher limit makes it succeed rests on the code forwarding all gas to the check and on the run's gas use. An eip8151_more_gas run would settle it and give the extra gas the trade needs.
- The SanityCheckOracle's own signer was not read; a replay with more gas would also rule out that its check is what fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
