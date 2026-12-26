---
id: contract-418349e3-signer-upgrade-only
format: 2
title: Smart wallet locks if its owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; the owner can upgrade the wallet or move its ETH out
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x418349e3d6951dc37e4a10afe1b51394c9b8aafd'
  code: bytecode
  code_url: https://etherscan.io/address/0x418349e3d6951dc37e4a10afe1b51394c9b8aafd#code
  proxy_of: '0xf6bb6511368f1765fd3b983b58b5aa18f39d8bf3'
  copies: 22
  family: 9a621c98aea223c6326cff26b69b1559
  upgradeable: 'yes'
value:
  usd: 342
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Move the ETH out, or upgrade the wallet to code that accepts the new account, before moving the owner's
  account to real code.
evidence_level: bytecode
checks:
- id: owner
  storage: '0x418349e3d6951dc37e4a10afe1b51394c9b8aafd'
  slot: 1
  is: '0x000000000000000000003bd5a16026c35b9ad304201d51f9672f177282be0001'
  says: the owner key 0x3bd5a160...82be is stored in slot 1, above the initializer bytes
  for:
  - evidence-1
  - what
  - whose
- id: ownercode
  code: '0x3bd5a16026c35b9ad304201d51f9672f177282be'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: cmp
  bytecode: '0xf6bb6511368f1765fd3b983b58b5aa18f39d8bf3'
  has: 5b60015462010000900473ffffffffffffffffffffffffffffffffffffffff9081169116146127115760019150506107a8565b506000939250505056
  says: the recovered address is compared with the owner in slot 1; a mismatch returns 1 (validation failed)
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: prefix
  bytecode: '0xf6bb6511368f1765fd3b983b58b5aa18f39d8bf3'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the operation hash is signed as an Ethereum signed message, an ECDSA signature
  for:
  - evidence-1
- id: no1271
  bytecode: '0xf6bb6511368f1765fd3b983b58b5aa18f39d8bf3'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: ep
  bytecode: '0xf6bb6511368f1765fd3b983b58b5aa18f39d8bf3'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d27891614611d10
  says: execute continues only when the caller is the EntryPoint 0x5ff137d4
  for:
  - what
- id: execowner
  call: '0x418349e3d6951dc37e4a10afe1b51394c9b8aafd'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x3bd5a16026c35b9ad304201d51f9672f177282be'
  - 0
  - 0x
  from: '0x3bd5a16026c35b9ad304201d51f9672f177282be'
  reverts_with: '0x7ea4b59f'
  says: 'the owner cannot call execute directly: only the EntryPoint can'
  for:
  - action
  - justification
  - what
- id: upgowner
  call: '0x418349e3d6951dc37e4a10afe1b51394c9b8aafd'
  fn: upgradeTo(address)()
  args:
  - '0xf6bb6511368f1765fd3b983b58b5aa18f39d8bf3'
  from: '0x3bd5a16026c35b9ad304201d51f9672f177282be'
  reverts_with: '0xedccfee7'
  says: the owner cannot call upgradeTo directly
  for:
  - evidence-2
  - justification
  - what
- id: upgself
  call: '0x418349e3d6951dc37e4a10afe1b51394c9b8aafd'
  data: '0x3659cfe6000000000000000000000000f6bb6511368f1765fd3b983b58b5aa18f39d8bf3'
  from: '0x418349e3d6951dc37e4a10afe1b51394c9b8aafd'
  is: 0x
  says: upgradeTo succeeds when the wallet calls itself, as a signed operation does through execute
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init
  call: '0x418349e3d6951dc37e4a10afe1b51394c9b8aafd'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  reverts_with: already initialized
  says: the initializer, which writes the owner, cannot run again
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x418349e3d6951dc37e4a10afe1b51394c9b8aafd'
  is: 189384631612142942
  says: the wallet holds about 0.189 ETH
  for:
  - action
  - evidence-2
  - what
- id: pull
  bytecode: '0xf6bb6511368f1765fd3b983b58b5aa18f39d8bf3'
  has: 5b33600090815260066020526040902054801580611bee57508082115b15611c25
  says: pullSplitPay pays a caller only up to an allowance kept for it in slot 6
  for:
  - notes
- id: replaycode
  replay: '0xb62744de72d782a2420024083b4ba669d771d344ee0a8878f2989066ec79ebb9'
  run: eip8151_signer_code
  ok: false
  says: an operation of a copy running this code reverts under EIP-8151 when its owner has real code
  for:
  - what
- id: replaydeleg
  replay: '0xb62744de72d782a2420024083b4ba669d771d344ee0a8878f2989066ec79ebb9'
  run: eip8151_signer_delegated
  ok: true
  says: the same operation succeeds when the owner holds an EIP-7702 delegation
  for:
  - what
- id: validate-sel
  bytecode: '0xf6bb6511368f1765fd3b983b58b5aa18f39d8bf3'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-418349e3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-4337 wallet (0.19 ETH, the owner''s): operations need an ECDSA signature from
    one owner key, replaceable only by an upgrade the owner signs; if the owner''s account takes real code it can
    no longer move the ETH. PQ-17, INFORMATIONAL, candidate on bytecode. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered signer with the owner in slot 1, no 1271; execute is EntryPoint-only and upgradeTo and the other owner functions revert 0xedccfee7 for the owner"
  claims: "37a49f7da2ea0720cb8f951768cdd7565c5dc182a61c5d00be52bd8e65ab4da9"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "681688953763e56f271819ad30483b8041ad33073204dfec26f0533ce4322b36"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp recovers the owner's ECDSA signature and compares it with the stored owner; no ERC-1271 path, execute is EntryPoint-only and upgradeTo self-only, so no direct path avoids the check. The recovery runs with the EntryPoint as caller and the signer is not the transaction sender, so the signer's code cannot run first and no vouch can be set: unfixed no-vouch holds."
  claims: "b1473e9c9a2d1d92e165efd6180a64c862d185d93a63c11f228a399079297359"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "b1473e9c9a2d1d92e165efd6180a64c862d185d93a63c11f228a399079297359"
related: []
---

## What happens

This smart wallet acts only through EntryPoint operations signed with ECDSA by one owner key; only an owner-signed upgrade can change it. If the owner takes real code, it cannot move the wallet's ETH; validateUserOp runs where the owner's code cannot run first, so no vouch can be set.

## Evidence

- The [wallet code](https://etherscan.io/address/0xf6bb6511368f1765fd3b983b58b5aa18f39d8bf3#code) recovers the signer of each operation with ECDSA and compares it with the stored owner; it has no ERC-1271 path.
- The [wallet](https://etherscan.io/address/0x418349e3d6951dc37e4a10afe1b51394c9b8aafd) holds about 0.19 ETH, and its upgrade function accepts calls only from the wallet itself.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified wallet code built like the ERC-4337 SimpleAccount for EntryPoint 0x5ff137d4. validateUserOp hashes the operation hash with the Ethereum signed-message prefix, recovers the signer with ECDSA and compares it with the owner, kept in storage slot 1 above two initializer bytes (0x3bd5a160...82be, an account with no code); a mismatch returns 1, a failed validation. execute and executeBatch accept calls only from the EntryPoint (error 0x7ea4b59f). upgradeTo, withdrawDepositTo and the other owner functions accept calls only from the wallet itself (error 0xedccfee7, also for the owner), so they run through a signed operation. The only write of the owner slot sits in the initializer, which is already used. pullSplitPay lets an address the wallet earlier gave an allowance (mapping in slot 6) pull up to that allowance without the owner. The replay is of a copy at 0x2c32b567, created with this code in that transaction, whose one operation has no paymaster: with real code at its owner the operation reverts, with an EIP-7702 delegation it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the code, and the comparison is a plain address match.
- Ruled out: a direct call by the owner: execute reverts for the owner with the EntryPoint-only error, and upgradeTo reverts for the owner with the owner-only error.
- Ruled out: a replay failure under EIP-8151 alone: the copy's transaction succeeds under EIP-8151 with nobody migrating, so nothing breaks by itself.
- Ruled out: a second way out for the owner: pullSplitPay pays only addresses holding an allowance the wallet gave earlier; which addresses hold one needs event logs and does not change the owner's position.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

