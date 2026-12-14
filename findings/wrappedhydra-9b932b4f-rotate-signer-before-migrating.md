---
id: wrappedhydra-9b932b4f-rotate-signer-before-migrating
format: 2
title: Wrapped Hydra mints and burns stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner, the same account, can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b932b4fdd6747c341a71a564c7073fd4d0354d5'
  name: WrappedHydra
  code: verified
  code_url: https://etherscan.io/address/0x65d9992c0cdccfa1c786e85bed5592127d14deea#code
  proxy_of: '0x65d9992c0cdccfa1c786e85bed5592127d14deea'
  copies: 1
  upgradeable: 'yes'
  admin: '0x444fc0bf8316acb8ec4c64d1d7af566c3b406846'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new signer key with changeSigner before the owner and signer account moves to real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x9b932b4fdd6747c341a71a564c7073fd4d0354d5'
  slot: '0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe'
  is: '0x00000000000000000000000065d9992c0cdccfa1c786e85bed5592127d14deea'
  says: the proxy's implementation slot (2**256-2) names WrappedHydra at 0x65d9992c
  for:
  - proxy_of
  - what
- id: impl-name
  source: '0x65d9992c0cdccfa1c786e85bed5592127d14deea'
  file: WrappedHydra.sol
  line: 188
  has: contract WrappedHydra is TokenBase {
  says: the implementation's verified contract is WrappedHydra
  for:
  - name
- id: ecdsa
  source: '0x65d9992c0cdccfa1c786e85bed5592127d14deea'
  file: WrappedHydra.sol
  lines:
  - 238
  - 239
  has: require( signerAddress == _signer, "Signature verification failed" );
  says: checkSignature recovers the address with ecrecover and requires it to equal the stored _signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x65d9992c0cdccfa1c786e85bed5592127d14deea'
  file: WrappedHydra.sol
  lines:
  - 200
  - 207
  has: _mint(msg.sender, amount_);
  says: mintWrappedHydra checks the signer's signature, then mints to the caller
  for:
  - what
  - whose
- id: burn
  source: '0x65d9992c0cdccfa1c786e85bed5592127d14deea'
  file: WrappedHydra.sol
  lines:
  - 211
  - 218
  has: _burn(msg.sender, amount_);
  says: burnWrappedHydra checks the signer's signature, then burns the caller's tokens
  for:
  - what
- id: rotate
  source: '0x65d9992c0cdccfa1c786e85bed5592127d14deea'
  file: WrappedHydra.sol
  lines:
  - 222
  - 225
  has: function changeSigner(address newSigner_) external onlyOwner {
  says: the owner can replace the stored signer key with changeSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9b932b4fdd6747c341a71a564c7073fd4d0354d5'
  fn: owner()(address)
  is: '0xc9e83b44cb2f7cafa802292ae44a77075a660656'
  says: the token's owner, who can call changeSigner, is a non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9b932b4fdd6747c341a71a564c7073fd4d0354d5'
  fn: signer()(address)
  is: '0xc9e83b44cb2f7cafa802292ae44a77075a660656'
  says: the stored signer key is the owner's own address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x9b932b4fdd6747c341a71a564c7073fd4d0354d5'
  fn: paused()(bool)
  is: false
  says: mints and burns are not paused at the block
  for:
  - what
- id: supply
  call: '0x9b932b4fdd6747c341a71a564c7073fd4d0354d5'
  fn: totalSupply()(uint256)
  is: '3316931887650506'
  says: Wrapped Hydra minted through the signed path is outstanding and held by callers
  for:
  - whose
- id: signer-code
  code: '0xc9e83b44cb2f7cafa802292ae44a77075a660656'
  is: empty
  says: the owner and signer account has no code and no delegation
  for:
  - what
- id: admin-slot
  storage: '0x9b932b4fdd6747c341a71a564c7073fd4d0354d5'
  slot: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  is: '0x000000000000000000000000444fc0bf8316acb8ec4c64d1d7af566c3b406846'
  says: the proxy's admin slot holds 0x444fc0bf8316acb8ec4c64d1d7af566c3b406846
  for:
  - admin
  - upgradeable
- id: admin-upgrade
  bytecode: '0x9b932b4fdd6747c341a71a564c7073fd4d0354d5'
  has: 331415602f57835160e01c8062d9e5d114604a576379bbbbd3146043
  says: when the caller is the stored admin, selector 0x79bbbbd3 writes a new implementation and 0x00d9e5d1 a new
    admin
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9b932b4f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the proxy is upgradeable: its code lets the admin in slot 2**256-1, 0x444fc0bf8316acb8ec4c64d1d7af566c3b406846
    (a contract, presumed live), replace the implementation; the header should say upgradeable yes with admin 0x444fc0bf
    instead of ''not established''. The rest of the card holds; the action (changeSigner by the owner) stays right,
    and an upgrade by that admin is a second way out.'
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wrapped Hydra proxy: mints and burns need an ECDSA signature from the stored signer, the owner''s
    own account without code, which changeSigner replaces; not paused, supply outstanding. Re-rated from LOW to
    INFORMATIONAL (PQ-17), a migration notice; confirmed. The refuter disagreed on the proxy''s upgradeability;
    the reader corrected it to upgradeable, with the admin read from the proxy''s admin slot and code.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignature requires ecrecover == stored _signer (ecdsa); owner, the same code-less account, can changeSigner (rotate, owner, signer, signer-code); not paused (paused)"
  claims: "a1b2cf2d744c17699346c1a97e250ec6a24bbcbe938dc51cdad2bf7b1d439a72"
related: []
---

## What happens

This proxy runs the Wrapped Hydra token: each mint and burn needs an ECDSA signature from one stored key, held by the owner's account, which has no code. If that account takes real code, mints and burns stop until changeSigner sets a new key. The token is not paused.

## Evidence

- [checkSignature](https://etherscan.io/address/0x65d9992c0cdccfa1c786e85bed5592127d14deea#code) recovers the signer with ecrecover and requires it to equal the stored signer.
- [changeSigner](https://etherscan.io/address/0x65d9992c0cdccfa1c786e85bed5592127d14deea#code) lets the owner replace the key; owner and signer are both 0xc9e83b44cb2f7cafa802292ae44a77075a660656.

## Reviewer notes

### Mechanism

The 85-byte proxy reads its implementation from slot 2**256-2 and its admin from slot 2**256-1. Calls from the admin with selector 0x79bbbbd3 write slot 2**256-2 and with 0x00d9e5d1 write slot 2**256-1; every other call is delegated to the implementation, WrappedHydra (verified). mintWrappedHydra (lines 200-209) and burnWrappedHydra (211-220) call checkSignature (234-241): s in the low half, v 27 or 28, the message hash not used before, then ecrecover must equal the stored _signer, and the hash is marked used. Mint credits msg.sender; burn takes msg.sender's tokens. Both pass through whenNotPaused, which the owner sets with pause and unpause. _signer is set by initialize (non-zero) and by the owner-only changeSigner (222-226).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signature another party relies on: the signer is the owner, which can already void every unused mint signature with changeSigner without migrating; a mint signature does not name the signer (line 202), so a new key can sign it again.
- Ruled out: An ERC-1271 path for a signer with code: checkSignature has none (lines 234-241).
- Ruled out: A fixed gas amount: the code calls Solidity's built-in ecrecover (line 238), which forwards the remaining gas.
- Ruled out: An unset signer: initialize and changeSigner refuse the zero address (lines 195, 223); signer() at the block is the owner's address.
- Ruled out: An EIP-7702 delegation at the signer: its account has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
