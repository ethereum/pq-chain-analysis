---
id: sol3mates-bcdc1654-fixed-signer
format: 2
title: Sol3Mates signed mint refuses its fixed signer once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the mint signer moves its account to real code; its sale is closed and the owner can
  still airdrop.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  name: Sol3Mates
  code: verified
  code_url: https://etherscan.io/address/0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc396c8c264f16b9ab0ec2b0314e0088f16e27347'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint signer a plain account while signed sales run; before it moves to real code, deploy a new
  contract or use airdrop.
evidence_level: source
checks:
- id: recover
  source: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  file: contracts/library/Neutron.sol
  line: 384
  has: isTrustedSigner = i_signerAddress == ECDSA.recover(messageHash, signature);
  says: the voucher's signer is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immut
  source: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  file: contracts/library/Neutron.sol
  lines:
  - 70
  - 90
  has: i_signerAddress = signerAddress;
  says: the signer is an immutable set only in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerconst
  call: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  fn: getSignatureData()(bytes8,address)
  is:
  - '0x67a95d40d901ae1a'
  - '0x3dD6175Fa612Ca0C95B810E487736108e4E53C1a'
  says: the trusted signer at the block is 0x3dD6175Fa612Ca0C95B810E487736108e4E53C1a
  for:
  - action
  - what
- id: signercode
  code: '0x3dd6175fa612ca0c95b810e487736108e4e53c1a'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: untrusted
  source: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  file: contracts/library/Neutron.sol
  lines:
  - 120
  - 121
  has: revert Neutron__UntrustedSigner();
  says: mint reverts when the recovered address is not the signer
  for:
  - what
- id: pay
  source: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  file: contracts/library/Neutron.sol
  line: 106
  has: if (msg.value != config.weiTokenPrice * quantity) revert Neutron__WrongEtherAmmount();
  says: the buyer pays the stage price times the quantity
  for:
  - what
- id: mintto
  source: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  file: contracts/library/Neutron.sol
  line: 127
  has: _safeMint(msg.sender, quantity);
  says: a passing mint mints the tokens to the caller
  for:
  - what
- id: withdraw
  source: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  file: contracts/library/Neutron.sol
  lines:
  - 135
  - 142
  has: function withdraw(address payable to) external onlyOwner {
  says: only the owner withdraws the sale proceeds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
- id: owner
  call: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  fn: owner()(address)
  is: '0xc396c8c264f16b9ab0ec2b0314e0088f16e27347'
  says: the owner at the block
  for:
  - what
  - whose
- id: ownercode
  code: '0xc396c8c264f16b9ab0ec2b0314e0088f16e27347'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0xc396c8c264f16b9ab0ec2b0314e0088f16e27347'
  min: 32
  says: the owner has sent transactions
  for:
  - notes
- id: closed
  call: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  fn: getCurrentSaleStageIndex()(uint16)
  reverts_with: '0x9fa2ea1c'
  says: no sale stage is open at the block (Neutron__NoSaleStageActive)
  for:
  - evidence-2
  - justification
  - what
- id: stages
  call: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  fn: getSaleStagesCount()(uint256)
  is: 2
  says: the contract has two sale stages
  for:
  - evidence-2
  - what
- id: stage1
  call: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  fn: getSaleStageConfig(uint16)(uint32,uint32,uint16,uint16,uint16,uint256)
  args:
  - 1
  is:
  - 1683259200
  - 1686628800
  - 7194
  - 7500
  - 34
  - 30000000000000000
  says: the last stage ended at 1686628800 (2023-06-13)
  for:
  - evidence-2
  - what
- id: addstage
  source: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  file: contracts/library/Neutron.sol
  lines:
  - 163
  - 172
  has: function addSaleStage(SaleStageConfig calldata config) external onlyOwner {
  says: the owner can add a sale stage
  for:
  - action
  - what
- id: airdrop
  source: '0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13'
  file: contracts/library/Neutron.sol
  lines:
  - 150
  - 156
  has: function airdrop(address[] calldata airdropTo, uint256[] calldata quantity) external onlyOwner {
  says: the owner mints to any address without a signature
  for:
  - action
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcdc1654, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Sol3Mates: mint accepts only vouchers from an immutable signer (ecrecover only, no ERC-1271), with
    no caller gate; both sale stages ended in 2023, but the live owner can add a stage or airdrop; 0 ETH held, owner-only
    withdraw (whose operator). PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s PQ-17 ruling of
    2026-12-19. Refuter agrees; no corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Sol3Mates: mint accepts only vouchers from an immutable signer (ecrecover only, no ERC-1271), with no caller gate; both sale stages ended in 2023, but"
  claims: "ee048acd30cc12d37ac94fe4d9465a91a75542b69c23f22f243f4cffa02ef049"
related: []
---

## What happens

Sol3Mates mints NFTs to buyers who pay the stage price and submit a voucher signed by one key fixed at deployment. If that key's account takes real code, every voucher fails and buyers cannot make it vouch; an EIP-7702 delegation keeps working. No sale stage is open today; the owner can add one.

## Evidence

- [_isTrustedSigner](https://sourcify.dev/server/repo-ui/1/0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13) compares the recovered address with the immutable signer set only in the constructor.
- [getCurrentSaleStageIndex](https://etherscan.io/address/0xbcdc1654c2bae43913be8fa4aa8d11ab81e10f13#readContract) reverts: neither of the two sale stages is open; the last ended in June 2023.

## Reviewer notes

### Mechanism

mint (Neutron.sol, lines 98-128) requires msg.value equal to the stage price times quantity, checks the message hash against salt, caller, chain id, stage index, quantity and nonce, then requires _isTrustedSigner (line 384): i_signerAddress == ECDSA.recover(messageHash, signature). i_signerAddress is immutable (line 70) and set only in the constructor (line 89) to 0x3dD6175Fa612Ca0C95B810E487736108e4E53C1a (Sol3Mates.sol line 36); getSignatureData returns it at the block. No function replaces it and the contract is not a proxy. The buyer sends mint; the signer only signs off chain, so a vouch needs the signer's code to run in the buyer's transaction, which the buyer cannot arrange. Sale proceeds stay in the contract until the owner calls withdraw (onlyOwner, lines 135-142); the ETH balance is 0 at the block. The owner (an account with no code, nonce 32) can add or edit sale stages and airdrop tokens without a signature; crossmintMint mints without a signature only from the set crossmint address during the public stage.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _isTrustedSigner is a single ECDSA.recover comparison (line 384).
- Ruled out: a key that is already a contract: the signer address has no code and nonce 0 at the block.
- Ruled out: path closed for good: no stage is open, but the owner is a live account that can call addSaleStage or editSaleStage, so the signed mint can reopen.
- Ruled out: a direct path for buyers: airdrop and crossmintMint mint without the signer, but only the owner or the crossmint address can call them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
