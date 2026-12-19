---
id: contract-f3743a50-signed-shortcut-lost
format: 2
title: ZKW-LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3743a501d5343de60c4b085f9ea10d8430fc5c5'
  code: bytecode
  code_url: https://etherscan.io/address/0xf3743a501d5343de60c4b085f9ea10d8430fc5c5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 37
  whose: operator
  basis: held
activity:
  txs_90d: 58
impact: liveness
action: Approve spenders with a direct approve call, not permit, once the account that holds the LP tokens takes
  real code.
evidence_level: onchain
checks:
- id: permit-ok
  call: '0xf3743a501d5343de60c4b085f9ea10d8430fc5c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x04c4e07d59b6f577bbc5a2f067f05170021a09a7'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x59cd6acb6e8ebdbfb8f9ba19424e042a4798e3a5814a372be2caf2e5644c4a5f'
  - '0x621ee85d2ad481d6b121bdbad2c238924822f14e44d088d535ad041d9a851c89'
  is: ''
  says: permit accepts an ECDSA signature made by the key of a plain account named as the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xf3743a501d5343de60c4b085f9ea10d8430fc5c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x59cd6acb6e8ebdbfb8f9ba19424e042a4798e3a5814a372be2caf2e5644c4a5f'
  - '0x621ee85d2ad481d6b121bdbad2c238924822f14e44d088d535ad041d9a851c89'
  reverts_with: 'ZKW: INVALID_SIGNATURE'
  says: the same signature is refused when another address is named as the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xf3743a501d5343de60c4b085f9ea10d8430fc5c5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x04c4e07d59b6f577bbc5a2f067f05170021a09a7'
  is: 'true'
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf3743a501d5343de60c4b085f9ea10d8430fc5c5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xf3743a501d5343de60c4b085f9ea10d8430fc5c5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: symbol
  call: '0xf3743a501d5343de60c4b085f9ea10d8430fc5c5'
  fn: symbol()(string)
  is: ZKW-LP
  says: the token's symbol is ZKW-LP
  for:
  - what
- id: supply
  call: '0xf3743a501d5343de60c4b085f9ea10d8430fc5c5'
  fn: totalSupply()(uint256)
  is: 433012701892
  says: the token has a supply at this address
  for:
  - evidence-3
  - what
  - whose
- id: holder-bal
  call: '0xf3743a501d5343de60c4b085f9ea10d8430fc5c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x41633bce5074349e7c40fb39a3b067928889f328'
  is: 433012700892
  says: one account holds all but 1,000 units of the supply
  for:
  - action
  - evidence-3
  - what
  - whose
- id: burned
  call: '0xf3743a501d5343de60c4b085f9ea10d8430fc5c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the other 1,000 units sit at the zero address
  for:
  - evidence-3
  - what
  - whose
- id: holder-code
  code: '0x41633bce5074349e7c40fb39a3b067928889f328'
  is: delegation
  target: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  says: the holder's account runs an EIP-7702 delegation, not real code
  for:
  - action
  - what
- id: feeto
  call: '0x15879074bd6c89a8a5d88a7be08fefb174a54511'
  fn: feeTo()(address)
  is: '0x41633bce5074349e7c40fb39a3b067928889f328'
  says: the pair's factory sends its fees to the same account
  for:
  - whose
- id: setter
  call: '0x15879074bd6c89a8a5d88a7be08fefb174a54511'
  fn: feeToSetter()(address)
  is: '0x41633bce5074349e7c40fb39a3b067928889f328'
  says: the same account is the factory's fee setter
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3743a50, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZKW-LP token (unverified code): permit recovers with ECDSA, no ERC-1271 path; approve does the
    same act by a direct call, so PQ-19, re-rated from the old LOW to INFORMATIONAL. The LP supply less 1,000 is
    held by the factory''s fee recipient, an EIP-7702 delegation that keeps recovering. The refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts an ECDSA signature for a plain owner and refuses another owner (permit-ok, permit-bad); no 1271 selectors; direct approve works (approve-ok)"
  claims: "eb6104c78c163f2b9235fef52ace3f0d32c4ee7d47cb13c22436546ad84eae77"
related: []
---

## What happens

This pair's LP token lets a holder approve with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. One account holds all LP tokens but the 1,000 burned, and it is an EIP-7702 delegation today.

## Evidence

- [permit](https://etherscan.io/address/0xf3743a501d5343de60c4b085f9ea10d8430fc5c5#code) takes an ECDSA signature from the owner's key and refuses it for another owner; no ERC-1271 selector is in the code.
- [approve](https://etherscan.io/address/0xf3743a501d5343de60c4b085f9ea10d8430fc5c5#code) sets the caller's own allowance with no signature; a call from a plain account succeeds.
- [The LP holder](https://etherscan.io/address/0x41633bCe5074349e7c40Fb39a3B067928889F328) holds 433,012,700,892 of 433,012,701,892 units; the other 1,000 sit at the zero address.

## Reviewer notes

### Mechanism

The pair is a Uniswap-V2-style pair with unverified code. permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest from the stored domain separator, recovers the signer with the ecrecover precompile (called with all gas, so no fixed-gas fault) and requires it to equal the named owner. A signature from a plain account's key is accepted by an eth_call at the block and the same signature naming another owner reverts with INVALID_SIGNATURE. approve(spender, value) sets allowance[msg.sender][spender] with no signature. Neither ERC-1271 selector is in the code, so an owner with real code is never asked. Under EIP-8151 the recovery returns nothing for an account with real code, so its permit reverts; an EIP-7702 delegation still recovers. The sole LP holder besides the burned minimum is the factory's fee recipient and setter, whose account is an EIP-7702 delegation at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas for ecrecover: the call forwards all gas (the scanner finds one recovery, in permit), so it is not a fixed-gas fault.
- Ruled out: ERC-1271 path for owners with real code: neither selector 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: an ETH exit that could fail on a 2,300-gas send: the pair pays out WETH and USDT tokens, not ETH, and holds no ETH.
- Ruled out: a copy or proxy: the dossier lists no copies and no dependents; the code is the pair's own (9,666 bytes), not a clone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
