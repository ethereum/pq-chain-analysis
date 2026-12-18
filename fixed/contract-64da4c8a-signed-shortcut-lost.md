---
id: contract-64da4c8a-signed-shortcut-lost
format: 2
title: KEKE token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for a holder that moves to real code; approve and delegate by direct
  call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64da4c8a4538148b02fd55390e6dd7b9b13e1d58'
  code: bytecode
  code_url: https://etherscan.io/address/0x64da4c8a4538148b02fd55390e6dd7b9b13e1d58#code
  copies: 2
  family: ab8bf4a3f5043571c5a8b9ee5e87724b
  upgradeable: 'no'
  admin: '0x0e3022086c58126e1ef9e6078ba7f843b3547cde'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate directly, not permit or delegateBySig, once their accounts take
  real code.
evidence_level: bytecode
checks:
- id: permit-ecdsa
  call: '0x64da4c8a4538148b02fd55390e6dd7b9b13e1d58'
  data: '0xd505accf0000000000000000000000000e3022086c58126e1ef9e6078ba7f843b3547cde000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ce7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da'
  reverts_with: '0x4b800e4600000000000000000000000044d31db1e64368dc713f1042f8aea51c54883dcf0000000000000000000000000e3022086c58126e1ef9e6078ba7f843b3547cde'
  says: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner(recovered, holder) when it is
    not the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sig
  call: '0x64da4c8a4538148b02fd55390e6dd7b9b13e1d58'
  data: '0xc3cda5200000000000000000000000000e3022086c58126e1ef9e6078ba7f843b3547cde0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ce7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da'
  is: 0x
  says: delegateBySig accepts an ECDSA signature and delegates for the address it recovers
  for:
  - what
- id: no-1271
  selector: '0x64da4c8a4538148b02fd55390e6dd7b9b13e1d58'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x64da4c8a4538148b02fd55390e6dd7b9b13e1d58'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x0e3022086c58126e1ef9e6078ba7f843b3547cde'
  is: true
  says: a holder can approve by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: delegate-direct
  call: '0x64da4c8a4538148b02fd55390e6dd7b9b13e1d58'
  data: '0x5c19a95c0000000000000000000000000e3022086c58126e1ef9e6078ba7f843b3547cde'
  from: '0x0e3022086c58126e1ef9e6078ba7f843b3547cde'
  is: 0x
  says: a holder can delegate by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x64da4c8a4538148b02fd55390e6dd7b9b13e1d58'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64da4c8a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Freaky KEKE (unverified OZ 5-style ERC20Permit/Votes): permit and delegateBySig accept only the holder''s
    ECDSA signature; direct approve and delegate stay open; INFORMATIONAL PQ-19, candidate. Zero supply, live owner
    can mint. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit by a wrong key reverts ERC2612InvalidSigner and delegateBySig delegates for the recovered address; no ERC-1271 selector; approve and delegate succeed by direct call"
  claims: "9214a5dc0f9d75ef44ba9ca98ad1b9041f68a01be5418e03eec726cde0635414"
related: []
---

## What happens

This token takes ECDSA-signed permits and vote delegations; permit refuses any signer but the holder. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and delegate by direct call still work. No tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x64da4c8a4538148b02fd55390e6dd7b9b13e1d58#code) reverts with ERC2612InvalidSigner when the ECDSA-recovered signer is not the holder; the code has no ERC-1271 call.
- The [token](https://etherscan.io/address/0x64da4c8a4538148b02fd55390e6dd7b9b13e1d58#readContract) has a total supply of zero.

## Reviewer notes

### Mechanism

Unverified code with OpenZeppelin 5 ERC20Permit and ERC20Votes selectors (permit 0xd505accf, delegateBySig 0xc3cda520, nonces, eip712Domain, clock with mode=timestamp). An eth_call of permit for holder 0x0e30...7cde with a valid signature from another key reverts with ERC2612InvalidSigner(recovered, holder), so permit recovers the signer with ECDSA and compares it with the holder. delegateBySig with a signature from an arbitrary key succeeds in eth_call: it delegates the votes of whichever address the signature recovers, as OpenZeppelin's Votes does. Under EIP-8151 a holder whose account has real code no longer recovers, so both signed paths stop for it. approve and delegate need no signature and succeed by direct call from the holder. The token's totalSupply is 0 at the block; owner() and minter() both return 0x0e30...7cde, an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the isValidSignature(bytes32,bytes) selector is absent from the code.
- Ruled out: a rated issue: no recovery here uses a fixed gas amount found by the scan (ec_gas_const empty), and no replay of this code fails under EIP-8151 (the family has none).
- Ruled out: a proxy: the tool reads no proxy and upgradeable no; the other address of this code family is not named in the dossier and is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
