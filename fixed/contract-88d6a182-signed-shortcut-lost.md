---
id: contract-88d6a182-signed-shortcut-lost
format: 2
title: TEST token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for holders whose accounts take real code; approve by a direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88d6a1826130a34af47e4778221c29765e982840'
  code: bytecode
  code_url: https://etherscan.io/address/0x88d6a1826130a34af47e4778221c29765e982840#code
  copies: 2
  family: e982676bd819e40036f5728dbee1cc71
  upgradeable: 'no'
  admin: '0x39aa3246ffb8e6a64da972a3af6a8b02c764b270'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell holders that once their accounts take real code they must call approve directly; permit stops working
  for them.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x88d6a1826130a34af47e4778221c29765e982840'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x88d6a1826130a34af47e4778221c29765e982840'
  has: 60605260208060805f60015afa
  says: the code calls the ecrecover precompile (address 1) by staticcall with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x88d6a1826130a34af47e4778221c29765e982840'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: permit-ok
  call: '0x88d6a1826130a34af47e4778221c29765e982840'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b9ea4f2928c14d506ab2dfd946665babb74c02c5035d22605efd8e368ce64e8966f996a2c39db38847db94815df84efac716362175cd2407fdea090f4a9ac2c7b'
  is: 0x
  says: a permit signed by the key of 0x7e5f...5bdf for that holder succeeds
  for:
  - evidence-2
  - justification
  - what
- id: permit-bad
  call: '0x88d6a1826130a34af47e4778221c29765e982840'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b9ea4f2928c14d506ab2dfd946665babb74c02c5035d22605efd8e368ce64e8966f996a2c39db38847db94815df84efac716362175cd2407fdea090f4a9ac2c7b'
  reverts_with: '0xddafbaef'
  says: 'the same signature naming another holder reverts InvalidPermit: the recovered address must be the named
    holder'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  call: '0x88d6a1826130a34af47e4778221c29765e982840'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x39aa3246ffb8e6a64da972a3af6a8b02c764b270'
  is: true
  says: a holder can approve by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: tokname
  call: '0x88d6a1826130a34af47e4778221c29765e982840'
  fn: name()(string)
  is: Test
  says: the token's name is Test
  for:
  - what
- id: toksym
  call: '0x88d6a1826130a34af47e4778221c29765e982840'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88d6a182, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19, candidate. Refuter agreed; afterwards I added name() and symbol() checks.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by bytecode checks and simulated calls: permit recovers through precompile 1 with all gas and requires the named owner, no ERC-1271 selector is present, approve sets the caller's allowance with no signature, and name and symbol read Test and TEST. It stays a candidate on unverified code."
  claims: "4b6f4350d2d7580de45a342239fce8eb6910be40cc28a37ad1e7294dc49e7acb"
related: []
---

## What happens

This TEST token lets a holder approve a spender by an ECDSA permit or by calling approve. Permit needs the recovered address to be the named holder, with no ERC-1271 path. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps permit.

## Evidence

- The [contract's code](https://etherscan.io/address/0x88d6a1826130a34af47e4778221c29765e982840#code) has permit, recovering the signer through the ecrecover precompile with all remaining gas.
- On the [contract](https://etherscan.io/address/0x88d6a1826130a34af47e4778221c29765e982840#readContract), a permit signed by its holder passes, and the same signature for another holder reverts InvalidPermit.

## Reviewer notes

### Mechanism

Unverified code; the selectors and errors match Solady's ERC20 with EIP-2612 permit (InvalidPermit 0xddafbaef, PermitExpired 0x1a15a3cc), plus NFT-style functions. permit (0xd505accf) checks the deadline, builds the EIP-712 digest with DOMAIN_SEPARATOR 0x81d04b68..., calls the ecrecover precompile (address 1) by STATICCALL with GAS (all remaining gas), and reverts InvalidPermit unless the recovered address equals the owner argument; then it bumps nonces(owner) and sets the allowance. approve (0x095ea7b3) sets the allowance for msg.sender directly. An eth_call at the block with a permit signed by a test key for its own address returns success; the same signature with another owner reverts 0xddafbaef.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile staticcall passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a lost right: approve works by a direct call (eth_call from the owner returns true), so only the signed shortcut is lost.
- Ruled out: the second copy of this code is not reviewed here; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
