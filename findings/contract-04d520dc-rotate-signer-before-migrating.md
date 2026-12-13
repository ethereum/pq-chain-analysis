---
id: contract-04d520dc-rotate-signer-before-migrating
format: 2
title: USDT lock wrapper refuses its signer once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code; a signer can add a new key at any
  time.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  code: bytecode
  code_url: https://etherscan.io/address/0x04d520dce491b42ca73dce20798e27c0a2424e95#code
  copies: 1
  upgradeable: 'no'
  admin: '0x72b864868ee9992d228e60bb70d00fdea3384da8'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigner before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: sig
  bytecode: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  has: 60006004600060018760405180807f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signature check reads the signer mapping at slot 4 and builds an Ethereum signed-message hash for precompile
    1 (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  has: 5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff16905094935050505056
  says: the recovered address is looked up in the signer mapping and that flag is the answer
  for:
  - evidence-1
  - justification
  - what
- id: wd
  bytecode: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  has: 20544211151561164257814310151561158f57
  says: withdraw skips the signature when the caller's lock time has passed, else requires block.number below the
    signed limit
  for:
  - evidence-1
  - what
- id: add
  bytecode: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  has: 60ff1615156122ef57600080fd5b600160046000
  says: addSigner requires the caller to be a signer, then sets the new address's signer flag to 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seladd
  selector: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  fn: addSigner(address)
  says: addSigner is in the dispatcher
  for:
  - evidence-1
- id: selwd
  selector: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  fn: withdraw(uint8,bytes32,bytes32,uint256,uint256)
  says: the signed withdraw is in the dispatcher
  for:
  - evidence-1
- id: no1271
  selector: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: owner
  call: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  fn: owner()(address)
  is: '0x72b864868ee9992d228e60bb70d00fdea3384da8'
  says: the owner
  for:
  - action
  - evidence-2
  - whose
- id: ownercode
  code: '0x72b864868ee9992d228e60bb70d00fdea3384da8'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: signer
  storage: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  slot: '0x81505f7453450115d5023cf2e6d11b403f306008a11a025862d5d9811f4e2455'
  is: 1
  says: isSigner[owner] (mapping at slot 4) is set
  for:
  - action
  - evidence-2
- id: bal
  call: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  fn: balanceOf(address)(uint256)
  args:
  - '0x72b864868ee9992d228e60bb70d00fdea3384da8'
  is: 1000000
  says: the owner holds 1,000,000 wrapped units
  for:
  - evidence-2
  - whose
- id: supply
  call: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  fn: totalSupply()(uint256)
  is: 1000000
  says: the whole wrapped supply is 1,000,000 units
  for:
  - evidence-2
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  is: 1000000
  says: the contract holds 1 USDT
  for:
  - evidence-2
  - whose
- id: orig
  call: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  fn: originalToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the wrapped token is USDT
  for:
  - notes
- id: lock
  call: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  fn: depositLock(address)(uint256)
  args:
  - '0x72b864868ee9992d228e60bb70d00fdea3384da8'
  is: 1531132663
  says: the owner's lock ended at 1531132663, 2018-07-09
  for:
  - evidence-2
- id: wdcall
  call: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  from: '0x72b864868ee9992d228e60bb70d00fdea3384da8'
  data: '0x9a0d624700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner withdraws its 1 USDT with an empty signature, as its lock has ended
  for:
  - evidence-2
  - what
- id: addcall
  call: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  from: '0x72b864868ee9992d228e60bb70d00fdea3384da8'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: the owner, a signer, can add a new signer by a direct call
  for:
  - action
  - justification
- id: addother
  call: '0x04d520dce491b42ca73dce20798e27c0a2424e95'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  reverts: true
  says: a non-signer cannot add a signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04d520dc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the USDT lock wrapper allows
    an early withdrawal only with an ECDSA signature from a signer in the slot-4 mapping (no ERC-1271 path); a signer,
    such as the owner, adds a new signer with a direct addSigner call. Withdrawals after a lock ends need no signature.
    Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: early withdrawals need an ECDSA signature from a signer in the mapping, a signer can add another by a direct call, and withdrawals after the lock need none. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "88eef7449ce2c5500b9550cc457fdcfa58be0f498e851f0e39fc006053d07087"
related: []
---

## What happens

This USDT wrapper lets a holder withdraw before its lock ends only with an ECDSA signature from a stored signer; after the lock ends, no signature is needed. A signer whose account takes real code stops counting until a signer adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x04d520dce491b42ca73dce20798e27c0a2424e95#code) accepts an early withdrawal only if ecrecover returns a stored signer; any signer can add another with addSigner.
- The [owner](https://etherscan.io/address/0x72b864868ee9992d228e60bb70d00fdea3384da8) is a signer and holds the whole wrapped supply, 1 USDT, whose lock ended in July 2018.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (a decompiler output was a lead only). withdraw(uint8 v, bytes32 r, bytes32 s, uint256 value, uint256 validUntilBlock) requires balance >= value; if block.timestamp > depositLock[caller] (mapping at slot 10) it skips the signature, else it requires block.number < validUntilBlock and isValidSignature(keccak256(caller, this, validUntilBlock), v, r, s). isValidSignature prefixes the hash with the Ethereum signed-message header, calls ecrecover (precompile 1, all gas forwarded) and returns isSigner[recovered] (mapping at slot 4). addSigner(address) requires isSigner[msg.sender] and sets isSigner[arg] = true; it checks the caller, not a signature, so a signer can call it directly even after its account takes real code. No function sets a signer back to false. deposit(value, hours) pulls USDT with transferFrom and sets depositLock to now + hours * 3600. The owner, 0x72b8...da8 (no code, nonce 20), is a signer, owner and TRANSFER_PROXY, and holds the whole wrapped supply (1,000,000 units = 1 USDT) with a lock that ended on 2018-07-09; an eth_call of withdraw from it with an empty signature returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: the code never calls the signer; isValidSignature here only runs ecrecover and reads the signer mapping, and the ERC-1271 selectors are absent.
- Ruled out: A fixed gas amount: the ecrecover call forwards all gas (GAS CALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: Other signers: addSigner emits no event and the mapping cannot be listed without logs or traces; the card names only the owner, read from storage.
- Ruled out: Path closed: anyone can still deposit USDT with a new lock, so the signed early withdrawal can be used again; it is a direct call, not a signature, that adds a signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
