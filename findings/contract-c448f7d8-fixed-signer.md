---
id: contract-c448f7d8-fixed-signer
format: 2
title: NFTs2Me's fixed fee-waiver signer must not move its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, collection owners lose the fee waiver and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc448f7d8745e6bc30bb2b54ffdc1b8f9534d2c6b'
  name: "N2MERC721A"
  code: verified
  code_url: https://etherscan.io/address/0xc448f7d8745e6bc30bb2b54ffdc1b8f9534d2c6b#code
  copies: 897
  family: 82ef4795d9a1a7933140d72f821fa736
  upgradeable: 'no'
  admin: '0x06c920f352c567830df836670b568bbc21a7764d'
value:
  usd: 27
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep N2M_SIGNER free of real code before relying on fee waivers; an EIP-7702 delegation still works.
evidence_level: source
checks:
- id: clone
  bytecode: '0xc448f7d8745e6bc30bb2b54ffdc1b8f9534d2c6b'
  has: 3d3d3d3d363d3d37363d730000000000a492d5b29b3191f028d5a9a848911a5af43d3d93803e602a57fd5bf3
  says: the runtime is a minimal proxy that delegatecalls to the NFTs2Me implementation
  for:
  - upgradeable
  - what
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
- id: withdraw-src
  source: '0x0000000000a492d5b29b3191f028d5a9a848911a'
  file: contracts/Common.sol
  line: 405
  has: function withdraw() external payable override nonReentrant onlyOwner {
  says: withdraw is owner-only and needs no signature
  for:
  - whose
- id: withdraw-owner
  call: '0xc448f7d8745e6bc30bb2b54ffdc1b8f9534d2c6b'
  fn: withdraw()()
  from: '0x06c920f352c567830df836670b568bbc21a7764d'
  is: ''
  says: the collection owner can withdraw at the block
  for:
  - justification
  - what
  - whose
- id: withdraw-other
  call: '0xc448f7d8745e6bc30bb2b54ffdc1b8f9534d2c6b'
  fn: withdraw()()
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another account cannot withdraw
  for:
  - whose
- id: "who-sends"
  source: "0x0000000000a492d5b29b3191f028d5a9a848911a"
  file: "contracts/Common.sol"
  line: 296
  has: "function removeProtocolFee(bytes calldata signature, uint256 fee, address feeReceiver) external payable override {"
  says: "removeProtocolFee does not test its sender: any account can send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c448f7d8, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFTs2Me clone: an optional fee waiver is gated by a signer fixed in the implementation,
    no rotation; the owner withdraws without a signature: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter
    agreed.'
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fee waiver's fixed-signer ECDSA check read in verified source, the owner's alternative signature, the code-less signer and the owner-only withdraw are checked"
  claims: "5cb2318672cd276910a5083af939503ebfa9fe1ddfd137776c6cb0c431feb712"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collection owners hold the key's signature and lose the fee waiver; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "0150a02e7ed183f9c5e452f69cf83891860efd9bb0604c4b92546d5e524684f6"
related: []
---

## What happens

This NFTs2Me collection drops its protocol fee only on a signature from a key fixed in its code. If that key's account takes real code, collection owners lose the waiver and cannot make it vouch; an EIP-7702 delegation keeps working. Minting with the collection owner's signature still works.

## Evidence

- [removeProtocolFee](https://etherscan.io/address/0x0000000000a492d5b29b3191f028d5a9a848911a#code) recovers the signature with ECDSA and requires the constant N2M_SIGNER.

## Reviewer notes

### Mechanism

The address's runtime (44 bytes: 3d3d3d3d363d3d37363d73 + the implementation address + 5af43d3d93803e602a57fd5bf3) is a minimal-proxy pattern that delegatecalls everything to 0x0000000000a492d5b29b3191f028d5a9a848911a (no upgrade). removeProtocolFee (Common.sol 296-324) recovers an ECDSA signature over the fee data and reverts unless it is N2M_SIGNER, a constant (Storage.sol 93); it sets _feesRemoved. mintWhitelist (ConsecutiveMinting.sol 282-297) accepts N2M_SIGNER or owner(). withdraw (Common.sol 405) is onlyOwner, no signature. owner() is read from the factory; at the block it is 0x06c920f352c567830df836670b568bbc21a7764d, an account without code, and withdraw succeeds from it. Amended text: collection owners send the key's signature and lose the fee waiver when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 897 addresses run this code.
- Ruled out: an ERC-1271 path for the signer: removeProtocolFee compares the recovered address only (line 312).
- Ruled out: locked funds: withdraw needs no signature and succeeds from the owner at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
