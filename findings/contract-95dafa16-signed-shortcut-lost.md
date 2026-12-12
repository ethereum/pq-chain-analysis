---
id: contract-95dafa16-signed-shortcut-lost
format: 2
title: ZGAS holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; a direct approve call keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  code: bytecode
  code_url: https://etherscan.io/address/0x95dafa16c813ca91c385c66d5d0ce4972679e91c#code
  copies: 2
  family: 2766601111793adb359f96fc89eb6898
  upgradeable: 'no'
  admin: '0x070c6a809d16051ccb995336602187ee20d633b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: sym
  call: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  fn: symbol()(string)
  is: ZGAS
  says: the token's symbol is ZGAS
  for:
  - what
- id: sel-permit
  selector: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: permit-ok
  call: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c6dd129175e16050d70645388b540b11d6cd7422421d20bb840bd9049686e94ea36e817b71690251f837682a9fd771bafc0b50faed6814aac5765851458d46262'
  is: 0x
  says: a permit signed with ECDSA by holder 0x7e5f...5bdf (private key 1) for spender 0xdead succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  call: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c6dd129175e16050d70645388b540b11d6cd7422421d20bb840bd9049686e94ea36e817b71690251f837682a9fd771bafc0b50faed6814aac5765851458d46262'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature named for another holder is refused: the recovered address must equal the named holder'
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-msg
  bytecode: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the code carries the ERC20Permit invalid-signature revert
  for:
  - what
- id: approve-ok
  call: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x070c6a809d16051ccb995336602187ee20d633b5'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a holder can set the same allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist
  for:
  - evidence-2
  - what
- id: owner
  call: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  fn: owner()(address)
  is: '0x070c6a809d16051ccb995336602187ee20d633b5'
  says: the owner is 0x070c...33b5
  for:
  - what
- id: owner-eoa
  code: '0x070c6a809d16051ccb995336602187ee20d633b5'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-live
  nonce: '0x070c6a809d16051ccb995336602187ee20d633b5'
  is: 11
  says: the owner has sent 11 transactions
  for:
  - what
- id: mint-ok
  call: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  data: '0x3da9b9d0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000052b7d2dcc80cd2e4000000'
  from: '0x070c6a809d16051ccb995336602187ee20d633b5'
  is: 0x
  says: the owner's rebalance call minting 1e26 base units (100 million tokens) succeeds
  for:
  - evidence-2
  - what
- id: mint-cap
  call: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  data: '0x3da9b9d0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000052b7d2dcc80cd2e4000001'
  from: '0x070c6a809d16051ccb995336602187ee20d633b5'
  reverts_with: Exceeds max supply
  says: one base unit more than 100 million tokens is refused
  for:
  - what
- id: mint-only-owner
  call: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  data: '0x3da9b9d0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot mint
  for:
  - what
- id: no-1271
  bytecode: '0x95dafa16c813ca91c385c66d5d0ce4972679e91c'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-95dafa16, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL candidate on bytecode: ZGAS permit is ECDSA only, approve remains; supply
    0, live owner can mint via rebalance; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ZGAS holders whose accounts take real code lose permit: all 14 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers this issue"
  claims: "f0ba1edc81bfa797eff026cddd456ba20076b6ba36796071f64dbda079237167"
related: []
---

## What happens

The ZGAS token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No tokens exist; the owner can still mint up to 100 million.

## Evidence

- [The code](https://etherscan.io/address/0x95dafa16c813ca91c385c66d5d0ce4972679e91c#code) accepts a permit signed by the named holder and refuses the same signature for another holder.
- [The token](https://etherscan.io/address/0x95dafa16c813ca91c385c66d5d0ce4972679e91c#readContract) has a total supply of zero; its owner's mint call still succeeds.

## Reviewer notes

### Mechanism

Unverified code; the selectors and revert strings match OpenZeppelin ERC20Permit. permit(owner, spender, value, deadline, v, r, s) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ecrecover (GAS forwarded to the precompile, no fixed amount) and requires it to equal the named owner, else 'ERC20Permit: invalid signature'; it then sets the allowance. A valid signature from a fresh key succeeds in a call; the same signature named for another owner reverts. approve(spender, value) sets the same allowance for msg.sender without a signature. Guards on the path: deadline, nonce, signature, zero-address checks in _approve; no pause or blacklist check on permit (a fresh key's permit succeeds). Supply is zero. Reopening: the owner (an EOA with nonce 11) can mint through rebalance(address,uint256) up to 1e26 base units (100 million at 18 decimals); a call from another address reverts 'Ownable: caller is not the owner'. The decompiled code also shows a 'Can only mint once' flag and a second owner mint path in addLiquidity; transferOwnership can hand the owner role on. burn and burnFrom only reduce supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the ecrecover call forwards GAS (bytecode ...855afa at offset 9735), and the dossier lists no replays, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: the bytes 1626ba7e are absent from the code, and permit compares the recovered address with the named owner only.
- Ruled out: a closed path: permit succeeds in a call with a valid signature, and the owner can still mint, so the path is dormant (zero supply), not closed.
- Ruled out: the old row's activity (19 transactions in 90 days) does not match the dossier's use read (0 calls in 90 days); the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
