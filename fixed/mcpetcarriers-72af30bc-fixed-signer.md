---
id: mcpetcarriers-72af30bc-fixed-signer
format: 2
title: MC Pet Carriers claims and redeems stop if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; carriers stay transferable and the contract
  holds no ETH.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72af30bc8bce46a3f38879a08fbcecd1326b107f'
  name: MCPetCarriers
  code: verified
  code_url: https://etherscan.io/address/0x72af30bc8bce46a3f38879a08fbcecd1326b107f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfbc7ab8ecfb1e0a6741876a9be8414ecb8d62954'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep SIGNER 0x918d…2912 as a plain account or an EIP-7702 delegation while claims or redeems are open, since
  no function can replace it.
evidence_level: source
checks:
- id: claim
  source: '0x72af30bc8bce46a3f38879a08fbcecd1326b107f'
  file: MCPetCarriers.sol
  has: require(checkClaimSignature(msg.sender, signature, userMaxAllowance), "Signature invalid");
  says: claim needs SIGNER's signature
  lines:
  - 106
  - 108
  for:
  - justification
  - what
- id: redeem
  source: '0x72af30bc8bce46a3f38879a08fbcecd1326b107f'
  file: MCPetCarriers.sol
  has: return recoverSigner(ethSignedMessageHash, signature) == SIGNER;
  says: redeem needs SIGNER's signature
  lines:
  - 88
  - 98
  for:
  - evidence-1
  - justification
  - what
- id: const
  source: '0x72af30bc8bce46a3f38879a08fbcecd1326b107f'
  file: MCPetCarriers.sol
  has: address public constant SIGNER = 0x918de5F6A7411219D7ea785DCe2d5D6B120B2912;
  says: SIGNER is a constant
  line: 30
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin
  source: '0x72af30bc8bce46a3f38879a08fbcecd1326b107f'
  file: MCPetCarriers.sol
  has: function adminClaimCarrier(uint256[] calldata quantities, address[] calldata recipients) external onlyOwner
    {
  says: the owner mints without a signature
  lines:
  - 128
  - 139
  for:
  - what
- id: cd
  call: '0x72af30bc8bce46a3f38879a08fbcecd1326b107f'
  fn: claimingDisabled()(bool)
  is: 'false'
  says: claims are open
  for:
  - action
  - what
- id: rd
  call: '0x72af30bc8bce46a3f38879a08fbcecd1326b107f'
  fn: redeemingDisabled()(bool)
  is: 'false'
  says: redeems are open
  for:
  - action
  - what
- id: owner
  call: '0x72af30bc8bce46a3f38879a08fbcecd1326b107f'
  fn: owner()(address)
  is: '0xfbc7ab8ecfb1e0a6741876a9be8414ecb8d62954'
  says: owner
  for:
  - what
- id: ownercode
  code: '0xfbc7ab8ecfb1e0a6741876a9be8414ecb8d62954'
  is: empty
  says: owner has no code
  for:
  - what
- id: sigcode
  code: '0x918de5f6a7411219d7ea785dce2d5d6b120b2912'
  is: empty
  says: SIGNER has no code today
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  is: '0'
  says: the contract holds no ETH
  args:
  - '0x72af30bc8bce46a3f38879a08fbcecd1326b107f'
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-72af30bc, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MC Pet Carriers: claims and redeems need the constant SIGNER; the owner''s adminClaimCarrier
    mints without a signature; the vault holds 379 cats approved to it: a migration notice. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. Refuter agreed.'
related: []
---

## What happens

claimCarrier and redeemCarrier, both open at the block, run only with a signature of SIGNER, a constant. If SIGNER's account takes real code, both stop; the owner can still mint with adminClaimCarrier. An EIP-7702 delegation keeps working.

## Evidence

- [checkRedeemSignature](https://etherscan.io/address/0x72af30bc8bce46a3f38879a08fbcecd1326b107f#code) compares the recovered address with the constant SIGNER.

## Reviewer notes

### Mechanism

claimCarrier (lines 106-125) requires checkClaimSignature, and redeemCarrier (lines 95-103) requires checkRedeemSignature; both (lines 82-92) recover with ecrecover and compare with the constant SIGNER (line 30). Redeem burns the carriers and moves cats from MASTERCATS_VAULT to the caller. No function changes SIGNER. adminClaimCarrier (onlyOwner) mints without a signature; nothing else redeems.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: plain ecrecover only.
- Ruled out: a direct path for SIGNER: neither function compares the caller with SIGNER.
- Ruled out: closed for good: claimingDisabled and redeemingDisabled are false.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
