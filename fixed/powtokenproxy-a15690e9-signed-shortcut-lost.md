---
id: powtokenproxy-a15690e9-signed-shortcut-lost
format: 2
title: pETH18C token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa15690e9205de386ce849889831c1668c300c1ad'
  name: POWTokenProxy
  label: 'deployed by Mars Poolin: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0xa15690e9205de386ce849889831c1668c300c1ad#code
  proxy_of: '0xddf23427abe061cd10408661bd3a7d051efe7fed'
  copies: 3
  family: 58154a4c5e9e4053c0911f487833bbee
  upgradeable: 'yes'
  admin: '0x5600bd9f06c26ba02913ff5126bd21d154943b1b'
value:
  usd: 33378
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Use approve instead of permit, or call approve first, before a holder moves its account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xa15690e9205de386ce849889831c1668c300c1ad'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x000000000000000000000000ddf23427abe061cd10408661bd3a7d051efe7fed'
  says: the proxy runs the code at 0xddf23427
  for:
  - proxy_of
  - upgradeable
  - what
- id: permit-sig
  call: '0xa15690e9205de386ce849889831c1668c300c1ad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: 'HashRateERC20: INVALID_SIGNATURE'
  says: permit refuses a signature that does not recover to the owner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xddf23427abe061cd10408661bd3a7d051efe7fed'
  has: 1626ba7e
  absent: true
  says: the token code has no ERC-1271 selector to ask a holder with code
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xddf23427abe061cd10408661bd3a7d051efe7fed'
  fn: approve(address,uint256)
  says: the token has approve, the direct path
  for:
  - action
  - justification
  - what
- id: tx-permit
  tx: '0x793b8a2b3f6f359f46e7e56cbc3c38098d1136bc9134986d78c89df64e4a5ad0'
  to: '0xf3da734c6040665eac90f1466d23301d6d0b7cb7'
  ok: true
  says: a real transaction in which the token emitted Approval then Transfer, its permit path in use
  for:
  - evidence-2
- id: admin
  storage: '0xa15690e9205de386ce849889831c1668c300c1ad'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x0000000000000000000000005600bd9f06c26ba02913ff5126bd21d154943b1b'
  says: the proxy admin slot (org.zeppelinos.proxy.admin) holds 0x5600bd9f, which can upgrade the proxy
  for:
  - admin
  - upgradeable
- id: name-src
  source: '0xa15690e9205de386ce849889831c1668c300c1ad'
  file: POWTokenProxy.sol
  line: 315
  has: contract POWTokenProxy is AdminUpgradeabilityProxy
  says: the verified source of this address declares POWTokenProxy
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a15690e9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: "Poolin" is taken from the explorer''s deployer label, not the chain; the title should
    name the token as the chain does, e.g. "pETH18C (POW ETH-1.8W/M) holders whose accounts take real code lose
    permit" (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A hashrate token proxy (pETH18C, ''POW ETH-1.8W/M''; unverified implementation 0xddf23427, admin
    a live 2-of-3 Safe read from the admin slot): permit checks the holder''s ECDSA signature (a bad signature reverts
    INVALID_SIGNATURE), with no ERC-1271 selector, and approve is the direct path. A holder whose account takes
    real code loses only permit: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL, a candidate
    on bytecode evidence. The refuter objected that the title named the team from the explorer''s deployer label;
    the reader agreed and retitled it from the token''s own symbol, and added a source check for the contract name,
    which the tool reads as empty. Whether permit was used after November 2022 stays an open question.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNATURE on a bad ECDSA signature, no 1626ba7e in the implementation, and approve from a holder succeeds by direct call at the block"
  claims: "d2b518fc8ea77a8c27d6b149ec52e53185c780d157045cee019af972caaac769"
related: []
---

## What happens

This upgradeable token (POW ETH-1.8W/M) lets a holder approve a spender with a signed permit, which it checks with ECDSA and no other way. A holder whose account takes real code loses permit; approve by a direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xddf23427abe061cd10408661bd3a7d051efe7fed#code) rejects a bad signature with INVALID_SIGNATURE; the token code has no ERC-1271 call.
- [A permit used by a staking contract](https://etherscan.io/tx/0x793b8a2b3f6f359f46e7e56cbc3c38098d1136bc9134986d78c89df64e4a5ad0) approves and moves the holder's tokens in one call.

## Reviewer notes

### Mechanism

The address is a ZeppelinOS AdminUpgradeabilityProxy (verified); slot 0x7050c9e0... (org.zeppelinos.proxy.implementation) holds 0xddf23427abe061cd10408661bd3a7d051efe7fed, unverified code whose revert strings name HashRateERC20. permit (0xd505accf) checks the deadline (EXPIRED) and then that the ECDSA-recovered address equals the owner (INVALID_SIGNATURE); a call with a bad signature at the block reverts with that reason. nonces (0x7ecebe00) and DOMAIN_SEPARATOR are present. approve (0x095ea7b3) is the direct path. The token is not paused at the block. Proxy admin slot holds 0x5600bd9f06c26ba02913ff5126bd21d154943b1b; the implementation's owner() is 0xb72b6ad7...

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b occurs in the implementation's bytecode.
- Ruled out: breaks-by-itself: no replay in the dossier; the recovery is a plain ecrecover reached through permit, no gas constant found by the scanner (ec_gas_const null).
- Ruled out: path closed: paused() is false at the block; permit still runs (the EXPIRED and INVALID_SIGNATURE reverts are reached).

### Questions

- The dossier's lead shows the last recovery at block 15,959,472 (2022-11): has permit been used since? That needs a log read of Approval events alongside transfers, which this author cannot run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
