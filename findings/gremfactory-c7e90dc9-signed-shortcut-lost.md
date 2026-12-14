---
id: gremfactory-c7e90dc9-signed-shortcut-lost
format: 2
title: Grem keys whose accounts take real code can no longer opt out by signature
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way stops, and only after the key moves its account to real code; barSelf still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  name: GremFactory
  code: verified
  code_url: https://etherscan.io/address/0xc7e90dc9768f8201c29357b68d9c766733993097#code
  copies: 1
  upgradeable: 'no'
  admin: '0x134649f14fa4dfd2e85ae6436d7fdc61fcfdd399'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Bar a Grem key with barSelf from its own account, not with barWithSig, once that account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  file: src/GremFactory.sol
  lines:
  - 488
  - 491
  has: if (ECDSA.recover(h, sig) != who) revert BadArgs();
  says: barWithSig requires the ECDSA signer to be the address it bars, then bars it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: barself
  source: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  file: src/GremFactory.sol
  lines:
  - 482
  - 484
  has: _bar(msg.sender);
  says: barSelf bars the caller by a direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bar
  source: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  file: src/GremFactory.sol
  lines:
  - 494
  - 497
  has: forbidden[a] = true;
  says: _bar sets the address's payout bar, which no function clears
  for:
  - what
- id: relayed
  source: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  file: src/GremFactory.sol
  line: 302
  has: barWithSig, relayed by the platform after launch
  says: the platform relays barWithSig for Grem keys
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: tx-bar
  tx: '0xcd59dc5678a6c96d6f56e54b5585cc3f69541416dcb4f0a034706e3c3954993f'
  to: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  ok: true
  says: a relayer's barWithSig call for 0xe43c4486612c10afde536e4f5cde37aa17fe9be2 succeeded
  for:
  - evidence-2
- id: owner
  call: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  fn: owner()(address)
  is: '0x134649f14fa4dfd2e85ae6436d7fdc61fcfdd399'
  says: the factory's owner at the block
  for:
  - notes
- id: barred-key
  call: '0xc7e90dc9768f8201c29357b68d9c766733993097'
  fn: forbidden(address)(bool)
  args:
  - '0xe43c4486612c10afde536e4f5cde37aa17fe9be2'
  is: 'true'
  says: the key named in that call is barred at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7e90dc9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: GremFactory (verified): barWithSig bars a Grem key from payouts only on that key''s own ECDSA signature,
    while barSelf bars the caller directly, so the same act stays open by a direct call. Moved from entry-by-own-signature-only
    (PQ-21) to signed-shortcut-lost, PQ-19, INFORMATIONAL (was LOW). Live at the block: no flag, window or cap guards
    barWithSig, and it ran successfully at block 26,242,105. whose left empty (the factory holds nothing). Refuter
    agreed, no objection; no correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: barWithSig (GremFactory.sol:488-491) requires ECDSA.recover == who then _bar(who); barSelf (482-484) does _bar(msg.sender); no ERC-1271, no pause/nonce/cap, so the signed path is live"
  claims: "8f740a0f47d3a8f2489fff59d5fcb8fcce287a62fd2805e4ca540079a8b9b724"
- who: "skylenet:T-01a263f0-012f-7646-b6a4-3f878c728e2b, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: barWithSig requires ECDSA.recover == who then _bar (GremFactory.sol:490) and barSelf does the same act directly; neither ERC-1271 selector nor its OpenZeppelin 5.6 compiled form is in the code"
  claims: "8f740a0f47d3a8f2489fff59d5fcb8fcce287a62fd2805e4ca540079a8b9b724"
related: []
---

## What happens

GremFactory bars an address from module payouts for good when it calls barSelf, or by barWithSig with its own ECDSA signature, relayed for Grem keys. An account with real code loses the signed way but can still call barSelf; an EIP-7702 delegation keeps signing.

## Evidence

- [barWithSig](https://etherscan.io/address/0xc7e90dc9768f8201c29357b68d9c766733993097#code) requires the ECDSA signer to be the address barred; barSelf bars the caller directly.
- [A barWithSig call](https://etherscan.io/tx/0xcd59dc5678a6c96d6f56e54b5585cc3f69541416dcb4f0a034706e3c3954993f) barred the address it named, which is still barred.

## Reviewer notes

### Mechanism

barWithSig (GremFactory.sol, lines 488-492) hashes ("grem.bar", this factory, chain id, who) as an EIP-191 message, recovers it with OpenZeppelin ECDSA.recover and reverts unless the recovered address equals the argument who; it then calls _bar(who) (lines 494-497), which sets forbidden[who] for good. barSelf (lines 482-484) calls _bar(msg.sender): the same act for the same address by a direct call. Line 302 says Grem keys are barred only with their own consent, by barWithSig relayed by the platform after launch. Being barred is a precondition for a platform role (_consented, lines 423-425). The signed path has no pause, phase, nonce, deadline or cap: it is live at the block, and _bar returns early for an address already barred. The factory is not a proxy; owner() is 0x134649f14fa4dfd2e85ae6436d7fdc61fcfdd399 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the runtime code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), and barWithSig calls ECDSA.recover only (line 490).
- Ruled out: entry or registration only by signature (the row's old issue): barSelf gives the same bar to the same address by a direct call, so the signed path is a shortcut beside a direct one.
- Ruled out: a fixed gas amount for the recovery: the code calls OpenZeppelin ECDSA.recover, which forwards all gas to the precompile; the dossier lists no replay that fails.
- Ruled out: an implementation used only by proxies: the factory is not a proxy target in the dossier and was called directly, for example by the relayed barWithSig transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
