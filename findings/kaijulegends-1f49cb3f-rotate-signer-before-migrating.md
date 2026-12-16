---
id: kaijulegends-1f49cb3f-rotate-signer-before-migrating
format: 2
title: Private sale mints stop if the pass signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  name: KaijuLegends
  code: verified
  code_url: https://etherscan.io/address/0x1f49cb3f63f37e106b2180e140a765b9e5041b4a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x934bfc8bd8362117749e4441dfb4240d7dc6e972'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signer with setWhitelistSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  file: contracts/KaijuLegends.sol
  line: 232
  has: address recoveredAddress = digest.recover(signature_);
  says: the pass is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  file: contracts/KaijuLegends.sol
  lines:
  - 233
  - 237
  has: recoveredAddress == address(whitelistSigner),
  says: the recovered address must equal the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: mintfn
  source: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  file: contracts/KaijuLegends.sol
  lines:
  - 257
  - 266
  has: _validatePrivateSaleSignature(signature_);
  says: privateSaleMint checks the signed pass before minting
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  file: contracts/KaijuLegends.sol
  lines:
  - 175
  - 177
  has: function setWhitelistSigner(address whitelistSigner_) external onlyOwner { whitelistSigner = whitelistSigner_;
  says: the owner replaces the stored signer with setWhitelistSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-owner
  call: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  data: '0xd3381438000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x934bfc8bd8362117749e4441dfb4240d7dc6e972'
  is: ''
  says: a call of setWhitelistSigner from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  data: '0xd3381438000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x68cf4d1c7bc31f4990e98c05d3f96c8e56225a71'
  reverts_with: 'Ownable: caller is not the owner'
  says: the same call from the treasury reverts, so the setter is the owner's
  for:
  - evidence-2
- id: owner
  call: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  fn: owner()(address)
  is: '0x934bfc8bd8362117749e4441dfb4240d7dc6e972'
  says: the owner at the block
  for:
  - evidence-2
  - justification
- id: owner-eoa
  nonce: '0x934bfc8bd8362117749e4441dfb4240d7dc6e972'
  is: 43
  says: the owner account has sent 43 transactions, so its key is live
  for:
  - evidence-2
- id: batch
  source: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  file: contracts/KaijuLegends.sol
  lines:
  - 273
  - 282
  has: callerIsTreasuryOrOwner
  says: batchMint lets the treasury or the owner mint to any address without a pass
  for:
  - evidence-2
- id: signer
  call: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  fn: whitelistSigner()(address)
  is: '0x8626f6940e2eb28930efb4cef49b2d1f2c9c1199'
  says: the stored signer at the block
  for:
  - notes
- id: signer-code
  code: '0x8626f6940e2eb28930efb4cef49b2d1f2c9c1199'
  is: delegation
  says: the signer holds an EIP-7702 delegation, not real code, so it still recovers
  for:
  - notes
- id: paused
  call: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: active
  call: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  fn: privateSaleActive()(bool)
  is: true
  says: the private sale is active
  for:
  - what
- id: index
  storage: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  slot: 1
  is: 0
  says: the next token index is 0, so no token was ever minted
  for:
  - what
- id: mint-open
  call: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  fn: privateSaleMint(uint256,bytes)()
  args:
  - 1
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Need to send more ETH.
  says: a mint stops only at payment, so the pause, active, supply and per-wallet guards pass
  for:
  - what
- id: no1271
  bytecode: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: gas
  source: '0x1f49cb3f63f37e106b2180e140a765b9e5041b4a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover, which forwards all gas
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
- who: r-1f49cb3f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kaiju Legends: the private-sale mint checks each pass with ECDSA against one stored whitelistSigner
    (an EIP-7702 delegation, so it still recovers); the live owner can replace it with setWhitelistSigner (simulated
    call succeeds). Sale open, nothing minted. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed. Correction
    by the reader after verify_card rejected it as unproven: dropped the reviewer-notes line ruling out an ERC-1271
    path.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateSaleMint requires ECDSA from stored whitelistSigner (KaijuLegends.sol:232-237); owner's setWhitelistSigner call succeeds; sale live: mint-open reverts only at payment"
  claims: "e52f748b2780982f1c92115c7ff9146275a6bebeaa38bf48a541ed0f55ff3e7e"
related: []
---

## What happens

This NFT contract sells private-sale mints to buyers who hold a pass signed with ECDSA by one stored signer key. If that signer's account takes real code, passes fail until the owner sets a new signer; an EIP-7702 delegation keeps working. The sale is open and no token has been minted yet.

## Evidence

- [privateSaleMint](https://etherscan.io/address/0x1f49cb3f63f37e106b2180e140a765b9e5041b4a#code) recovers the pass with ECDSA and requires it to come from the stored whitelistSigner.
- The [owner](https://etherscan.io/address/0x934bfc8bd8362117749e4441dfb4240d7dc6e972) can replace the signer with setWhitelistSigner, and can mint without a pass through batchMint.

## Reviewer notes

### Mechanism

privateSaleMint (whenNotPaused) runs _validateMint (privateSaleActive, privateSaleSupply cap, maxMintPerTx, privateSaleMaxMint per wallet, payment of privateSalePrice) and then _validatePrivateSaleSignature (lines 220-238), which builds an EIP-712 digest of PrivateSale(buyer = msg.sender), recovers it with OpenZeppelin ECDSA.recover and requires the result to equal whitelistSigner. setWhitelistSigner (line 175, onlyOwner) replaces the signer. batchMint (lines 273-283) lets the treasury or the owner mint up to 7,777 tokens to any address with no signature. At the block: not paused, privateSaleActive true, totalSupply 0 and _currentIndex 0 (nothing ever minted), whitelistSigner 0x8626...1199, an EOA with an EIP-7702 delegation, so it still recovers under EIP-8151. The owner 0x934b...e972 is an EOA with nonce 43; a call of setWhitelistSigner from it succeeds and one from the treasury reverts with the Ownable message. A mint call with no ETH reverts on the payment check, so every sale guard before it passes; with 0.15 ETH and an empty pass it reverts in ECDSA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through Solidity's ecrecover, which forwards all gas (ECDSA.sol line 170).
- Ruled out: a closed path: the contract is not paused, the private sale is active and supply is far below the 4,777 cap; the owner is a live EOA.
- Ruled out: a proxy or copies: the tool read no proxy slots and the dossier lists no copies or dependents.
- Ruled out: a signer already moved to real code: the signer holds an EIP-7702 delegation, which still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
