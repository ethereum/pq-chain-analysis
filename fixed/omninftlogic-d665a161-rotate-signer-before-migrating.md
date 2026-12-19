---
id: omninftlogic-d665a161-rotate-signer-before-migrating
format: 2
title: NFT signed mints and merges stop if their signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd665a161c687bb0818f53a0815e5b8b038d983d4'
  name: OMNINFTLogic
  label: 'Omnihorse: Guiteau Token'
  code: verified
  code_url: https://etherscan.io/address/0xa9e739744a99a8497988b5891e53867e54a2fd26#code
  proxy_of: '0xa9e739744a99a8497988b5891e53867e54a2fd26'
  copies: 10
  family: 58d38680515329e1456af3edcc28e17c
  upgradeable: 'yes'
  admin: '0xf5064ccbf0ab896c01fe1c25e1e3ce96b47bcafb'
value:
  usd: 1588
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new key with setMintRole and setSynthRole before the signer's account moves to real code.
evidence_level: source
checks:
- id: recmint
  source: '0xa9e739744a99a8497988b5891e53867e54a2fd26'
  file: OMNINFTLogic.sol
  line: 2484
  has: checkMintRole(_hash.toEthSignedMessageHash().recover(signature));
  says: signedBatchMintTo recovers the signer with ECDSA and checks it against the mint role
  for:
  - evidence-1
  - justification
  - what
- id: recsynth
  source: '0xa9e739744a99a8497988b5891e53867e54a2fd26'
  file: OMNINFTLogic.sol
  line: 2502
  has: checkSynthRole(_hash.toEthSignedMessageHash().recover(signature));
  says: SyntheticMint recovers the signer with ECDSA and checks it against the synthesis role
  for:
  - evidence-1
  - what
- id: cmpmint
  source: '0xa9e739744a99a8497988b5891e53867e54a2fd26'
  file: OMNINFTLogic.sol
  lines:
  - 2240
  - 2242
  has: account == MINT_ROLE(),
  says: the recovered address must equal the stored mint role
  for:
  - evidence-1
  - what
- id: cmpsynth
  source: '0xa9e739744a99a8497988b5891e53867e54a2fd26'
  file: OMNINFTLogic.sol
  lines:
  - 2252
  - 2254
  has: account == SYNTH_ROLE(),
  says: the recovered address must equal the stored synthesis role
  for:
  - evidence-1
  - what
- id: setmint
  source: '0xa9e739744a99a8497988b5891e53867e54a2fd26'
  file: OMNINFTLogic.sol
  lines:
  - 2273
  - 2275
  has: function setMintRole(address newMintRole) public onlyOwner {
  says: the owner can replace the mint key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsynth
  source: '0xa9e739744a99a8497988b5891e53867e54a2fd26'
  file: OMNINFTLogic.sol
  lines:
  - 2277
  - 2279
  has: function setSynthRole(address newSynthRole) public onlyOwner {
  says: the owner can replace the synthesis key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: publicsale
  source: '0xa9e739744a99a8497988b5891e53867e54a2fd26'
  file: OMNINFTLogic.sol
  lines:
  - 2438
  - 2445
  has: require(msg.value >= price, "Insufficent input amount");
  says: batchMintTo mints in the sale for the sale price, with no signature
  for:
  - what
- id: withdraw
  source: '0xa9e739744a99a8497988b5891e53867e54a2fd26'
  file: OMNINFTLogic.sol
  lines:
  - 2521
  - 2525
  has: Address.sendValue(paymentReceiver(), balance);
  says: the owner withdraws the ETH the contract holds to the payment receiver
  for:
  - whose
- id: mintrole
  call: '0xd665a161c687bb0818f53a0815e5b8b038d983d4'
  fn: MINT_ROLE()(address)
  is: '0x88ca9aeb98d9bb3b675fb097c88feb36e357d712'
  says: the stored mint key
  for:
  - evidence-3
  - what
- id: synthrole
  call: '0xd665a161c687bb0818f53a0815e5b8b038d983d4'
  fn: SYNTH_ROLE()(address)
  is: '0x88ca9aeb98d9bb3b675fb097c88feb36e357d712'
  says: the stored synthesis key, the same address
  for:
  - evidence-3
  - what
- id: signercode
  code: '0x88ca9aeb98d9bb3b675fb097c88feb36e357d712'
  is: empty
  says: the signer key's account has no code
  for:
  - evidence-3
- id: owner
  call: '0xd665a161c687bb0818f53a0815e5b8b038d983d4'
  fn: owner()(address)
  is: '0xf5064ccbf0ab896c01fe1c25e1e3ce96b47bcafb'
  says: the owner that can replace the keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf5064ccbf0ab896c01fe1c25e1e3ce96b47bcafb'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xf5064ccbf0ab896c01fe1c25e1e3ce96b47bcafb'
  is: 23
  says: the owner has sent 23 transactions
  for:
  - evidence-2
- id: sale
  call: '0xd665a161c687bb0818f53a0815e5b8b038d983d4'
  fn: saleInfo()(uint64,uint64,uint256,uint32)
  is:
  - 0
  - 1000000000000
  - 80000000000000000
  - 89
  says: the sale runs from 0 to timestamp 1,000,000,000,000 at 0.08 ETH, with 89 mints left
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd665a161c687bb0818f53a0815e5b8b038d983d4'
  is: 880000000000000000
  says: the contract holds 0.88 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d665a161, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). The proxy runs OMNINFTLogic: signed mints and
    SyntheticMint merges need an ECDSA signature from one stored key 0x88ca...d712 (no code), with no ERC-1271 path;
    the owner 0xf506...cafb can replace it with setMintRole and setSynthRole. The public sale is open (89 mints
    left) but merges have no unsigned path. The 0.88 ETH is the operator''s. Project empty (Omnihorse only in the
    explorer label). The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedBatchMintTo and SyntheticMint require ECDSA recovery of stored MINT_ROLE/SYNTH_ROLE (OMNINFTLogic.sol:2484, 2502, 2240-2254); owner, a code-less EOA, can reset both (2273-2279)"
  claims: "74f90b9fd179c22d54a3bbaa7c7ac5cf355e5906c231422370e2d20839ee0afe"
related: []
---

## What happens

This NFT contract mints at a signed price and merges tokens only when one stored key, the mint and synthesis signer, signs with ECDSA. If that account moves to real code, both refuse until the owner sets a new key; the open public sale still mints without a signature.

## Evidence

- [signedBatchMintTo and SyntheticMint](https://etherscan.io/address/0xa9e739744a99a8497988b5891e53867e54a2fd26#code) recover the signer with ECDSA and require the stored mint or synthesis key.
- The [owner](https://etherscan.io/address/0xf5064ccbf0ab896c01fe1c25e1e3ce96b47bcafb), an account with no code, can replace both keys with setMintRole and setSynthRole.
- One key, [0x88ca…d712](https://etherscan.io/address/0x88ca9aeb98d9bb3b675fb097c88feb36e357d712), holds both roles and has no code.

## Reviewer notes

### Mechanism

The proxy delegates to OMNINFTLogic. signedBatchMintTo (lines 2473-2490) runs the forSale guard (sale window, remaining sale count, supply), then recovers the signer of to, msg.value, quantity, nonce, deadline and the contract address with OpenZeppelin ECDSA.recover and requires it to equal MINT_ROLE (checkMintRole, lines 2240-2250). SyntheticMint (lines 2495-2516) recovers the signer of the token ids and requires SYNTH_ROLE, then burns the ids and mints one. Under EIP-8151 ecrecover returns nothing for an account with real code, recover reverts, and both functions fail. setMintRole and setSynthRole (onlyOwner, lines 2273-2279) replace the keys; owner() is the EIP-1967 admin slot, an account with no code and 23 transactions at the block, which can also upgrade the proxy. At block 26,438,999 saleInfo is start 0, end 1,000,000,000,000, price 0.08 ETH, 89 left, so the sale is open; batchMintTo mints at the sale price with no signature. The contract holds 0.88 ETH, mint proceeds that withdraw (onlyOwner) sends to paymentReceiver.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: both functions call ECDSA.recover only (lines 2484, 2502).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA uses Solidity's ecrecover, which forwards all gas; scan reports no gas constant.
- Ruled out: a closed path: the sale window ends at timestamp 1,000,000,000,000 and 89 sale mints remain, and SyntheticMint has no window; the signer key is set and has no code.
- Ruled out: a direct path for merges: SyntheticMint has no unsigned alternative; for mints, batchMintTo is the unsigned public sale at the sale price.
- Ruled out: replays: the dossier lists no replays and no recoveries in the trace window; nobody called this address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
