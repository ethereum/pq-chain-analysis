---
id: okayartifacts-5988a46c-rotate-signer-before-migrating
format: 2
title: Sale cosigner must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: No cosigner is set and the sale is closed; a key set later stops cosigning once its account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  name: OkayArtifacts
  code: verified
  code_url: https://etherscan.io/address/0x5988a46c633a2bea1a8104f8eada5b4629fc2e78#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbff1c68520f860f983303add6572459a4a85103d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 317
impact: liveness
action: Use a cosigner that answers ERC-1271 or keeps its account free of real code, and rotate it with setCosigner
  before it migrates.
evidence_level: source
checks:
- id: cosign-call
  source: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  file: contracts/okb/base-contracts/ERC721CM.sol
  lines:
  - 374
  - 378
  has: if (_cosigner != address(0)) { assertValidCosign(msg.sender, qty, timestamp, signature); _assertValidTimestamp(timestamp);
    stageTimestamp = timestamp; }
  says: a mint checks the cosigner's signature only when a cosigner is set
  for:
  - what
- id: assert-valid
  source: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  file: contracts/okb/base-contracts/ERC721CM.sol
  lines:
  - 525
  - 529
  has: function assertValidCosign(address minter, uint32 qty, uint64 timestamp, bytes memory signature) public view
    { if (!SignatureChecker.isValidSignatureNow(_cosigner, getCosignDigest(minter, qty, timestamp), signature))
    { revert InvalidCosignSignature(); } }
  says: a cosignature that does not check out makes the mint revert
  for:
  - evidence-1
  - what
- id: sigcheck
  source: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 24
  - 29
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); return (error == ECDSA.RecoverError.NoError
    && recovered == signer) || isValidERC1271SignatureNow(signer, hash, signature);
  says: ECDSA is tried first, and a signer that has code is then asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  file: contracts/okb/base-contracts/ERC721CM.sol
  lines:
  - 121
  - 124
  has: function setCosigner(address cosigner) external onlyOwner { _cosigner = cosigner; emit SetCosigner(cosigner);
    }
  says: only the owner can replace the cosigner key
  for:
  - action
  - justification
  - what
- id: stages-setter
  source: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  file: contracts/okb/base-contracts/ERC721CM.sol
  line: 165
  has: function setStages(MintStageInfo[] calldata newStages) external onlyOwner {
  says: only the owner can install new mint stages
  for:
  - what
- id: withdraw
  source: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  file: contracts/okb/base-contracts/ERC721CM.sol
  lines:
  - 447
  - 452
  has: 'function withdraw() external onlyOwner { uint256 value = address(this).balance; (bool success,) = msg.sender.call{value:
    value}("");'
  says: the owner withdraws all ETH the sale holds
  for:
  - whose
- id: owner
  call: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  fn: owner()(address)
  is: '0xbff1c68520f860f983303add6572459a4a85103d'
  says: the owner that can replace the cosigner and the stages
  for:
  - evidence-3
- id: owner-live
  code: '0xbff1c68520f860f983303add6572459a4a85103d'
  is: empty
  says: the owner is an account with no code, not a contract that cannot call
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xbff1c68520f860f983303add6572459a4a85103d'
  is: 6
  says: the owner has sent transactions, so its key is live
  for:
  - evidence-3
- id: cosigner-unset
  call: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  fn: getCosignDigest(address,uint32,uint64)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1
  reverts_with: '0xa77a9f66'
  says: 'the cosign digest reverts CosignerNotSet: no cosigner key is set'
  for:
  - evidence-2
  - justification
  - what
- id: no-stage
  call: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  fn: getActiveStageFromTimestamp(uint64)(uint256)
  args:
  - 1794969479
  reverts_with: '0xe82a5329'
  says: no sale stage covers the block's own timestamp
  for:
  - evidence-2
- id: mint-closed
  call: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  fn: mint(uint32,uint32,bytes32[],uint64,bytes)
  args:
  - 1
  - 1
  - []
  - 1794969479
  - 0x
  reverts_with: '0xe82a5329'
  says: 'a mint call at the block reverts InvalidStage: the sale cannot run'
  for:
  - evidence-2
  - justification
- id: stage-last
  call: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  fn: getStageInfo(uint256)((uint80,uint32,bytes32,uint24,uint64,uint64),uint32,uint256)
  args:
  - 1
  is:
  - - 80000000000000000
    - 1
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - 1709089200
    - 1709175600
  - 0
  - 2750
  says: the last stage's window closed on 29 February 2024
  for:
  - what
- id: nstages
  call: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  fn: getNumberStages()(uint256)
  is: 2
  says: the collection has two mint stages, so the second is the last
  for:
  - what
- id: validator
  call: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  fn: getTransferValidator()(address)
  is: '0x721c00182a990771244d7a71b9fa2ea789a3b433'
  says: the transfer validator is a contract the token calls, not a signing key
  for:
  - notes
- id: supply
  call: '0x5988a46c633a2bea1a8104f8eada5b4629fc2e78'
  fn: totalSupply()(uint256)
  is: 2067
  says: 2,067 of the 9,999 tokens are minted, so supply is left
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5988a46c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OkayArtifacts, verified, holds $0 (withdraw pays all ETH to the owner, so whose is operator). The
    sale''s cosigner is unset (getCosignDigest reverts CosignerNotSet) and both mint stages ended in February 2024
    (stage 0 on 2024-02-28, stage 1 on 2024-02-29), so the card is a dormant notice; the owner 0xbff1c685… (no code,
    nonce 6) can call setCosigner and setStages, so it can reopen. OpenZeppelin SignatureChecker tries ECDSA first
    and then ERC-1271 with the full signature, and a 7702 delegation still recovers, so only a cosigner whose account
    takes real code without ERC-1271 is refused. PQ-17, INFORMATIONAL, liveness. The refuter agreed. Whether a cosigner
    was ever set earlier is not readable without logs and the card does not claim either way.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureChecker tries ecdsa then ERC-1271 for a code cosigner, the card states the dormancy it read (cosigner unset, stages ended February 2024), and the live owner can set both again."
  claims: "076819d701627a51ccf74f133b5391ef33c5cee54bf2187257e6105bf9ddfecd"
related: []
---

## What happens

This NFT sale can require a cosigner's signature from a key the owner stores. No cosigner is set and both sale stages ended in February 2024; the owner can still set a key and new stages. A key whose account takes real code stops cosigning, unless it answers ERC-1271; mints revert until replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0x5988a46c633a2bea1a8104f8eada5b4629fc2e78#code) recovers a mint's cosignature with ECDSA, then asks a cosigner with real code through ERC-1271; a cosigner holding an EIP-7702 delegation still recovers.
- At block 26,438,999 the [contract](https://etherscan.io/address/0x5988a46c633a2bea1a8104f8eada5b4629fc2e78#readContract) reverts CosignerNotSet on its cosign digest and InvalidStage on a mint.
- Its [owner](https://etherscan.io/address/0xbff1c68520f860f983303add6572459a4a85103d) has no code and has sent transactions, so it can set a new cosigner and new stages.

## Reviewer notes

### Mechanism

mint calls _mintInternal (ERC721CM.sol 363-378): when _cosigner is not zero it calls assertValidCosign with the caller, qty, timestamp and signature. getCosignDigest (515-520) hashes this contract, the minter, qty, _cosigner, the timestamp, the chain id and the minter's mint count into an eth-signed message, and assertValidCosign (525-529) checks it with SignatureChecker.isValidSignatureNow: ECDSA.tryRecover first, then a staticcall isValidSignature on the cosigner (ERC-1271). Under EIP-8151 ecrecover returns no address for an account with real code, so such a cosigner is accepted only if it answers ERC-1271; otherwise the mint reverts InvalidCosignSignature. setCosigner (121-124) and setStages (165) are onlyOwner, so the owner alone replaces the key and opens a sale. At the block _cosigner is zero (getCosignDigest reverts CosignerNotSet), both stages ended in February 2024 and mint reverts InvalidStage; the owner 0xbff1c68520f860f983303add6572459a4a85103d is an account with no code and a nonce of 6, so it can set a key and stages again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the transfer validator 0x721c00182a990771244d7a71b9fa2ea789a3b433 is a contract this token calls for transfer policy, not a signing key: nothing is recovered against it, and the only recovery in the verified source is the cosignature check.
- Ruled out: an EIP-7702 delegation is not real code and still recovers, so a cosigner that holds one keeps signing; only a cosigner whose account takes real code and does not answer ERC-1271 is refused.
- Ruled out: the cosign path is not closed for good: the owner is a live account with no code and setCosigner and setStages are onlyOwner, so the card states the dormancy instead of removing the row.
- Ruled out: no replay of this code is in the dossier's record (its family lists none) and the latest transactions are setApprovalForAll calls, so the evidence is the verified source and reads at the block.
- Ruled out: no ERC-1271-only design rules the issue out: ECDSA is tried before ERC-1271, so a key whose account takes real code loses the ECDSA match and then depends on the ERC-1271 call.
- Ruled out: the transfer validator, the crossmint address and the dog contract are addresses the sale calls, not keys it recovers, and none of them is checked by a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
