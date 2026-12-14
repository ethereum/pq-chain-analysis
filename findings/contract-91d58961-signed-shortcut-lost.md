---
id: contract-91d58961-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  code: bytecode
  code_url: https://etherscan.io/address/0x91d58961fb1895f3b40f253775bb6bacc6d35e9c#code
  copies: 3
  family: 45ba6ececa25ff96be498f67c370963c
  upgradeable: 'no'
  admin: '0x39db9852a6ffe28b3eb8c0d0146544defd366b84'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly from an account with real code; permit keeps working for keys and EIP-7702 delegations.
evidence_level: bytecode
checks:
- id: code
  code: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  is: contract
  bytes: 7951
  says: the address holds the 7,951-byte runtime code read here
  for:
  - what
- id: sel-permit
  selector: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the dispatcher has EIP-2612 permit
  for:
  - what
- id: sel-approve
  selector: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  fn: approve(address,uint256)
  says: the dispatcher has approve
  for:
  - action
- id: typehash
  bytecode: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit typehash
  for:
  - what
- id: permit-body
  bytecode: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  has: 5b83833461028a5760e036600319011261028a576103e66114ab565b6103ee6114c6565b604435606435936084359360ff85168095036105e4574286106105a15761041361155c565b9460018060a01b038092169586895260209560058752848a209889549960018b01905585519085898301937f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c985528b89850152169a8b606084015288608084015260a083015260c082015260c0815260e081019181831067ffffffffffffffff84111761058e5792828995926101228e966080968b52825190209161010081019461190160f01b86526101028201520152604281526104d1816113f2565b5190209086519182528482015260a4358682015260c435606082015282805260015afa1561058457865116968715158061057b575b156105495786977f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b9259596975283528087208688528352818188205551908152a380f3
  says: 'the permit body from its entry to the Approval log: one SLOAD/SSTORE (the nonce), no pause flag or owner
    setting read'
  for:
  - what
- id: ecrecover
  bytecode: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  has: 60015afa1561058457865116968715158061057b575b1561054957
  says: permit calls precompile 0x01 with all gas and requires a nonzero recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-cmp
  bytecode: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  has: 5b5084881461050656
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
- id: invalid-signer
  bytecode: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: a failed comparison reverts with INVALID_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-2
  - what
- id: no1271-shifted
  bytecode: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  has: 0b135d3f
  absent: true
  says: nor its one-bit-shifted form
  for:
  - evidence-2
  - what
- id: approve-body
  bytecode: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  has: 33825287528181209460018060a01b03169485825287522055
  says: approve stores the allowance keyed by msg.sender and spender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  fn: totalSupply()(uint256)
  is: '666666666666000000000000000000'
  says: the token has a supply at the block
  for:
  - what
- id: name
  call: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  fn: name()(string)
  is: The Txn Blockchain Massacre
  says: the token's on-chain name
  for:
  - what
- id: owner
  call: '0x91d58961fb1895f3b40f253775bb6bacc6d35e9c'
  fn: owner()(address)
  is: '0x39db9852a6ffe28b3eb8c0d0146544defd366b84'
  says: the owner at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-91d58961, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token holders whose accounts take real
    code lose permit approvals. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-body, ecrecover, owner-cmp and invalid-signer bytes show an unguarded ecrecover-to-owner permit; approve-body keys the allowance by msg.sender; no 1271 selector; all checks ok"
  claims: "f9b966504c94a54d1a796e3bde4783d0a95e2109833bb5bc9b4097699a51d6d2"
related: []
---

## What happens

The Txn Blockchain Massacre token's permit sets an allowance when the holder's ECDSA signature recovers to the holder; it is live, with no pause or phase on it. A holder whose account takes real code loses permit under EIP-8151; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- The [runtime code](https://etherscan.io/address/0x91d58961fb1895f3b40f253775bb6bacc6d35e9c#code) recovers the permit signature through the precompile and reverts INVALID_SIGNER unless it is the owner.
- The [runtime code](https://etherscan.io/address/0x91d58961fb1895f3b40f253775bb6bacc6d35e9c#code) has no ERC-1271 call, and approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (selector 0xd505accf, entry 0x03cb) checks v fits a byte, reverts PERMIT_DEADLINE_EXPIRED after the deadline, reads and increments nonces[owner] (mapping at slot 5, offset 0x426), hashes the EIP-2612 Permit typehash with the domain separator, calls precompile 0x01 with all gas (0x4f1), and requires a nonzero result equal to the owner argument (0x57b), else INVALID_SIGNER. It then writes allowance[owner][spender] and logs Approval. No pause, phase or cap sits on this path. approve (0x095ea7b3, entry 0x12a3) writes allowance[msg.sender][spender] and logs Approval, the same act by a direct call. At the block the token has a nonzero supply and owner() is 0x39db9852a6ffe28b3eb8c0d0146544defd366b84, which has no role on permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x0b135d3f is in the runtime code; the only EXTCODESIZE (0x1a51) guards a call to a stored router address, not the permit path.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x4f1), so nothing breaks at activation.
- Ruled out: a guard on permit: from its entry to the Approval log the path reads only calldata, the clock and nonces; no flag or owner setting gates it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
