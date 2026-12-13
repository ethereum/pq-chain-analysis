---
id: contract-f7e17f14-rotate-signer-before-migrating
format: 2
title: Sweepstakes keeper must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Free tickets work until the keeper's account takes real code; the owner can then name a new keeper.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7e17f142e777f00dd12675f14bbd23fab53ccde'
  code: bytecode
  code_url: https://etherscan.io/address/0xf7e17f142e777f00dd12675f14bbd23fab53ccde#code
  proxy_of: '0x55fd832ce0585c9cfe5ad51d376419e2575d050a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x27b375173c0b0163c80354825b87fb1251da00fc'
value:
  usd: 3
  basis: held
activity: {}
impact: liveness
action: Name a new keeper with setKeeper before the current keeper's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x55fd832ce0585c9cfe5ad51d376419e2575d050a'
  has: 82805260015afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x55fd832ce0585c9cfe5ad51d376419e2575d050a'
  has: 5b6001600160a01b031603610a0557
  says: after the recovery the free-ticket function reverts unless the recovered address equals the keeper loaded
    from slot 12
  for:
  - evidence-1
  - justification
  - what
- id: keeperload
  bytecode: '0x55fd832ce0585c9cfe5ad51d376419e2575d050a'
  has: 600c546001600160a01b031693
  says: the free-ticket function loads the keeper from storage slot 12 before the recovery
  for:
  - notes
- id: caller
  bytecode: '0x55fd832ce0585c9cfe5ad51d376419e2575d050a'
  has: 81516001600160a01b03163303610a7357
  says: the voucher's player must be the caller
  for:
  - what
- id: cooldown
  bytecode: '0x55fd832ce0585c9cfe5ad51d376419e2575d050a'
  has: 5b61a8c081018091116109a857
  says: a player's last claim time plus 43,200 seconds (12 hours) is checked
  for:
  - what
- id: setkeeper
  bytecode: '0x55fd832ce0585c9cfe5ad51d376419e2575d050a'
  has: 600c80546001600160a01b0319811683179091556
  says: setKeeper writes the new keeper into slot 12
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  bytecode: '0x55fd832ce0585c9cfe5ad51d376419e2575d050a'
  has: 5b5f80516020615b44833981519152546001600160a01b03163303614a7457
  says: the guard setKeeper jumps to reverts unless the caller is the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setkeepersel
  selector: '0x55fd832ce0585c9cfe5ad51d376419e2575d050a'
  fn: setKeeper(address)
  says: the code has setKeeper
  for:
  - notes
- id: keeper
  storage: '0xf7e17f142e777f00dd12675f14bbd23fab53ccde'
  slot: '0xc'
  is: '0x0000000000000000000000001932a0000643b79ee998da129daf73c2d999c944'
  says: the stored keeper is 0x1932a000…c944
  for:
  - action
  - what
- id: keepercode
  code: '0x1932a0000643b79ee998da129daf73c2d999c944'
  is: empty
  says: the keeper's account has no code at the block
  for:
  - what
- id: keepernonce
  nonce: '0x1932a0000643b79ee998da129daf73c2d999c944'
  is: 463
  says: the keeper has sent 463 transactions
  for:
  - what
- id: owner
  call: '0xf7e17f142e777f00dd12675f14bbd23fab53ccde'
  fn: owner()(address)
  is: '0x27b375173c0B0163c80354825B87Fb1251Da00fC'
  says: the owner is a set address
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x27b375173c0b0163c80354825b87fb1251da00fc'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0x27b375173c0b0163c80354825b87fb1251da00fc'
  is: 57
  says: the owner has sent 57 transactions, so it is live
  for:
  - what
- id: paused
  call: '0xf7e17f142e777f00dd12675f14bbd23fab53ccde'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: domain
  call: '0xf7e17f142e777f00dd12675f14bbd23fab53ccde'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - NFTSweepsMultiRound
  - '1'
  - 1
  - '0xF7E17F142E777f00DD12675F14BBD23faB53ccdE'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the signed vouchers use the EIP-712 domain NFTSweepsMultiRound at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f7e17f14, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The proxy 0xf7e17f14 over unverified code 0x55fd832c (added as a row
    in this lane) gives a free ticket (0xf6ce6868) only with a voucher signed by the keeper in slot 12 (no code,
    463 transactions), via its single ecrecover with all gas and no ERC-1271; the live owner 0x27b37517 (no code,
    57 transactions) can name a new keeper with setKeeper: PQ-17 migration notice, INFORMATIONAL. The path is open
    (not paused, round 1 status 1). Nobody relies on an already-paid voucher. It holds 0.00181 ETH; whose is empty.
    Bytecode evidence only, so it stays a candidate. The refuter agreed with no objections. No corrections by the
    reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Keeper voucher check settled: bytecode recovers via precompile 1 and compares with slot-12 keeper; owner-only setKeeper writes slot 12; keeper and owner are live EOAs."
  claims: "fa222f2c7793cf1829342990da8397642798187944fb3d23c4c616a600f66b8e"
related: []
---

## What happens

This NFT sweepstakes gives a player a free ticket, at most once in 12 hours, for a voucher signed by its stored keeper key. It is not paused at the block. If the keeper's account takes real code, vouchers stop verifying until the owner sets a new keeper; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x55fd832ce0585c9cfe5ad51d376419e2575d050a#code) recovers the free-ticket voucher's signer and requires it to equal the stored keeper; owner-only setKeeper replaces it.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x55fd832c. Selector 0xf6ce6868 takes a struct (player, round id, nonce, deadline) and a signature. It checks not paused (OZ Pausable slot), player == msg.sender (0x054d), round id == currentRoundId (slot 2), a 43,200-second per-player cooldown (mapping slot 15), deadline >= timestamp, builds an EIP-712 digest with domain NFTSweepsMultiRound, recovers it with OpenZeppelin tryRecover (one STATICCALL to precompile 1 with all gas, 0x5ab1), and reverts 0x8baa579f unless the result equals slot 12 (keeper). It then marks the nonce used (mapping slot 13) and adds a ticket. setKeeper (0x748747e6) is guarded by onlyOwner (0x4a54, OZ Ownable namespaced slot), refuses zero and writes slot 12.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the only call to the precompile forwards all gas (GAS STATICCALL at 0x5ab1); no other recovery exists (0x585d is jumped to once).
- Ruled out: an ERC-1271 or code-size branch: the recovered address goes straight to the keeper comparison.
- Ruled out: an unset or migrated key: keeper 0x1932a000 has no code and nonce 463 at the block; owner 0x27b37517 has no code and nonce 57, so setKeeper is callable.
- Ruled out: the keeper's other functions (advanceToNextRound, recoverFromVRFTimeout and others) check msg.sender, not a signature, and are not affected.
- Ruled out: the other proxy of this code, 0xf9e807cf, is a separate address and not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
