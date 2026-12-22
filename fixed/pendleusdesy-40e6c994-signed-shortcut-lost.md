---
id: pendleusdesy-40e6c994-signed-shortcut-lost
format: 2
title: SY-USDe permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  name: PendleUSDESY
  code: verified
  code_url: https://etherscan.io/address/0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020#code
  copies: 7
  family: ef8804dd7a84d8b3d61629ef2a0cf397
  upgradeable: 'no'
  admin: '0x1fccc097db89a86bfc474a1028f93958295b1fb7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - what
- id: invalid-sig-str
  bytecode: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert message ERC20Permit: invalid signature'
  for:
  - evidence-1
- id: permit-ok
  call: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c74b9fc3eda66d5917f2471992a94bd49727afbe89b96dc71efa341b0424ec1034eb91b956101d9b59977b08bebe2454b0d68ee93317f347e3e78cda593a33cbd'
  is: 0x
  says: a permit signed by the public test key 0xf39f…2266 for its own address is accepted
  for:
  - action
  - justification
  - what
- id: permit-wrong-owner
  call: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c74b9fc3eda66d5917f2471992a94bd49727afbe89b96dc71efa341b0424ec1034eb91b956101d9b59977b08bebe2454b0d68ee93317f347e3e78cda593a33cbd'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature naming another owner is rejected: the recovered signer must equal the owner named in
    the call'
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder sets its own allowance by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are outstanding at the block
  for:
  - evidence-2
  - what
- id: yield-token
  call: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  fn: yieldToken()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: the token's yield token at the block
  for:
  - name
  - what
- id: symbol
  call: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  fn: symbol()(string)
  is: SY-USDe
  says: the token's symbol at the block
  for:
  - name
  - what
- id: not-paused
  call: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: pause-sel
  selector: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  fn: pause()
  says: a pause function is in the deployed code
  for:
  - notes
- id: owner
  call: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  fn: owner()(address)
  is: '0x1fccc097db89a86bfc474a1028f93958295b1fb7'
  says: the token's owner at the block
  for:
  - notes
- id: owner-code
  code: '0x1fccc097db89a86bfc474a1028f93958295b1fb7'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x1fccc097db89a86bfc474a1028f93958295b1fb7'
  min: 4415
  says: the owner has sent thousands of transactions
  for:
  - notes
- id: cap
  call: '0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020'
  fn: supplyCap()(uint256)
  is: '40000000000000000000000000'
  says: the supply cap is 40,000,000 shares
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40e6c994, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SY-USDe share token (PendleUSDESY): permit is ECDSA-only, so a holder whose account takes real
    code loses it, while approve does the same act directly. PQ-19, INFORMATIONAL from LOW. No shares exist at this
    address. Not paused; the live owner 0x1fcc..1fb7 can pause or unpause. Refuter agrees. Reader corrections: contract.name
    set to the scaffold''s PendleUSDESY; re-submitted after #956 so the code now reads verified, as the gate''s
    tool finds it.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts a test-key signature for its owner and reverts for another owner; approve is direct; the owner can pause"
  claims: "79937af8886d1017dbc49edb8ffc031a90e9d1d81d0d9535e1e3aae2e6f184a7"
related: []
---

## What happens

This SY-USDe token lets a holder approve a spender by a signed permit, which it accepts only when the recovered signer is the holder. A holder whose account takes real code loses permit and must call approve itself. No shares exist at the block.

## Evidence

- The [bytecode](https://etherscan.io/address/0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020#code) rejects a permit whose signer is not the holder ("ERC20Permit: invalid signature") and has no ERC-1271 check.
- The token's [totalSupply](https://etherscan.io/address/0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020#readContract) is zero at the block.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf, unverified code read from the bytecode and a decompilation) checks the deadline, builds the EIP-712 digest with the standard Permit typehash and the holder's nonce, recovers the signer with ECDSA and reverts with "ERC20Permit: invalid signature" unless it equals the owner named in the call; then it sets the allowance. A signature made by a test key over the digest for its own address is accepted at the block; the same signature with another owner reverts with that message. approve sets the caller's own allowance with no signature. The owner (an externally owned account that has sent transactions) can pause and unpause the token; it is not paused at the block. Deposits of USDe mint shares; the supply cap is 40,000,000 and no shares are outstanding.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither the final nor the legacy ERC-1271 selector is in the bytecode.
- Ruled out: a rated issue: nothing breaks under the change unless a holder moves its own account to real code; the recovery forwards gas through the standard ECDSA helper (no fixed gas amount was found by the scanner).
- Ruled out: a paused or closed token: paused() is false at the block, and the owner who could pause it is a live externally owned account.
- Ruled out: other addresses running the same code are not part of this card; their state and holdings differ.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
