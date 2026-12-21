---
id: solanft721-3f1c8240-rotate-signer-before-migrating
format: 2
title: Solarr Square mints stop if the owner address comes to hold real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner address takes real code, and the holder can move the key first by
  a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f1c82409e404a13c3d0b3148d0c236ae683adc6'
  name: SolaNFT721
  code: verified
  code_url: https://etherscan.io/address/0x3f1c82409e404a13c3d0b3148d0c236ae683adc6#code
  copies: 4
  family: 3345909af2dab9034d6f8684e84a0b2f
  upgradeable: 'no'
  admin: '0x044e4f41b7388d1cd10befa890563366e12c33c8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep ownership on accounts with no code or a delegation, so the owner's signature still recovers under the
  change.
evidence_level: source
checks:
- id: verify
  source: '0x3f1c82409e404a13c3d0b3148d0c236ae683adc6'
  file: contracts/SolaNFT721.sol
  line: 818
  has: require(owner == ecrecover(
  says: each mint signature is recovered with ECDSA and must equal the stored owner address
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x3f1c82409e404a13c3d0b3148d0c236ae683adc6'
  file: contracts/SolaNFT721.sol
  lines:
  - 830
  - 838
  has: function createCollectible(
  says: the mint entry verifies the signed payload and mints the new token to the caller
  for:
  - what
- id: rotate
  source: '0x3f1c82409e404a13c3d0b3148d0c236ae683adc6'
  file: contracts/SolaNFT721.sol
  line: 809
  has: function transferOwnership(address newOwner) external onlyOwner
  says: the owner can hand the stored key to a new address by a direct call, with no signature needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init
  source: '0x3f1c82409e404a13c3d0b3148d0c236ae683adc6'
  file: contracts/SolaNFT721.sol
  line: 793
  has: tokenCounter = 1;
  says: the mint counter starts at 1 in the constructor
  for:
  - what
- id: name
  call: '0x3f1c82409e404a13c3d0b3148d0c236ae683adc6'
  fn: name()(string)
  is: Solarr Square
  says: the collection's name, for readers
  for:
  - what
- id: owner-val
  call: '0x3f1c82409e404a13c3d0b3148d0c236ae683adc6'
  fn: owner()(address)
  is: '0x044e4f41b7388d1cd10befa890563366e12c33c8'
  says: the stored owner address whose signature the mint requires
  for:
  - what
- id: supply
  call: '0x3f1c82409e404a13c3d0b3148d0c236ae683adc6'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - what
- id: counter
  call: '0x3f1c82409e404a13c3d0b3148d0c236ae683adc6'
  fn: tokenCounter()(uint256)
  is: 1
  says: the mint counter still sits at the constructor's starting value, so no mint ever succeeded
  for:
  - what
- id: signer-delegation
  code: '0x044e4f41b7388d1cd10befa890563366e12c33c8'
  is: delegation
  target: '0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0'
  says: the owner account carries an EIP-7702 delegation designator, the code form the change still recovers
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x044e4f41b7388d1cd10befa890563366e12c33c8'
  is: 97
  says: the owner account sends its own transactions, an ordinary account
  for:
  - what
- id: whitelist-live
  code: '0x044febda75f2a87c735bfdbe22eef5ea14a49711'
  is: contract
  says: the whitelist contract the mint path asks is live code at the block
  for:
  - notes
- id: owner-whitelisted
  call: '0x044febda75f2a87c735bfdbe22eef5ea14a49711'
  fn: isAccountWhitelisted(address)(bool)
  args:
  - '0x044e4f41b7388d1cd10befa890563366e12c33c8'
  is: true
  says: the whitelist accepts the owner address as a caller, so the mint path is open
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f1c8240, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: PQ-17 migration notice with a corrected premise. Minting needs
    the stored owner''s ECDSA signature (the only recovery site, no ERC-1271 selector in any encoding), but the
    owner account already holds exactly the 23-byte 0xef0100 EIP-7702 delegation indicator, the one code form the
    change still recovers, so nothing breaks with nobody acting; real code at that address would stop all minting
    until transferOwnership moves it. Nothing ever minted (totalSupply 0, tokenCounter at its constructor start),
    so no holders depend on the path. Both readers agree.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: mint needs the stored owner's signature (line 818, only path createCollectible), the owner holds a 23-byte 7702 delegation, and transferOwnership rotates it by direct call."
  claims: "fa529ed31518b031da9d116df348e4c4622e4a902452f657f222caea335e2f1f"
related: []
---

## What happens

Minting a Solarr Square token needs the stored owner's signature to verify. No token has been minted. The owner account already holds an EIP-7702 delegation, which the change still recovers. If the owner address ever holds real code, minting stops until ownership moves to an ordinary account.

## Evidence

- The [mint entry](https://etherscan.io/address/0x3f1c82409e404a13c3d0b3148d0c236ae683adc6#code) recovers the signature with ECDSA and requires it to equal the stored owner address.
- The [owner key](https://etherscan.io/address/0x3f1c82409e404a13c3d0b3148d0c236ae683adc6#code) is handed on by a direct call, and the owner account carries only an EIP-7702 delegation.

## Reviewer notes

### Mechanism

createCollectible (lines 830-838) calls verifySign, mints the token to the caller and sets its URI; the token counter starts at 1 in the constructor (line 793) and rises with each mint. verifySign (lines 816-819) hashes this contract's address with the requested token URI, adds the Ethereum signed-message prefix and recovers a signer with ecrecover; line 818 demands the recovered address equal the stored owner. The owner is set to the deployer in the constructor (line 794) and only transferOwnership (line 809, onlyOwner) changes it, a direct call needing no signature. Minting is also gated by a whitelist contract (storage slot 12, 0x044febda75f2a87c735bfdbe22eef5ea14a49711) whose isAccountWhitelisted must accept the caller; nothing in this contract can change it. State at block 26,438,999: the owner is 0x044e4f41b7388d1cd10befa890563366e12c33c8, an ordinary account with nonce 97 whose code is the 23-byte EIP-7702 designator 0xef0100 pointing at 0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0; the whitelist contract has code and accepts the owner address as a caller; totalSupply is 0 and tokenCounter is 1, so no mint has ever succeeded. Under the change, ecrecover returns the address only for empty code or a delegation designator, so the current owner still recovers and minting keeps working; an owner address holding real code would never recover, and minting stops until transferOwnership sets an ordinary owner, which the owner account can still call directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifySign has none; the only recovery is the ecrecover at line 818, compared with the stored owner.
- Ruled out: a direct mint without a signature: the only mint path is createCollectible, whose internal _mint is reached only from it, so the signature cannot be skipped.
- Ruled out: a fixed gas amount at the precompile: the scan of this code found one recovery call with no constant gas given and no swept calls, and the source passes no gas to the recovery.
- Ruled out: a signature another party holds and this contract checks later: the signature is checked in the same call that mints, and nothing of the contract's is released on it afterwards.
- Ruled out: the path closed for good: it is open, since the whitelist contract has code and accepts the owner address as a caller, and the owner account is live (nonce 97).
- Ruled out: an empty signer slot or a keyholder already under real code: the owner is read at the block and its code is exactly the 23-byte delegation designator, the form the change still recovers.
- Ruled out: another copy's state: the row stands for four addresses with this code, and the header facts and state reads here are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
