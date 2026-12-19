---
id: contract-ab7bbc4c-signed-shortcut-lost
format: 2
title: Static Aave USDT vault holders with real code lose signed shortcuts
status: candidate
severity: INFORMATIONAL
justification: Only signed shortcuts break, for a holder whose account takes real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab7bbc4cafba98131862c8d96e71d0343b9bc02b'
  code: bytecode
  code_url: https://etherscan.io/address/0xab7bbc4cafba98131862c8d96e71d0343b9bc02b#code
  proxy_of: '0x54572dd38e3a23d980fb18cea255440107d73392'
  copies: 2
  family: 50c7bded0723bfa48e40c6a0f01095cd
  upgradeable: 'yes'
  admin: '0x0758a68f2cd43ab27cc1efe457d4f7398d7abe50'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Holders should approve, deposit and withdraw by direct call, not by signed permit or meta calls, before
  their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-owner
  call: '0xab7bbc4cafba98131862c8d96e71d0343b9bc02b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  says: permit rejects a signature that does not recover to the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xab7bbc4cafba98131862c8d96e71d0343b9bc02b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xab7bbc4cafba98131862c8d96e71d0343b9bc02b'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares are held at the block
  for:
  - what
  - whose
- id: name
  call: '0xab7bbc4cafba98131862c8d96e71d0343b9bc02b'
  fn: name()(string)
  is: Static Aave v3 USDT
  says: the token's name
  for:
  - what
- id: no-1271
  selector: '0x54572dd38e3a23d980fb18cea255440107d73392'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x54572dd38e3a23d980fb18cea255440107d73392'
  has: 60015afa
  says: the implementation calls the ecrecover precompile with all remaining gas
  for:
  - notes
- id: meta-withdraw-sig
  call: '0xab7bbc4cafba98131862c8d96e71d0343b9bc02b'
  fn: metaWithdraw(address,address,uint256,uint256,bool,uint256,(uint8,bytes32,bytes32))(uint256,uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 0
  - false
  - 99999999999
  - - 27
    - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013300000000000000000000000000000000000000000000000000000000000000'
  says: a signed meta-withdrawal with a signature that is not the owner's reverts with INVALID_SIGNER ('3')
  for:
  - justification
  - what
- id: meta-deposit-sig
  call: '0xab7bbc4cafba98131862c8d96e71d0343b9bc02b'
  fn: metaDeposit(address,address,uint256,uint16,bool,uint256,(address,address,uint256,uint256,uint8,bytes32,bytes32),(uint8,bytes32,bytes32))(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 0
  - false
  - 99999999999
  - - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - 0
    - 0
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - - 27
    - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013300000000000000000000000000000000000000000000000000000000000000'
  says: a signed meta-deposit with a signature that is not the depositor's reverts with INVALID_SIGNER ('3')
  for:
  - justification
  - what
- id: meta-withdraw-sel
  selector: '0x54572dd38e3a23d980fb18cea255440107d73392'
  fn: metaWithdraw(address,address,uint256,uint256,bool,uint256,(uint8,bytes32,bytes32))
  says: the implementation has metaWithdraw
  for:
  - action
- id: redeem-sel
  selector: '0x54572dd38e3a23d980fb18cea255440107d73392'
  fn: redeem(uint256,address,address)
  says: a direct redeem exists
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ab7bbc4c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: The card says only permit breaks, but metaDeposit and metaWithdraw also verify an ECDSA signature
    from the depositor or owner, so the what, the title, the justification and the action should name them too (severity
    can stay INFORMATIONAL). (the card was edited after this answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Static Aave v3 USDT aToken (proxy of 0x54572dd3, unverified): no stored signer key; its ECDSA recoveries
    check the holder named in the call, for permit, metaDeposit and metaWithdraw, with no ERC-1271 path, and direct
    approve, deposit and redeem remain. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL PQ-19.
    The refuter''s objections are corrected: the card now covers the gasless meta deposit and withdrawal (both revert
    INVALID_SIGNER for a wrong signer) and the action names the direct calls. Total supply 0. Stays a candidate
    (bytecode only).'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and metaDeposit/metaWithdraw revert on a non-owner signature, no 1271 selector, and direct approve and redeem exist, per node checks"
  claims: "5fd8d82e34a8918768094d1af70f681ec3db68cdf6945dda9d9ffbe55a5201a9"
related: []
---

## What happens

This static Aave v3 USDT vault token takes ECDSA-signed permits and gasless deposits and withdrawals, and it has no holders at the block. A holder whose account takes real code can no longer sign them; direct approve, deposit and redeem keep working, and an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0x54572dd38e3a23d980fb18cea255440107d73392#code) with a signature that is not the owner's reverts with INVALID_SIGNER; the code has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified ERC-4626 static aToken (name Static Aave v3 USDT, asset USDT) behind an EIP-1967 proxy. The implementation makes one call to the ecrecover precompile (PUSH1 1 GAS STATICCALL). permit(owner,spender,value,deadline,v,r,s) recovers the signer and reverts INVALID_SIGNER when it differs from owner, as a call with a random signature shows. No ERC-1271 selector is in the code. approve(spender,amount) does the same act by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old claim of a stored signer key with no setter: the only recovery is checked against the permit's owner argument (call permit-owner); no stored signer was found.
- Ruled out: an ERC-1271 path for holders with code: selector 0x1626ba7e is absent from the implementation.
- Ruled out: a gas fixed for the recovery: the precompile call forwards all remaining gas (GAS opcode before STATICCALL).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
