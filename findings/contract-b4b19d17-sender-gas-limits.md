---
id: contract-b4b19d17-sender-gas-limits
format: 2
title: A forwarded user deposit fails at the relayer's gas limit under EIP-8151
status: candidate
severity: LOW
justification: The relayer's limit leaves 416 gas spare, below the 3,100 a cold recovery adds; a higher limit fixes
  it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  code: bytecode
  code_url: https://etherscan.io/address/0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Have the relayer that sends these forwarded requests re-estimate their gas limits under EIP-8151; this one
  has 416 gas spare.
evidence_level: bytecode
checks:
- id: tx
  tx: '0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8'
  to: '0xB4B19D174b3c17e7F98dc3a8c44175D2C441590F'
  ok: true
  says: the real forwarded deposit was sent straight to this contract and succeeded; least gas that passes 200,190,
    sent 200,606
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replay-today
  replay: '0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8'
  run: today
  ok: true
  says: the study's replay of that transaction reproduces the real receipt under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8'
  run: eip8151
  ok: false
  says: the same transaction fails under EIP-8151 alone, with no code at the signer
  for:
  - evidence-3
  - justification
  - what
- id: replay-delegated
  replay: '0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8'
  run: eip8151_signer_delegated
  ok: false
  says: with a 7702 delegation at the signer it fails the same way, so the failure is not a code check on the signer
  for:
  - notes
- id: replay-signer-code
  replay: '0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer it fails early, at the signature check
  for:
  - notes
- id: signer-code
  code: '0xc9f57d7013f129e3f91d77795b6cd6833f8281e3'
  is: empty
  says: the signer recovered in this request has no code at the block, so EIP-8151 still recovers it
  for:
  - evidence-3
- id: sender-code
  code: '0xed9ab917590db630c7821a2cf8e1dc2c2074fa18'
  is: empty
  says: the sender that set the gas limit is a plain account
  for:
  - notes
- id: relayer-gate
  call: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  from: '0x0000000000000000000000000000000000000001'
  data: '0x6839558a0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e3000000000000000000000000f3419ea4e30ef5ceb22ed48a6cbe26d297bbff690000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f2290000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a0000000000000000002cf33618742df51f8c6d9304a797c38ff5d52cd6aa3d8b00000000000000000000000000000000000000000000000000000000000000064bc157ac10000000000000000000000000000000000000000000000000000000035a4e900000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e300000000000000000000000000000000000000000000000000000000359e0b300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416f50fcafae98e558277f0015532a6bcde76ed09ffbfbff60a2306e95c01f33f12cc505c2da97be1c137ff4804246c64276a43eaa92429c2ca6bcfda0c8071b501c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xe2517d3f'
  says: a stranger sending the same request is refused by the contract's sender gate, so the sender is a relayer
    the code admits
  for:
  - action
- id: ecdsa
  bytecode: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code carries OpenZeppelin ECDSA's low-s constant, so the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: gas-all
  bytecode: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  has: 60015afa
  says: the only call to the recovery precompile is a STATICCALL given GAS, no fixed amount
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gas-check
  bytecode: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  has: 603f5a91041161047a57
  says: after the forwarded call the code divides the gas by 63 and jumps to an INVALID when the gas left is short
  for:
  - evidence-1
  - what
- id: forwarded
  logs: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  topic: '0x842fb24a83793558587a3dab2be7674da4a51d09c5542d6dd354e5d0ea70813c'
  topics:
  - '0x000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e3'
  from: 26352956
  to: 26352956
  count: 1
  says: in that transaction this contract emitted ExecutedForwardRequest naming the signer 0xc9f57d70
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-3rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: The address is an unverified ERC-2771 forwarder: a real forwarded deposit (0xa37e6ab1, block 26,352,956)
    sent straight to it has only 416 gas spare at its 200,606 limit, and the study''s replay fails under EIP-8151
    with InvalidOpcode while the same call passes today. The failure is the forwarder''s own gas check, not a plain
    out-of-gas. PQ-18, LOW: the sender''s gas limit is the fix, and the record has no more-gas run, so how much
    more the transaction needs is unmeasured and the card is a candidate. The refuter agreed and confirmed the bisect
    figure and the replay. The card says nothing it cannot back about the fix.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok: 0xa37e6ab1 needs 200,190 of the 200,606 gas sent (416 spare, my bisect at block 26,352,955), its signer has no code, and the dossier's replay fails under EIP-8151 alone."
  claims: "7c19142814e78fdef029b3d93f7ecd9f93f8bc9f11873dea80d1c66e56522713"
related: []
---

## What happens

This contract forwards a user's signed request: it recovers the signer with ECDSA, calls the target, then requires a 63rd of the gas to remain. A real forwarded deposit passes with 416 gas to spare at its 200,606 limit; under EIP-8151 the recovery costs 3,100 more and it fails.

## Evidence

- [The code](https://etherscan.io/address/0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f#code) recovers the signer with ECDSA on all remaining gas and reverts if the forwarded call keeps under a 63rd.
- [A real deposit](https://etherscan.io/tx/0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8) succeeds as sent; the same call at the block before passes at 200,190 of the 200,606 sent.
- Its [signer](https://etherscan.io/address/0xc9f57d7013f129e3f91d77795b6cd6833f8281e3) has no code at the block, so EIP-8151 still recovers it, at 3,100 more gas.

## Reviewer notes

### Mechanism

0xb4b19d17 is a 5,167-byte trusted forwarder for signed requests: its event is ExecutedForwardRequest(address,uint256,bool), and the code carries OpenZeppelin ECDSA's low-s constant 0x7fff...20a0 and a STATICCALL to the recovery precompile given GAS (offsets 0x136c-0x13f8). Its function 0x6839558a admits a relayer only (a stranger's call reverts 0xe2517d3f) and recovers the signer, 0xc9f57d70. It then CALLs the request's target with the request's gas field (258,601 here) and checks the gas left: bytes 603f5a91041161047a57 divide by 63 and jump to an INVALID (0xfe) when the call kept less than a 63rd of the gas it had before. Transaction 0xa37e6ab1 (block 26,352,956) is sent by the relayer 0xeD9Ab917 to this address with a 200,606 gas limit; it used 197,868, forwarded a 900 USDC deposit of 0xc9f57d70 into the vault 0xf3419ea4, and emitted ExecutedForwardRequest. An eth_call bisect of the same call at block 26,352,955 passes at 200,190 gas and fails at 200,189 with InvalidFEOpcode: 416 gas spare (the receipt's lower gas used is the refund). The signer has no code (nonce 1), so EIP-8151 still recovers it, at 3,100 more gas (cold), more than the spare; the study's replay fails with InvalidOpcode at the full limit, and with a 7702 delegation at the signer it fails the same way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only recovery is the STATICCALL to the precompile given GAS (bytecode 60015afa, once); the fixed 258,601 is the request's own gas field, above the transaction's limit.
- Ruled out: a failure caused by code at the signer: 0xc9f57d70 has no code, and the eip8151_signer_delegated run fails identically, so the failure is the extra gas.
- Ruled out: a failure in another contract: the transaction is sent straight to this address, which emits its own ExecutedForwardRequest in it, and the inner call to the vault succeeds today.
- Ruled out: the signer's own migration notice: with real code at the signer the recovery returns nothing and the call reverts early (eip8151_signer_code, 50,311 gas); that is a separate issue.
- Ruled out: a fixed or capped gas on the call to the vault: the request's gas field (258,601) is above the transaction's limit, so only the 63/64 rule bounds it.

### Questions

- Replay 0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8 with run eip8151_more_gas: the record has none, so how much more gas this transaction needs is not measured; a higher limit fixing it rests on the recovery getting all remaining gas and on the 416-gas spare.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
