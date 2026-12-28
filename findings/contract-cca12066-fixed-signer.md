---
id: contract-cca12066-fixed-signer
format: 2
title: This claim contract's vouchers stop if its treasury key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xcca12066c734e9074a628d158e64ac69549c22bb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcca12066c734e9074a628d158e64ac69549c22bb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep treasury 0xfb07...ab72 free of real code while its claim vouchers are out; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: treasury
  call: "0xcca12066c734e9074a628d158e64ac69549c22bb"
  fn: treasury()(address)
  is: "0xfb0787db6e6908b7ba4b61ed8407388e89dbab72"
  says: treasury() is 0xfb0787db6e6908b7ba4b61ed8407388e89dbab72
  for:
  - what
  - whose
  - evidence-1
- id: claimed
  selector: "0xcca12066c734e9074a628d158e64ac69549c22bb"
  fn: claimed(bytes32)
  says: the contract records claimed ids
  for:
  - what
- id: cmp
  bytecode: "0xcca12066c734e9074a628d158e64ac69549c22bb"
  has: 7f000000000000000000000000fb0787db6e6908b7ba4b61ed8407388e89dbab726001600160a01b03169060019060a0016020604051602081039080840390855afa1580156102c7573d5f803e3d5ffd5b505050602060405103516001600160a01b03161461031c5760405162461bcd60e51b
  says: the claim recovers the signer through the 0x01 precompile with all gas and jumps past the revert only when it equals the treasury
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: msg
  bytecode: "0xcca12066c734e9074a628d158e64ac69549c22bb"
  has: 556e617574686f72697a656420636c61696d
  says: a claim signed by another key reverts with "Unauthorized claim"
  for:
  - evidence-1
- id: pull
  bytecode: "0xcca12066c734e9074a628d158e64ac69549c22bb"
  has: 7f000000000000000000000000fb0787db6e6908b7ba4b61ed8407388e89dbab72811660048301528b81166024830152604482018a90528a16906323b872dd
  says: a valid claim calls transferFrom with the treasury as the source, so it pays out of the treasury's allowance
  for:
  - what
  - justification
  - whose
  - evidence-2
- id: t-code
  code: "0xfb0787db6e6908b7ba4b61ed8407388e89dbab72"
  is: empty
  says: the treasury key's account has no code
  for:
  - evidence-2
  - action
- id: t-nonce
  nonce: "0xfb0787db6e6908b7ba4b61ed8407388e89dbab72"
  is: 1
  says: the treasury key has sent 1 transaction
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: "who-sends"
  bytecode: "0xcca12066c734e9074a628d158e64ac69549c22bb"
  has: "336001600160a01b038716148015"
  says: "the claim compares its caller with the recipient it names: claimants bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a261d8-9b70-76ac-90b2-450179723d5d, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the claim's bytecode (cmp) skips the Unauthorized claim revert only when the recovered signer EQ the immutable treasury; transferFrom pulls from the treasury"
  claims: "e48582b994e4facf7d710b9831905fce3d2e9c6d3e9530917f0f9112a61a5839"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 8 checks ok, 'eip' a skipped record; claims pull tokens from the treasury key's own allowance (revocable), the contract holds nothing, so only a voucher is lost; claimants cannot make it vouch."
  claims: "3a38cd74b22be42d1944490fcd99d9756505caabed749b329da1a1dbcdb530fb"
related: []
---

## What happens

This unverified contract pays out claims signed by its treasury, a key fixed in its code: each claim pulls tokens from the treasury's allowance. If that key's account takes real code, its vouchers stop working; it can already void them by revoking the allowance. Claimants cannot make it vouch.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xcca12066c734e9074a628d158e64ac69549c22bb#code) requires the recovered signer of a claim to equal the fixed treasury 0xfb07...ab72, else "Unauthorized claim".
- That [key](https://etherscan.io/address/0xfb0787db6e6908b7ba4b61ed8407388e89dbab72) has no code and has sent 1 transaction; a claim pays with transferFrom out of its allowance.

## Reviewer notes

### Mechanism

An unverified 1,443-byte contract with an immutable treasury() 0xfb07...ab72 and a claimed(bytes32) map. The claim function 0x3b74ebc3 checks that the caller is the named recipient, the token is not zero, the amount is positive and the id unclaimed, then hashes the claim as an eth_sign message, recovers the signer through the 0x01 precompile with all gas and requires it to equal treasury ("Unauthorized claim"). It marks the id claimed and calls the token's transferFrom(treasury, recipient, amount). The contract holds nothing itself; what it pays comes from the treasury's allowance, which the treasury can revoke at any time. There is no setter for treasury. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- eth_getCode at block 26,590,000: 1,443 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xcca12066c734e9074a628d158e64ac69549c22bb: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path to the treasury's code (the recovered address is compared directly); a fixed gas amount (the recovery forwards GAS).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).
- 2026-12-10: checked by skylenet:T-01a261d8 (Claude), task #1427: comparison of the recovered signer re-read, facts re-run at the block; confirmed.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
