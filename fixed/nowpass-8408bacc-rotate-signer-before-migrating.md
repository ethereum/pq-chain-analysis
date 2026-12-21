---
id: nowpass-8408bacc-rotate-signer-before-migrating
format: 2
title: NowPass presale needs a new validator key if that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator moves its account to real code; the owner can set a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  name: NowPass
  code: verified
  code_url: https://etherscan.io/address/0x8408baccc231a6bba766ed15571403468b32bfa5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc03d91e51a53be8c39d60aac8851b322e5ade35d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Set a new validator with setValidator before the validator's account moves to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  line: 2243
  has: require(check(qty, nonce, addr, signature) == validator, "Not verified");
  says: presaleMint requires the recovered signer to equal the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  line: 2266
  has: return ECDSA.recover(digest, signature);
  says: the signer is recovered from the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  line: 1052
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: setval
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  lines:
  - 2438
  - 2441
  has: function setValidator(address _validator) public onlyOwner { require(_validator != address(0), "Validator
    cannot be address 0"); validator = _validator;
  says: the owner can replace the validator with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: website
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  line: 2437
  has: //@dev Set an approved validator for the Minting website
  says: the validator is the key the team's minting website signs with
  for:
  - action
- id: pausedg
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  line: 2242
  has: require(paused==false, "Paused");
  says: presaleMint runs only while the mint is not paused
  for:
  - what
- id: unpause
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  line: 2456
  has: function pause(bool _state) public onlyOwner()
  says: the owner sets or lifts the pause
  for:
  - what
- id: capg
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  line: 2247
  has: require(tm + qty < 2751, "SOLD OUT!");
  says: a presale mint needs the supply to stay at or below 2,750
  for:
  - what
- id: burnsup
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  line: 1239
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply falls when a token is burned, so a burn frees room under the cap
  for:
  - notes
- id: pubgate
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  line: 2288
  has: require(presaleOnly==false,"Presale Only");
  says: publicMint is open only after presaleOnly is turned off
  for:
  - notes
- id: bulk
  source: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  file: NowPass.sol
  line: 2314
  has: function bulkDrop(address[] memory users) external onlyOwner
  says: the owner can mint to listed addresses without a signature
  for:
  - notes
- id: owner
  call: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  fn: owner()(address)
  is: '0xc03d91e51a53be8c39d60aac8851b322e5ade35d'
  says: the owner that can replace the validator and lift the pause
  for:
  - action
  - evidence-2
  - justification
  - what
- id: validator
  call: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  fn: validator()(address)
  is: '0x3a01443c98a4167090c85886fafe7ddf3f8cff2f'
  says: the validator key presale signatures must recover to
  for:
  - what
- id: paused
  call: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  fn: paused()(bool)
  is: true
  says: whether the mint is paused at the block
  for:
  - what
- id: supply
  call: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  fn: totalSupply()(uint256)
  is: 1477
  says: the supply at the block, against the cap of 2,750
  for:
  - what
- id: presale
  call: '0x8408baccc231a6bba766ed15571403468b32bfa5'
  fn: presaleOnly()(bool)
  is: true
  says: whether publicMint is still closed at the block
  for:
  - notes
- id: vcode
  code: '0x3a01443c98a4167090c85886fafe7ddf3f8cff2f'
  is: empty
  says: whether the address the presale signatures recovered to has code at the block
  for:
  - what
- id: ocode
  code: '0xc03d91e51a53be8c39d60aac8851b322e5ade35d'
  is: empty
  says: whether the owner is a plain account or a contract at the block
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8408bacc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the signature is not the buyer''s; it is the validator''s (minting website''s) signature
    over (qty, nonce, addr) that the buyer submits. Say: ''NowPass''s presale mints only if the signature the buyer
    submits was made by the stored validator key.'''
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NowPass: presale mints need a signature that recovers to the stored validator key, which the
    owner replaces with setValidator; paused at the block with 1,477 of 2,750 minted, and the owner can reopen it.
    Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice. The refuter objected that the first sentence
    called it the buyer''s signature, while the validator key signs and the buyer submits it; the reader reworded
    that sentence, resubmitted and kept the refuter''s answer as refute-before-edit.json. The refuter''s other two
    points were settled by reads (no pass burned, no ETH held).'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint compares the ECDSA signer with the stored validator (cmp, recover, ecrec); owner-only setValidator (setval); paused, 1,477 minted (paused, supply, unpause)"
  claims: "7a7c0028bb1c32c72f19b4a1832004628a75e7066cb1ee253a54f7ea508ab822"
related: []
---

## What happens

NowPass's presale mints only with a signature that recovers to the stored validator key. If that key's account takes real code, presale mints stop until the owner sets a new key; an EIP-7702 delegation keeps working. The mint is paused; 1,477 of 2,750 passes are minted; the owner can reopen it.

## Evidence

- [presaleMint](https://etherscan.io/address/0x8408baccc231a6bba766ed15571403468b32bfa5#code) requires the ECDSA-recovered signer to equal the stored validator.
- [setValidator](https://etherscan.io/address/0x8408baccc231a6bba766ed15571403468b32bfa5#code) lets the owner replace the validator key.

## Reviewer notes

### Mechanism

presaleMint (NowPass.sol, lines 2237-2256) requires paused == false (line 2242), then check(qty, nonce, addr, signature) == validator (line 2243): _verify builds an EIP-712 digest of Web3Struct(qty, nonce, addr) and calls ECDSA.recover (line 2266), which calls the ecrecover precompile (line 1052) and has no ERC-1271 branch. Further guards: addr == msg.sender, a one-time signature map, at most 2 per minter, totalSupply + qty below 2751 (line 2247, totalSupply falls when a holder burns, line 1239), and the price. presaleOnly is not checked on this path. The constructor sets validator = owner (line 2230); setValidator (lines 2438-2441, onlyOwner) replaces it with any non-zero address; pause (line 2456, onlyOwner) opens or closes the mint. At the block: paused is true, presaleOnly is true, totalSupply is 1,477, the validator is 0x3a01443c98a4167090c85886fafe7ddf3f8cff2f and the owner 0xc03d91e51a53be8c39d60aac8851b322e5ade35d, both plain accounts. The path is dormant; the owner can reopen it with pause(false).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: the source has no isValidSignature call; ECDSA.recover is the only check (lines 2243, 2266).
- Ruled out: a fixed key: setValidator (lines 2438-2441) lets the owner replace the validator.
- Ruled out: the same act by a direct call: publicMint needs presaleOnly == false (line 2288), and presaleOnly is true at the block; it serves any buyer, not the validator's approval. bulkDrop (line 2314) lets the owner mint free tokens to listed addresses, not a buyer's paid presale mint.
- Ruled out: an implementation used only by proxies: the tool reads no proxy, and the address is the NFT's own contract, called in the 90 days to the block.
- Ruled out: a rated issue: no replay is in the dossier and ECDSA.recover forwards all gas to the precompile, so nothing here fails with nobody migrating.
- Ruled out: a key already lost: the validator and the owner have no code at the block, so both can still sign and call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
