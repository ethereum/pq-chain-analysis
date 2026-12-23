---
id: confidentialwrapper-ae0207c7-sender-gas-limits
format: 2
title: Confidential USDT unwraps finalized with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real finalizeUnwrap fails at its sender's gas limit under the change; the same call with more gas
  succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  name: ConfidentialWrapper
  code: verified
  code_url: https://etherscan.io/address/0x2abad2203eba104b52cf040cccfa100df15687f8#code
  proxy_of: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
value:
  usd: 6093117
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate finalizeUnwrap gas limits: this call used 21,700 more gas and still failed at its 450,628 limit.'
evidence_level: executed
checks:
- id: finalize
  source: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  file: contracts/ConfidentialWrapper.sol
  lines:
  - 479
  - 483
  has: ) public virtual override whenNotPaused {
  says: finalizeUnwrap is public, with no check on the caller
  for:
  - action
  - what
- id: checksig
  source: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  file: contracts/extensions/ERC7984ERC20WrapperUpgradeable.sol
  line: 161
  has: FHE.checkSignatures(handles, cleartexts, decryptionProof);
  says: the decryption proof's signatures are checked before the payout
  for:
  - what
- id: payout
  source: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  file: contracts/extensions/ERC7984ERC20WrapperUpgradeable.sol
  line: 163
  has: SafeERC20.safeTransfer(IERC20(underlying()), to, unwrapAmountCleartext * rate());
  says: the underlying token goes to the unwrap requester
  for:
  - what
- id: kms
  source: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  file: '@fhevm/solidity/lib/FHE.sol'
  line: 9714
  has: IKMSVerifier($.KMSVerifierAddress).verifyDecryptionEIP712KMSSignatures(
  says: the check is a plain external call to the KMS verifier, forwarding all gas
  for:
  - evidence-2
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  is: 6099162038551
  says: the wrapper holds 6,099,162 USDT
  for:
  - whose
- id: supply
  call: '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  fn: inferredTotalSupply()(uint256)
  is: 6099162038551
  says: the USDT held equals the wrapped supply, so it is the holders' deposits
  for:
  - whose
- id: paused
  call: '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  fn: paused()(bool)
  is: false
  says: the wrapper is not paused
  for:
  - notes
- id: tx
  tx: '0xed1ebfded12bbba9cd163f472d5504d146783ba4b0f0f1ad137f2a8790761734'
  to: '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  ok: true
  says: the call went directly to this wrapper and succeeded
  for:
  - evidence-1
- id: replay-today
  replay: '0xed1ebfded12bbba9cd163f472d5504d146783ba4b0f0f1ad137f2a8790761734'
  run: today
  ok: true
  says: the engine reproduces the real receipt
  for:
  - evidence-1
- id: replay-8151
  replay: '0xed1ebfded12bbba9cd163f472d5504d146783ba4b0f0f1ad137f2a8790761734'
  run: eip8151
  ok: false
  says: under EIP-8151, with its own gas limit, the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replay-more
  replay: '0xed1ebfded12bbba9cd163f472d5504d146783ba4b0f0f1ad137f2a8790761734'
  run: eip8151_more_gas
  ok: true
  says: under EIP-8151 with 300,000 more gas the call succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s commit: a successful recovery costs 200 gas more warm, 3,100 more cold'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae0207c7, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ConfidentialWrapper: a real transaction (0xed1ebfde) passes today, reverts under EIP-8151 and passes
    with more gas: the sender''s gas limit, which the sender raises: LOW PQ-18 (the study''s replay runs added to
    the dossier by the reader). Refuter agreed.'
related:
- confidentialwrapper-ae0207c7-kms-decryption-proof
---

## What happens

finalizeUnwrap pays out USDT to the unwrap requester once the KMS verifier contract accepts the decryption proof's ECDSA signatures. Anyone can call it; under EIP-8151 a real call sent with today's gas limit fails, and the same call with more gas succeeds.

## Evidence

- [This finalizeUnwrap](https://etherscan.io/tx/0xed1ebfded12bbba9cd163f472d5504d146783ba4b0f0f1ad137f2a8790761734) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.
- [The wrapper](https://etherscan.io/address/0x2abad2203eba104b52cf040cccfa100df15687f8#code) checks the proof through a plain call to the KMS verifier, with all remaining gas.

## Reviewer notes

### Mechanism

finalizeUnwrap (ConfidentialWrapper.sol, line 479) checks the block lists and calls the base finalizeUnwrap (ERC7984ERC20WrapperUpgradeable.sol, line 144), which calls FHE.checkSignatures (line 161). That makes a plain external call to the KMS verifier's verifyDecryptionEIP712KMSSignatures (FHE.sol, line 9714), which recovers the KMS signers' ECDSA signatures, and then transfers the USDT to the requester (line 163). In the engine, transaction 0xed1ebfde used 426,887 gas today; under EIP-8151 with its own 450,628 limit it reverts after 443,850 gas, and with 300,000 more gas it succeeds using 448,587.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the call to the KMS verifier forwards all gas (FHE.sol, line 9714) and the replay with 300,000 more gas succeeds.
- Ruled out: a paused wrapper: paused() is false at the block, so finalizeUnwrap runs.
- Ruled out: the KMS signers moving to real code (engine run eip8151_signer_code also reverts): a migration notice for the KMS verifier's own row, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
