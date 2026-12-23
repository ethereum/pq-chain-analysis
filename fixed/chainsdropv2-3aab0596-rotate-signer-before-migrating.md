---
id: chainsdropv2-3aab0596-rotate-signer-before-migrating
format: 2
title: ChainsDrop V2 claims stop if its system key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the system key's account takes real code; the owner can then set a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  name: ChainsDropV2
  code: verified
  code_url: https://etherscan.io/address/0x3aab05966d7cb4247480074bbeb125e0298b8837#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f6dbd73df7470e8166e84c3e91a88150918eec8'
value:
  usd: 632
  whose: operator
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the system key with setSystemAddress before moving its account to real code, or close claims.
evidence_level: source
checks:
- id: recover
  source: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  file: contracts/ChainsDropV2.sol
  line: 215
  has: return signedHash.recover(signature) == systemAddress;
  says: the recovered address must equal the stored systemAddress
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  file: contracts/ChainsDropV2.sol
  line: 67
  has: require(isValidSignature(keccak256(abi.encodePacked(msg.sender, _ownedCount)), _signature)
  says: claim requires a valid system signature over the caller and its count
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  file: contracts/ChainsDropV2.sol
  lines:
  - 200
  - 202
  has: function setSystemAddress(address _systemAddress) external onlyOwner {
  says: the owner can replace the system key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: closeclaim
  source: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  file: contracts/ChainsDropV2.sol
  lines:
  - 184
  - 186
  has: function setClaimIsOpen(bool _val) external onlyOwner {
  says: the owner can close claims
  for:
  - action
- id: signer
  call: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  fn: systemAddress()(address)
  is: '0xc7c90983ca76b2e53472987ce10ca166575e9414'
  says: the system key is set at the block
  for:
  - evidence-1
  - what
- id: owner
  call: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  fn: owner()(address)
  is: '0x6f6dbd73df7470e8166e84c3e91a88150918eec8'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x6f6dbd73df7470e8166e84c3e91a88150918eec8'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x6f6dbd73df7470e8166e84c3e91a88150918eec8'
  min: 73
  says: the owner has sent transactions, so it is live
  for:
  - action
  - justification
  - what
- id: claimopen
  call: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  fn: claimIsOpen()(bool)
  is: 'true'
  says: claiming is open at the block
  for:
  - what
- id: lastclaim
  tx: '0xa9136bd65eea76a94cee9545a1bb1380b94031b1da71dcf6fc732d0105206552'
  to: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  ok: true
  says: a claim succeeded in July 2023, the latest one found
  for:
  - evidence-3
  - what
- id: withdraw
  source: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  file: contracts/ChainsDropV2.sol
  line: 221
  has: 'payable(teamAddress).call{value: address(this).balance}'
  says: only the owner withdraws the ETH, to the team address
  for:
  - whose
- id: paid
  source: '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  file: contracts/ChainsDropV2.sol
  line: 145
  has: require(_amount * price == msg.value
  says: the ETH held comes from paid mints
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3aab05966d7cb4247480074bbeb125e0298b8837'
  is: '350000000000000000'
  says: the contract holds 0.35 ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChainsDropV2 (verified): a claim succeeds only if its signature recovers the stored systemAddress
    (single ECDSA path, no ERC-1271), and the owner, a live account with no code, can replace it with setSystemAddress.
    A key that takes real code fails every claim until then: a migration notice (PQ-17), re-rated from the old LOW
    to INFORMATIONAL, impact liveness. Claiming is open. The refuter was unsure only of ''the latest claim was in
    July 2023'', which nothing backs between blocks 24,700,000 and 26,339,000; the reader reworded it to the latest
    known claim, with that transaction as evidence of a claim. No copies.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs recover == stored systemAddress (ChainsDropV2.sol:67,215), owner-only setSystemAddress replaces it (200-202), and the node confirms the key, a live owner and an open claim"
  claims: "edad9f6c8c289bb8ebf14894e0bec31335d31acf1bfb2e31fdc4bea8c2383445"
related: []
---

## What happens

Holders claim tokens with a signature that must recover to one stored system key, which the owner can replace. Claiming is open; its latest known claim is from July 2023. If that key's account takes real code, every claim fails until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x3aab05966d7cb4247480074bbeb125e0298b8837#code) recovers the claim signature with ECDSA and requires it to equal the stored systemAddress.
- [setSystemAddress](https://etherscan.io/address/0x3aab05966d7cb4247480074bbeb125e0298b8837#code) lets the owner, an account without code, replace that key.
- [A claim](https://etherscan.io/tx/0xa9136bd65eea76a94cee9545a1bb1380b94031b1da71dcf6fc732d0105206552) succeeded in July 2023.

## Reviewer notes

### Mechanism

claim (ChainsDropV2.sol, lines 54-87) requires claimIsOpen, marks the sender as claimed and calls isValidSignature over keccak256(sender, ownedCount) (line 67); isValidSignature (lines 212-216) applies the eth-signed-message prefix, recovers with OpenZeppelin ECDSA and requires the result to equal systemAddress. With nothing returned by the precompile, ECDSA.recover reverts, so the claim reverts. setSystemAddress (lines 200-202) is onlyOwner; the owner at the block is an account without code that has sent 73 transactions. systemAddress at the block is 0xc7c9…9414, an account without code and with nonce 0 (it signs off chain). claimIsOpen, freeClaimIsOpen and paidMintIsOpen are all true at the block. The claim mints ERC-1155 tiers to the caller; the 0.35 ETH held are paid-mint proceeds that only the owner withdraws, to the team address (line 221).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: isValidSignature has none (lines 212-216).
- Ruled out: a direct path for the claimer: none; the owner's airdrop (line 155) can mint any token id to any address, so the team can serve claimers by hand, but no claimer can.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas; the scanner reports no constant gas.
- Ruled out: closed for good: claimIsOpen is true at the block and the owner is a live account; the Blockscout list of transactions to this address shows no claim (selector 0x35185c65) after block 17,738,587 (July 2023), so the path is dormant, not closed.
- Ruled out: copies: the dossier lists none; the code family has one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
