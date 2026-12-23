---
id: thestoics-12632d6e-fixed-signer
format: 2
title: The Stoics v3 mint keys fail if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no function replaces the key, and minters cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  name: TheStoics
  code: verified
  code_url: https://etherscan.io/address/0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint-key signer's account free of real code, or open the public sale, which needs no signature.
evidence_level: source
checks:
- id: mint
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  lines:
  - 230
  - 231
  has: if (msg.sender != key.wallet) revert WalletNotSender();
  says: the minter sends the mint key itself
  for:
  - justification
  - what
- id: gate
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  line: 232
  has: if (!searchAfterTruth(signature, key)) revert InvalidMintKey();
  says: a mint reverts unless the mint key's signature is accepted
  for:
  - evidence-1
  - what
- id: compare
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  has: ECDSA.recover(digest, signature) == _signer;
  says: the signer is recovered with ECDSA and compared with _signer; no other check exists
  line: 384
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: ECDSA.sol
  lines:
  - 157
  - 160
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover and treats an empty answer as an invalid signature
  for:
  - justification
  - what
- id: private
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  line: 86
  has: address private _signer;
  says: the key is a private variable
  for:
  - justification
  - what
- id: ctor
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  lines:
  - 101
  - 115
  has: _signer = signer;
  says: the constructor sets the key, the only write to it in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  slot: 10
  is: '0x35575575fe6038c0d9867f181aa39a0b616481ab'
  says: the key the contract trusts at the block
  for:
  - notes
- id: signercode
  code: '0x35575575fe6038c0d9867f181aa39a0b616481ab'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: day
  call: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  fn: day()(uint8)
  is: 2
  says: day is 2 at the block
  for:
  - evidence-2
- id: supply
  call: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  fn: totalSupply()(uint256)
  is: 5000
  says: 5,000 tokens exist
  for:
  - evidence-2
  - what
- id: cap
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  line: 99
  has: uint private constant _maxSupply = 5000;
  says: the cap is a constant 5,000
  for:
  - evidence-2
  - what
- id: capcheck
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  line: 234
  has: if (totalSupply() + howMany > _maxSupply) revert ExceedsMaxSupply();
  says: a mint above the cap reverts; the cap is compared with totalSupply
  for:
  - what
- id: burnfn
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  lines:
  - 315
  - 317
  has: _burn(tokenId, true);
  says: a token's holder or approved account can burn it
  for:
  - what
- id: burncount
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: ERC721A.sol
  line: 977
  has: _burnCounter++;
  says: each burn raises the burn counter
  for:
  - what
- id: supplyfn
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: ERC721A.sol
  line: 174
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply subtracts burned tokens, so a burn frees a place under the cap
  for:
  - what
- id: burncall
  call: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  data: '0xfb1a3a900000000000000000000000000000000000000000000000000000000000001387'
  from: '0x279443d8aa64f78c16bd4d665c2880993e8de6b4'
  is: 0x
  says: 'the holder of token 4999 can burn it at the block: the call succeeds'
  for:
  - what
- id: nextday
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  lines:
  - 174
  - 176
  has: function startASeparateLife() onlyOwner external {
  says: the owner raises day by one per call
  for:
  - action
  - what
- id: onlyowner
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  line: 118
  has: if(msg.sender != _owner) revert
  says: owner functions accept only _owner
  for:
  - what
- id: nextdaycall
  call: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  data: '0xe71ef8d6'
  from: '0x029e4c95c75eb16ef63ca4aace870d0bf444d909'
  is: 0x
  says: the owner's call to raise day succeeds at the block
  for:
  - what
- id: public
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  lines:
  - 256
  - 262
  has: if (day < 3) revert PublicSaleNotStarted();
  says: from day 3, publiclyBecomeAStoic mints without a mint key
  for:
  - action
  - evidence-2
  - what
- id: owner
  storage: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  slot: 11
  is: '0x000000000000000000000002029e4c95c75eb16ef63ca4aace870d0bf444d909'
  says: the owner account at the block, packed with day 2
  for:
  - what
- id: withdraw
  source: '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  file: TheStoics.sol
  lines:
  - 433
  - 436
  has: require(payable(_ARTIST).send(address(this).balance));
  says: the ETH of sales goes to two addresses of the team
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12632d6e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: The Stoics v3: mint keys are signed by one account fixed at deployment, and minters submit
    them. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: all 5,000 are
    minted, and a burn frees a place. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: The Stoics v3: mint keys are signed by one account fixed at deployment, and minters submit them. PQ-17 INFORMATIONAL, liveness, unfixed third-par"
  claims: "e715d894045fda0f39d19b53ee19f16d1fef225ac8701955c439dd8b0e9b7ccd"
related: []
---

## What happens

This NFT contract mints to holders of a mint key signed by one account fixed at deployment. If that account takes real code, mint keys fail, and the minters who send them cannot make it vouch. All 5,000 are minted, so minting waits until a holder burns one. The owner can open a sale without keys.

## Evidence

- [becomeAStoic](https://etherscan.io/address/0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5#code) rejects a mint key whose recovered signer differs from the account set in the constructor.
- [The contract](https://etherscan.io/address/0x12632d6e11c6bbc0c53f3e281ea675e5899a5df5#readContract) is at day 2 with 5,000 of 5,000 minted; the public sale opens at day 3.

## Reviewer notes

### Mechanism

becomeAStoic (TheStoics.sol 230-255) requires msg.sender to be the wallet the mint key names and searchAfterTruth (372-389), which recovers the EIP-712 MintKey hash with OpenZeppelin ECDSA.recover and compares it with _signer. An empty ecrecover answer reverts in the library. _signer (slot 10) is written in the constructor (110) and nowhere else; the address is not a proxy. The minter sends the call, so the signer's account does not run in it.

State: day is 2 and totalSupply is 5,000, the constant cap, so a mint reverts with ExceedsMaxSupply (234). The path is dormant, not closed: totalSupply subtracts burned tokens (ERC721A.sol 174) and a holder can burn with let_go_without_attachment (315-317), which frees a place. None has been burned. The owner, a live account, can raise day once more (174-176); from day 3 publiclyBecomeAStoic (256-262) mints without a key, under the same cap. That bypasses the signer but does not replace it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: searchAfterTruth uses ECDSA.recover only.
- Ruled out: a setter or upgrade for the key: the owner's functions are startASeparateLife and showStoicsTrueColors; neither writes _signer.
- Ruled out: a path closed for good: a burn lowers totalSupply, and a burn call by the holder of token 4999 succeeds at the block.
- Ruled out: a rated voucher issue: the mint key is checked in the call that pays and mints, so nothing is paid on it beforehand.
- Ruled out: a fixed gas amount: ecrecover is called with all remaining gas.
- Ruled out: locked ETH: wantLess needs no signature and pays two constant addresses; the balance is 0. Tokens sent to the contract were not read.
- Ruled out: the later deployment 0x046fc661145d68fc61a5be6176241455b55fb2f6 runs different code and has its own card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
