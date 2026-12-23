---
id: contract-b4b19d17-own-signature-only-exit
format: 2
title: Fund vault holders whose accounts take real code can't deposit or withdraw
status: candidate
severity: INFORMATIONAL
justification: Only a relayer submits the holder's signed request and the vault refuses direct calls, so a migrated
  holder can't vouch.
category: migration-notice
pattern: PQ-16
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
impact: funds-locked
unfixed: no-vouch
action: Tell vault holders to withdraw before moving their accounts to real code, or have the vault take their calls
  directly.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code carries OpenZeppelin ECDSA's low-s constant, so the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: gas
  bytecode: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  has: 60015afa
  says: the only call to the recovery precompile is a STATICCALL given all remaining gas, not a fixed amount
  for:
  - evidence-1
  - what
- id: event
  bytecode: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  has: 842fb24a83793558587a3dab2be7674da4a51d09c5542d6dd354e5d0ea70813c
  says: the code carries the ExecutedForwardRequest topic it emits for a forwarded request
  for:
  - notes
- id: signer
  call: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  from: '0xeD9Ab917590DB630c7821a2Cf8E1DC2C2074FA18'
  at: 26352955
  data: '0x6839558a00000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000f3419ea4e30ef5ceb22ed48a6cbe26d297bbff690000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f2290000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a0000000000000000002cf33618742df51f8c6d9304a797c38ff5d52cd6aa3d8b00000000000000000000000000000000000000000000000000000000000000064bc157ac10000000000000000000000000000000000000000000000000000000035a4e900000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e300000000000000000000000000000000000000000000000000000000359e0b300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416f50fcafae98e558277f0015532a6bcde76ed09ffbfbff60a2306e95c01f33f12cc505c2da97be1c137ff4804246c64276a43eaa92429c2ca6bcfda0c8071b501c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xc845a056'
  says: the real request with its sender replaced reverts ERC2771ForwarderInvalidSigner, which names the recovered
    address and the request's sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: real
  call: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  from: '0xeD9Ab917590DB630c7821a2Cf8E1DC2C2074FA18'
  at: 26352955
  data: '0x6839558a0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e3000000000000000000000000f3419ea4e30ef5ceb22ed48a6cbe26d297bbff690000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f2290000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a0000000000000000002cf33618742df51f8c6d9304a797c38ff5d52cd6aa3d8b00000000000000000000000000000000000000000000000000000000000000064bc157ac10000000000000000000000000000000000000000000000000000000035a4e900000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e300000000000000000000000000000000000000000000000000000000359e0b300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416f50fcafae98e558277f0015532a6bcde76ed09ffbfbff60a2306e95c01f33f12cc505c2da97be1c137ff4804246c64276a43eaa92429c2ca6bcfda0c8071b501c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the request the relayer carried, called one block before it ran, passes the sender gate and the signature
    check
  for:
  - what
- id: gate
  call: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  from: '0x1111111111111111111111111111111111111111'
  at: 26352955
  data: '0x6839558a0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e3000000000000000000000000f3419ea4e30ef5ceb22ed48a6cbe26d297bbff690000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f2290000000000000000000000000000000000000000000000000000ffffffffffff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a0000000000000000002cf33618742df51f8c6d9304a797c38ff5d52cd6aa3d8b00000000000000000000000000000000000000000000000000000000000000064bc157ac10000000000000000000000000000000000000000000000000000000035a4e900000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e300000000000000000000000000000000000000000000000000000000359e0b300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416f50fcafae98e558277f0015532a6bcde76ed09ffbfbff60a2306e95c01f33f12cc505c2da97be1c137ff4804246c64276a43eaa92429c2ca6bcfda0c8071b501c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xe2517d3f'
  says: the same request from a stranger is refused by the relayer role, so only a role holder can submit it
  for:
  - justification
  - what
  - notes
- id: no1271
  selector: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code, so a signer with code is never asked
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor is the legacy ERC-1271 interface
  for:
  - evidence-1
- id: replay-today
  replay: '0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8'
  run: today
  ok: true
  says: the real forwarded deposit reproduces its receipt under today's rules
  for:
  - notes
- id: replay-code
  replay: '0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8'
  run: eip8151_signer_code
  ok: false
  says: with real code at the request's signer the same transaction reverts at the signature check, before the target
    is called
  for:
  - what
- id: trusts
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  is: true
  says: the fund vault treats this address as its trusted forwarder at the block
  for:
  - evidence-3
  - justification
  - what
- id: direct-dep
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  from: '0xc9f57d7013f129e3f91d77795b6cd6833f8281e3'
  at: 26352955
  data: '0xbc157ac10000000000000000000000000000000000000000000000000000000035a4e900000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e300000000000000000000000000000000000000000000000000000000359e0b30'
  reverts_with: '0xe7d0c137'
  says: the deposit the forwarder carried, called directly by the holder one block before, is refused by the vault
  for:
  - action
  - evidence-3
  - what
- id: via-fwd
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  from: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  at: 26352955
  data: '0xbc157ac10000000000000000000000000000000000000000000000000000000035a4e900000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e300000000000000000000000000000000000000000000000000000000359e0b30c9f57d7013f129e3f91d77795b6cd6833f8281e3'
  is: '0x0000000000000000000000000000000000000000000000000000000035a4e900'
  says: the same deposit with the holder appended, sent from this address at that block, mints 900,000,000 shares
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-4626
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  from: '0xc9f57d7013f129e3f91d77795b6cd6833f8281e3'
  at: 26352955
  fn: deposit(uint256,address)(uint256)
  args:
  - 1
  - '0xc9f57d7013f129e3f91d77795b6cd6833f8281e3'
  reverts_with: '0xe7d0c137'
  says: the vault's ERC-4626 deposit is refused to the holder directly as well
  for:
  - what
- id: direct-redeem
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  from: '0xc9f57d7013f129e3f91d77795b6cd6833f8281e3'
  at: 26380348
  fn: redeem(uint256,address,address)(uint256)
  args:
  - 1
  - '0xc9f57d7013f129e3f91d77795b6cd6833f8281e3'
  - '0xc9f57d7013f129e3f91d77795b6cd6833f8281e3'
  reverts_with: '0xe7d0c137'
  says: the exit is refused to the holder directly too, the block before the forwarder redeemed its shares
  for:
  - what
- id: share-move
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  from: '0xc9f57d7013f129e3f91d77795b6cd6833f8281e3'
  at: 26380348
  fn: transfer(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  reverts_with: '0x0f19dca3'
  says: the holder cannot move shares to an address the vault has not whitelisted
  for:
  - notes
- id: tx
  tx: '0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8'
  to: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  ok: true
  says: a real signed request was sent straight to this contract and succeeded
  for:
  - evidence-2
- id: log
  logs: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  topic: '0x842fb24a83793558587a3dab2be7674da4a51d09c5542d6dd354e5d0ea70813c'
  topics:
  - '0x000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e3'
  from: 26352956
  to: 26352956
  count: 1
  says: in that transaction this contract emitted ExecutedForwardRequest naming the request's sender
  for:
  - evidence-2
- id: usdc-in
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e3'
  - '0x000000000000000000000000f3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  from: 26352956
  to: 26352956
  count: 1
  has: 35a4e900
  says: in that block 900 USDC (900,000,000 units) moved from the holder to the fund vault
  for:
  - evidence-2
- id: nofee
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - null
  - '0x000000000000000000000000ed9ab917590db630c7821a2cf8e1dc2c2074fa18'
  from: 26352956
  to: 26352956
  count: 0
  says: in the block of the real forwarded deposit, no USDC went to the relayer that sent it
  for:
  - notes
- id: supply
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: totalSupply()(uint256)
  is: 0
  says: the fund vault has no shares at the block
  for:
  - what
- id: assets
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  fn: totalAssets()(uint256)
  is: 0
  says: the fund vault reports no assets at the block
  for:
  - what
- id: stale
  call: '0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69'
  from: '0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f'
  data: '0xbc157ac10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e30000000000000000000000000000000000000000000000000000000000000000c9f57d7013f129e3f91d77795b6cd6833f8281e3'
  reverts_with: '0x857860b6'
  says: even through this forwarder the vault's deposit reverts PriceIsStale at the block, so the vault is closed
    for everyone
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b4b19d17, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to own-signature-only-exit (PQ-16). The address is an unverified ERC-2771 forwarder that recovers
    the request''s own sender with ECDSA only, and the vault it serves takes deposits and redemptions only from
    it, so a holder whose account takes real code cannot deposit or withdraw. The vault refuses a direct holder
    call and the same calldata from the forwarder mints shares. The old stored-signer claim is disproved: the recovered
    address is compared with the request''s sender, and the stored set is a relayer role on msg.sender, which the
    change does not affect. Candidate on bytecode evidence; the separate sender-gas-limits row is named, not folded
    in. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The forwarder recovers the request's own sender, and the vault takes deposits and redemptions only from the forwarder, so a holder whose account takes real code loses its only exit. PQ-16 and INFORMATIONAL fit; the row was moved from PQ-17 and the card is a candidate from unverified code."
  claims: "11aa5498d1a337265a5ce9bbae1b6a6090f7094afb9f98ced29a667f856e83b2"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer and gate show the forwarder recovers only the request's sender and only relayers submit; direct-dep, direct-4626, direct-redeem and via-fwd show the vault takes holders' calls only from it"
  claims: "cc961214857beed19757df86705d357ef34fee9ef1dd3c8dc61ed83de633cad7"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the relayer role sends execute (gate) and the vault refuses direct calls (direct-dep, direct-4626, direct-redeem); the real forwarded deposit paid the relayer nothing"
  claims: "d85389e40f665937a2463d693b8f4f4690489d45376baf349d25008415ee1271"
related: []
---

## What happens

This contract relays signed requests that only a relayer role may submit; the signer must equal the request's sender. The vault refuses the holder's own calls, and the holder's code never runs in the relayer's transaction, so a holder with real code can't deposit or withdraw.

## Evidence

- [The code](https://etherscan.io/address/0xb4b19d174b3c17e7f98dc3a8c44175d2c441590f#code) recovers each request's signer with ECDSA and requires it to equal the request's sender; no ERC-1271 path.
- [A real forwarded deposit](https://etherscan.io/tx/0xa37e6ab1721099a8e038308a44555b870eb857750283eaf1a64f2d9e4afb4df8) of 900 USDC by a holder into the fund vault went through this contract.
- [The fund vault](https://etherscan.io/address/0xf3419ea4e30ef5ceb22ed48a6cbe26d297bbff69#code) refuses the same deposit from the holder directly and takes it from this contract.

## Reviewer notes

### Mechanism

0x6839558a (execute) requires msg.value to equal the request's value and msg.sender to hold RELAYER_ROLE (a stranger reverts AccessControlUnauthorizedAccount, 0xe2517d3f). It builds the request's EIP-712 digest, recovers the signer with the OpenZeppelin low-s check on all remaining gas, and requires the result to equal request.from: a request whose from is replaced reverts ERC2771ForwarderInvalidSigner(recovered, from), 0xc845a056, naming both. It then calls request.to with request.gas and abi.encodePacked(data, from). There is no isValidSignature call anywhere. The vault, 0xf3419ea4 (on USDC), reports isTrustedForwarder(this) true and refuses deposits and redemptions that do not come from this address: at block 26,352,955 the same deposit calldata returns 900,000,000 shares from here and reverts 0xe7d0c137 from the holder, for the custom deposit 0xbc157ac1, the ERC-4626 deposit and redeem. Its share transfer reverts NotOnWhitelist (0x0f19dca3) for an address it has not whitelisted. At the block the vault reports no shares or assets, and its deposit reverts PriceIsStale (0x857860b6) for everyone.

Amended text: only a holder of the relayer role, a set party, sends the checking call (a stranger reverts 0xe2517d3f), and the vault refuses direct calls. Nothing on chain shows the relayer earns on success, so a failed check costs it nothing and nothing makes it call the holder's wallet first: no-vouch, under the owner's sender rule of 2026-12-23.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer whose account has real code: neither isValidSignature selector is in the 5,167 bytes (0x1626ba7e, 0x20c13b0b absent).
- Ruled out: the row's old claim of a stored signer key that a function replaces: the recovered address is compared with the request's own sender (0xc845a056 names the recovered address and the sender), and the stored set is the relayer role, checked on msg.sender, which EIP-8151 does not change.
- Ruled out: a direct call as the same exit: the vault refuses it (0xe7d0c137) for the custom deposit, the ERC-4626 deposit and redeem, and takes the same calls only from this address.
- Ruled out: moving the shares to a fresh address: the vault's transfer reverts NotOnWhitelist (0x0f19dca3) for an address it has not whitelisted.
- Ruled out: a gas amount fixed in the code: the only call to the recovery precompile is given all remaining gas (60015afa), so this is not a fixed-gas finding.
- Not relied on: the sender-gas-limits card filed for this address.
- Relayer pay: the real forwarded deposit paid the relayer no USDC; nothing on chain shows it earns on success.
- A holder without real code, or with an EIP-7702 delegation, still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: #4386: unfixed no-vouch under the 2026-12-21 interim, pending the owner's sender ruling (#209).
- 2026-12-23: kept no-vouch under the owner's sender rule (#4933, #4935): a relayer role sends the request, and nothing shows it earns on success.

### Questions

- Does the vault's owner or admin have a function that moves holders' assets out without the forwarder? Not read.
