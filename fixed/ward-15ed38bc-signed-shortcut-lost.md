---
id: ward-15ed38bc-signed-shortcut-lost
format: 2
title: Ward token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  name: Ward
  code: bytecode
  code_url: https://etherscan.io/address/0x15ed38bc7a02e2d4e918bca2a90d965cb967a080#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1928d2a61cea0b03c702bbf5aa5fc21dd92cef68'
value:
  usd: 15
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  fn: name()(string)
  is: Ward
  says: the token's name on chain
  for:
  - name
- id: supply
  call: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the supply is 10,000 tokens
  for:
  - notes
- id: owner
  call: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  fn: owner()(address)
  is: '0x1928d2a61cea0b03c702bbf5aa5fc21dd92cef68'
  says: the token's owner
  for:
  - notes
- id: owner-bal
  call: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1928d2a61cea0b03c702bbf5aa5fc21dd92cef68'
  is: '9339525659902328126591'
  says: the owner holds about 9,339 of the 10,000 tokens
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  is: '8056380277012680'
  says: the token holds 0.0081 ETH
  for:
  - notes
- id: no-1271
  bytecode: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  has: 1626ba7e
  absent: true
  says: no final ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: no-1271-oz
  bytecode: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  has: 0b135d3f
  absent: true
  says: no OpenZeppelin 5.6 isValidSignatureNow helper selector in the code
  for:
  - what
- id: permit-fn
  selector: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: permit-hash
  bytecode: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - what
- id: ec-allgas
  bytecode: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  has: 60805f60015afa
  says: the recovery calls the precompile at address 1 with all gas
  for:
  - notes
- id: permit-ok
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000015ed38bc7a02e2d4e918bca2a90d965cb967a080000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e4d505accf000000000000000000000000b2acee5ca94d73880d86786f07f3bbf7f95e67c100000000000000000000000000000000000000000000000000000000beef00d1000000000000000000000000000000000000000000000000000000000000007bffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf78e1f3722507e15545b701799ee731b4120eac5f35489b8ef9ed8375b941ee4680a6a07f50b4d5a62ec941ba322ed4317fd3456135f3064954bb5ca587e83fe0000000000000000000000000000000000000000000000000000000000000000000000000000000015ed38bc7a02e2d4e918bca2a90d965cb967a08000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000b2acee5ca94d73880d86786f07f3bbf7f95e67c100000000000000000000000000000000000000000000000000000000beef00d100000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d57000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007b'
  says: a permit signed by a fresh key without code, sent by another address, sets the allowance to 123
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x15ed38bc7a02e2d4e918bca2a90d965cb967a080'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000beef00d1000000000000000000000000000000000000000000000000000000000000007bffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf78e1f3722507e15545b701799ee731b4120eac5f35489b8ef9ed8375b941ee4680a6a07f50b4d5a62ec941ba322ed4317fd3456135f3064954bb5ca587e83fe'
  reverts_with: '0xddafbaef'
  says: the same signature naming another owner reverts with InvalidPermit
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba42000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000015ed38bc7a02e2d4e918bca2a90d965cb967a08000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044095ea7b300000000000000000000000000000000000000000000000000000000beef00d1000000000000000000000000000000000000000000000000000000000000007b0000000000000000000000000000000000000000000000000000000000000000000000000000000015ed38bc7a02e2d4e918bca2a90d965cb967a08000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000beef00d100000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d570000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007b'
  says: a direct approve followed by reading the allowance returns 123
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
- who: r-15ed38bc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ward (WARD), an unverified token whose permit recovers the holder''s ECDSA signature (all gas
    to the precompile, the only recovery in the code) and reverts unless it equals the owner named in the call;
    no ERC-1271 selector, and a direct approve sets the allowance. Re-rated LOW to INFORMATIONAL (PQ-19): only a
    holder whose account takes real code loses permit, and keeps approve. Bytecode evidence, so the card stays a
    candidate; whose the 0.0081 ETH it holds is not established. Author and refuter agree; no correction by the
    reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed probes show permit sets the allowance only when the signature recovers to the named owner (else 0xddafbaef), no 1271 selector is in the code, and direct approve sets it unsigned"
  claims: "ba7fd9633f34c08c5405ab2383bc5c193253c34c85ad3c1799261dd8a4ff3259"
related: []
---

## What happens

The Ward token accepts permit, where a holder's signature approves a spender, and does not ask the holder's account. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and a direct approve still works.

## Evidence

- The [token](https://etherscan.io/address/0x15ed38bc7a02e2d4e918bca2a90d965cb967a080#code) recovers each permit signature and reverts unless it matches the owner named in the call; the code has no ERC-1271 check.
- An executed approve on the [token](https://etherscan.io/address/0x15ed38bc7a02e2d4e918bca2a90d965cb967a080#code) sets the allowance without any signature.

## Reviewer notes

### Mechanism

Unverified code laid out like a Solady ERC20 with permit and Ownable, plus functions that name the Uniswap v4 pool manager (poolManager() returns 0x000000000004444c5dc75cb358380d2e3de08a90). permit builds the EIP-712 digest from the Permit type hash and the domain separator and calls the ecrecover precompile with all gas (GAS before STATICCALL to address 1, the code's only STATICCALL of that shape); it reverts with InvalidPermit (0xddafbaef) unless the recovered address is the owner argument, then sets the allowance. Under EIP-8151 an owner whose account has real code recovers to nothing, so permit reverts for it; approve acts for msg.sender and needs no signature. Executed probes at the block: a fresh-key permit sent by another address sets the allowance to 123, the same signature naming another owner reverts with InvalidPermit, and a direct approve reads back 123. Supply is 10,000 WARD; the owner, an account without code, holds about 9,339; the token holds about 5.49 of itself and 0.0081 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the code holds neither the final (1626ba7e), the legacy (20c13b0b) nor the OpenZeppelin 5.6 (0b135d3f) isValidSignature selector.
- Ruled out: direct-path: approve is a direct path for the same act; it was executed.
- Ruled out: gas / breaks-by-itself: the only recovery forwards all gas (GAS then STATICCALL to address 1), so no fixed gas amount; the family lists no replays.
- Ruled out: path-closed: permit verifies at the block for a key without code.
- Ruled out: rechecked-later: a permit signature acts at once when submitted; no other party holds one that is checked later.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
