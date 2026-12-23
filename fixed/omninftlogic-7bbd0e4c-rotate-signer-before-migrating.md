---
id: omninftlogic-7bbd0e4c-rotate-signer-before-migrating
format: 2
title: NFT signed mints stop if the mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the mint signer moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bbd0e4ca54f6104ab9d4d50e287ddcb97a9a964'
  name: OMNINFTLogic
  code: verified
  code_url: https://etherscan.io/address/0x346c5c037ca84773f6443d332065e94c1f1d2dfc#code
  proxy_of: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf41a93c68dc75e83a881cdd4ca11d9063968910f'
value:
  usd: 18
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the mint and synthesis signer with setMintRole and setSynthRole before moving that key's account
  to real code.
evidence_level: source
checks:
- id: ecdsa-mint
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  line: 2480
  has: checkMintRole(_hash.toEthSignedMessageHash().recover(signature));
  says: the signed mint recovers the signer with ECDSA and checks it against the mint role
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-synth
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  line: 2498
  has: checkSynthRole(_hash.toEthSignedMessageHash().recover(signature));
  says: the synthesis mint recovers the signer with ECDSA and checks it against the synthesis role
  for:
  - evidence-1
  - what
- id: oz
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  line: 1821
  has: OpenZeppelin Contracts (last updated v4.7.3) (utils/cryptography/ECDSA.sol)
  says: the recovery is OpenZeppelin ECDSA 4.7.3, ECDSA only
  for:
  - notes
- id: mint-cmp
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  line: 2238
  has: account == MINT_ROLE(),
  says: the recovered address must equal the stored mint role
  for:
  - evidence-1
  - what
- id: synth-cmp
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  line: 2250
  has: account == SYNTH_ROLE(),
  says: the recovered address must equal the stored synthesis role
  for:
  - evidence-1
  - what
- id: setmint
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  lines:
  - 2269
  - 2271
  has: OmniNFTStorage.layout().MINT_ROLE = newMintRole;
  says: the owner can replace the mint role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsynth
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  lines:
  - 2273
  - 2275
  has: OmniNFTStorage.layout().SYNTH_ROLE = newSynthRole;
  says: the owner can replace the synthesis role
  for:
  - action
  - evidence-2
  - what
- id: onlyowner
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  line: 2228
  has: require(msg.sender == owner(), "caller is not the owner");
  says: the setters are for the owner
  for:
  - evidence-2
- id: mintrole
  call: '0x7bbd0e4ca54f6104ab9d4d50e287ddcb97a9a964'
  fn: MINT_ROLE()(address)
  is: '0xd9e84e740482caa2ee502d19eea755a2ad9992c7'
  says: the mint signer key at the block
  for:
  - what
- id: synthrole
  call: '0x7bbd0e4ca54f6104ab9d4d50e287ddcb97a9a964'
  fn: SYNTH_ROLE()(address)
  is: '0xd9e84e740482caa2ee502d19eea755a2ad9992c7'
  says: the synthesis signer key is the same address
  for:
  - what
- id: signer-eoa
  code: '0xd9e84e740482caa2ee502d19eea755a2ad9992c7'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x7bbd0e4ca54f6104ab9d4d50e287ddcb97a9a964'
  fn: owner()(address)
  is: '0xf41a93c68dc75e83a881cdd4ca11d9063968910f'
  says: the owner that can replace the keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xf41a93c68dc75e83a881cdd4ca11d9063968910f'
  is: 834
  says: the owner is a live account that has sent 834 transactions
  for:
  - action
  - evidence-2
  - justification
- id: window
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  line: 2406
  has: l.saleStartTime < tsNow && l.saleEndTime > tsNow,
  says: the signed mint needs the sale window open
  for:
  - what
- id: saleinfo
  call: '0x7bbd0e4ca54f6104ab9d4d50e287ddcb97a9a964'
  fn: saleInfo()(uint64,uint64,uint256,uint32)
  is:
  - 0
  - 1000000000000
  - 1000000000000
  - 90
  says: the sale window runs from 0 to 1e12 seconds and 90 mints remain
  for:
  - what
- id: supply
  storage: '0x7bbd0e4ca54f6104ab9d4d50e287ddcb97a9a964'
  slot: '0xa5de95a08f84ed6a90346ae03854d62b4258d905135f456a6e74ef1ae67132f8'
  is: '0x000000000000005a000003e8f41a93c68dc75e83a881cdd4ca11d9063968910f'
  says: mintLimit is 1,000 and 90 remain in the sale
  for:
  - what
- id: withdraw
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  line: 2520
  has: Address.sendValue(paymentReceiver(), balance);
  says: the ETH the contract holds goes to the payment receiver
  for:
  - whose
- id: receiver
  call: '0x7bbd0e4ca54f6104ab9d4d50e287ddcb97a9a964'
  fn: paymentReceiver()(address)
  is: '0xf41a93c68dc75e83a881cdd4ca11d9063968910f'
  says: the payment receiver is the owner
  for:
  - whose
- id: direct-mint
  source: '0x346c5c037ca84773f6443d332065e94c1f1d2dfc'
  file: OMNINFTLogic.sol
  lines:
  - 2434
  - 2440
  has: require(msg.value >= price, "Insufficent input amount");
  says: batchMintTo mints in the sale window against the stored price, with no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7bbd0e4c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2 (direct-path): the sale also mints with no signature through batchMint at the stored
    price (1e12 wei, window open); the card should say only signed-price mints and NFT synthesis need the signer
    key and stop, while public batchMint keeps working (the card was edited after this answer)'
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OMNINFTLogic proxy: signed-price mints and NFT merges recover with OpenZeppelin ECDSA 4.7.3 against
    one stored signer, no ERC-1271; the owner, a plain account, can replace it with setMintRole and setSynthRole.
    LOW to INFORMATIONAL migration notice (PQ-17): nothing breaks unless the signer migrates. Correction on the
    refuter''s objection: plain batchMint/batchMintTo mint at the sale price without a signature, so the card now
    says only signed mints and merges stop (direct-mint check added).'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedBatchMintTo and SyntheticMint recover with OZ ECDSA 4.7.3 against stored roles (ecdsa-mint, mint-cmp, synth-cmp); batchMintTo needs none (direct-mint); owner resets keys (setmint)"
  claims: "82801f2c1277cfaf4dceee9cca922e42455de61682a84f50d7b871c5ebed6d35"
related: []
---

## What happens

This NFT sale accepts signed-price mints and NFT merges only on an ECDSA signature from one stored signer key; plain mints at the sale price need none. The sale is open. If that key's account takes real code, signed mints and merges stop until the owner sets a new key; 7702 delegation keeps working.

## Evidence

- [signedBatchMintTo and SyntheticMint](https://etherscan.io/address/0x346c5c037ca84773f6443d332065e94c1f1d2dfc#code) recover the signer with ECDSA and require it to equal the stored mint or synthesis role.
- [setMintRole and setSynthRole](https://etherscan.io/address/0x346c5c037ca84773f6443d332065e94c1f1d2dfc#code) let the owner, an account without code, replace both keys.

## Reviewer notes

### Mechanism

The proxy delegates to OMNINFTLogic. signedBatchMintTo (lines 2469-2485) hashes to, msg.value, quantity, nonce, deadline and the contract, recovers the signer with OpenZeppelin ECDSA 4.7.3 (recover, ecrecover at line 1971) and checkMintRole requires it to equal MINT_ROLE (line 2238). SyntheticMint (lines 2491-2515) recovers a signature over the burned ids and checkSynthRole requires SYNTH_ROLE (line 2250). Neither has an ERC-1271 or code-size branch. Both roles are 0xd9e84e74..., an account without code and nonce 0 at the block. setMintRole and setSynthRole (lines 2269-2276) are onlyOwner; owner() is the EIP-1967 admin slot, 0xf41a93c6..., an account without code with nonce 834. Guards of the signed mint (forSale, lines 2399-2420) at the block: mintLimit 1,000 against a total supply of 11, sale window 0 to 1e12 (open), 90 left in the sale; the deadline and nonce are per signature. The sale role (the owner) can change the window and count with updateSale. withdraw sends the balance to paymentReceiver, the owner's address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-first path: the logic contains no isValidSignature; it uses OpenZeppelin ECDSA 4.7.3 only.
- Ruled out: A closed path: at the block the sale window is open (start 0, end 1e12), 90 remain in the sale and the total supply is 11 against a limit of 1,000; the owner is an account without code that can still call setMintRole.
- Ruled out: A direct path for the same act (PQ-19 step 3): batchMintTo mints at the full sale price, while the signed mint lets the signer set msg.value; SyntheticMint has no unsigned path, and the signer cannot do either act by a direct call.
- Ruled out: A rated issue: recovery goes through Solidity's ecrecover with all gas forwarded, and the signature is checked in the same call that uses it, so nothing breaks with nobody migrating.
- Ruled out: Copies: the other proxy on this code, 0x4558f4cd..., is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
