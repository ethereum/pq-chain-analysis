---
id: thusd-bb26a8d0-signed-shortcut-lost
format: 2
title: ThUSD holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb26a8d07f526f2d86697825f782a2d76d99b5ba'
  name: ThUSD
  code: bytecode
  code_url: https://etherscan.io/address/0xbb26a8d07f526f2d86697825f782a2d76d99b5ba#code
  proxy_of: '0x3157363a11ed768f14462f29b4d77642a6d1ff69'
  copies: 8
  family: 9d25e4fd33cf14860ca7198f6d88bbea
  upgradeable: 'yes'
  admin: '0xeeaecade6a7fbfdc46c3cd7fc659fe9772270c89'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xbb26a8d07f526f2d86697825f782a2d76d99b5ba'
  fn: name()(string)
  is: ThUSD
  says: the token's name on chain is ThUSD
  for:
  - name
- id: symbol
  call: '0xbb26a8d07f526f2d86697825f782a2d76d99b5ba'
  fn: symbol()(string)
  is: ThUSD
  says: the token's symbol is ThUSD
  for:
  - what
- id: supply
  call: '0xbb26a8d07f526f2d86697825f782a2d76d99b5ba'
  fn: totalSupply()(uint256)
  is: 11000000
  says: 'the token has a supply of 11,000,000 base units at this address: it is in use here'
  for:
  - what
- id: decimals
  call: '0xbb26a8d07f526f2d86697825f782a2d76d99b5ba'
  fn: decimals()(uint8)
  is: 6
  says: the token has 6 decimals, so the supply is 11 ThUSD
  for:
  - what
- id: permit-fn
  selector: '0x3157363a11ed768f14462f29b4d77642a6d1ff69'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3157363a11ed768f14462f29b4d77642a6d1ff69'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x3157363a11ed768f14462f29b4d77642a6d1ff69'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3157363a11ed768f14462f29b4d77642a6d1ff69'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ec-call
  bytecode: '0x3157363a11ed768f14462f29b4d77642a6d1ff69'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all the remaining gas
  for:
  - what
- id: permit-ok
  call: '0xbb26a8d07f526f2d86697825f782a2d76d99b5ba'
  data: '0xd505accf000000000000000000000000c52fc913d8c107d598f342bbb35393b99ddedb2c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b89569c8e08bbc91f0546655bfaa92d7fa1430a4e58ec57caa24535c4ed1a01d626b4925a7c5b7603b4596550f1501123225e22cc1020f9e1a05415496d670f76'
  is: ''
  says: a permit signed with ECDSA by the holder named (a throwaway key, 0xc52f…db2c) is accepted
  for:
  - evidence-1
  - what
- id: permit-wrong
  call: '0xbb26a8d07f526f2d86697825f782a2d76d99b5ba'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b89569c8e08bbc91f0546655bfaa92d7fa1430a4e58ec57caa24535c4ed1a01d626b4925a7c5b7603b4596550f1501123225e22cc1020f9e1a05415496d670f76'
  reverts_with: '0x4b800e46000000000000000000000000d36f703be229e253c9c767b39f910593ad0a3ac40000000000000000000000000000000000000000000000000000000000000001'
  says: 'the same signature naming another holder reverts with ERC2612InvalidSigner: the recovered address must
    equal the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xbb26a8d07f526f2d86697825f782a2d76d99b5ba'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x0000000000000000000000000000000000001234'
  is: true
  says: any address can set its own allowance by a direct approve call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-bb26a8d0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ThUSD, an initialized EIP-1967 proxy (11 ThUSD supply) running unverified 0x3157...ff69: OpenZeppelin-style
    permit recovers and compares with ecrecover (all gas), no ERC-1271 path, beside an unrestricted direct approve.
    Re-rated LOW to INFORMATIONAL, PQ-19; bytecode evidence, so a candidate. whose, project and label left empty.
    Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit eth_calls: own signature passes, another holder reverts ERC2612InvalidSigner; no 1271 selectors; approve direct; supply 11 ThUSD"
  claims: "0a2f08e733140fe2462d0bd27be95c6ddf8a52b17710a5641d13c97bb53a9208"
related: []
---

## What happens

The ThUSD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply at the block is 11 ThUSD.

## Evidence

- [permit](https://etherscan.io/address/0x3157363a11ed768f14462f29b4d77642a6d1ff69#code) accepts a holder's own signature and reverts naming the recovered address otherwise; the code has no ERC-1271 selector.
- [approve](https://etherscan.io/address/0x3157363a11ed768f14462f29b4d77642a6d1ff69#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code at 0x3157363a…ff69. That code has permit (0xd505accf) and approve, and calls the ecrecover precompile with all the gas (PUSH1 1, GAS, STATICCALL). A permit signed by a throwaway key for its own address passes in an eth_call at the block; the same signature with another holder named reverts with ERC2612InvalidSigner(recovered, holder), so the recovered address must equal the holder. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 the recovery returns nothing for an account with real code, and its permit reverts; a delegated account still recovers. approve, called directly from any address, returns true.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: an unused copy: totalSupply() at this address is 11,000,000 base units (6 decimals), so the token is initialised and minted here.
- Ruled out: another signed function: the scanner counts one precompile call in the code; mint is gated by the caller being the stored minter, not by a signature.
- Ruled out: something that breaks by itself: the family's only replay (0x88004c04…, on other code) succeeds under EIP-8151; the precompile call forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
