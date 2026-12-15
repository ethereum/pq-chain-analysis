---
id: token-1e8e3765-signed-shortcut-lost
format: 2
title: wQOIN mint vouchers stop working once the minter account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the minter key moves to real code; the minter can still mint directly and the owner
  can replace it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e8e3765faab972769a8ae3fd5b5ba8b61fb3073'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x7d3d8b5a2e27c8e020d1bb65fa2a9c51c38265c2#code
  proxy_of: '0x7d3d8b5a2e27c8e020d1bb65fa2a9c51c38265c2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbfc0d88b6e269d87aef5395e574069be2281289a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the minter account takes real code, set a new minter key with setMinter or mint open vouchers directly
  with mint.
evidence_level: source
checks:
- id: impl
  storage: '0x1e8e3765faab972769a8ae3fd5b5ba8b61fb3073'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7d3d8b5a2e27c8e020d1bb65fa2a9c51c38265c2'
  says: the proxy runs the Token code at 0x7d3d8b5a
  for:
  - notes
- id: name
  call: '0x1e8e3765faab972769a8ae3fd5b5ba8b61fb3073'
  fn: name()(string)
  is: Wrapped QOIN
  says: the token at the proxy is Wrapped QOIN
  for:
  - what
- id: usermint
  source: '0x7d3d8b5a2e27c8e020d1bb65fa2a9c51c38265c2'
  file: contracts/Token.sol
  lines:
  - 51
  - 63
  has: 'require(recoverSigner(ethSignedMessageHash, signature) == _minter, "userMint: Not authorized"); _minted[txID]
    = true; _mint(msg.sender, amount);'
  says: userMint mints to the caller only when the signature recovers to the stored minter
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x7d3d8b5a2e27c8e020d1bb65fa2a9c51c38265c2'
  file: contracts/Token.sol
  lines:
  - 85
  - 97
  has: return ecrecover(message, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - evidence-1
  - what
- id: bad-sig
  call: '0x1e8e3765faab972769a8ae3fd5b5ba8b61fb3073'
  fn: userMint(uint256,bytes32,bytes)()
  args:
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000003039'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'userMint: Not authorized'
  says: a signature that does not recover to the minter is refused
  for:
  - evidence-1
- id: minter
  call: '0x1e8e3765faab972769a8ae3fd5b5ba8b61fb3073'
  fn: minter()(address)
  is: '0x87d99faf7b3cc26c0aefb9977380c860443db12f'
  says: the stored minter at the block
  for:
  - what
- id: minter-code
  code: '0x87d99faf7b3cc26c0aefb9977380c860443db12f'
  is: empty
  says: the minter account has no code at the block, so its signatures recover today
  for:
  - notes
- id: minter-nonce
  nonce: '0x87d99faf7b3cc26c0aefb9977380c860443db12f'
  is: 0
  says: the minter account has never sent a transaction
  for:
  - notes
- id: mint-fn
  source: '0x7d3d8b5a2e27c8e020d1bb65fa2a9c51c38265c2'
  file: contracts/Token.sol
  lines:
  - 28
  - 33
  has: function mint(address account, uint256 amount) external onlyMinter { _mint(account, amount); }
  says: the minter can mint to any account without a signature
  for:
  - action
  - evidence-2
  - what
- id: mint-direct
  call: '0x1e8e3765faab972769a8ae3fd5b5ba8b61fb3073'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x87d99faf7b3cc26c0aefb9977380c860443db12f'
  is: 0x
  says: a direct mint call from the minter succeeds at the block
  for:
  - action
  - justification
  - what
- id: setminter
  source: '0x7d3d8b5a2e27c8e020d1bb65fa2a9c51c38265c2'
  file: contracts/Token.sol
  lines:
  - 80
  - 83
  has: 'function setMinter(address minter_) public onlyOwner { require(minter_ != address(0), "setMinter: Minter
    cannot be 0"); _minter = minter_; }'
  says: the owner can replace the minter
  for:
  - action
  - evidence-2
  - what
- id: setminter-call
  call: '0x1e8e3765faab972769a8ae3fd5b5ba8b61fb3073'
  data: '0xfca3b5aa000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xbfc0d88b6e269d87aef5395e574069be2281289a'
  is: 0x
  says: setMinter called by the owner succeeds at the block
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x1e8e3765faab972769a8ae3fd5b5ba8b61fb3073'
  fn: owner()(address)
  is: '0xbfc0d88b6e269d87aef5395e574069be2281289a'
  says: the owner is the Safe 0xbfc0d88b
  for:
  - what
- id: safe-version
  call: '0xbfc0d88b6e269d87aef5395e574069be2281289a'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: safe-threshold
  call: '0xbfc0d88b6e269d87aef5395e574069be2281289a'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for:
  - notes
- id: paused
  call: '0x1e8e3765faab972769a8ae3fd5b5ba8b61fb3073'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: supply
  call: '0x1e8e3765faab972769a8ae3fd5b5ba8b61fb3073'
  fn: totalSupply()(uint256)
  is: '2556929174508075820000000'
  says: 2,556,929.17 wQOIN are in circulation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e8e3765, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Wrapped QOIN proxy in use (its retired implementation 0x6fab2828 was removed in batch
    6). userMint accepts a voucher only when ECDSA recovers the stored minter (no code); the minter can mint directly
    and the owner Safe (2-of-5) can replace it with setMinter, so PQ-19 INFORMATIONAL. Correction to the reader''s
    lead: the signer is the minter, not owner(). Refuter agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice and the action names a live path."
  claims: "7930594aa7bd94d3fa71476c25adf66e593fe9753ac80f27f141d0aa1c2a1580"
related: []
---

## What happens

Wrapped QOIN lets a user mint wQOIN with a voucher signed by the minter key, checked with ECDSA. If the minter account takes real code, its vouchers stop working; an EIP-7702 delegation keeps working. The minter can still mint by direct call, and the owner Safe can set a new minter.

## Evidence

- [userMint](https://etherscan.io/address/0x7d3d8b5a2e27c8e020d1bb65fa2a9c51c38265c2#code) mints only when the voucher's signature recovers to the stored minter.
- [mint and setMinter](https://etherscan.io/address/0x7d3d8b5a2e27c8e020d1bb65fa2a9c51c38265c2#code) let the minter mint without a signature and the owner replace the minter.

## Reviewer notes

### Mechanism

The proxy delegates to Token at 0x7d3d8b5a (EIP-1967 slot). userMint (Token.sol lines 51-63) hashes (msg.sender, amount, txID), prefixes it as an eth_sign message, recovers the signer with ecrecover (line 96) and requires it to equal _minter (line 59), then marks txID used and mints to the caller. _minter is set at initialize and by setMinter (lines 80-83, onlyOwner). At the block _minter is 0x87d99faf, an account with no code and nonce 0, so it has only signed off chain; owner() is a Safe 1.3.0 with threshold 2. mint (lines 28-33, onlyMinter) mints any amount to any account without a signature, and an eth_call from the minter succeeds; setMinter from the owner Safe succeeds too. The token is not paused and has 2,556,929.17 wQOIN supply. Under EIP-8151 a minter whose account takes real code no longer recovers, so its vouchers revert with 'userMint: Not authorized'; the minter keeps the direct mint, and the owner can install a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a minter with code: recoverSigner (lines 85-97) calls ecrecover only.
- Ruled out: a rated finding for vouchers relied on before the minter migrates: the same mint stays open to the minter by a direct call (mint, eth_call from the minter succeeds), and the owner Safe can already void every open voucher without migrating by calling setMinter; the source does not show what a voucher holder gave up for it.
- Ruled out: a fixed gas amount: ecrecover is called with all gas (Solidity builtin), and nothing fails with nobody migrating.
- Ruled out: the lead that the signature recovers to owner(): the code compares it with _minter (line 59), which at the block is an account with no code, not the owner Safe.
- Ruled out: the retired implementation 0x6fab2828: this proxy's EIP-1967 slot names 0x7d3d8b5a at the block; that row was removed separately.
- Ruled out: the implementation 0x7d3d8b5a used alone: this card is about the proxy, which holds the supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
