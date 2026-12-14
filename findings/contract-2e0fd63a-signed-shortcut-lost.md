---
id: contract-2e0fd63a-signed-shortcut-lost
format: 2
title: 'Keep3r token copy: holders with real code lose permit and delegateBySig'
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcut stops for a holder whose account takes real code; direct approve and delegate
  stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code; their permit signatures
  stop counting.
evidence_level: bytecode
checks:
- id: codehash
  code: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  is: contract
  bytes: 19762
  says: the address runs 19,762 bytes of code, the size the dossier's code hash belongs to
  for:
  - notes
- id: name
  call: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: name()(string)
  args: []
  is: Keep3r
  says: the token calls itself Keep3r
  for:
  - what
- id: sel-permit
  selector: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: sel-dbs
  selector: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: sel-approve
  selector: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-delegate
  selector: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-eq
  bytecode: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  has: 5b8a6001600160a01b0316816001600160a01b031614613abb576040805162461bcd60e51b81526020600482015260166024820152750e8e9c195c9b5a5d0e881d5b985d5d1a1bdc9a5e995960521b604482015290519081900360640190fd
  says: 'after the recovery, permit compares the recovered address with the owner argument and reverts with ''::permit:
    unauthorized'' if they differ'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-str
  bytecode: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  has: 3a3a7065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text ''::permit: invalid signature'', used when the recovery returns zero'
  for:
  - evidence-1
- id: dbs-str
  bytecode: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  has: 3a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text ''::delegateBySig: invalid signature'''
  for:
  - action
  - what
- id: no1271
  selector: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: gov
  call: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: governance()(address)
  args: []
  is: '0x2D407dDb06311396fE14D4b49da5F0471447d45C'
  says: the governance account is 0x2d407ddb06311396fe14d4b49da5f0471447d45c
  for:
  - notes
- id: gov-bal
  call: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2D407dDb06311396fE14D4b49da5F0471447d45C'
  is: '10256770469314698840066'
  says: governance holds 10,256.77 KPR
  for:
  - notes
- id: supply
  call: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: totalSupply()(uint256)
  args: []
  is: '10400000000000000000000'
  says: the supply is 10,400 KPR
  for:
  - notes
- id: self-bal
  call: '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  is: '0'
  says: the address holds 0 KPR
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e'
  is: '0'
  says: the address holds 0 ETH
  for:
  - notes
- id: last-tx
  tx: '0xa5ff7136101bc12b3ee2550e3e7656aa3d87f5baa64efdf6509ab20847f05203'
  to: '0xcc588013b9e4683519ccc3403a68e21f2d1744e1'
  ok: true
  says: the one call in the 90 days is a batch sent by an account to itself that succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e0fd63a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e75e4e295b7a3f3e623d77cce58901de3ca11957817a026baad72442bb5059ee"
related: []
---

## What happens

This unverified Keep3r token copy lets holders approve with permit and delegate votes with delegateBySig, both signed with ECDSA. No pause guards either, so both stay open. A holder whose account takes real code loses them; direct approve and delegate still work, and so does an EIP-7702 delegation.

## Evidence

- The [code](https://etherscan.io/address/0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e#code) recovers the permit signer with ECDSA, reverts unless it is the owner, and has no ERC-1271 check.
- The same [code](https://etherscan.io/address/0x2e0fd63a19def9aee0cdcd7f2695e4993052c95e#code) has direct approve and delegate functions that take no signature.

## Reviewer notes

### Mechanism

Unverified 19,762-byte runtime, read from the disassembly and a decompiler's output (a lead). permit (0xd505accf) builds the EIP-712 digest from the Permit typehash, calls the ecrecover precompile (staticcall at pc 0x39e3), reverts with '::permit: invalid signature' when the result is zero and with '::permit: unauthorized' (pc 0x3a5c-0x3aba) unless it equals the owner argument, then checks the deadline and writes the allowance. delegateBySig (0xc3cda520, staticcall at pc 0x363e) recovers the signatory, reverts with '::delegateBySig: invalid signature' on zero, checks its nonce and expiry, and delegates the signatory's votes. Under EIP-8151 the precompile returns nothing for an account with real code, so both revert for it. approve (0x095ea7b3) and delegate (0x5c19a95c) do the same acts for msg.sender without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a pause or switch on the signed path: no pause() or paused() selector, and the decompiled permit checks only the signature, the nonce and the deadline.
- Ruled out: a rated issue: the recovery forwards all gas (GAS before STATICCALL), and no other party holds a signature the contract checks later.
- Ruled out: holdings: the address holds 0 ETH and 0 of its own token; governance 0x2d407ddb06311396fe14d4b49da5f0471447d45c (an account with no code) holds 10,256.77 of the 10,400 KPR supply.
- Ruled out: use: the one call in the 90 days to the block is tx 0xa5ff7136101bc12b3ee2550e3e7656aa3d87f5baa64efdf6509ab20847f05203, a direct approve(router, 0) inside a batch from an EIP-7702 account, not a permit.

### Questions

- Whose money is at stake: the address holds nothing, and the governance account holds about 98.6% of the token's supply, so it is not established whether the holders who would lose permit are users or the operator.
- When permit or delegateBySig was last used is not established; reading it needs the Approval and DelegateChanged logs over the token's life.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
