---
id: contract-5fce4220-signed-shortcut-lost
format: 2
title: NFT mints signed by the owner stop if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed mint is lost; the owner can still mint by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fce4220b8a08037dacd876437167897f1bf5f50'
  code: bytecode
  code_url: https://etherscan.io/address/0x5fce4220b8a08037dacd876437167897f1bf5f50#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf25ad24b791e37e83f4dadfe212e0e9bb45a1f8b'
value:
  usd: 126
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mint by the direct owner call, or move the owner to a new key, before the owner account takes real code.
evidence_level: bytecode
checks:
- id: signed
  call: '0x5fce4220b8a08037dacd876437167897f1bf5f50'
  data: '0xc4ffadc5000000000000000000000000f25ad24b791e37e83f4dadfe212e0e9bb45a1f8b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004368747470733a2f2f697066732e696f2f697066732f516d516152704d6f6a6b513931536f4d62475438587473426e744171705564513968384b7675454a4e506f66354500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d4b5f890b703e7c7787efece1684cfb43bd7c8da793c56eeddd3b6cbfee6411210a2af0705d4e4d866141dbf1512dd89302ec6795f50119f672352b7d08491ff1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x00000000000000000000000000000000000000000000000000000000000000fa'
  says: anyone can submit the owner's signed mint (mintNFT) and it mints
  for:
  - evidence-1
  - justification
  - what
- id: bad
  call: '0x5fce4220b8a08037dacd876437167897f1bf5f50'
  data: '0xc4ffadc5000000000000000000000000f25ad24b791e37e83f4dadfe212e0e9bb45a1f8b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004368747470733a2f2f697066732e696f2f697066732f516d516152704d6f6a6b513931536f4d62475438587473426e744171705564513968384b7675454a4e506f66354500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d4b5f891b703e7c7787efece1684cfb43bd7c8da793c56eeddd3b6cbfee6411210a2af0705d4e4d866141dbf1512dd89302ec6795f50119f672352b7d08491ff1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: The minting data passed to the contract was not valid.
  says: the same mint with one byte of the signature changed is refused
  for:
  - evidence-1
  - what
- id: sel
  selector: '0x5fce4220b8a08037dacd876437167897f1bf5f50'
  fn: mintNFT(address,string,bytes)
  says: the code has the signed mint function
  for:
  - what
- id: direct
  call: '0x5fce4220b8a08037dacd876437167897f1bf5f50'
  data: '0xc1c2cf24000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0xf25ad24b791e37e83f4dadfe212e0e9bb45a1f8b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000fa'
  says: the owner mints directly without a signature
  for:
  - action
  - justification
  - what
- id: direct-only
  call: '0x5fce4220b8a08037dacd876437167897f1bf5f50'
  data: '0xc1c2cf24000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: the direct mint is for the owner alone
  for:
  - justification
  - what
- id: owner
  call: '0x5fce4220b8a08037dacd876437167897f1bf5f50'
  fn: owner()(address)
  is: '0xf25ad24b791e37e83f4dadfe212e0e9bb45a1f8b'
  says: the owner is this externally owned account
  for:
  - action
  - what
- id: owner-eoa
  code: '0xf25ad24b791e37e83f4dadfe212e0e9bb45a1f8b'
  is: empty
  says: the owner has no code
  for:
  - what
- id: owner-live
  nonce: '0xf25ad24b791e37e83f4dadfe212e0e9bb45a1f8b'
  min: 2476
  says: the owner key has sent transactions
  for:
  - notes
- id: tx
  tx: '0x7e5f396216701d6825d14074029128ff268e8b3e5cd2e843a1218bccdcff5a0f'
  to: '0x5fce4220b8a08037dacd876437167897f1bf5f50'
  ok: true
  says: a real signed mint, block 13,526,574
  for:
  - evidence-1
- id: minted
  call: '0x5fce4220b8a08037dacd876437167897f1bf5f50'
  fn: getNumberOfTotalMints()(uint256)
  is: '249'
  says: 249 mints so far
  for:
  - what
- id: max
  call: '0x5fce4220b8a08037dacd876437167897f1bf5f50'
  fn: getMaxNumberOfTotalMints()(uint256)
  is: '5000'
  says: the cap is 5,000, not reached
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5fce4220-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: mintNFT(address,string,bytes) (0xc4ffadc5) recovers the signer of the mint data and mints when it
    matches; replaying a real mint''s calldata from any sender succeeds, and a one-byte change in the signature
    reverts with ''The minting data passed to the contract was not valid.''. Selector 0xc1c2cf24 mints to an address
    with a URI and is guarded by Ownable (reverts for others, succeeds from the owner). The owner is an EOA with
    nonce >= 2476; transferOwnership can hand it over. INFORMATIONAL PQ-19 under signed-shortcut-lost (was LOW);
    a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back every claim: the owner's signed mintNFT mints for any sender, a changed signature reverts, and the owner keeps an Ownable direct mint of the same act, so PQ-19 INFORMATIONAL liveness fits."
  claims: "7c63a21f25bb4ac7667a01fe02d192143bab7b83c97c274880b76149ccbb972a"
related: []
---

## What happens

This NFT contract mints a token to anyone who submits mint data signed by its owner's key. If the owner account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. The owner can still mint by a direct call. 249 of 5,000 tokens are minted.

## Evidence

- [A signed mint](https://etherscan.io/tx/0x7e5f396216701d6825d14074029128ff268e8b3e5cd2e843a1218bccdcff5a0f) accepted by the contract; a changed signature is refused.

## Reviewer notes

### Mechanism

mintNFT(address,string,bytes) (0xc4ffadc5) recovers the signer of the mint data and mints when it matches; replaying a real mint's calldata from any sender succeeds, and a one-byte change in the signature reverts with 'The minting data passed to the contract was not valid.'. Selector 0xc1c2cf24 mints to an address with a URI and is guarded by Ownable (reverts for others, succeeds from the owner). The owner is an EOA with nonce >= 2476; transferOwnership can hand it over.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: none seen; the code is unverified, so this rests on the decompiled reading and calls.
- Ruled out: A fixed gas amount: the scanner found no gas constant for the recovery.
- Ruled out: Stored signer key PQ-17: the recovered address is the owner, and the owner keeps a direct mint, so the loss is the signed shortcut only.

### Questions

- Is the recovered address compared with the owner (storage slot 7) or with another stored value? An eth_call with slot 7 overridden reverts, but no registry check kind can re-run that.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
