---
id: txad-01fa44d1-signed-shortcut-lost
format: 2
title: TXAD holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only signed approvals and delegation, and only by moving to real code; approve and
  delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  name: TXAD
  code: bytecode
  code_url: https://etherscan.io/address/0x01fa44d1f569d4963da912c34b612197c1e6e6c2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code; permit and delegateBySig
  stop working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
- id: dbs-sel
  selector: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed delegateBySig function
  for:
  - action
  - evidence-1
  - justification
- id: no-1271
  selector: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: no-pause
  selector: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-withdraw
  selector: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: withdraw()
  absent: true
  says: the code has no withdraw function
  for:
  - notes
- id: no-sweep
  selector: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: the code has no token sweep function
  for:
  - notes
- id: no-rescue
  selector: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: rescueTokens(address,address,uint256)
  absent: true
  says: the code has no token rescue function
  for:
  - notes
- id: ec-call
  bytecode: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  has: 600060018787878760405160008152602001604052604051611dd39493929190612fb2565b6020604051602081039080840390855afa
  says: the recover routine calls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-err
  bytecode: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the code carries the ERC20Permit invalid signature error text
  for:
  - evidence-1
- id: permit-ok
  call: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c216f22de2fd9fb6620cc247feeb1c5fffc706e9493299ba2e3d0ec1dc84aa5be0dcfe99f9f3fcc694033fb0790038de7d863981b4ee06f653ef289a5d2c7fb2e'
  is: 0x
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong
  call: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c216f22de2fd9fb6620cc247feeb1c5fffc706e9493299ba2e3d0ec1dc84aa5be0dcfe99f9f3fcc694033fb0790038de7d863981b4ee06f653ef289a5d2c7fb2e'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature under another owner reverts: the recovered address must be the owner'
  for:
  - evidence-2
  - what
- id: dbs-ok
  call: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bf5df6a133c9490784b9288f72b75f4252ddac5047944601e123f2edc5f7f6a9a1a2145a84e9b37c62878eaf929cb063029e47de969f43d73dfc3df10848d9e35'
  is: 0x
  says: a delegateBySig signed by a holder with nonce 0 is accepted at the block
  for:
  - what
- id: dbs-wrong
  call: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bf5df6a133c9490784b9288f72b75f4252ddac5047944601e123f2edc5f7f6a9a1a2145a84e9b37c62878eaf929cb063029e47de969f43d73dfc3df10848d9e35'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: changing the signed nonce makes another address recover, whose nonce does not match
  for:
  - what
- id: approve-direct
  call: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: the holder approves the same spender by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  call: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: the holder delegates to the same address by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: name
  call: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: name()(string)
  is: TXAD
  says: the token calls itself TXAD
  for:
  - name
  - what
- id: mint-closed
  call: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: mint(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xd0cd08f36b3163d5af37343cf9293acdbcb0031a'
  reverts_with: ALREADY_MINTED
  says: the manager cannot mint again at the block
  for:
  - notes
- id: code
  code: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  is: contract
  bytes: 15342
  says: the address runs 15,342 bytes of its own code
  for:
  - notes
- id: impl-slot
  storage: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: holder
  call: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x542b0d33b32ed57f9c4502028fad00c1c95ec205'
  is: '608984648437066116815204462'
  says: 'a holder holds 608,984,648.44 TXAD at the block: the token is in use here'
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  is: '0'
  says: the token holds no ETH at the block
  for:
  - notes
- id: self-bal
  call: '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  is: '0'
  says: the token holds none of its own token
  for:
  - notes
- id: spam-any
  call: '0x19a90cabc4b46641a2724702093a9dc81db46f80'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3333333333333333333333333333333333333333'
  is: '1400000'
  says: the spam token answers 1.4 units for an address that never received it
  for:
  - notes
- id: spam-here
  call: '0x19a90cabc4b46641a2724702093a9dc81db46f80'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01fa44d1f569d4963da912c34b612197c1e6e6c2'
  is: '1400000'
  says: the same figure it answers for this address
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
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
- who: r-01fa44d1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified TXAD voting token, a copy of 0xf490d4ea''s code differing only in per-deployment values,
    judged from bytecode: permit and delegateBySig accept only ECDSA signatures, no ERC-1271; a holder whose account
    takes real code loses both and keeps approve and delegate. INFORMATIONAL PQ-19 candidate; live (only deadlines
    and nonces guard them). Refuter agreed; Etherscan-based holdings lines were cut before refuting.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/dbs-ok accept at the block and the -wrong checks revert, no 1271 or pause selector, approve/delegate work directly: PQ-19 path live, direct twin remains"
  claims: "6744721af29e4208c5e48ca7e01720d4601c6298b6c3c55ad655ee65b840249c"
related: []
---

## What happens

TXAD's permit and delegateBySig act for the address an ECDSA signature recovers, with no ERC-1271 path. Both are live: no pause, only deadlines and nonces. A holder whose account takes real code loses both; approve and delegate still work, and an EIP-7702 delegation still signs.

## Evidence

- [The code](https://etherscan.io/address/0x01fa44d1f569d4963da912c34b612197c1e6e6c2#code) is unverified; permit and delegateBySig recover the signer with the ecrecover precompile and ask no ERC-1271.
- [At the block](https://etherscan.io/address/0x01fa44d1f569d4963da912c34b612197c1e6e6c2#code) a valid permit is accepted and the same signature for another owner reverts.
- [The code](https://etherscan.io/address/0x01fa44d1f569d4963da912c34b612197c1e6e6c2#code) lets a holder call approve and delegate directly, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (15,342 bytes, no delegatecall; its only call is one STATICCALL at 0x1de4 to the precompile at 0x01 with all remaining gas). It carries the OpenZeppelin ERC20Votes and ERC20Permit error texts. permit requires the recovered address to equal the owner argument (else 'ERC20Permit: invalid signature') and sets that owner's allowance. delegateBySig takes the recovered address as the delegator and requires its nonce (else 'ERC20Votes: invalid nonce'). The only guards on both are the per-signature deadline and the per-holder nonce; there is no pause selector and no owner gate on either. approve and delegate act for the caller with no signature. mint(address) is gated on the manager 0xd0cd08f3... and reverts ALREADY_MINTED at the block. The runtime code matches the TXAD code at 0xf490d4ea byte for byte except its own address, domain separator and one immutable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount: the precompile gets all remaining gas; no replay is listed for this address.
- Ruled out: a closed or dormant path: a valid permit and a valid delegateBySig are accepted at the block, and no pause() selector exists.
- Ruled out: a proxy or unused implementation: the address runs its own 15,342 bytes, the EIP-1967 slot is empty, its supply was minted here and a holder holds 608,984,648.44 TXAD.
- Ruled out: a second mint: mint from the manager reverts with ALREADY_MINTED.
- Ruled out: holdings: no ETH and none of its own token at the block.
- Ruled out: the copy at 0xf490d4ea runs the same code and has its own card; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
