---
id: contract-2de561c1-sender-gas-limits
format: 2
title: Bridge claims sent with today's tight gas limits can run out of gas
status: candidate
severity: LOW
justification: A claim with a tight gas limit fails at activation; whoever sets the limit can raise it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  code: bytecode
  code_url: https://etherscan.io/address/0x2de561c1d89b737213f2b2152c8942ebc97d0ba3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec3016a2c615e4fbe7a13850ce20e0ea8be55100'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of claim transactions under EIP-8151 before it activates, instead of reusing today's
  estimate.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: compare
  bytecode: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  has: 6003549091506001600160a01b03808316911614610
  says: the recovered address is compared with the address stored in slot 3
  for:
  - evidence-2
  - what
- id: invalid
  bytecode: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  has: 70496e76616c6964207369676e6174757265
  says: the code holds the revert reason Invalid signature
  for:
  - evidence-2
- id: mint-caller
  bytecode: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  has: 63b3ec9c0f60e01b815233
  says: the claim calls mintForBrdg with the caller as the recipient
  for:
  - what
  - whose
- id: claim-sel
  bytecode: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  has: 6314efeae0
  says: the dispatcher has the claim selector 0x14efeae0 that the real claim calls
  for:
  - evidence-1
  - what
- id: claim-tx
  tx: '0x67835ae59254e525a1ad94d572f4eb2e9657f6788dc09d4e0e7c83180cd3caf1'
  to: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  ok: true
  says: a real claim sent to this contract succeeded
  for:
  - action
  - evidence-1
  - justification
- id: claim-mint
  logs: '0xb47883a1f7d43006897ad071469ff62c752e0000'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000070a58b9709140c4318cef9e6939952efb9b578cd'
  from: 26341869
  to: 26341869
  count: 1
  says: in the claim's block the token mints to the claim's sender
  for:
  - evidence-1
  - whose
- id: signer
  storage: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  slot: '0x3'
  is: '0x000000000000000000000000f30268969e3f39a79e5afb6740cd72238fc8396a'
  says: the stored signer at the block
  for:
  - notes
- id: signer-at-claim
  storage: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  slot: '0x3'
  at: 26341868
  is: '0x000000000000000000000000f30268969e3f39a79e5afb6740cd72238fc8396a'
  says: the same signer was stored just before the claim
  for:
  - notes
- id: signer-eoa
  code: '0xf30268969e3f39a79e5afb6740cd72238fc8396a'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: no-1271
  selector: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 call
  for:
  - notes
- id: no-1271-legacy
  selector: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call
  for:
  - notes
- id: owner
  storage: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  slot: '0x0'
  is: '0x000000000000000000000000ec3016a2c615e4fbe7a13850ce20e0ea8be55100'
  says: the owner at the block
  for:
  - notes
- id: setter
  bytecode: '0x2de561c1d89b737213f2b2152c8942ebc97d0ba3'
  has: 5f546001600160a01b03163314610b3a5760405162461bcd60e51b815260040161042590611543565b600380546001600160a01b0319166001600160a01b0392909216919091179055
  says: an owner-only function writes a new address to slot 3
  for:
  - notes
- id: owner-live
  nonce: '0xec3016a2c615e4fbe7a13850ce20e0ea8be55100'
  is: 43
  says: the owner account has sent 43 transactions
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
- who: r-2de561c1, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified bridge: gives ecrecover all remaining gas; claim 0x67835ae5 left 2,865 gas, below the
    ~3,100 extra recovery cost under EIP-8151. LOW (the sender raises its limit). Refuter agreed. Candidate: no
    replay; who sets claim gas limits and who runs the bridge open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; no gas amount is fixed in code, so the sender's limit fixes it: LOW."
  claims: "130af2e88fcc6923302033d3cc47777664b07218a200a877c1239619617d092b"
related: []
---

## What happens

This bridge contract mints tokens to whoever claims with an ECDSA signature from its stored signer; the signature check gets all the gas left. Under EIP-8151 that check costs up to 3,100 gas more, so a claim sent with today's tight gas limit runs out of gas; a higher limit fixes it.

## Evidence

- A real [claim](https://etherscan.io/tx/0x67835ae59254e525a1ad94d572f4eb2e9657f6788dc09d4e0e7c83180cd3caf1) calls this contract's signed claim function and mints tokens to its sender.
- The [code](https://etherscan.io/address/0x2de561c1d89b737213f2b2152c8942ebc97d0ba3#code) gives the recovery all remaining gas and reverts with "Invalid signature" when the signer differs.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Selector 0x14efeae0 (id, token, amount, signature) hashes the claim, recovers the signer through a staticcall to precompile 1 given all remaining gas (GAS before STATICCALL), compares it with the address in slot 3 and reverts with "Invalid signature" otherwise, then calls token.mintForBrdg(caller, amount). Claim 0x67835ae5 (block 26,341,869, sender 0x70a58b97, nonce 0, no access list) used 213,885 gas of its 216,750 limit, a margin of 2,865, below the 3,100 more a cold recovery costs under EIP-8151 (the signer from slot 3 is not touched elsewhere in the call). The two other staticcalls go to the registry in slot 1 with all gas. The signer in slot 3 was 0xf30268969e3f39a79e5afb6740cd72238fc8396a at the claim and at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery's staticcall gets all remaining gas, so the fix is the sender's limit, not the code.
- Ruled out: an ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a key-rotation notice sits beside this issue: the stored signer (no code, nonce 0) can be replaced by the owner in slot 0 (an account with an EIP-7702 delegation, nonce 43) through selector 0x9132a622; it is a separate migration notice, for the reader to link.
- Ruled out: the family's other copy 0xc1cdefc8833ab00cc73821a7e36fe2f3923e16c8 has its own card; this card is about this address alone.

### Questions

- The study's replay record holds no run of claim 0x67835ae59254e525a1ad94d572f4eb2e9657f6788dc09d4e0e7c83180cd3caf1. Does it fail under EIP-8151 as sent (run eip8151) and succeed with more gas (run eip8151_more_gas), and how much more gas does it use? The card rests on the receipt's margin (2,865 gas) and on the code forwarding all gas to the recovery.
- Who sets the gas limit of claim transactions (the bridge's own front end or each user's wallet), and which project runs this bridge? The code is unverified and no check names the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
