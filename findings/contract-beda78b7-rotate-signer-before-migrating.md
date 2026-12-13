---
id: contract-beda78b7-rotate-signer-before-migrating
format: 2
title: Bridge gateway refuses relayers who move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a relayer moves its account to real code; the owner can replace that relayer with setRelayer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  code: bytecode
  code_url: https://etherscan.io/address/0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558'
value:
  usd: 8
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Replace a relayer with setRelayer before its account moves to real code: add the new key first, then remove
  the old one.'
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  has: 60015afa
  says: the code recovers a signature with a staticcall to address 1 that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: relayer
  bytecode: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  has: 60009081526005602052604090205460ff1615610a7b57
  says: after each recovery claimTokens reads the relayer mapping for the recovered address and reverts if it is
    not set
  for:
  - evidence-1
  - justification
  - what
- id: required-code
  bytecode: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  has: 6007546084356004013510610b1157
  says: claimTokens reverts when fewer signatures than requiredSignatures are given
  for:
  - evidence-1
  - what
- id: transfer
  bytecode: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  has: 63a9059cbb
  says: claimTokens pays out with an ERC-20 transfer
  for:
  - what
- id: required
  call: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  fn: requiredSignatures()(uint256)
  is: '2'
  says: two relayer signatures are required
  for:
  - evidence-1
  - what
- id: count
  call: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  fn: relayerCount()(uint256)
  is: '3'
  says: three relayers are set
  for:
  - what
- id: paused
  call: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  fn: paused()(bool)
  is: 'false'
  says: the gateway is not paused
  for:
  - what
- id: no1271
  bytecode: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: owner
  call: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  fn: owner()(address)
  is: '0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558'
  says: the owner is 0x41f09d10
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: setrelayer-owner
  call: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  data: '0xecd8dc3a000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558'
  is: 0x
  says: the owner can add a new relayer with setRelayer
  for:
  - action
  - evidence-2
  - justification
- id: setrelayer-other
  call: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  data: '0xecd8dc3a000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: setRelayer refuses anyone but the owner
  for:
  - action
  - evidence-2
- id: remove-guard
  bytecode: '0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f'
  has: '60065460001991908281019081116111565760075411611105'
  says: removing a relayer reverts if fewer relayers than requiredSignatures would remain
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-beda78b7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bridge gateway (ZagrosBridgeGateway): claimTokens needs 2 of 3 relayers'' ECDSA signatures,
    no ERC-1271 path; the owner (live EOA) can swap relayers with setRelayer. INFORMATIONAL PQ-17 notice, not LOW.
    Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers via address 1 and requires each signer in the relayer mapping, requiredSignatures is 2, relayerCount 3, not paused, and only the owner (no code) can call setRelayer"
  claims: "faaa69fe349e84df589e52ab8ab622e466d6b20b71e0bf70a8e5fb8da38eff32"
related: []
---

## What happens

This bridge gateway pays out locked tokens through claimTokens when at least two of its three relayers sign the claim. It is not paused. A relayer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [claimTokens](https://etherscan.io/address/0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f#code) recovers each signature with ECDSA, requires each signer to be a relayer, and needs requiredSignatures, set to 2.
- The owner, an account without code, adds or removes relayers with [setRelayer](https://etherscan.io/address/0xbeda78b7526e2c1cad82c94fe91fcbf9612e521f#code).

## Reviewer notes

### Mechanism

claimTokens(token, recipient, amount, txHash, signatures) is nonReentrant and whenNotPaused; it requires the token to be supported, a non-zero amount and recipient, an unprocessed txHash, and at least requiredSignatures (slot 7) signatures. It builds an EIP-712 digest over CLAIM_TYPEHASH, recovers each 65-byte signature with OpenZeppelin ECDSA (a staticcall to address 1 forwarding all gas), requires the recovered addresses to be strictly increasing and each to be set in the relayer mapping (slot 5), then marks txHash processed and transfers the token with SafeERC20. setRelayer(address,bool) is onlyOwner; it adds or removes a relayer and updates relayerCount (slot 6), and refuses a removal that would leave fewer relayers than requiredSignatures. setRequiredSignatures is onlyOwner and requires a value of at least 2 and at most relayerCount. At the block the owner is an account without code, requiredSignatures is 2, relayerCount is 3 and the gateway is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for relayers with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a gas amount fixed in code: the only call to the precompile passes GAS (all remaining gas), so the higher recovery cost does not break it by itself.
- Ruled out: the owner's own migration: setRelayer and setRequiredSignatures are direct calls checked against msg.sender, not signatures, so the owner moving to real code does not stop it from replacing relayers.
- Ruled out: which addresses are relayers: the mapping cannot be listed without the RelayerUpdated logs; the owner itself is not a relayer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
