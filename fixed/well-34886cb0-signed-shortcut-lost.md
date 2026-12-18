---
id: well-34886cb0-signed-shortcut-lost
format: 2
title: PEPE:WETH Well LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ECDSA only; a holder with real code can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34886cb0c3ae0cfd7ab7ef822b6bde96d87f37c0'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x34886cb0c3ae0cfd7ab7ef822b6bde96d87f37c0#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders by a direct approve call, not permit, once your account takes real code.
evidence_level: source
checks:
- id: impl
  bytecode: '0x34886cb0c3ae0cfd7ab7ef822b6bde96d87f37c0'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the clone delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits OpenZeppelin's ERC20PermitUpgradeable
  for:
  - what
- id: name
  call: '0x34886cb0c3ae0cfd7ab7ef822b6bde96d87f37c0'
  fn: name()(string)
  is: PEPE:WETH Constant Product 2 Well
  says: this Well's own name is PEPE:WETH Constant Product 2 Well
  for:
  - what
- id: supply
  call: '0x34886cb0c3ae0cfd7ab7ef822b6bde96d87f37c0'
  fn: totalSupply()(uint256)
  is: '0'
  says: this Well has no LP supply at the block
  for:
  - what
- id: permit
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: require(signer == owner
  says: permit recovers the signer with ECDSA and requires it to equal owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: function approve(
  says: approve sets the caller's allowance directly
  for:
  - action
  - justification
  - what
- id: well-contract
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: contract Well is ERC20PermitUpgradeable
  says: the implementation is Well, an ERC20 with permit
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-34886cb0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (PEPE:WETH Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass on the node and back the card: the clone delegates to the Well implementation, whose permit takes ECDSA only, while approve stays open by a direct call. The PQ-19 migration notice, INFORMATIONAL, liveness impact and action all follow the rules; the EIP-7702 exemption is stated in the rules."
  claims: "a345bb1561f83aa3e394a8b34413df9062403551ff33f869a2a509d48659c37b"
related: []
---

## What happens

This PEPE:WETH Basin Well runs the shared Well code with its own LP token state; its LP supply is zero. Its permit recovers the holder by ECDSA and has no ERC-1271 path, so a holder whose account takes real code cannot use it; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner.

## Reviewer notes

### Mechanism

The address is a 352-byte clone that delegate-calls Well implementation 0xba510e11 (src/Well.sol line 35, which inherits ERC20PermitUpgradeable). permit (ERC20PermitUpgradeable.sol lines 71-72) recovers the signer with ECDSA.recover and reverts unless it equals owner; there is no ERC-1271 call. approve (ERC20Upgradeable.sol lines 141-143) sets the allowance for msg.sender directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback in permit: lines 71-72 compare the ECDSA result with owner only.
- Ruled out: the other 32 Aquifer clones of this implementation are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
