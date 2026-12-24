---
id: n2merc721a-599d094c-fixed-signer
format: 2
title: NFTs2Me's fixed fee-waiver signer must not move its account to real code
status: confirmed
severity: INFORMATIONAL
justification: If the key takes real code, collection owners lose the fee waiver and cannot make it vouch; nothing replaces
  it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x599d094cb900f9e9244d0d66ad7bba74b566d0ff"
  name: "N2MERC721A"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x599d094cb900f9e9244d0d66ad7bba74b566d0ff#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: "0x0976c4c8e8532fd3beef364b9a483b38d17d489d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep N2M_SIGNER free of real code before relying on fee waivers; an EIP-7702 delegation still works.
evidence_level: source
checks:
- id: waiver
  source: '0x0000000000a492d5b29b3191f028d5a9a848911a'
  file: contracts/Common.sol
  lines:
  - 296
  - 313
  has: if (signer != N2M_SIGNER) _revert(SignatureMismatch.selector);
  says: removeProtocolFee recovers an ECDSA signature and accepts only N2M_SIGNER before setting _feesRemoved
  for:
  - evidence-1
  - justification
  - what
- id: signer-const
  source: '0x0000000000a492d5b29b3191f028d5a9a848911a'
  file: contracts/Storage.sol
  line: 93
  has: address internal constant N2M_SIGNER = 0x00000000156D54b85de04c897356026a5ff2cBc9;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x00000000156d54b85de04c897356026a5ff2cbc9'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - action
  - justification
- id: whitelist
  source: '0x0000000000a492d5b29b3191f028d5a9a848911a'
  file: contracts/N2MERC721A/ConsecutiveMinting.sol
  line: 297
  has: if (signer != N2M_SIGNER && signer != owner()) _revert(SignatureMismatch.selector);
  says: mintWhitelist also accepts the collection owner's signature
  for:
  - what
- id: who-sends
  source: '0x0000000000a492d5b29b3191f028d5a9a848911a'
  file: contracts/Common.sol
  line: 296
  has: function removeProtocolFee(bytes calldata signature, uint256 fee, address feeReceiver) external payable override
    {
  says: 'removeProtocolFee does not test its sender: any account can send it with the signature'
  for:
  - what
  - justification
  - notes
- id: clone
  bytecode: '0x599d094cb900f9e9244d0d66ad7bba74b566d0ff'
  has: 3d3d3d3d363d3d37363d730000000000a492d5b29b3191f028d5a9a848911a5af43d3d93803e602a57fd5bf3
  says: the runtime is a minimal proxy that delegatecalls to the NFTs2Me implementation
  for:
  - upgradeable
  - evidence-2
  - what
  - evidence-1
- id: fee-on
  call: '0x599d094cb900f9e9244d0d66ad7bba74b566d0ff'
  fn: protocolFee()(uint256)
  is: 500000000000000
  says: 'the protocol fee is still charged at the block: no waiver has been used here'
  for:
  - what
  - justification
- id: owner
  call: '0x599d094cb900f9e9244d0d66ad7bba74b566d0ff'
  fn: owner()(address)
  is: '0x0976c4c8e8532fd3beef364b9a483b38d17d489d'
  says: the collection owner at the block
  for:
  - notes
- id: withdraw-owner
  call: '0x599d094cb900f9e9244d0d66ad7bba74b566d0ff'
  fn: withdraw()()
  from: '0x0976c4c8e8532fd3beef364b9a483b38d17d489d'
  is: ''
  says: the collection owner can withdraw at the block
  for:
  - notes
- id: withdraw-other
  call: '0x599d094cb900f9e9244d0d66ad7bba74b566d0ff'
  fn: withdraw()()
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another account cannot withdraw
  for:
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Clone of a fixed target, no upgrade; the fee is still charged and mints remain, so the constant key's waiver is live; no call replaces the key; owners send it and lose it; the owner is a contract"
  claims: "c2bf77fba26f317db0b907ca94c2ddde0b035683f6a3afd62818d0eeab781bda"
related:
- contract-c448f7d8-fixed-signer
---

## What happens

This NFTs2Me collection drops its protocol fee only on a signature from a key fixed in its code. If that key's account takes real code, collection owners lose the waiver and cannot make it vouch; an EIP-7702 delegation keeps working. Minting with the collection owner's signature still works.

## Evidence

- [removeProtocolFee](https://etherscan.io/address/0x0000000000a492d5b29b3191f028d5a9a848911a#code) recovers the signature with ECDSA and requires the constant N2M_SIGNER.
- [This collection](https://etherscan.io/address/0x599d094cb900f9e9244d0d66ad7bba74b566d0ff#code) is a minimal proxy of that code; the [signer account](https://etherscan.io/address/0x00000000156d54b85de04c897356026a5ff2cbc9) has no code.

## Reviewer notes

### Mechanism

The runtime (44 bytes: 3d3d3d3d363d3d37363d73 + the implementation address + 5af43d3d93803e602a57fd5bf3) delegatecalls everything to 0x0000000000a492d5b29b3191f028d5a9a848911a (no upgrade), the code of the card contract-c448f7d8-fixed-signer. removeProtocolFee (Common.sol 296-324) recovers an ECDSA signature over the fee data and reverts unless it is N2M_SIGNER, a constant (Storage.sol 93). mintWhitelist (ConsecutiveMinting.sol 282-297) accepts N2M_SIGNER or owner(). At the block owner() is 0x0976c4c8e8532fd3beef364b9a483b38d17d489d. Collection owners send the key's signature and lose the fee waiver when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 44 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- upgradeable: no. The 44-byte runtime only delegatecalls the fixed implementation.
- owner() at block 26,690,000: 0x0976c4c8e8532fd3beef364b9a483b38d17d489d
- Routescan for 0x599d094cb900f9e9244d0d66ad7bba74b566d0ff: verified, name N2MERC721A
- value at block 26,690,000: 0.00 ETH + 1 priced token = $0
- Still live: protocolFee() is 0.0005 ETH a mint, so no waiver has been used. 143 of 156 tokens are minted, so later mints still pay the fee. 13 of the rest are reserved, and the owner can release them (unreserveTokens).
- Ruled out: another way to waive the fee: only removeProtocolFee writes _feesRemoved (Common.sol 313), and no function replaces the constant signer.
- Ruled out: an ERC-1271 path for the signer: removeProtocolFee compares the recovered address only (line 312).
- Ruled out: locked funds: withdraw needs no signature and succeeds from the owner at the block.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of contract-c448f7d8-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader; fee state, supply and the clone's fixed target added (#5141).
