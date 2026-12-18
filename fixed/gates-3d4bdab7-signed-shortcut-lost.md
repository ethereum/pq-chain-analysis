---
id: gates-3d4bdab7-signed-shortcut-lost
format: 2
title: GATES holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its account to real code loses permit; approve stays open, nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  name: Gates
  code: verified
  code_url: https://etherscan.io/address/0x3d4bdab7098105327ed43f4cf2aeb53024f09dff#code
  copies: 3
  family: 863f341fc3157da5394770dbe3e8a7ee
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: call approve directly instead of signing a permit once your account takes real code.'
evidence_level: source
checks:
- id: name
  call: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  fn: symbol()(string)
  is: GATES
  says: the token symbol on chain is GATES
  for:
  - what
- id: permit-recover
  source: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  file: Gates.sol
  line: 376
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-require
  source: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  file: Gates.sol
  line: 400
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only an ECDSA signature by the owner, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  file: Gates.sol
  lines:
  - 299
  - 300
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced at the block
  for:
  - what
- id: live
  call: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  says: permit is live at the block and rejects a signature that does not recover the owner
  for:
  - justification
- id: only-owner
  source: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  file: Gates.sol
  lines:
  - 19
  - 20
  has: require(msg.sender == owner, "UNAUTHORIZED");
  says: owner functions accept only the stored owner as caller
  for:
  - what
- id: transfer-own-reverts
  call: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  fn: transferOwnership(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: UNAUTHORIZED
  says: an attempt to take ownership reverts at the block
  for:
  - what
- id: exclude-reverts
  call: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  fn: setIsAddressExcluded(address,bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: UNAUTHORIZED
  says: the other owner setting reverts for any caller but the zero owner
  for:
  - what
- id: no-1967
  storage: '0x3d4bdab7098105327ed43f4cf2aeb53024f09dff'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: the token is not such a proxy'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3d4bdab71, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == owner (Gates.sol:376, 400), approve needs no signature (299-300); a bad permit reverts INVALID_SIGNER at the block: live; owner calls revert"
  claims: "9769fb3cdc71d1fafca023028b20a46442092838c2755db629c2d272191dd5fa"
related: []
---

## What happens

The GATES token lets a holder approve a spender by an ECDSA permit signature or by calling approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working. Ownership is renounced; its owner functions refuse every caller.

## Evidence

- [permit](https://etherscan.io/address/0x3d4bdab7098105327ed43f4cf2aeb53024f09dff#code) requires the ECDSA-recovered address to equal the owner; [approve](https://etherscan.io/address/0x3d4bdab7098105327ed43f4cf2aeb53024f09dff#code) needs no signature.

## Reviewer notes

### Mechanism

permit (Gates.sol, lines 368-406) checks the deadline, recovers the signer of the EIP-712 Permit message with ecrecover (line 376), requires it to be non-zero and equal to the owner argument (line 400), then sets the allowance. There is no ERC-1271 branch. approve (lines 299-305) sets the caller's allowance with no signature, so the same act stays open by a direct call. owner() is the zero address at the block; transferOwnership and setIsAddressExcluded (lines 39, 505) are onlyOwner (lines 19-20) and revert UNAUTHORIZED for another caller. Its EIP-1967 implementation slot is empty.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a gas amount fixed in code: ecrecover is called as a Solidity builtin that forwards all gas (line 376).
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 368-406).
- Ruled out: dead guard: a permit with an invalid signature reverts INVALID_SIGNER at the block, so the signed path is live.
- Ruled out: copies: runs.tsv lists 2 other addresses with the same code (copies_direct 2); each is a separate token with its own holders and is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
