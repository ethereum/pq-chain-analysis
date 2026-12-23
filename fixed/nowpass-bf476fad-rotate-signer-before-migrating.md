---
id: nowpass-bf476fad-rotate-signer-before-migrating
format: 2
title: Presale vouchers stop working if the validator key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the validator account takes real code, and the owner can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  name: NowPass
  code: verified
  code_url: https://etherscan.io/address/0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2#code
  copies: 1
  admin: '0xc03d91e51a53be8c39d60aac8851b322e5ade35d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 108
impact: liveness
action: Replace the validator key with setValidator before the validator's account takes real code.
evidence_level: source
checks:
- id: key
  call: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  fn: validator()(address)
  is: '0x3a01443c98a4167090c85886fafe7ddf3f8cff2f'
  says: the validator key every voucher must recover to, as stored at this block
  for:
  - what
- id: recover
  source: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  file: NowPass.sol
  line: 2267
  has: return ECDSA.recover(digest, signature);
  says: a voucher is checked by recovering its signer with ECDSA
  for:
  - evidence-1
  - what
- id: noaddr
  source: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  file: NowPass.sol
  lines:
  - 1051
  - 1054
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: a recovery that yields no address is an error, so a signer with real code fails
  for:
  - evidence-1
  - what
- id: compare
  source: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  file: NowPass.sol
  line: 2244
  has: require(check(qty, nonce, addr, signature) == validator, "Not verified");
  says: the recovered address must equal the stored validator
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  file: NowPass.sol
  lines:
  - 2439
  - 2442
  has: function setValidator(address _validator) public onlyOwner
  says: setValidator writes a new validator key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  file: NowPass.sol
  line: 63
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner can call setValidator
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  fn: owner()(address)
  is: '0xc03d91e51a53be8c39d60aac8851b322e5ade35d'
  says: the account that can replace the validator key
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xc03d91e51a53be8c39d60aac8851b322e5ade35d'
  min: 1
  says: the owner key has sent transactions, so it can still call setValidator
  for:
  - action
  - evidence-2
  - justification
- id: key-eoa
  code: '0x3a01443c98a4167090c85886fafe7ddf3f8cff2f'
  is: empty
  says: the validator account has no code at this block, so its signatures still recover
  for:
  - justification
  - what
- id: paused
  call: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  fn: paused()(bool)
  is: true
  says: the mint is paused at this block
  for:
  - what
- id: supply
  call: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  fn: totalSupply()(uint256)
  is: 2750
  says: all 2,750 tokens of the cap are minted at this block
  for:
  - what
- id: cap
  source: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  file: NowPass.sol
  line: 2248
  has: require(tm + qty < 2751, "SOLD OUT!");
  says: no mint is possible while totalSupply is 2,750
  for:
  - what
- id: unpause
  source: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  file: NowPass.sol
  lines:
  - 2457
  - 2459
  has: function pause(bool _state) public onlyOwner()
  says: the owner can unpause the mint
  for:
  - what
- id: burn
  source: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  file: NowPass.sol
  lines:
  - 2347
  - 2349
  has: function burn(uint256 tokenId) external
  says: a token holder can burn its token
  for:
  - what
- id: burn-counter
  source: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  file: NowPass.sol
  line: 1666
  has: _burnCounter++;
  says: a burn increments the burned counter
  for:
  - what
- id: supply-formula
  source: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  file: NowPass.sol
  line: 1238
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply is minted minus burned, so a burn frees room under the cap
  for:
  - what
- id: voucher
  call: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  fn: check(uint256,uint256,address,bytes)(address)
  args:
  - 1
  - 443715
  - '0x45cD057767cEdFe26cF20817Ce335beBeFfCbBA6'
  - '0x3202e87ed62043df1dc0d33412e2519c08412aae2a0a582d8a81a8a836d307051f9be845d3462c2c7d67a2e4e3c723b2e5546d010a212ee5c7498107090b7b881b'
  is: '0x3a01443c98a4167090c85886fafe7ddf3f8cff2f'
  says: a real voucher's signature recovers to the validator at this block
  for:
  - evidence-3
- id: mint-tx
  tx: '0x57d63799d9773023d79c43d5a20a31b338d71fbdfcf53e8b215e554e4ea7e6ad'
  to: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  ok: true
  says: a presale mint with a voucher went through
  for:
  - evidence-3
- id: selector
  selector: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  fn: presaleMint(uint256,uint256,address,bytes)
  says: the contract carries the voucher mint function
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  is: 0
  says: the contract holds no ETH at this block
  for:
  - notes
- id: impl-slot
  storage: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - notes
- id: admin-slot
  storage: '0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: 'the EIP-1967 admin slot is empty: no proxy admin can change the code'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf476fad, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NowPass mints presale tokens on a voucher that recovers with ECDSA to a stored validator key;
    setValidator (onlyOwner, owner a live EOA with nonce 107) replaces it, so the key holder rotates before its
    account takes real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17): nobody loses anything unless
    the validator moves its own account to real code, and the path is dormant at the block (paused, supply 2,750
    of a 2,751 cap, burn frees room, owner can unpause). Refuter agreed, no corrections; checked with verify_card.py
    (accept) for the card as filed. Contract holds nothing.'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires check()==validator (NowPass.sol:2244, 2267) with ecrecover treated as zero on a code account; setValidator onlyOwner, owner live; dormant: paused, supply 2,750 of 2,751, burn frees room"
  claims: "24fa5fd84dd721a7ee6763603a92d05550d96481501e0cc55e578c24f0a2e7b9"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok: presaleMint requires the voucher's recovery to equal the stored validator, a real 2023 voucher still recovers to it, and paused with supply at cap states the dormant sale."
  claims: "24fa5fd84dd721a7ee6763603a92d05550d96481501e0cc55e578c24f0a2e7b9"
related: []
---

## What happens

Presale mints need a voucher that recovers with ECDSA to the stored validator key. If the validator account takes real code, every voucher fails until the owner replaces the key. The sale is dormant at this block: paused and sold out, though the owner can unpause and a burn frees supply.

## Evidence

- [The verified source](https://etherscan.io/address/0xbf476fad7e4ae2d679e9e739d3704a890f53c2a2#code) recovers each voucher with ECDSA and requires the result to equal the stored validator key.
- setValidator replaces that key and only the owner can call it; the [owner](https://etherscan.io/address/0xc03d91e51a53be8c39d60aac8851b322e5ade35d) has sent 107 transactions at this block.
- A [March 2023 presale mint](https://etherscan.io/tx/0x57d63799d9773023d79c43d5a20a31b338d71fbdfcf53e8b215e554e4ea7e6ad) succeeded with a voucher whose signature still recovers to the validator.

## Reviewer notes

### Mechanism

presaleMint (NowPass.sol 2238-2255) requires check(qty, nonce, addr, signature) == validator (line 2244). check calls _verify (2259-2268), which hashes the EIP-712 voucher and returns ECDSA.recover(digest, signature) (2267); OpenZeppelin's tryRecover reads ecrecover and treats a zero answer as InvalidSignature (1051-1053), so once the validator's account has real code the recovery yields nothing and presaleMint reverts instead of comparing. setValidator (2439-2442) writes the key and is onlyOwner (Ownable line 63); owner() is 0xc03d91e51a53be8c39d60aac8851b322e5ade35d at the block, an account with no code and nonce 107. State at the block: paused is true, totalSupply is 2,750 and the cap check tm + qty < 2751 (2248) with tm = totalSupply() (2240) refuses every mint. It is dormant, not closed: pause(bool) is onlyOwner (2457-2459), and burn (2347) increments _burnCounter (1666), which totalSupply subtracts (1238), so a burn frees room under the cap. An EIP-7702 delegation at the validator's account still recovers; only real code breaks the check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a proxy: the EIP-1967 implementation and admin slots are zero at the block, so an upgrade cannot change the code; the validator is written only in the constructor (2231) and setValidator (2442), so rotating it is the only way to change the key.
- Ruled out: The contract holds no ETH at the block, so nothing is locked; what the change stops is the sale.
- Ruled out: The public mint beside it needs no signature (publicMint, lines 2282-2298), so it is not a second card; it is closed at the block too (paused, sold out).
- Ruled out: The sale is dormant, not closed for good: the owner can unpause and a holder's burn lowers totalSupply under the 2,751 cap, so the voucher path can reopen and the notice still applies.
- Ruled out: No replay of this contract is in the study's record (scan.families has no replays), so the verdict rests on the verified source and the on-chain reads.
- Ruled out: The study's trace lists 30 recoveries to 0x3a01443c98a4167090c85886fafe7ddf3f8cff2f in March 2023; I re-ran one real voucher through check() at the block and it recovers to that validator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
