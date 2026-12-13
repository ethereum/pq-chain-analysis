---
id: hope-848a0b13-signed-shortcut-lost
format: 2
title: HOPE token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x848a0b132909dbf3b46070fa60a41935aec75b61'
  name: HOPE
  code: verified
  code_url: https://etherscan.io/address/0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5#code
  proxy_of: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  copies: 5
  family: aa4c9cfd46809af2b6f467b08c624a43
  upgradeable: 'yes'
  admin: '0xdb71c188aa8a2ce1eab35b6796a0bc10ef166d31'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell HOPE holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  file: contracts/tokens/ERC20Permit.sol
  line: 27
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the EIP-712 permit with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  file: contracts/tokens/ERC20Permit.sol
  lines:
  - 49
  - 50
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: guards
  source: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  file: contracts/tokens/ERC20Permit.sol
  lines:
  - 20
  - 22
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's checks before the recovery are the owner, the caller's deadline and the s bound
  for:
  - notes
- id: restricted
  source: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  file: contracts/tokens/HOPE.sol
  line: 81
  has: require(!IRestrictedList(restrictedList).isRestrictedList(from) && !IRestrictedList(restrictedList).isRestrictedList(to),
    "FA000");
  says: the restricted list is checked in transferFrom
  for:
  - notes
- id: locked-impl
  source: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  file: contracts/tokens/HOPE.sol
  line: 20
  has: _disableInitializers();
  says: the implementation locks its own initializer
  for:
  - notes
- id: approve
  source: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  selector: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
- id: impl-slot
  storage: '0x848a0b132909dbf3b46070fa60a41935aec75b61'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  says: the proxy runs the HOPE implementation at the block
  for:
  - what
- id: name
  call: '0x848a0b132909dbf3b46070fa60a41935aec75b61'
  fn: name()(string)
  is: HOPE
  says: the proxy is initialized as the HOPE token, so permit can run
  for:
  - what
- id: supply-zero
  call: '0x848a0b132909dbf3b46070fa60a41935aec75b61'
  fn: totalSupply()(uint256)
  is: '0'
  says: no HOPE exists at this address at the block
  for:
  - what
- id: owner-live
  call: '0x848a0b132909dbf3b46070fa60a41935aec75b61'
  fn: owner()(address)
  is: '0xa57466eb18128d43bbc329389520b7f8c967e2a5'
  says: the token has a nonzero owner who can grant minting agents
  for:
  - what
- id: mint-agent
  source: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  file: contracts/tokens/HOPE.sol
  line: 37
  has: function mint(address to, uint256 amount) public onlyAgent onlyMinable {
  says: only a minable agent can mint
  for:
  - what
- id: grant-owner
  source: '0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5'
  file: contracts/agents/AgentManager.sol
  line: 120
  has: ) public override onlyOwner {
  says: grantAgent is owner-only
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-848a0b13, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: HOPE''s total supply at this address is 0 at the block, so there are no holders;
    the card must state the token is dormant and that the owner 0xa57466eb18128d43bbc329389520b7f8c967e2a5 can restart
    it by granting a minting agent (grantAgent, onlyOwner). (the card was edited after this answer)'
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HOPE token proxy: permit recovers with ecrecover and requires the holder, no ERC-1271 path, while
    approve does the same act directly: PQ-19 INFORMATIONAL. Correction from the refuter: totalSupply() is 0 at
    block 26438999, so no holder exists yet; the owner 0xa57466eb can grant a minting agent (owner-only grantAgent)
    and restart it. The project lt-dao rested only on a NatSpec comment and was dropped. Card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (ERC20Permit.sol:27,49); approve sets the caller's allowance directly (ERC20Upgradeable.sol:141-145); no 1271; no other card"
  claims: "293a8bbab5984ef8c21152520884e7b369c4cac37103799a06a03ebea38baf3a"
related: []
---

## What happens

HOPE's permit sets a holder's allowance when an ECDSA signature recovers to that holder. No HOPE exists at the block; the owner can grant a minting agent. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5#code) recovers the signer with ecrecover and requires it to equal the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x914ed7f43fc9eaa4bdb25a01aaa32c0b5e92d6a5#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address's EIP-1967 implementation slot points to the HOPE implementation, and name() returns HOPE through it, so the token is initialized. permit (ERC20Permit.sol) requires a non-zero owner (line 20), an unexpired deadline (line 21) and a low s (line 22), recovers the EIP-712 Permit digest with the ecrecover precompile (line 27), requires the result to be non-zero and equal to the owner named in the call (line 49) and calls _approve (line 50). approve (ERC20Upgradeable.sol, lines 141-145) sets the same allowance for the caller directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the implementation code has neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: the restricted list as a guard on permit: HOPE checks it in transfer and transferFrom (HOPE.sol, line 81), and permit's checks are lines 20-22 and 49.
- Ruled out: a rated issue: the recovery is Solidity's ecrecover, which forwards all gas; nothing fails unless a holder moves its own account to real code.
- Ruled out: the implementation address as the row: its constructor calls _disableInitializers (HOPE.sol, line 20); this card is the proxy users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
