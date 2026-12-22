---
id: contract-d45e3fa5-signed-shortcut-lost
format: 2
title: Pool token holders lose signed permits if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its account to real code loses permit; a direct approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  code: bytecode
  code_url: https://etherscan.io/address/0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86#code
  copies: 4
  family: 74c076500df06bf9e321c013b4d0f25c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: approve spenders with a direct approve call, not a signed permit, once your account takes real
  code.'
evidence_level: bytecode
checks:
- id: version
  call: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  fn: version()(string)
  is: '{"name":"StableSurgePool","version":2,"deployment":"20250404-v3-stable-surge-pool-factory-v2"}'
  says: the contract reports itself a StableSurgePool from a Balancer V3 factory deployment
  for:
  - what
- id: vault
  call: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  fn: getVault()(address)
  is: '0xbA1333333333a1BA1108E8412f11850A5C319bA9'
  says: the pool's vault is the Balancer V3 vault
  for:
  - what
- id: permit-fn
  selector: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-signer
  bytecode: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  has: 4b800e46
  says: 'the code holds the ERC2612InvalidSigner(address,address) error: permit reverts when the recovered signer
    is not the owner'
  for:
  - evidence-1
  - what
- id: ecdsa-err
  bytecode: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  has: f645eedf
  says: the code holds the ECDSAInvalidSignature error of an ECDSA recovery
  for:
  - what
- id: no-1271
  bytecode: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve-direct
  call: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x2ea96fea485008a5123027a553b3f87a710d0d04'
  is: true
  says: a holder's direct approve succeeds at the block, pause and all
  for:
  - action
  - justification
- id: paused
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolPaused(address)(bool)
  args:
  - '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  is: true
  says: the vault reports the pool paused at the block
  for:
  - what
- id: supply
  call: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  fn: totalSupply()(uint256)
  is: '1000000'
  says: the pool token's supply is 1,000,000 base units (1e-12 of a token)
  for:
  - what
- id: zero-bal
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  - '0x0000000000000000000000000000000000000000'
  is: '1000000'
  says: the whole supply sits at the zero address
  for:
  - what
- id: permit-tx
  tx: '0x273ba40671a3c8216e552ece544dc6475ce52f6af3d4bb462ca566b29850fc34'
  to: '0xae563e3f8219521950555f5962419c8919758ea2'
  ok: true
  says: the holder's transaction through the router succeeded
  for:
  - evidence-2
- id: permit-log
  logs: '0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 23717459
  to: 23717459
  topics:
  - '0x0000000000000000000000002ea96fea485008a5123027a553b3f87a710d0d04'
  - '0x000000000000000000000000ae563e3f8219521950555f5962419c8919758ea2'
  has: 065a4da25d3016b0bdc0
  says: in that block the pool emitted Approval from the holder to the router for the permitted amount
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d45e3fa5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Balancer V3 StableSurgePool (bytecode evidence, candidate) whose token takes ECDSA-signed
    permits beside a direct approve, with no ERC-1271 selector. A holder whose account takes real code loses only
    permit: a migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). It is dormant at the
    block (the vault reports it paused, and the minimum supply sits at the zero address). It is registered and initialized,
    though, and its pause manager is a live account inside an open pause window, so it can restart; it is not a
    retired copy. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit selector, ERC2612InvalidSigner and ECDSA errors present with no ERC-1271 selector; approve-direct shows a holder's direct approve succeeds at the block while the pool is paused"
  claims: "5961fe265cf3107a9b255cec4af90b9f1ad82a899538ca0dd522f0634fc16147"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and chain reads settle it: EIP-2612 permit with no ERC-1271 fallback, a direct approve works at the block, and the dust supply sits at the zero address."
  claims: "5961fe265cf3107a9b255cec4af90b9f1ad82a899538ca0dd522f0634fc16147"
related: []
---

## What happens

This Balancer stable pool's token takes ECDSA-signed permits beside a direct approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. The pool is paused, and its whole supply, a dust amount, sits at the zero address.

## Evidence

- The [code](https://etherscan.io/address/0xd45e3fa52e0665a80bb9c034baeb54ab018b8a86#code) has permit, approve and an invalid-signer error, and no ERC-1271 selector.
- A holder's signed permit approved a router for this pool's token in [this transaction](https://etherscan.io/tx/0x273ba40671a3c8216e552ece544dc6475ce52f6af3d4bb462ca566b29850fc34).

## Reviewer notes

### Mechanism

Unverified code. version() reports StableSurgePool version 2 from deployment 20250404-v3-stable-surge-pool-factory-v2 and getVault() the Balancer V3 vault 0xba13...9ba9, so this is a Balancer V3 pool token. The code holds the permit selector (0xd505accf), the ECDSAInvalidSignature error and ERC2612InvalidSigner(address,address): permit recovers the signer with ECDSA and reverts unless it is the owner named in the call. Neither the final nor the legacy ERC-1271 selector is in the code, so a holder whose account takes real code has no signed path. approve(address,uint256) is a direct call by the holder and answers true while the pool is paused. In tx 0x273b...fc34 the holder 0x2ea9...0d04 called a router whose permit batch made this pool emit Approval to the router, then burned its pool tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount: the scanner found no gas constant on the recovery (ec_gas_const null) and the family has no replay that fails.
- Ruled out: a closed path: the pause does not stop approvals: a direct approve answers true at the block, and permit approves through the same vault path.
- Ruled out: a project slug: no verified source, chain read or team page names the team here, so it is left out.
- Ruled out: other copies: three more addresses run this code; this card is this address's own.

### Questions

- The code is unverified: does a second reader (a decompilation or Balancer's published BalancerPoolToken source matched to this bytecode) confirm permit compares the recovered address with the owner and has no ERC-1271 branch?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
