---
id: goldenkeysociety-78e26670-fixed-signer
format: 2
title: Golden Key Society's free mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the key is set at deployment and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78e266707bd245d4bc414b9633341fdd72780251'
  name: GoldenKeySociety
  code: verified
  code_url: https://etherscan.io/address/0x78e266707bd245d4bc414b9633341fdd72780251#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new collection with a replaceable signer; the owner
  can zero the public price.
evidence_level: source
checks:
- id: recover
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1239
  has: return ecrecover(message, v, r, s);
  says: recoverSigner recovers the signature with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1233
  has: return (recoverSigner(message, sig) == signerAddress);
  says: isValidData requires the recovered address to equal signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: signed-user
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1232
  has: bytes32 message = keccak256(abi.encodePacked(_user));
  says: the signed message is the caller's own address
  for:
  - evidence-1
  - what
- id: mint-public
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1213
  has: function mint(uint256 _quantity, bytes memory sig) public payable mintCompliance(_quantity) {
  says: mint is public and payable, so the minter sends it
  for:
  - evidence-3
  - what
- id: tx-origin
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1206
  has: require(tx.origin == msg.sender, "The caller is another contract");
  says: the caller must be the transaction origin, so no contract calls mint for the minter
  for:
  - what
- id: mint-price
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1217
  has: require(msg.value >= PUBLIC_SALE_PRICE * _quantity, "Insufficient funds!");
  says: a failed signature check requires payment of the public price
  for:
  - evidence-3
  - what
- id: mint-cap
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1216
  has: 'require(totalPublicMint[msg.sender] + _quantity <= MAX_PUBLIC_MINT, "Golden Key Society :: Already minted
    100 times!");'
  says: a failed check also keeps the caller under the public mint cap
  for:
  - evidence-3
  - what
- id: mint-branch
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  lines:
  - 1215
  - 1219
  has: if(isValidData(msg.sender, sig) != true) {
  says: a failed check enters the paid branch; a passing check skips price and cap
  for:
  - evidence-3
  - what
- id: constructor
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1191
  has: signerAddress = _signerAddress;
  says: the constructor writes signerAddress once
  for:
  - action
  - evidence-2
  - justification
  - what
- id: declare
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1175
  has: address signerAddress;
  says: signerAddress is the contract's stored signer key
  for:
  - evidence-2
  - justification
  - what
- id: signer-slot
  call: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: isValidData(address,bytes)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x40394044098370a6b63c3df54e27097bedb9bc2f819a7d5b8b159b4d830f554d50ec07419118647df0862193e4e33161c700e2e457a5791d2bd9848518e07c201c'
  override:
    '0x78e266707bd245d4bc414b9633341fdd72780251':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: 'with slot 10 set to a key that signed, isValidData returns true: slot 10 is signerAddress'
  for:
  - evidence-2
  - what
- id: signer-storage
  storage: '0x78e266707bd245d4bc414b9633341fdd72780251'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x000000000000000000000000a1e8edc7afeb333a8c8001249a8cb8b8eb86c5c2'
  says: the stored signer at the block is 0xa1e8edc7afeb333a8c8001249a8cb8b8eb86c5c2
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xa1e8edc7afeb333a8c8001249a8cb8b8eb86c5c2'
  is: empty
  says: the signer account has no code at the block, so its signatures recover today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0xa1e8edc7afeb333a8c8001249a8cb8b8eb86c5c2'
  is: 0
  says: the signer account has sent no transaction
  for:
  - evidence-2
- id: no-set-signer
  selector: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the runtime code
  for:
  - action
  - evidence-2
  - justification
- id: no-set-signer-address
  selector: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: setSignerAddress(address)
  absent: true
  says: no setSignerAddress function in the runtime code
  for:
  - evidence-2
- id: no-upgrade
  selector: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function in the runtime code
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  selector: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature function in the runtime code
  for:
  - evidence-2
- id: mint-junk
  call: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: mint(uint256,bytes)
  args:
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Insufficient funds!
  says: a mint with a junk signature and no payment reverts at the price requirement
  for:
  - evidence-3
  - what
- id: open-pause
  call: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: pause()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: totalSupply()(uint256)
  is: 1315
  says: 1,315 tokens are minted at the block
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: MAX_SUPPLY()(uint256)
  is: 15000
  says: the supply cap is 15,000
  for:
  - evidence-3
  - what
- id: price
  call: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: PUBLIC_SALE_PRICE()(uint256)
  is: 210000000000000000
  says: the public price is 0.21 ETH per token
  for:
  - evidence-3
  - what
- id: max-public
  call: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: MAX_PUBLIC_MINT()(uint256)
  is: 100
  says: the public mint cap is 100 per address
  for:
  - evidence-3
  - what
- id: max-per-trx
  call: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: MAX_PER_TRX()(uint256)
  is: 20
  says: at most 20 tokens per transaction
  for:
  - notes
- id: owner
  call: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: owner()(address)
  is: '0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa'
  says: the owner at the block is 0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa
  for:
  - action
- id: owner-code
  code: '0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa'
  is: empty
  says: the owner account has no code
  for:
  - action
- id: owner-nonce
  nonce: '0x0084b4fe8c84fc8971607338c8aad1f56a6e4eaa'
  is: 294
  says: the owner has sent 294 transactions, so it is live
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x78e266707bd245d4bc414b9633341fdd72780251'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: set-cost
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  lines:
  - 1296
  - 1298
  has: PUBLIC_SALE_PRICE = _cost;
  says: the owner can set the public price, including to zero
  for:
  - action
- id: set-max
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  lines:
  - 1300
  - 1302
  has: MAX_PUBLIC_MINT = _maxPB;
  says: the owner can change the public mint cap
  for:
  - notes
- id: mint-to-address
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1225
  has: function mintToAddress(uint256 _mintAmount, address _receiver) public onlyOwner {
  says: the owner can mint to any address without a signature
  for:
  - notes
- id: withdraw
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  line: 1308
  has: function withdraw() external onlyOwner nonReentrant {
  says: the owner can withdraw any ETH to a fixed address
  for:
  - notes
- id: recover-zero
  call: '0x78e266707bd245d4bc414b9633341fdd72780251'
  fn: recoverSigner(bytes32,bytes)(address)
  args:
  - '0x3322f33946a3c503c916c8fc29768a547f01fa665e1eb22f9f66cf7e5a262012'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000'
  says: an empty recovery gives address zero
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code unless its own code vouched; a 7702
    delegation still recovers
  for:
  - action
  - justification
  - what
- id: last-own
  storage: '0x78e266707bd245d4bc414b9633341fdd72780251'
  slot: '0x8a4a35b7688efa38ff56f2da6096beaa9eaa745d4d34f8c23680b6cb96bdb848'
  is: '0x000000000000000062f4b6a2b99fa47c539d84cc86d3435fa7ad04c384312dcd'
  says: token 1315 has ownership startTimestamp 1660204706 (2022-08-11) and owner 0xb99fa47c
  for:
  - what
- id: last-mint-log
  logs: '0x78e266707bd245d4bc414b9633341fdd72780251'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 15319542
  to: 15319542
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000523'
  says: token 1315 was minted in block 15,319,542
  for:
  - what
- id: last-mint-tx
  tx: '0xcd247c6d39e58550b63f8d30a42abe20b38f7660ce1f2b305220ce349640b9b8'
  to: '0x78e266707bd245d4bc414b9633341fdd72780251'
  ok: true
  says: the last mint transaction succeeded in block 15,319,542
  for:
  - what
- id: start-id
  source: '0x78e266707bd245d4bc414b9633341fdd72780251'
  file: GoldenKeySociety.sol
  lines:
  - 1261
  - 1263
  has: function _startTokenId() internal view virtual override returns (uint256) { return 1; }
  says: token ids start at 1, so token 1315 is the 1,315th and last minted
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78e26670, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity/what-1: the card does not state that the contract is dormant: the census study''s tail
    table (fam-163a8dc0b4be) records only 4 recoveries by this contract, the last at block 15,319,542 (August 2022),
    and the ownership slots read at the pinned block show the last token 1,315 last touched 2022-08-11 and token
    40 2022-12-13, while the owner is live (nonce 294) and the mint is open; the card should say the signed mint
    has been idle since 2022 instead of only ''Mint is open at the block'' / ''Ac (the card was edited after this
    answer)'
- who: reader-195, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GoldenKeySociety''s mint is free and skips the 100-token cap when ecrecover recovers signerAddress
    (set only in the constructor; no setter or upgrade); the signer account has no code and nonce 0 at the block.
    PQ-17 INFORMATIONAL liveness notice, unfixed third-party: minters send the call and lose the free or uncapped
    mint; the signer loses nothing. The signed mint is idle since 2022-08-11 (last mint token 1315 at block 15,319,542,
    totalSupply still 1315; census tail table 4 recoveries, last at that block). Reader correction per the refuter:
    added the dormancy sentence with storage, log and transaction checks for token 1315''s mint at block 15,319,542
    and the startTokenId source; no other claim changed.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is free and skips the 100-token cap on a signature recovering to the immutable signer; the signer takes real code and minters lose the free mint, unfixed third-party; signed mint idle since 2022-08-11."
  claims: "64b3606c362dd46121562a0263ac741645dc239759d270925d58718d435e04b3"
related: []
---

## What happens

Minting is free and skips the 100-token cap on the signer's signature. Mint is open; the last mint was token 1,315 on 2022-08-11, so the signed mint is idle. If the signer takes real code, recovery fails and minters pay the public price; they send the call, so it cannot vouch. EIP-7702 still works.

## Evidence

- [isValidData](https://etherscan.io/address/0x78e266707bd245d4bc414b9633341fdd72780251#code) recovers each mint signature with ecrecover and requires it to equal the stored signerAddress.
- [The contract](https://etherscan.io/address/0x78e266707bd245d4bc414b9633341fdd72780251#code) sets signerAddress once in its constructor and has no signer setter, upgrade or ERC-1271 path; the signer account has no code at the block.
- [mint](https://etherscan.io/address/0x78e266707bd245d4bc414b9633341fdd72780251#code) is public and open at the block, with 1,315 of 15,000 tokens minted; a failed check requires the public price and the 100-per-address cap.

## Reviewer notes

### Mechanism

mint (1213-1222) is public and payable; mintCompliance (1200-1209) requires not paused for non-owners, 1..20 per tx, tx.origin == msg.sender and supply <= 15000. mint calls isValidData(msg.sender, sig) (1215), which hashes keccak256(abi.encodePacked(msg.sender)) and compares recoverSigner (1236-1240, ecrecover) with signerAddress (1233). If false, mint requires msg.value >= PUBLIC_SALE_PRICE * quantity and a public count within 100 (1216-1218); if true it mints free (1221). signerAddress is set only in the constructor (1191); no setter and no proxy (no DELEGATECALL or upgradeTo). At the block pause() is false, totalSupply is 1315 of 15000, and signerAddress (slot 10) is 0xa1e8edc7afeb333a8c8001249a8cb8b8eb86c5c2 (no code, nonce 0). Under EIP-8151 ecrecover returns empty for an account with real code, so recoverSigner returns address(0) and isValidData is false: minters pay the public price, capped at 100 per address. The minter sends the call and tx.origin == msg.sender forbids a helper, so the signer's code cannot vouch (third-party). The owner (0x0084b4fe..., EOA, nonce 294) can zero PUBLIC_SALE_PRICE (1296), raise MAX_PUBLIC_MINT (1300), pause (1304) or mintToAddress (1225). The last mint is token 1315 at block 15,319,542 (2022-08-11), from its ownership timestamp and Transfer log; totalSupply is still 1315, so the signed mint has been idle since August 2022.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: no isValidSignature selector, and isValidData calls ecrecover directly (1231-1239).
- Ruled out: a setter or upgrade: no setSigner or setSignerAddress selector; signerAddress is set only in the constructor (1191); no upgradeTo or DELEGATECALL.
- Ruled out: slot 10 being another variable: setting slot 10 to a test key makes isValidData return true for that key's signature.
- Ruled out: the path closed at the block: pause() is false, totalSupply 1315 is below MAX_SUPPLY 15000, and a junk-signature mint reaches the price check.
- Ruled out: a free mint with an empty recovery: signerAddress is non-zero, so address(0) does not match.
- Ruled out: fixed gas to the precompile: Solidity's ecrecover forwards all gas.
- Ruled out: funds locked: the contract holds no ETH and a minter can pay the public price.
- Ruled out: a signature another party relied on (PQ-15): the voucher is checked in the same call that mints to msg.sender.
- Ruled out: the owner bypassing the signature check: mintCompliance skips pause and MAX_PER_TRX for the owner, and mintToAddress needs no signature.
- Ruled out: dormancy: the census tail table records 4 recoveries, last at block 15,319,542 (2022-08-11); token 1315's mint and totalSupply 1315 show no later mint; the owner is live (nonce 294) and the public mint is open.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
