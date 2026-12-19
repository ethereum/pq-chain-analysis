---
id: contract-2ac60ea4-signed-shortcut-lost
format: 2
title: TEST holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  code: bytecode
  code_url: https://etherscan.io/address/0x2ac60ea42121f18dfe7d82885680e953ecd9f40f#code
  copies: 3
  family: 5cebd6756739ec09fdb934c88ecfee85
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: gas-all
  bytecode: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  has: 5afa
  says: the one static call in the code is made with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-valid
  call: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  data: '0xd505accf000000000000000000000000ad44884fd8dd830e7ba444b0e091060be67c350b000000000000000000000000269d6e80c56df51e3480767ffbd5b772a3ba9f5100000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b2ed8794bf61c158fca48448e5d92992b0ef6dac51e722c92eca956005ab6aaa924e79861c3753337e3e8f7d041f5e7b40ea3f6464b9c369f34fc8e9ce8ca3523'
  is: 0x
  says: a permit signed by its holder is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-owner
  call: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  data: '0xd505accf000000000000000000000000269d6e80c56df51e3480767ffbd5b772a3ba9f51000000000000000000000000269d6e80c56df51e3480767ffbd5b772a3ba9f5100000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b2ed8794bf61c158fca48448e5d92992b0ef6dac51e722c92eca956005ab6aaa924e79861c3753337e3e8f7d041f5e7b40ea3f6464b9c369f34fc8e9ce8ca3523'
  reverts_with: INVALID_SIGNER
  says: the same signature with another holder in the call is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  call: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  data: '0xd505accf000000000000000000000000ad44884fd8dd830e7ba444b0e091060be67c350b000000000000000000000000269d6e80c56df51e3480767ffbd5b772a3ba9f510000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000000000001b2ed8794bf61c158fca48448e5d92992b0ef6dac51e722c92eca956005ab6aaa924e79861c3753337e3e8f7d041f5e7b40ea3f6464b9c369f34fc8e9ce8ca3523'
  reverts_with: PERMIT_DEADLINE_EXPIRED
  says: a permit whose deadline has passed is refused
  for:
  - evidence-1
- id: approve-direct
  call: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x269d6e80c56df51e3480767ffbd5b772a3ba9f51'
  - 12345
  from: '0xad44884fd8dd830e7ba444b0e091060be67c350b'
  is: true
  says: approve from the holder sets the allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - evidence-3
- id: holder
  call: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x269d6e80c56df51e3480767ffbd5b772a3ba9f51'
  is: '4904575637113877560102068'
  says: a holder other than the zero address holds the token here
  for:
  - evidence-3
- id: zero-holder
  call: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address holds none of the supply
  for:
  - evidence-3
- id: symbol
  call: '0x2ac60ea42121f18dfe7d82885680e953ecd9f40f'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ac60ea4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified code, 3,035 bytes, not a proxy, holds nothing. Its permit is a real ERC-2612 path: the
    only external call in the code is GAS STATICCALL to 0x01 with the digest and v/r/s, and it reverts INVALID_SIGNER
    when the precompile returns nothing, which is what EIP-8151 does to a signer whose account has real code. The
    code has no ERC-1271 selector and no EXTCODESIZE path, and approve from the holder writes the same allowance
    slot the permit writes for its owner. A holder whose account takes real code loses the permit way and can still
    approve directly. PQ-19, INFORMATIONAL, liveness: a way of signing is lost, no right. Evidence level bytecode,
    so the card stays a candidate; the refuter re-ran all 19 checks at the block. The 2 other addresses that run
    this code are named in ruled_out.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 3,035-byte code makes one external call (GAS STATICCALL to ecrecover) and reverts INVALID_SIGNER unless the recovered holder matches; no ERC-1271 path, and approve writes the same allowance the permit writes."
  claims: "8bedf13e08cc2a443a99080c2e0720f48be7f15ee6000165c8e03373183ee8b2"
related: []
---

## What happens

The TEST token sets a holder's allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. An approve call from the account still sets the same allowance.

## Evidence

- [permit](https://etherscan.io/address/0x2ac60ea42121f18dfe7d82885680e953ecd9f40f#code) recovers the signer with ECDSA and reverts INVALID_SIGNER unless the recovered address is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2ac60ea42121f18dfe7d82885680e953ecd9f40f#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x2ac60ea42121f18dfe7d82885680e953ecd9f40f#code) has a supply and a holder other than the zero address at this block.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) refuses a deadline that has passed (PERMIT_DEADLINE_EXPIRED), bumps nonces[owner] (slot 5), and hashes the standard permit struct with PERMIT_TYPEHASH 0x6e71edae... and the fixed domain separator 0xf0228f... . The code's only static call goes to 0x01 with all remaining gas (GAS STATICCALL at 0x720); its answer is masked to an address and must equal the owner argument, else the call reverts INVALID_SIGNER. It then writes allowance[owner][spender] (slot 4) and logs Approval. approve (0x095ea7b3) writes the same slot for msg.sender and returns true. No other function recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a holder with real code: neither isValidSignature selector is in the code, and the one static call is the recovery.
- Ruled out: a fixed gas amount for the recovery: the call is made with GAS, all remaining gas, so the higher price after the change does not fail it (not the gas issue).
- Ruled out: another signed function: the dispatch table has 17 selectors and the code makes one static call, inside permit; the rest are getters, approve, transfer, transferFrom and burn.
- Ruled out: a retired or unused address: the token's supply and holders are read here, and the study's 90-day read counted calls to it.
- Ruled out: the other copies: 2 more addresses run this code (same deployer, no proxy runs it); this card is this address's own, with its supply and holders read here at the block.
- Ruled out: an owner or upgrade that changes the permit later: the code has no owner, admin or upgrade function and is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
