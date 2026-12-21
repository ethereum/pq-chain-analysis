---
id: contract-25e434d3-rotate-signer-before-migrating
format: 2
title: Wrapped BTCPC claims stop if the signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the authority's account takes real code; the owner can replace the key first, so this
  is a notice.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  code: bytecode
  code_url: https://etherscan.io/address/0x25e434d38f4dec7af2f6f6488bae34fbc5781d47#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner call updateSigningAuthority with a new key before the signing authority's account moves to
  real code.
evidence_level: bytecode
checks:
- id: sel-claim
  bytecode: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  has: 63bbfe899f14610482
  says: the dispatcher routes selector 0xbbfe899f to the claim path
  for:
  - what
- id: claim-msg
  bytecode: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  has: 7742544350433a20696e76616c69642070726f6f66207369676e617475726500
  says: 'the claim path''s revert text is ''wBTCPC: invalid proof signature'''
  for:
  - what
- id: ecrec
  bytecode: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  has: 6001868285856040515f81526020016040526040516115409493929190612681565b6020604051602081039080840390855afa
  says: the signature is recovered with a STATICCALL to precompile 1 forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  has: 60065f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address must equal the address stored in slot 6
  for:
  - evidence-1
  - justification
  - what
- id: authority-is
  call: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  fn: signingAuthority()(address)
  is: '0xBDe88F2B3a224B242704bD166804E0E12c75e830'
  says: the stored signing authority is 0xBDe8...e830
  for:
  - evidence-1
  - what
- id: authority-code
  code: '0xbde88f2b3a224b242704bd166804e0e12c75e830'
  is: delegation
  target: '0xd7d20e03c9793bd1b63291eea0021c8cc096a915'
  says: the signing authority holds an EIP-7702 delegation, not real code
  for:
  - what
- id: sel-update
  selector: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  fn: updateSigningAuthority(address)
  says: the contract has updateSigningAuthority
  for:
  - action
  - evidence-2
  - justification
- id: setter-owner
  bytecode: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  has: 73ffffffffffffffffffffffffffffffffffffffff1661132b610943565b73ffffffffffffffffffffffffffffffffffffffff161461138a57
  says: 'owner-only guard: caller must equal the stored owner or the call reverts'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-store
  bytecode: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  has: 5f60065f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1690508160065f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: updateSigningAuthority writes the new address into slot 6
  for:
  - action
  - evidence-2
  - what
- id: owner-is
  call: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  fn: owner()(address)
  is: '0xe71e46A8dd85BB3818fbBDaF8179da50A12D7166'
  says: the owner is 0xe71e...7166
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
  min: 4900
  says: the owner account has sent about 4,900 transactions, so it is in use
  for:
  - action
  - justification
- id: supply
  call: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-25e434d3, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wrapped BTCPC claims stop if the signing key''s account takes real code. This token accepts a claim
    only with a signature from its stored signing authority, checked with ECDSA. That account holds an EIP-7702
    delegation today, which keeps working; real code would stop claims until the owner replaces it. No tokens exist
    at the block. Have the owner call updateSigningAuthority with a new key before the signing authority''s account
    moves to INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This token accepts a claim only with a signature from its stored signing authority, checked with ECDSA. That account holds an EIP-7702 delegation today, which keeps working; real code would stop claims until the owner replaces it. No tokens exist at the block.

## Evidence

- [The contract's code](https://etherscan.io/address/0x25e434d38f4dec7af2f6f6488bae34fbc5781d47#code) recovers the claim signature with ECDSA and requires it to equal the stored signing authority.
- [The same code](https://etherscan.io/address/0x25e434d38f4dec7af2f6f6488bae34fbc5781d47#code) lets its owner replace the signing authority (updateSigningAuthority).

## Reviewer notes

### Mechanism

Selector 0xbbfe899f (a claim paid with a fee; args decoded at pc 0x1e04) hashes chain id, caller and the claim arguments, adds the Ethereum signed-message prefix and recovers with a STATICCALL to precompile 1 forwarding all gas (pc 5407-5457). The result is compared with storage slot 6, signingAuthority (pc 3124-3204); a mismatch reverts 'invalid proof signature'. On a match the epoch is marked claimed and tokens are minted to the caller. updateSigningAuthority (0x4f07a485, pc 1927) requires msg.sender == slot 5 (owner), rejects zero and writes slot 6. Under EIP-8151 an authority account with real code recovers nothing, so claims revert. Code is unverified: read from disassembly and a decompiler.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the only STATICCALL in the code is the recovery; no signer-code branch seen on the claim path.
- Ruled out: Direct path without a signature: no owner mint among the 24 dispatched selectors (heimdall misread the claim as a pure revert; the disassembly shows the claim).
- Ruled out: Gas: the recovery forwards all gas, so no fixed gas amount (not PQ-14).
- Ruled out: The treasury and staker pool (slots 8, 9) are the same account as the authority; who holds that key is not shown.
- Ruled out: Use: the only 2 calls in 90 days are batches that set owners (selector 0x82ad56cb to a multicall); no claim shows (supply 0). Copies: none (family of 1).

### Questions

- Who holds the signing authority key, and whether claims are meant to go live: not shown on chain; the team can say.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
