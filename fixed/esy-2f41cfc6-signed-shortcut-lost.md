---
id: esy-2f41cfc6-signed-shortcut-lost
format: 2
title: Esy holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; approve and delegate by direct call stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  name: Esy
  code: bytecode
  code_url: https://etherscan.io/address/0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263#code
  copies: 6
  family: eef2b075a0d7d4e182c559d66d9832af
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve and delegate by direct call from any holder account that moves to real code; its permit signatures
  stop counting.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  has: 60006001878787876040516000815260200160405260405161201a9493929190612b22565b6020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) by STATICCALL with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-cmp
  bytecode: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  has: 610c5d828787876119ca565b90508973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610ccd
  says: permit compares the recovered address with the owner argument and reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - action
  - evidence-1
  - what
- id: sel-permit
  selector: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: sel-dbs
  selector: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: sel-approve
  selector: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  fn: approve(address,uint256)
  says: the code has approve, a direct call by the holder
  for:
  - action
  - justification
  - what
- id: sel-delegate
  selector: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  fn: delegate(address)
  says: the code has delegate, a direct call by the holder
  for:
  - action
  - justification
  - what
- id: no-owner
  selector: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-pause
  selector: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  fn: paused()
  absent: true
  says: the code has no paused function
  for:
  - what
- id: name
  call: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  fn: name()(string)
  is: Esy
  says: the token's name is Esy
  for:
  - name
- id: supply
  call: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1,000,000,000 tokens
  for:
  - evidence-2
- id: bal
  call: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf69752bddaaea57301e0b43df03cbaf88654e2b5'
  is: '998999900000000000000718347'
  says: the deployer holds 998,999,900.000000000000718347 tokens
  for:
  - evidence-2
  - what
- id: nonce0
  call: '0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263'
  fn: nonces(address)(uint256)
  args:
  - '0xf69752bddaaea57301e0b43df03cbaf88654e2b5'
  is: '0'
  says: the deployer's signature nonce, shared by permit and delegateBySig, is 0
  for:
  - evidence-2
  - what
- id: eoa
  code: '0xf69752bddaaea57301e0b43df03cbaf88654e2b5'
  is: empty
  says: the deployer's account has no code
  for:
  - evidence-2
- id: deploy
  tx: '0x93e17b17a405d10d8516037bb5a80664e4f5017d761d17dc005680a455010f4e'
  ok: true
  says: the deployer created the token in this transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f41cfc6, the row's refuter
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
  claims: "f35c1df24f541602c24d0725d60062eb348c252cf61f30014a5e626730fc84ff"
related: []
---

## What happens

The Esy token lets holders approve by permit and delegate votes by delegateBySig, checked by ECDSA only. A holder whose account takes real code loses both; direct approve and delegate still work, as does an EIP-7702 delegation. The path is live, with no pause or owner; its main holder never used it.

## Evidence

- The [contract code](https://etherscan.io/address/0x2f41cfc68514cb9d71f163e383a4dd0f9df4b263#code) recovers the permit signer with ECDSA, compares it with the owner, and has no ERC-1271 call.
- The [deployer](https://etherscan.io/address/0xf69752bddaaea57301e0b43df03cbaf88654e2b5) holds about 999 million of the 1 billion tokens and its signature nonce is 0.

## Reviewer notes

### Mechanism

Unverified code compiled from OpenZeppelin 4.x ERC20Permit and ERC20Votes (revert strings in the code). permit (0xd505accf) builds the EIP-712 digest, recovers it in ECDSA.tryRecover (STATICCALL to precompile 1 with all remaining gas), and reverts 'ERC20Permit: invalid signature' unless the recovered address equals the owner argument. delegateBySig (0xc3cda520) recovers the signer the same way and delegates its votes, using the same nonces. No ERC-1271 call exists. Under EIP-8151 a holder whose account has real code recovers nothing, so both signed paths fail for it; approve (0x095ea7b3) and delegate (0x5c19a95c) by direct call remain. No owner, pause, mint or upgrade function exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: ERC-1271 for signers with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: A fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: A pause or owner that could close or reopen the path: no owner() or paused() selector in the code.
- Ruled out: Holdings: the address holds 0 ETH and the scaffold read no priced tokens; no sweep function exists in the code.
- Ruled out: Copies: the study counts 6 addresses with this code family; this card covers this address only.
- Ruled out: Replays: the dossier lists none for this family.

### Questions

- Whose value is at stake: the token holds nothing itself; the deployer 0xf69752bddaaea57301e0b43df03cbaf88654e2b5 holds about 99.9% of the supply, and the second holder Etherscan counts is not read here. Is this operator or users' money?
- Last use: the latest calls readable here are the deployer's two approve transactions at blocks 15,012,098 and 15,012,108 (June 2022); no complete call history before the block was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
