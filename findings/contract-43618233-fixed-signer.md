---
id: contract-43618233-fixed-signer
format: 2
title: Cheetah claims stop if the fixed signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, token holders lose the attribute claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1'
  code: bytecode
  code_url: https://etherscan.io/address/0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x677c42581b8a76722bb882e45f7eb7eef58b1415'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing key a plain account or an EIP-7702 delegation, or move claims to a new contract before
  migrating it.
evidence_level: bytecode
checks:
- id: claim-sel
  bytecode: '0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1'
  has: 63a0f091f9
  says: the dispatcher holds the claim function's selector 0xa0f091f9
  for:
  - what
- id: arrays
  bytecode: '0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1'
  has: 746f6b656e4964732c20746f6b656e4174747269627574657341727261792c20
  says: the claim reverts with 'tokenIds, tokenAttributesArray, and signatures must be the same length'
  for:
  - what
- id: claimed
  bytecode: '0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1'
  has: 4368656574616820616c726561647920636c61696d656421
  says: the claim refuses a token already claimed with 'Cheetah already claimed!'
  for:
  - what
- id: prefix
  bytecode: '0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum Signed Message prefix
  for:
  - what
- id: signer
  bytecode: '0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1'
  has: 73af3f56abc2063fd1cadcb55044b45b76b031d28b
  says: the signer is a constant PUSH20 in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers the signer with a STATICCALL to precompile 1 forwarding all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1'
  has: 496e76616c6964207369676e6174757265
  says: a mismatch reverts with 'Invalid signature'
  for:
  - what
- id: reject
  call: '0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1'
  data: '0xa0f091f9000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041f000bdb9754175c2b728e0b37099efc7dd2477b885b63dd79103230ba918403345a0abd09fd8f283426d6530951547302aa9f8ae30e2d91ba411e283c8f9688a1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a claim for token 1 signed by another key, sent by any caller, reverts with 'Invalid signature'
  for:
  - justification
  - notes
  - what
- id: signer-code
  code: '0xaf3f56abc2063fd1cadcb55044b45b76b031d28b'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0xaf3f56abc2063fd1cadcb55044b45b76b031d28b'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-43618233, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but what to do is certain: keep the constant signer''s account a plain account
    or an EIP-7702 delegation, or move claims to a new contract before migrating it, since the key cannot be replaced
    and the contract cannot be upgraded (the card was edited after this answer)'
- who: reader-18, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified contract whose claim function (0xa0f091f9, open to anyone) accepts a claim only
    when the signature recovers to a key written into the code (0xaf3f56ab), with no setter, no upgrade path and
    no ERC-1271 call. Re-rated from HIGH to INFORMATIONAL (PQ-17, migration notice): nothing breaks unless that
    key''s account takes real code; then every claim is refused. The old removal note looked at a getter, not the
    claim function. The refuter''s only objection, an empty action, holds: I filled the action as ''Keep the signing
    key a plain account or an EIP-7702 delegation, or move claims to a new contract before migrating it'', and dropped
    the now-stale clause about the empty action from the first open question. The refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node; the three unmatched header lines are the card's open questions, which keep it a candidate. The disassembly checks show the claim function accepts only a signature recovering to a key constant in the code, with no setter, upgrade or ERC-1271 path, and that key has no code: a migration notice (INFORMATIONAL, PQ-17). The action follows from those checks."
  claims: "bfe38151b56f67017e0ce42d0cee9cafec942aedf9a81a002e676990f1b282a0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: token holders hold the key's signature and lose the attribute claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "8bb720487fc8f5108f00d4749c5d0df4c33317635c5e259e024c46197b1b0865"
related: []
---

## What happens

This contract records attributes of cheetah tokens when each claim carries a signature from one key fixed in its code. A signature from any other key is refused. If that key's account moves to real code, every claim is refused. Token holders cannot make it vouch; a 7702 delegation still works.

## Evidence

- The [contract code](https://etherscan.io/address/0x43618233a993a5d3e3df06a3b2a671e9a1a2fab1#code) compares the recovered address with the constant 0xaf3f56abc2063fd1cadcb55044b45b76b031d28b.
- The [signer](https://etherscan.io/address/0xaf3f56abc2063fd1cadcb55044b45b76b031d28b) has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. Selector 0xa0f091f9 takes three arrays (token ids, token attributes, signatures) and reverts unless their lengths match. For each token it hashes the id with its attribute, adds the Ethereum Signed Message prefix, and recovers the signer with a STATICCALL to precompile 1 that forwards all remaining gas. The recovered address is compared with the constant 0xaf3f56abc2063fd1cadcb55044b45b76b031d28b (PUSH20 at offset 0x10c2); a mismatch reverts with 'Invalid signature'. A token already claimed reverts with 'Cheetah already claimed!'; otherwise the function writes the token's attribute flags. No owner check sits on this path: a call from an arbitrary address with a random key's signature reaches the signature check. The contract has no DELEGATECALL and no upgrade selector, so the key cannot be replaced. Amended text: token holders send the key's signature and lose the attribute claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (bytes 60019060a0016020604051602081039080840390855afa), so the change in price breaks nothing by itself.
- Ruled out: an ERC-1271 path for a signer with code: the code holds no isValidSignature selector call on this path; the recovered address is only compared with the constant.
- Ruled out: an owner gate on the claim: a call from the default address with a random key's signature reverts with 'Invalid signature', not 'Ownable: caller is not the owner'.
- Ruled out: the earlier removal note describes a getter 0x0537a5b1; in this code the recovery sits in the state-changing claim 0xa0f091f9.

### Questions

- Who holds the signer key 0xaf3f56abc2063fd1cadcb55044b45b76b031d28b, the team behind owner 0x677c42581b8a76722bb882e45f7eb7eef58b1415 or a separate service?
- Can the owner set the same token attributes without a signature through one of its owner-only functions (0x20c951e2, 0x365b69f8, 0x81af82ce, 0x84afa7fa)? From the disassembly they appear to write configuration, but this was not settled.
- Is the claim still in use? The dossier has no activity data for this address, and the code is not verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
