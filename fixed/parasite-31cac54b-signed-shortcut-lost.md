---
id: parasite-31cac54b-signed-shortcut-lost
format: 2
title: PARASITE holders whose accounts take real code lose permit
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
  address: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  name: PARASITE
  code: verified
  code_url: https://etherscan.io/address/0x31cac54bafd2a1e567a81c0a118dac3a771684fa#code
  copies: 1
  upgradeable: 'no'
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
  bytecode: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  file: ../../lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  file: ../../lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  file: ../../lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  file: ../../lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: entry-permit
  selector: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  file: ../../lib/v4-core/lib/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 160
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: supply
  call: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x31cac54bafd2a1e567a81c0a118dac3a771684fa'
  fn: symbol()(string)
  is: PARASITE
  says: the token's symbol is PARASITE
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
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: solmate ERC20.sol:130-154 permit needs ecrecover == owner, with no ERC-1271 selector in the code; approve (line 68) is the direct twin; no guard, pause or other signed function."
  claims: "4916fd91687a06ebf7639208aa2e2ddc0d31f0a3b6724ebe1abbceb39672394f"
related: []
---

## What happens

The PARASITE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x31cac54bafd2a1e567a81c0a118dac3a771684fa#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x31cac54bafd2a1e567a81c0a118dac3a771684fa#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (../../lib/v4-core/lib/solmate/src/tokens/ERC20.sol, line 116) builds its digest and recovers the signer on line 130; the recovered address must equal the holder (line 154) before the allowance is set. approve (../../lib/v4-core/lib/solmate/src/tokens/ERC20.sol, line 68) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 100,000,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
