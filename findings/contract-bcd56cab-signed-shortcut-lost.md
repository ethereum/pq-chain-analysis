---
id: contract-bcd56cab-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Permit is live and unpaused; a holder with real code loses only this shortcut, approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcd56cabb32d0bd59758765f0cf895574be71a13'
  code: bytecode
  code_url: https://etherscan.io/address/0xbcd56cabb32d0bd59758765f0cf895574be71a13#code
  copies: 14
  family: ff38ff3ce65fbd73a807cd3f52c70a96
  upgradeable: 'no'
  admin: '0x6dd1e15a5fa16943e65b5eb29e2a974bdf239cf2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve once their accounts take real code, or accept ERC-1271 in a new permit.
evidence_level: bytecode
checks:
- id: supply
  call: '0xbcd56cabb32d0bd59758765f0cf895574be71a13'
  fn: totalSupply()(uint256)
  is: '18842000000000000000000'
  says: the token has a non-zero supply at the block, so it is in use at its own address
  for:
  - what
- id: permit-sel
  selector: '0xbcd56cabb32d0bd59758765f0cf895574be71a13'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xbcd56cabb32d0bd59758765f0cf895574be71a13'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  bytecode: '0xbcd56cabb32d0bd59758765f0cf895574be71a13'
  has: 135c565b9050896001600160a01b0316816001600160a01b031614610cbc576040516325c0072360e11b8152
  says: after recovery, permit compares the recovered address with the holder argument and reverts ERC2612InvalidSigner
    (0x4b800e46) if they differ
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  bytecode: '0xbcd56cabb32d0bd59758765f0cf895574be71a13'
  has: 83421115610bc15760405163313c898160e11b8152
  says: permit reverts ERC2612ExpiredSignature (0x62791302) once the block time passes the signed deadline
  for:
  - justification
- id: approve-direct
  bytecode: '0xbcd56cabb32d0bd59758765f0cf895574be71a13'
  has: 5f3361050e818585610d1a56
  says: approve calls the internal approve with CALLER as owner, the same internal approve permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0xbcd56cabb32d0bd59758765f0cf895574be71a13'
  fn: paused()
  absent: true
  says: the code has no paused() getter
  for:
  - justification
- id: no1271
  bytecode: '0xbcd56cabb32d0bd59758765f0cf895574be71a13'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - what
- id: no1271-shifted
  bytecode: '0xbcd56cabb32d0bd59758765f0cf895574be71a13'
  has: 2c4d74fc
  absent: true
  says: nor through the shifted form of the ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcd56cab, the row's refuter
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
    code lose permit, keep approve. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show permit recovers via ecrecover and requires the holder (ERC2612InvalidSigner), approve uses CALLER on the same internal approve, no ERC-1271 or pause, supply non-zero"
  claims: "8dd1b156a92e48f878fcb421166d8ab0cb2c5a9b9d08966bd8c0fd7349ee0f45"
related: []
---

## What happens

This token, with a supply in circulation, lets a holder approve a spender by a signed permit or by calling approve. Permit recovers the signer with ECDSA and never asks the holder's account. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it.

## Evidence

- [Bytecode](https://etherscan.io/address/0xbcd56cabb32d0bd59758765f0cf895574be71a13#code): permit recovers the signer through the precompile and reverts unless it equals the holder named.
- [Bytecode](https://etherscan.io/address/0xbcd56cabb32d0bd59758765f0cf895574be71a13#code): approve sets the caller's own allowance directly, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The dispatcher has permit (0xd505accf) and approve (0x095ea7b3). Permit (from pc 2968) reverts ERC2612ExpiredSignature after the deadline, hashes the permit typehash with the holder's nonce (incremented, slot 7 mapping), builds the EIP-712 digest, calls the ECDSA helper at 0x135c (jumped to only from permit), which runs tryRecover at 0x1955 with the one STATICCALL to address 1, then requires the result to equal the holder argument (else ERC2612InvalidSigner) and calls the internal approve at 0x0d1a. approve calls the same internal approve with CALLER. The internal approve checks only non-zero owner and spender, writes the allowance and logs Approval.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: ERC-1271 for a holder with real code: neither 1626ba7e nor its shifted form 2c4d74fc nor the legacy 20c13b0b is in the code.
- Ruled out: A pause or phase on permit: no paused() selector, and the path checks only the deadline, the nonce and the signer.
- Ruled out: Another signed function: the ECDSA helper is jumped to from permit alone; the scanner counts one recovery site.
- Ruled out: Not an implementation behind a proxy: the token is set up at its own address with a non-zero supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
