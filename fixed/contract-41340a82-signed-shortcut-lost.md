---
id: contract-41340a82-signed-shortcut-lost
format: 2
title: Signed withdrawals fail once this contract's agent key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the agent moves to real code; it can still pay users directly, and the owner can rotate
  the key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41340a82e1ad69248cb1e51e88a1597e5f837dc4'
  code: bytecode
  code_url: https://etherscan.io/address/0x41340a82e1ad69248cb1e51e88a1597e5f837dc4#code
  copies: 1
value:
  usd: 1836
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the agent's account to real code, rotate it with setAgent, or pay withdrawals via pushBalance
  instead.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x41340a82e1ad69248cb1e51e88a1597e5f837dc4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all available gas
  for:
  - evidence-1
  - what
- id: badsig
  call: '0x41340a82e1ad69248cb1e51e88a1597e5f837dc4'
  fn: withdraw(uint256,uint32,bytes)
  args:
  - '0'
  - '0'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x90d2e4ebb0e9fe6bD2749293Eb4b4fCf2a2Aa423'
  reverts_with: Invalid signature
  says: a user's withdrawal with a signature that does not recover to the agent is refused
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: agent
  storage: '0x41340a82e1ad69248cb1e51e88a1597e5f837dc4'
  slot: '0x3'
  is: '0x00000000000000000000000003002fe679bc62c5f36f78b0a8936b039c17e92d'
  says: the stored agent key is 0x03002fe679bc62c5f36f78b0a8936b039c17e92d
  for:
  - what
- id: agent-code
  code: '0x03002fe679bc62c5f36f78b0a8936b039c17e92d'
  is: empty
  says: the agent account has no code at the block
  for:
  - what
- id: push-agent
  call: '0x41340a82e1ad69248cb1e51e88a1597e5f837dc4'
  data: '0xa22ee6cf00000000000000000000000090d2e4ebb0e9fe6bd2749293eb4b4fcf2a2aa42300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x03002fe679bc62c5f36f78b0a8936b039c17e92d'
  is: 0x
  says: pushBalance, which pays a user out directly, succeeds when the agent calls it
  for:
  - action
  - justification
  - what
- id: push-other
  call: '0x41340a82e1ad69248cb1e51e88a1597e5f837dc4'
  data: '0xa22ee6cf00000000000000000000000090d2e4ebb0e9fe6bd2749293eb4b4fcf2a2aa42300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x90d2e4ebb0e9fe6bD2749293Eb4b4fCf2a2Aa423'
  reverts: true
  says: pushBalance is refused for a caller other than the agent
  for:
  - justification
  - what
- id: setagent-owner
  call: '0x41340a82e1ad69248cb1e51e88a1597e5f837dc4'
  fn: setAgent(address)()
  args:
  - '0x90d2e4ebb0e9fe6bD2749293Eb4b4fCf2a2Aa423'
  from: '0x8d10DdCA06Fc5Cb787495076496D3351589312A4'
  is: ''
  says: the owner can replace the agent key
  for:
  - action
  - justification
- id: setagent-other
  call: '0x41340a82e1ad69248cb1e51e88a1597e5f837dc4'
  fn: setAgent(address)()
  args:
  - '0x8d10DdCA06Fc5Cb787495076496D3351589312A4'
  from: '0x90d2e4ebb0e9fe6bD2749293Eb4b4fCf2a2Aa423'
  reverts: true
  says: only the owner can replace the agent key
  for:
  - justification
- id: owner-code
  storage: '0x41340a82e1ad69248cb1e51e88a1597e5f837dc4'
  slot: '0x0'
  is: '0x0000000000000000000000008d10ddca06fc5cb787495076496d3351589312a4'
  says: the owner is 0x8d10ddca06fc5cb787495076496d3351589312a4
  for:
  - action
- id: usetx
  tx: '0xa27c4108a00db23f2d9a1b9bc91bfd82f655507f9492d81580033d9b45360b4e'
  to: '0x41340a82e1ad69248cb1e51e88a1597e5f837dc4'
  ok: true
  says: a user's withdraw call to this contract succeeded at block 14,666,804
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41340a82, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified custody contract: withdraw and cancelWithdrawal recover an ECDSA signature against a
    stored agent key (no ERC-1271). Moved from rotate-signer-before-migrating LOW to signed-shortcut-lost INFORMATIONAL
    PQ-19: the agent can also pay a user out directly with pushBalance, which debits the same balance, raises the
    same nonce and pays the same amount; the agent''s call succeeds at the block. The owner can rotate the agent
    with setAgent. Holds 1.0175 ETH, all of it user balances. No call in 90 days, but deposits are still enabled
    and it was never retired. Candidate on bytecode evidence. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw reverts Invalid signature unless agent() (badsig, slot 3) signs; agent alone can pushBalance to the user (push-agent/push-other); setAgent owner-only"
  claims: "5418720be5643bc328a1e789bb1dd56c602ff57aacb41379300da059436433ee"
related: []
---

## What happens

Users withdraw their balance from this contract with a signature of its stored agent key. If the agent account moves to real code, those signed withdrawals fail; the agent can still pay a user out by calling pushBalance itself.

## Evidence

- The [bytecode](https://etherscan.io/address/0x41340a82e1ad69248cb1e51e88a1597e5f837dc4#code) recovers the signer with ECDSA; withdraw reverts "Invalid signature" unless it is the agent.
- A user [withdrew](https://etherscan.io/tx/0xa27c4108a00db23f2d9a1b9bc91bfd82f655507f9492d81580033d9b45360b4e) by an agent signature in 2022.

## Reviewer notes

### Mechanism

Unverified code. withdraw(uint256,uint32,bytes) (0xe756f046) requires a 65-byte signature, recovers it through the ecrecover precompile (STATICCALL to 0x01, bytecode ...60019060a0016020604051602081039080840390855afa) and reverts "Invalid signature" unless the result equals agent() (slot 3, 0x03002fe6...e92d, an account with no code and nonce 0). On success it bumps the caller's withdraw nonce, debits the caller's balance and pays the caller (ETH for coin 0, else the coin's token). cancelWithdrawal and selector 0xc56252c3 use the same agent check. pushBalance(address,uint256,uint32) (0xa22ee6cf) is callable only by the agent and debits and pays the named user directly. setAgent (0xbcf685ed) is owner-only; the owner (slot 0) is 0x8d10ddca...12a4, an account without code. Calls at the block confirm: a bad signature reverts "Invalid signature", pushBalance succeeds from the agent and reverts from another caller, setAgent succeeds from the owner and reverts from another caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an agent with code: the only signature check found compares the ecrecover result with agent().
- Ruled out: Sourcify and Blockscout hold no verified source for this address (checked 2026-12-10).
- Ruled out: the contract is not retired: depositsEnabled() is true and it holds 1.0175 ETH, though nobody called it in the last 90 days and its last known recovery is at block 15,001,180.
- Ruled out: no PUSH20 address constant is in the code; the PUSH32 constants are revert strings, event topics and the metadata tail.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
