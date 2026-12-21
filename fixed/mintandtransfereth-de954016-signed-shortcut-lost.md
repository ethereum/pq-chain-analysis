---
id: mintandtransfereth-de954016-signed-shortcut-lost
format: 2
title: WBNB2 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  name: MintAndTransferETH
  code: verified
  code_url: https://etherscan.io/address/0xde95401613628d8fdcea9b7357b0b12dd7cef485#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1c43ee851156a6ebc643b6a6b13413dcd479fc96'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  file: MintAndTransferETH.sol
  line: 2472
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  file: MintAndTransferETH.sol
  line: 2489
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  file: MintAndTransferETH.sol
  line: 435
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  file: MintAndTransferETH.sol
  line: 2490
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: entry-permit
  selector: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  file: MintAndTransferETH.sol
  lines:
  - 2472
  - 2495
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: supply
  call: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  fn: totalSupply()(uint256)
  is: 2005451018088000000000000000000002000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xde95401613628d8fdcea9b7357b0b12dd7cef485'
  fn: symbol()(string)
  is: WBNB2
  says: the token's symbol is WBNB2
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms live ECDSA-only permit and direct approve; pinned checks confirm WBNB2 supply and no ERC-1271 support, matching PQ-19, with no duplicate."
  claims: "c3fdceee1bf6ce3ebeaf654bbcd6d67bf2150cb72510b70d97c19a874dfec296"
related: []
---

## What happens

The WBNB2 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xde95401613628d8fdcea9b7357b0b12dd7cef485#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xde95401613628d8fdcea9b7357b0b12dd7cef485#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (MintAndTransferETH.sol, line 2472) builds its digest and recovers the signer on line 2489; the recovered address must equal the holder (line 2490) before the allowance is set. approve (MintAndTransferETH.sol, line 435) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 2,005,451,018,088,000,000,000,000,000,000,002,000,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
