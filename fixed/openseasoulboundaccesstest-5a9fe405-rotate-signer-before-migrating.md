---
id: openseasoulboundaccesstest-5a9fe405-rotate-signer-before-migrating
format: 2
title: Presale tickets stop working if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  name: OpenSeaSoulboundAccessTest
  code: verified
  code_url: https://etherscan.io/address/0x5a9fe40543890652f3c401ea91400fd955c0aba5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x52ea5f96f004d174470901ba3f1984d349f0d3ef'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  file: OpenSeaSoulboundAccessTest.sol
  lines:
  - 363
  - 365
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the ticket is recovered with ECDSA and compared with the stored presale signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  file: OpenSeaSoulboundAccessTest.sol
  lines:
  - 402
  - 405
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint requires the signature check before it mints
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  file: OpenSeaSoulboundAccessTest.sol
  lines:
  - 347
  - 353
  has: presaleSignerAddress = _presaleSignerAddress;
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  slot: '0xe'
  is: '0x00000000000000000000000046f5f29c76be7c31e14371ebde9daa79ff3bd3ce'
  says: the stored presale signer is set
  for:
  - what
- id: signercode
  code: '0x46f5f29c76be7c31e14371ebde9daa79ff3bd3ce'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  fn: owner()(address)
  is: '0x52ea5f96f004d174470901ba3f1984d349f0d3ef'
  says: the owner is this account
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x52ea5f96f004d174470901ba3f1984d349f0d3ef'
  is: empty
  says: the owner is an ordinary account
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x52ea5f96f004d174470901ba3f1984d349f0d3ef'
  min: 385
  says: the owner has sent transactions
  for:
  - evidence-2
- id: presaleoff
  call: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: publicon
  call: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  fn: isPublicSaleActive()(bool)
  is: true
  says: the public sale is on at the block
  for:
  - what
- id: publicmint
  source: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  file: OpenSeaSoulboundAccessTest.sol
  lines:
  - 264
  - 270
  has: require(isPublicSaleActive, "PUBLIC_SALE_IS_NOT_ACTIVE");
  says: public mint needs no signature, only an active public sale
  for:
  - what
- id: reopen
  source: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  file: OpenSeaSoulboundAccessTest.sol
  lines:
  - 294
  - 300
  has: isPresaleActive = _saleActiveState;
  says: the owner can reopen the presale
  for:
  - notes
- id: withdraw
  source: '0x5a9fe40543890652f3c401ea91400fd955c0aba5'
  file: OpenSeaSoulboundAccessTest.sol
  lines:
  - 446
  - 454
  has: function withdraw() external nonReentrant onlyOwner {
  says: the held ETH is mint proceeds the owner sends to the payout addresses
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a9fe405, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenSea SoulBound Access test: the presale accepts a ticket only if ECDSA recovers the stored
    signer; the owner (nonce 385) replaces it and reopens the presale; the public sale needs no ticket. PQ-17, INFORMATIONAL
    (re-rated from LOW); operator''s funds. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires verifySignerAddress, ecrecover == presaleSignerAddress (lines 358-366, no ERC-1271); setPresaleSignerAddress is onlyOwner, owner an EOA with 385 txs; states read on node"
  claims: "50cf0f46740b69302f82d0a49525f6ee8f9a3079034b94b6e80fd7e90a819ed6"
related: []
---

## What happens

This NFT collection's presale mints only with a ticket signed by one stored signer key, checked with ECDSA. If that signer's account takes real code, tickets fail; an EIP-7702 delegation keeps working. The presale is off; the public sale, which needs no ticket, is on.

## Evidence

- [presaleMint](https://etherscan.io/address/0x5a9fe40543890652f3c401ea91400fd955c0aba5#code) mints only when ECDSA recovers the stored presale signer from the buyer's ticket.
- [setPresaleSignerAddress](https://etherscan.io/address/0x5a9fe40543890652f3c401ea91400fd955c0aba5#code) lets the owner, an ordinary account, replace that signer.

## Reviewer notes

### Mechanism

presaleMint (lines 371-412) requires isPresaleActive, caps, the price, that messageHash equals keccak256(abi.encode(msg.sender, maximumAllowedMints)), and verifySignerAddress (lines 358-366), which compares presaleSignerAddress (storage slot 14) with the ECDSA recovery of the eth-signed messageHash. No ERC-1271 path exists. setPresaleSignerAddress (lines 347-353, onlyOwner, non-zero) replaces the signer. setPresaleState (lines 294-300, onlyOwner) reopens the presale. The owner is an account without code that has sent 385 transactions; the signer at slot 14 has no code and nonce 0, so it is presumed live. The contract is not paused; the public sale is active, and mint (lines 264-289) needs no signature. withdraw (lines 446-454, onlyOwner) sends the held ETH, the mint proceeds, to the payout addresses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verifySignerAddress has none (lines 358-366).
- Ruled out: a closed path: the presale is off at the block, but the live owner can reopen it with setPresaleState and set the signer with setPresaleSignerAddress.
- Ruled out: an unset key: slot 14 holds 0x46f5f29c76be7c31e14371ebde9daa79ff3bd3ce, an account without code.
- Ruled out: a break under the change with nobody migrating: the recovery goes through the library's ecrecover call with all gas, and the dossier lists no replays or fixed gas amount.
- Ruled out: no copies of this code are listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
