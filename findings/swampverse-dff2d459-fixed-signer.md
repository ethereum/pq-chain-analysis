---
id: swampverse-dff2d459-fixed-signer
format: 2
title: Swampverse presale stops if its whitelist key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  name: Swampverse
  code: verified
  code_url: https://etherscan.io/address/0xdff2d459648dd95c6851d2d1046de6d9c4e6998c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2e8d2b3984671d6aff8de623ecfbb25c5fc5be8f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account off real code while a presale may run, or sell through the public sale
  instead.
evidence_level: source
checks:
- id: gate
  source: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  file: contracts/SwampverseERC721.sol
  lines:
  - 107
  - 111
  has: isValidWhitelistSignature(signature)
  says: presaleMint runs the whitelist signature modifier
  for:
  - evidence-1
  - what
- id: recover
  source: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  file: contracts/Whitelisted.sol
  line: 24
  has: address signer = messageHash.recover(signature);
  says: the modifier recovers the signer with ECDSA
  for:
  - evidence-1
- id: require
  source: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  file: contracts/Whitelisted.sol
  line: 26
  has: require(signer == _signer, "Invalid whitelist signature");
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  file: contracts/Whitelisted.sol
  lines:
  - 17
  - 19
  has: _signer = signer;
  says: the whitelist signer is written in the constructor
  for:
  - justification
  - what
- id: nosetter1
  selector: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner function
  for:
  - justification
- id: nosetter2
  selector: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  fn: updateSigner(address)
  absent: true
  says: the runtime code has no updateSigner function
  for:
  - justification
- id: signerslot
  storage: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  slot: '0x8'
  is: '0x00000000000000000000000005459f875cd1e68b95e4c9ceb7b762983d06c8e4'
  says: the stored whitelist signer is 0x05459f87…
  for:
  - what
- id: signercode
  code: '0x05459f875cd1e68b95e4c9ceb7b762983d06c8e4'
  is: empty
  says: the whitelist signer's account has no code at the block
  for:
  - notes
- id: badsig
  call: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  data: '0x4e21dc400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000415fe7f977e71dba2ea1a68e21057beebb9be2ac30c6410aa38d4f3fbe41dcffd200000000000000000000000000000000000000000000000000000000000000021b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid whitelist signature
  says: a signature that does not recover the stored signer is refused before any other presale check
  for:
  - what
- id: presale
  call: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  fn: presaleActive()(bool)
  is: false
  says: the presale is not open at the block
  for:
  - what
- id: sale
  call: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  fn: saleActive()(bool)
  is: false
  says: the public sale is not open at the block
  for:
  - what
- id: supply
  call: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: owner
  call: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  fn: owner()(address)
  is: '0x2e8d2b3984671d6aff8de623ecfbb25c5fc5be8f'
  says: the owner at the block
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x2e8d2b3984671d6aff8de623ecfbb25c5fc5be8f'
  is: 8
  says: the owner has sent transactions and is a live account
  for:
  - action
  - what
- id: ownercode
  code: '0x2e8d2b3984671d6aff8de623ecfbb25c5fc5be8f'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: flippresale
  source: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  file: contracts/SwampverseERC721.sol
  lines:
  - 76
  - 78
  has: function flipPresaleActive() public onlyOwner {
  says: the owner can open or close the presale
  for:
  - what
- id: flipsale
  source: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  file: contracts/SwampverseERC721.sol
  lines:
  - 80
  - 82
  has: function flipSaleActive() public onlyOwner {
  says: the owner can open or close the public sale
  for:
  - action
- id: publicmint
  source: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  file: contracts/SwampverseERC721.sol
  lines:
  - 123
  - 129
  has: function mint(uint256 amount) public payable nonReentrant {
  says: the public mint takes no signature
  for:
  - action
- id: who-sends
  source: '0xdff2d459648dd95c6851d2d1046de6d9c4e6998c'
  file: 'contracts/SwampverseERC721.sol'
  line: 117
  has: '_mintAmount(amount, msg.sender);'
  says: 'presaleMint gives the result to its sender, who brings the signature'
  for:
  - what
  - justification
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
- who: r-dff2d459, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17 INFORMATIONAL): SwampVerse presale signer is set only in the constructor;
    dormant; the public mint needs no signature. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "4d76f2b9fa7567c92cd568a64c6ffe1d27c6c18bd8d13656df8135bcd367b00e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "2c899e5dfce2a7ae2c6a39dbd4f2a1ea1162ce800b93146be2ac0ec2532251e8"
related: []
---

## What happens

Swampverse lets whitelisted buyers mint in its presale only with a signature from one whitelist key set at deployment. If that key's account moves to real code, every presale mint fails. Neither sale is open and nothing is minted yet; the owner can open them. Minters can't make the key vouch.

## Evidence

- [presaleMint](https://etherscan.io/address/0xdff2d459648dd95c6851d2d1046de6d9c4e6998c#code) recovers the buyer's whitelist signature with ECDSA and requires the stored signer.

## Reviewer notes

### Mechanism

presaleMint (SwampverseERC721.sol, lines 107-121) runs the isValidWhitelistSignature modifier (Whitelisted.sol, lines 22-28): it hashes the caller's address as lowercase hex in an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA and requires it to equal _signer. _signer (slot 8, 0x05459f875cd1e68b95e4c9ceb7b762983d06c8e4, an account without code at the block) is written only in the Whitelisted constructor (line 18); no function writes it and the contract is not a proxy. After the modifier, presaleMint requires presaleActive, the exact price and at most 3 presale mints per address. The owner (0x2e8d2b39…, a live account without code) toggles presaleActive and saleActive; the public mint (lines 123-129) needs no signature. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the modifier only compares the ECDSA-recovered address (Whitelisted.sol, lines 22-28).
- Ruled out: a setter for the whitelist key: the source writes _signer only in the constructor, and the setSigner and updateSigner selectors are absent from the runtime code.
- Ruled out: a path closed for good: presaleActive is false at the block, but the owner is a live account and flipPresaleActive can open it again.
- Ruled out: a rated issue: the recovery uses the library's ecrecover with all gas, and nothing here fails under the change with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
