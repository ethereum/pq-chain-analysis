---
id: boredinalapes-1b9d7e63-rotate-signer-before-migrating
format: 2
title: Presale minting stops accepting its signer if that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A presale signer with real code stops counting; the owner can replace it, and the presale is closed
  now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  name: BoredinalApes
  code: verified
  code_url: https://etherscan.io/address/0x1b9d7e63932db8688f8699cf569db1dd7da5532f#code
  copies: 26
  family: b6e42da3cad2fab895146e4f9ed7a7da
  upgradeable: 'no'
  admin: '0x766172deb02370792c0a94ff6408a0b218072e8a'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before reopening the presale if its account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  file: BoredinalApes.sol
  lines:
  - 353
  - 355
  has: messageHash.toEthSignedMessageHash().recover(signature)
  says: the presale signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  file: BoredinalApes.sol
  line: 397
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint requires the signature to pass before minting
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  file: BoredinalApes.sol
  lines:
  - 337
  - 343
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress stores a new presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-owner
  source: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  file: BoredinalApes.sol
  line: 339
  has: onlyOwner
  says: only the owner can call the setter
  for:
  - evidence-2
- id: reopen
  source: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  file: BoredinalApes.sol
  lines:
  - 284
  - 290
  has: isPresaleActive = _saleActiveState;
  says: the owner can switch the presale on or off with setPresaleState
  for:
  - action
- id: public-fn
  source: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  file: BoredinalApes.sol
  lines:
  - 248
  - 254
  has: require(isPublicSaleActive, "PUBLIC_SALE_IS_NOT_ACTIVE");
  says: mint needs no signature, only an active public sale
  for:
  - what
- id: withdraw
  source: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  file: BoredinalApes.sol
  lines:
  - 442
  - 449
  has: function withdraw() external nonReentrant onlyOwner {
  says: the owner withdraws everything the contract holds to its payout addresses
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: signer-slot
  storage: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  slot: '0xe'
  is: '0x000000000000000000000000945a7be4616383286ef1d5a3c21a3ac779e44643'
  says: the stored presale signer is 0x945a7be4616383286ef1d5a3c21a3ac779e44643
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x945a7be4616383286ef1d5a3c21a3ac779e44643'
  is: empty
  says: the presale signer has no code at the block
  for:
  - evidence-1
  - what
- id: owner
  call: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  fn: owner()(address)
  is: '0x766172deb02370792c0a94fF6408a0B218072e8A'
  says: the owner is 0x766172deb02370792c0a94ff6408a0b218072e8a
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x766172deb02370792c0a94ff6408a0b218072e8a'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x766172deb02370792c0a94ff6408a0b218072e8a'
  is: 33
  says: the owner has a nonce of 33 at the block
  for:
  - notes
- id: presale-off
  call: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  fn: isPresaleActive()(bool)
  is: 'false'
  says: the presale is off at the block
  for:
  - justification
  - what
- id: public-on
  call: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  fn: isPublicSaleActive()(bool)
  is: 'true'
  says: the public sale is on at the block
  for:
  - what
- id: supply
  call: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  fn: totalSupply()(uint256)
  is: '157'
  says: 157 tokens are minted
  for:
  - notes
- id: presale-cap
  call: '0x1b9d7e63932db8688f8699cf569db1dd7da5532f'
  fn: PRESALE_MAX_SUPPLY()(uint256)
  is: '250'
  says: the presale cap is 250, not reached
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b9d7e63, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BoredinalApes presale signer: OZ 4.7.3 ECDSA, owner can replace; PQ-17 INFORMATIONAL, presale
    closed. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint needs OZ 4.7.3 ECDSA.recover == presaleSignerAddress, and the live owner can replace the signer. Presale closed, public open. PQ-17 INFORMATIONAL."
  claims: "6b3abefe41210eb42d871c74b819f4eb790a59659e613f784afd36cac0ac25d6"
related: []
---

## What happens

BoredinalApes lets buyers mint in its presale with a signature from a stored signer, which the owner can replace. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The presale is closed at this block; public minting is open.

## Evidence

- [presaleMint](https://etherscan.io/address/0x1b9d7e63932db8688f8699cf569db1dd7da5532f#code) recovers the signature with ECDSA and compares it with the stored signer, an account without code.
- [setPresaleSignerAddress](https://etherscan.io/address/0x1b9d7e63932db8688f8699cf569db1dd7da5532f#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

presaleMint (BoredinalApes.sol lines 361-408) requires isPresaleActive, per-address and supply limits, and that messageHash equals keccak256(abi.encode(msg.sender, maximumAllowedMints)); then verifySignerAddress (lines 348-356) compares presaleSignerAddress with OpenZeppelin 4.7.3 ECDSA.recover of the eth-signed hash. The signer sits in storage slot 14 (0x945a7be4616383286ef1d5a3c21a3ac779e44643, no code, a nonce of 0). setPresaleSignerAddress (lines 337-343, onlyOwner, non-zero) replaces it. The owner 0x766172deb02370792c0a94ff6408a0b218072e8a has no code and a nonce of 33. The presale is off at the block (isPresaleActive false); setPresaleState (lines 284-290, onlyOwner) can reopen it, and 157 tokens are minted against a presale cap of 250, so the path is dormant, not closed. Public mint (lines 248-279) needs no signature and is active.

### Checks

- Header facts: this address alone, at block 26,438,999; 26 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the contract uses OpenZeppelin 4.7.3 ECDSA.recover only, not SignatureChecker, and verifySignerAddress has no other branch (lines 348-356).
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls the precompile with all gas, and the scan shows no constant-gas call.
- Ruled out: a direct path for the same act (signed-shortcut pattern): the signature is the operator's presale key, not the buyer's own; public mint is a different act at a different price (0.001 ETH plus fee versus a presale price of 0).
- Ruled out: a closed path: the presale is off but the live owner can reopen it with setPresaleState, and the presale cap of 250 is not reached (157 minted).
- Ruled out: who holds the presale signer key: neither source nor chain shows it (a HeyMint launchpad comment is the only lead); the action is addressed to the owner, who can replace it.
- Ruled out: other copies: 25 more addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
