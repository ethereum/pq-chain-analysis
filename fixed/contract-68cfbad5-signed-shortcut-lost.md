---
id: contract-68cfbad5-signed-shortcut-lost
format: 2
title: Zora USDC holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  code: bytecode
  code_url: https://etherscan.io/address/0x68cfbad56d6db48e93eda71898659bd2b861ff19#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 85672
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell zUSDC holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  fn: name()(string)
  is: Zora USDC
  says: the token's name is Zora USDC
  for:
  - what
- id: usdc-addr
  call: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  fn: usdcAddress()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the token wraps USDC
  for:
  - what
- id: supply
  call: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  fn: totalSupply()(uint256)
  is: '85693804048'
  says: zUSDC has a supply held by its holders
  for:
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  is: '85693804148'
  says: the contract holds USDC matching the zUSDC supply
  for:
  - whose
- id: redeem-fn
  selector: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  fn: redeem(address,uint256)
  says: holders redeem zUSDC for the USDC it holds
  for:
  - whose
- id: permit-fn
  selector: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-body
  bytecode: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  has: 5b610f4b87878787878787610855565b610f56878787610fe7565b5050505050505050
  says: permit runs the signature check at 0x0855, then sets the allowance at 0x0fe7 for owner, spender and value
  for:
  - evidence-1
  - what
- id: approve-body
  bytecode: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  has: 5b6000610447338484610fe756
  says: approve sets the allowance at 0x0fe7 with the caller as owner, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecr
  bytecode: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  has: 600060018286868660405160008152602001604052604051610a4a94939291906121e0565b6020604051602081039080840390855afa
  says: the check calls precompile 1 (ecrecover) with the digest and v, r, s, forwarding all gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614158015610ae057508073ffffffffffffffffffffffffffffffffffffffff168973ffffffffffffffffffffffffffffffffffffffff16145b610b1f57
  says: the recovered address must be non-zero and equal to the owner argument, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x68cfbad56d6db48e93eda71898659bd2b861ff19'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-68cfbad5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Zora USDC (zUSDC): permit is ECDSA-only against the holder, while approve does the
    same act directly. PQ-19, INFORMATIONAL from LOW. Holds about 85,694 USDC against an equal supply (users'').
    Refuter agrees. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover with the holder, no ERC-1271 selector; approve is direct; holds USDC equal to supply"
  claims: "17f2b0e23a0c6e71bd4e5b4a087dbfeab541f664cc730cf59bf836ae1330bebd"
related: []
---

## What happens

Zora USDC wraps USDC and lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x68cfbad56d6db48e93eda71898659bd2b861ff19#code) recovers the signer with ecrecover and reverts unless it equals the holder; the code holds no ERC-1271 check.
- [approve](https://etherscan.io/address/0x68cfbad56d6db48e93eda71898659bd2b861ff19#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. permit (selector d505accf) jumps to an internal check at 0x0855 with all seven arguments, then to the allowance setter at 0x0fe7 with (owner, spender, value). The check requires the deadline to be zero or not passed, a non-zero spender and a non-zero value, increments permitNonces[owner], builds the EIP-712 digest from the stored domain separator and the permit typehash, and calls precompile 1 with all remaining gas. It then requires the recovered address to be non-zero and equal to the owner argument, else it reverts with 'DropToken: Signature invalid'. approve (095ea7b3) calls the same setter at 0x0fe7 with CALLER as owner, which stores the allowance and emits Approval. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegated account still recovers. The contract holds the USDC that backs its zUSDC supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code, and the check compares the recovered address with the owner only.
- Ruled out: a gas amount fixed in the code: the call to precompile 1 forwards GAS, all remaining gas.
- Ruled out: a second signed function: the public _permit (2997f119) runs the same check at 0x0855 and only increments the nonce; it sets no allowance. The code has one call to precompile 1.
- Ruled out: an unused address: totalSupply is 85,693,804,048 base units and the address holds 85,693,804,148 USDC base units at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
