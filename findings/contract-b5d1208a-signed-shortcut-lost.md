---
id: contract-b5d1208a-signed-shortcut-lost
format: 2
title: Option token permits stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval by moving to real code; a direct approve still works and
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5d1208a331bb35bc36eea0b237e5d730b150bfc'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5d1208a331bb35bc36eea0b237e5d730b150bfc#code
  proxy_of: '0x009e27c364ec2c5b45a1d209071cadad3b8b0d9a'
  copies: 623
  family: f9ec90aaf9c0bc310c2eead45a7310fd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x009e27c364ec2c5b45a1d209071cadad3b8b0d9a'
  has: 90855afa1580156113a6573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b0381
  says: the code recovers a signature with the ecrecover precompile, forwarding all gas, then rejects a zero address
  for:
  - evidence-1
  - justification
  - what
- id: permit-msg
  bytecode: '0x009e27c364ec2c5b45a1d209071cadad3b8b0d9a'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: permit holds the standard invalid-signature rejection for a recovered address that is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-fn
  selector: '0x009e27c364ec2c5b45a1d209071cadad3b8b0d9a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has the permit function (the implementation this clone runs)
  for:
  - action
  - what
- id: approve-fn
  selector: '0x009e27c364ec2c5b45a1d209071cadad3b8b0d9a'
  fn: approve(address,uint256)
  says: the token has a direct approve (the implementation this clone runs)
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x009e27c364ec2c5b45a1d209071cadad3b8b0d9a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0xb5d1208a331bb35bc36eea0b237e5d730b150bfc'
  fn: symbol()(string)
  is: oWBTC/USDC/WBTC-04DEC26-83000C
  says: the token is a WBTC call option series
  for:
  - what
- id: expiry
  call: '0xb5d1208a331bb35bc36eea0b237e5d730b150bfc'
  fn: expiryTimestamp()(uint256)
  is: '1796371200'
  says: the option expires on 4 Dec 2026
  for:
  - what
- id: supply
  call: '0xb5d1208a331bb35bc36eea0b237e5d730b150bfc'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5d1208a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: dossier row said 16 txs in 90d while card says 0; the dossier use read says 0 calls, could
    not check further'
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Option token permits stop for holders whose accounts take real code. A signed shortcut (permit
    or signed relay) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice: it breaks only when a holder moves its own account to code), was LOW. Filed as candidate.
    Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks pass: permit recovers via ecrecover with the owner-compare string, approve is direct, no isValidSignature selector, supply 0; fits PQ-19 and INFORMATIONAL; no duplicate."
  claims: "13b35e7b9e22fa6ff464357198a883034538a05807ab4a4455009787efb1c46b"
related: []
---

## What happens

This option token (WBTC call, strike 83,000, expiry 4 Dec 2026) lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. At the block no tokens exist (supply 0).

## Evidence

- [Token code](https://etherscan.io/address/0x009e27c364ec2c5b45a1d209071cadad3b8b0d9a#code): permit recovers the signer with ECDSA and rejects a signature that is not the owner's; it has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code read from bytecode. This address is a minimal clone of 0x009e27c364ec2c5b45a1d209071cadad3b8b0d9a. The implementation's permit (selector d505accf) builds the digest, recovers it with the ecrecover precompile (staticcall to address 1 forwarding all gas, the standard ECDSA library), and the code holds the string 'ERC20Permit: invalid signature', the usual check that the recovered address equals owner. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit fails for it. approve (095ea7b3) sets the caller's allowance with no signature. Neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code. The owner-compare itself is inferred from that string, not read line by line.

### Checks

- Header facts: this address alone, at block 26,438,999; 623 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the staticcall forwards all gas.
- Ruled out: a rated issue: no party holds a signature this contract checks later; nothing breaks with nobody migrating.
- Ruled out: other assets: not read; the card says nothing about what it holds besides supply 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
