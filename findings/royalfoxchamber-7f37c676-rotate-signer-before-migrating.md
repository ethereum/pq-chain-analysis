---
id: royalfoxchamber-7f37c676-rotate-signer-before-migrating
format: 2
title: NFT sale stops minting if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  name: RoyalFoxChamber
  code: verified
  code_url: https://etherscan.io/address/0x7f37c676629940da75a3c26006389c0ac454fa4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3295581d9b25310560b8e4b137392662d54927f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: sale
  call: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  fn: saleState()(uint256)
  is: 2
  says: the sale state at the block is 2
  for:
  - evidence-3
  - what
- id: states
  source: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  file: contracts/RoyalFoxChamber.sol
  line: 23
  has: // 0 = NOT LIVE, 1 = PRESALE, 2 = PUBLIC SALE
  says: saleState 2 is the public sale
  for:
  - evidence-3
  - what
- id: buy
  source: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  file: contracts/RoyalFoxChamber.sol
  lines:
  - 44
  - 53
  has: require(_isValidSignature(msg.sender, max, sig), "Invalid sig")
  says: buy requires a valid signature from _isValidSignature
  for:
  - evidence-1
  - what
- id: buy-live
  call: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  fn: buy(uint256,uint256,bytes)
  args:
  - '1'
  - '1'
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Insufficient eth
  says: a buy call at the block passes the sale and supply checks and reverts at the price check
  for:
  - what
- id: ecdsa
  source: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  file: contracts/RoyalFoxChamber.sol
  line: 96
  has: return ECDSA.recover(digest, signature) == signerAddress;
  says: the recovered address is compared with the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 173
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: ecrecover returning address(0) becomes an InvalidSignature error
  for:
  - what
- id: recover
  source: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 99
  - 103
  has: _throwError(error);
  says: ECDSA.recover throws the error returned by tryRecover
  for:
  - what
- id: throw
  source: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 24
  has: 'revert("ECDSA: invalid signature");'
  says: 'an invalid recovery reverts with ECDSA: invalid signature'
  for:
  - what
- id: setter
  source: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  file: contracts/RoyalFoxChamber.sol
  lines:
  - 102
  - 104
  has: function setSigner(address _signerAddress) external onlyOwner
  says: setSigner, callable only by the owner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  fn: owner()(address)
  is: '0x3295581d9b25310560b8e4b137392662d54927f4'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x3295581d9b25310560b8e4b137392662d54927f4'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  fn: signerAddress()(address)
  is: '0x0efd25fde569791b35eade88c88ba9ba0e3d95d9'
  says: the stored signer address at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: signercode
  code: '0x0efd25fde569791b35eade88c88ba9ba0e3d95d9'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x7f37c676629940da75a3c26006389c0ac454fa4e'
  fn: totalSupply()(uint256)
  is: 222
  says: 222 tokens are minted at the block, below the 7,777 cap
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7f37c676, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: RoyalFoxChamber 0x7f37c676629940da75a3c26006389c0ac454fa4e''s buy requires
    ECDSA.recover(digest, sig) == signerAddress (RoyalFoxChamber.sol 96); setSigner is onlyOwner (102-104) and the
    owner 0x3295...27f4 (EOA, nonce 20) can call it. The signer 0x0efd...95d9 has no code at the block; saleState
    is 2 and supply 222. ECDSA.recover reverts when ecrecover returns address(0). Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy's ECDSA.recover(digest,sig)==signerAddress (RoyalFoxChamber.sol:96) with setSigner onlyOwner (102-104); saleState 2, supply 222, signer codeless at block: PQ-17 notice holds."
  claims: "da4c21a181f21fdbe751c4f68bd786dd1e9d545826b4fa36a5e6422d6671b257"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy's ECDSA.recover(digest,sig)==signerAddress (RoyalFoxChamber.sol:96) with setSigner onlyOwner (102-104); saleState 2, supply 222, signer codeless at block: PQ-17 notice holds."
  claims: "da4c21a181f21fdbe751c4f68bd786dd1e9d545826b4fa36a5e6422d6671b257"
related: []
---

## What happens

The NFT sale is live at the block; buying requires an ECDSA signature that recovers to the stored signer address. If that signer's account takes real code, ecrecover returns nothing and purchases revert until the owner replaces the key with setSigner; an EIP-7702 delegation keeps working.

## Evidence

- [buy](https://etherscan.io/address/0x7f37c676629940da75a3c26006389c0ac454fa4e#code) requires a signature that ECDSA.recover recovers to the stored signer address.
- [setSigner](https://etherscan.io/address/0x7f37c676629940da75a3c26006389c0ac454fa4e#code) replaces the signer and is onlyOwner; the [owner](https://etherscan.io/address/0x3295581d9b25310560b8e4b137392662d54927f4) at the block is 0x3295…27f4.
- At the block [saleState](https://etherscan.io/address/0x7f37c676629940da75a3c26006389c0ac454fa4e#code) is 2 (public sale) and the [stored signer](https://etherscan.io/address/0x0efd25fde569791b35eade88c88ba9ba0e3d95d9) 0x0efd…95d9 has no code.

## Reviewer notes

### Mechanism

RoyalFoxChamber is an ERC721 sale contract. buy(count, max, sig) requires saleState != 0, supply and price, then calls _isValidSignature(msg.sender, max, sig) (RoyalFoxChamber.sol lines 44-53). _isValidSignature builds the EIP-712 digest and returns ECDSA.recover(digest, signature) == signerAddress (lines 88-97). OpenZeppelin ECDSA.recover calls ecrecover and reverts with 'ECDSA: invalid signature' when the recovered address is address(0) (ECDSA.sol lines 99-103, 170-173, 24). signerAddress is set in the constructor and replaced by setSigner, which is onlyOwner (lines 102-104). At block 26,438,999: owner() is 0x3295581d9b25310560b8e4b137392662d54927f4, an EOA with nonce 20; signerAddress() is 0x0efd25fde569791b35eade88c88ba9ba0e3d95d9, an EOA that has sent no transaction and has no code; saleState() is 2; totalSupply() is 222; giftCount() is 77. Under EIP-8151, ecrecover returns nothing when the recovered account has real code, so a signature from this signer recovers address(0), ECDSA.recover reverts, and buy reverts for every caller until the owner calls setSigner with a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the source makes no isValidSignature call; _isValidSignature compares ECDSA.recover(digest, signature) with signerAddress (RoyalFoxChamber.sol line 96).
- Ruled out: Second signed path: signerAddress is read only at line 96, reached only from buy line 53; reserveMint is onlyOwner and checks no signature.
- Ruled out: Dormancy: saleState() is 2 at the block and totalSupply() is 222, below S1_TOTAL 7777, so buy is open.
- Ruled out: Closed for good: no; setSigner (onlyOwner) replaces the signer, and owner() is a nonzero EOA with nonce 20, presumed live.
- Ruled out: Empty or wrong signature: an eth_call of buy with value at the block reverts 'Invalid sig' for a well-formed wrong signature and 'ECDSA: invalid signature length' for an empty one, so the comparison runs and the sale path is active at the block.
- Ruled out: Copies: the dossier lists copies 1 and no other address runs this code; this card is this address alone.
- Ruled out: Replay: the dossier's scan and use are empty, so no replay is cited; evidence is source and on-chain reads.
- Ruled out: Project: the verified source does not name a team; no project is stated.
- Ruled out: Holdings: the tool reads 0 ETH and no priced tokens at the block; the card makes no claim about other assets.
- Ruled out: Signer key holder: the source does not name who holds the signer key; only the owner can call setSigner, so the action is addressed to the contract's team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
