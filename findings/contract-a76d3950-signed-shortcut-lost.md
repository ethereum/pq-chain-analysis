---
id: contract-a76d3950-signed-shortcut-lost
format: 2
title: ARMY token holders whose accounts take real code lose gasless permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  code: bytecode
  code_url: https://etherscan.io/address/0xa76d395032570408b2acf5fe4f89c1c64244b413#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdeb8d696e047075bf3f1d2e6c8ed449b402f93cf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; an EIP-7702 delegation still signs
  permits.
evidence_level: bytecode
checks:
- id: name
  call: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  fn: name()(string)
  is: ARMY
  says: the token's name is ARMY
  for:
  - what
- id: sel-permit
  selector: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - evidence-2
  - what
- id: b-permit-typehash
  bytecode: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 Permit typehash, which permit hashes into the signed digest
  for:
  - evidence-1
- id: b-permit-recover
  bytecode: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  has: 60208060808960015afa90853d510361104b570190556303faf4f960a51b84176040526034602c20555f80516020614f8783398151915290602090a380f35b63ddafbaef88526004601cfd
  says: permit calls precompile 1 with all gas and reverts InvalidPermit unless the recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: b-permit-allowance
  bytecode: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  has: 6303faf4f960a51b8417
  says: permit keys the allowance it writes with seed 0x7f5e9f20 (0x03faf4f9 shifted), the same seed approve uses
  for:
  - evidence-2
  - what
- id: b-approve
  bytecode: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  has: 602052637f5e9f20600c52335f52806034600c2055
  says: approve stores the amount in the allowance table under msg.sender and the spender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector shifted one bit, as some compilers emit it
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - action
  - evidence-1
  - what
- id: permit-live
  call: '0xa76d395032570408b2acf5fe4f89c1c64244b413'
  data: '0xd505accf00000000000000000000000085b321cdcd302393cbaf34e4c2029dc908920d92000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c2de985217ba566c316d8f3d4150d0deffe504d400fd67dac651f8bf06a2e59825e73a865abe8a90a72b9e4b1ad66e82737086403f357ecbbcb010d4908a28384'
  is: 0x
  says: 'a permit signed by a fresh key (nonce 0, value 1, deadline 2100) succeeds at the block: the signed path
    is open'
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a76d3950, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): ARMY token holders whose accounts take
    real code lose gasless permit. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: b-permit-recover, b-approve and b-permit-allowance show permit's ecrecover and approve writing one allowance table; no ERC-1271 selector; permit-live call returns 0x at the block"
  claims: "b73badd46fdc2401053c94828cd993f57ca25fce41855adab0fcfdcc6c1f0e20"
related: []
---

## What happens

This ARMY token lets a holder approve a spender by calling approve or by an ECDSA-signed permit, which goes through at the block. It never asks ERC-1271, so a holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa76d395032570408b2acf5fe4f89c1c64244b413#code) recovers the signer with ecrecover and reverts unless it is the owner; the code holds no ERC-1271 selector.
- [approve](https://etherscan.io/address/0xa76d395032570408b2acf5fe4f89c1c64244b413#code) sets the caller's allowance with no signature, in the same allowance table permit writes.
- A permit signed by a fresh key [goes through](https://etherscan.io/address/0xa76d395032570408b2acf5fe4f89c1c64244b413#code) when called at the block: no pause or other setting stops the signed path.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. permit(owner,spender,value,deadline,v,r,s) (selector 0xd505accf, handler at 0x0ee3) reverts PermitExpired when the deadline has passed and refuses a Permit2 spender with a finite value; it reads the owner's nonce, builds the EIP-712 digest with the Permit typehash, and calls precompile 1 with all remaining gas (0x1016). If the returned address is not the owner it reverts InvalidPermit (0xddafbaef); otherwise it stores nonce+1, writes allowance[owner][spender] and logs Approval. approve(spender,amount) (0x095ea7b3, handler at 0x3297) writes the same allowance table for msg.sender with no signature. A permit signed by a fresh key succeeds when called at the block, so no stored setting stops the signed path then.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: neither 0x1626ba7e, its one-bit shift 0x0b135d3f, nor the legacy 0x20c13b0b appears in the code.
- Ruled out: PQ-17: the recovered address is compared with the owner named in the call, not a stored key, and the same owner can call approve itself.
- Ruled out: a dormant path: a permit signed by a fresh key with nonce 0 succeeds at the block, so no guard closes it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
