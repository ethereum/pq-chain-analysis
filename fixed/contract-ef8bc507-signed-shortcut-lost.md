---
id: contract-ef8bc507-signed-shortcut-lost
format: 2
title: Pair share permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve stays open, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef8bc50732bac23da778480807e96917aef703cf'
  code: bytecode
  code_url: https://etherscan.io/address/0xef8bc50732bac23da778480807e96917aef703cf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Use approve instead of permit for any share-holding account before it moves to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xef8bc50732bac23da778480807e96917aef703cf'
  is: contract
  bytes: 12057
  says: the address holds the 12,057-byte runtime code read here
  for:
  - what
- id: permit-sel
  selector: '0xef8bc50732bac23da778480807e96917aef703cf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code exposes permit
  for:
  - what
- id: pair-swap
  selector: '0xef8bc50732bac23da778480807e96917aef703cf'
  fn: swap(uint256,uint256,address,bytes)
  says: the code exposes a pair's swap function
  for:
  - what
- id: pair-reserves
  selector: '0xef8bc50732bac23da778480807e96917aef703cf'
  fn: getReserves()
  says: the code exposes a pair's getReserves function
  for:
  - what
- id: permit-dispatch
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 63d505accf1461061d57
  says: the dispatcher sends selector 0xd505accf (permit) to 0x061d
  for:
  - what
- id: permit-entry
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 60c00135611eaf56
  says: the permit stub loads its last argument and jumps straight to the body at 0x1eaf
  for:
  - what
- id: deadline
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 5b42841015611f1e57
  says: the permit body starts by requiring deadline >= block.timestamp
  for:
  - evidence-1
  - what
- id: nonce
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: '60046020908152604080832080546001808201909255'
  says: permit reads and increments the owner's nonce in mapping slot 4
  for:
  - what
- id: typehash
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - evidence-1
- id: recover
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 5afa15801561207f573d6000803e3d6000fd5b50506040517fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0015191505073ffffffffffffffffffffffffffffffffffffffff8116158015906120fa57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b61216557
  says: permit calls ecrecover with all gas and requires a non-zero result equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 5b61217089898961294756
  says: after the signature check, permit calls the internal approve at 0x2947 with owner, spender and value
  for:
  - action
  - evidence-1
  - justification
- id: approve-direct
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 5b6000610edf33848461294756
  says: approve calls the same internal approve with the caller as owner and no other check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance-store
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff808416600081815260026020908152604080832094871680845294825291829020859055
  says: the internal approve writes allowance[owner][spender] in mapping slot 2
  for:
  - evidence-1
  - evidence-2
- id: no-1271
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-shifted
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 0b135d3f
  absent: true
  says: nor the one-bit-shifted form some compilers emit
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-2
  - what
- id: fee-gate
  bytecode: '0xef8bc50732bac23da778480807e96917aef703cf'
  has: 5b60075473ffffffffffffffffffffffffffffffffffffffff16331461121257
  says: setFee requires the caller to equal the address in slot 7
  for:
  - whose
- id: fee-setter
  storage: '0xef8bc50732bac23da778480807e96917aef703cf'
  slot: 7
  is: '0x00000000000000000000000023dfdaf227ee54d9596263775785bbbe9ea0917d'
  says: the account that sets the fee is 0x23df…917d
  for:
  - whose
- id: lp-supply
  call: '0xef8bc50732bac23da778480807e96917aef703cf'
  fn: totalSupply()(uint256)
  is: '1873173560'
  says: the pair's share supply at the block
  for:
  - whose
- id: lp-holder
  call: '0xef8bc50732bac23da778480807e96917aef703cf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: '1873172560'
  says: the fee-setting account holds all of the pair's shares but 1,000
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ef8bc507, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Pair share permit stops working for holders
    whose accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show permit (deadline, nonce, ecrecover == owner, then internal approve 0x2947) and approve calling the same internal approve with CALLER; no ERC-1271 selector in the code"
  claims: "1bde3a1b4bf8c8eced74f785d9f17fb341b510cce05e433bc3de93c8c49552f8"
related: []
---

## What happens

This trading pair's share token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. Permit checks only a deadline and a nonce, so it is open at the block. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xef8bc50732bac23da778480807e96917aef703cf#code) checks the deadline, recovers the signer with ecrecover, requires the named owner, then sets the allowance.
- [approve](https://etherscan.io/address/0xef8bc50732bac23da778480807e96917aef703cf#code) sets the same allowance for the caller with no signature; the code has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (selector 0xd505accf, dispatcher at 0x004d) decodes its seven arguments and jumps to 0x1eaf. There it requires deadline >= block.timestamp (0x1eaf), increments nonces[owner] in mapping slot 4 (0x1f3f), hashes the Permit typehash with the domain separator in slot 3, calls the ecrecover precompile (STATICCALL at 0x206e) and requires the result to be non-zero and equal to the owner argument (0x20ab-0x20fe), then calls the internal approve at 0x2947, which writes allowance[owner][spender] in mapping slot 2 and logs Approval. approve(address,uint256) (0x0ed2) calls the same internal approve with CALLER as owner and no other check. No flag, pause or phase is read between the permit entry and the allowance write. setFee (0x118c) requires the caller to equal the address in slot 7.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e, its one-bit-shifted form 0x0b135d3f, nor legacy 0x20c13b0b is in the code.
- Ruled out: a second recovery: the only STATICCALL not preceded by an EXTCODESIZE check is the one at 0x206e in permit; the others call token contracts.
- Ruled out: a guard that could close permit: the path reads only the deadline argument, the nonce counter and the domain separator.
- Ruled out: a fixed gas amount: the recovery forwards GAS (0x206d), so no constant is given to the precompile.
- Ruled out: an implementation used through proxies: the dossier lists no proxy or copy pointing here; this address is the pair users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
