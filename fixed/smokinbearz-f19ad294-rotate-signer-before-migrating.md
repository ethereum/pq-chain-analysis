---
id: smokinbearz-f19ad294-rotate-signer-before-migrating
format: 2
title: Smokin' Bearz allowlist mint stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the allowlist signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf19ad29444637e4b9978ea51943484d5a2061987'
  name: SmokinBearz
  code: verified
  code_url: https://etherscan.io/address/0xf19ad29444637e4b9978ea51943484d5a2061987#code
  copies: 1
  upgradeable: 'no'
  admin: '0x701da39c68486342d4afb8bb3e87e69e2286e266'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the allowlist signer with setSignatureAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf19ad29444637e4b9978ea51943484d5a2061987'
  file: src/SmokinBearz.sol
  line: 80
  has: address recoveredAddress = digest.recover(signature);
  says: whitelistMint recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf19ad29444637e4b9978ea51943484d5a2061987'
  file: src/SmokinBearz.sol
  line: 81
  has: require(recoveredAddress == wlSignatureAddress, "Invalid signature");
  says: the recovered address must equal the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf19ad29444637e4b9978ea51943484d5a2061987'
  file: src/SmokinBearz.sol
  lines:
  - 121
  - 123
  has: function setSignatureAddress(address _wlSignatureAddress) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: unpause
  source: '0xf19ad29444637e4b9978ea51943484d5a2061987'
  file: src/SmokinBearz.sol
  lines:
  - 109
  - 111
  has: function setMintingPaused(bool _mintingPaused) public onlyOwner {
  says: the owner can unpause minting
  for:
  - what
- id: signer
  call: '0xf19ad29444637e4b9978ea51943484d5a2061987'
  fn: wlSignatureAddress()(address)
  is: '0x456B5C3cE9Cf5d43E8B7e2AaF3c0d8a5dd427B82'
  says: one signer key is set
  for:
  - what
- id: owner
  call: '0xf19ad29444637e4b9978ea51943484d5a2061987'
  fn: owner()(address)
  is: '0x701da39c68486342d4afb8bb3e87e69e2286e266'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x701da39c68486342d4afb8bb3e87e69e2286e266'
  is: empty
  says: the owner has no code
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x701da39c68486342d4afb8bb3e87e69e2286e266'
  min: 24
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: paused
  call: '0xf19ad29444637e4b9978ea51943484d5a2061987'
  fn: mintingPaused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - what
- id: wl
  call: '0xf19ad29444637e4b9978ea51943484d5a2061987'
  fn: whitelistEnabled()(bool)
  is: true
  says: the allowlist phase is on
  for:
  - what
- id: supply
  call: '0xf19ad29444637e4b9978ea51943484d5a2061987'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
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
- who: r-f19ad294, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Smokin'' Bearz: whitelistMint accepts only an ECDSA signature from one stored signer, no ERC-1271
    path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the signer''s account takes real
    code, and the owner (a live account, 24 transactions) can replace it with setSignatureAddress first. Minting
    is paused with nothing minted; the owner can reopen it. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint recovers with ECDSA only and compares to wlSignatureAddress (SmokinBearz.sol:80-81); owner EOA can call setSignatureAddress (121) and unpause (109)"
  claims: "dbe53b9f1759e769b8820356ad41be625750535b9fa3016c638057eb4cba8aca"
related: []
---

## What happens

This NFT sale lets allowlisted buyers mint only with an ECDSA signature from one stored signer key. If that key's account takes real code, allowlist mints fail; an EIP-7702 delegation keeps working. Minting is paused and no token has been minted; the owner can reopen it.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xf19ad29444637e4b9978ea51943484d5a2061987#code) recovers the signature and requires it to equal wlSignatureAddress.
- [setSignatureAddress](https://etherscan.io/address/0xf19ad29444637e4b9978ea51943484d5a2061987#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

whitelistMint (src/SmokinBearz.sol, lines 61-88) requires minting unpaused and the allowlist enabled, hashes discordIdHash, chain id and msg.sender as an eth-signed message, recovers it with OpenZeppelin ECDSA (line 80) and requires the result to equal the stored wlSignatureAddress (line 81). setSignatureAddress (lines 121-123, onlyOwner) replaces that key. At the block: mintingPaused true, whitelistEnabled true, totalSupply 0, wlSignatureAddress 0x456b5c3c...7b82 (no code, nonce 16), owner 0x701da39c...e266 (no code, nonce 24), so the owner is a live EOA that can unpause and rotate the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: whitelistMint calls ECDSA.recover only (line 80) and compares the address (line 81).
- Ruled out: a gas limit fixed in code: the recovery uses OpenZeppelin ECDSA, a staticcall with all gas, so nothing breaks with nobody migrating.
- Ruled out: a direct path for allowlisted buyers: the public mint (lines 49-59) needs the allowlist disabled, a different sale phase the owner chooses with setWhitelistEnabled; it does not replace the capped per-Discord allowlist mint.
- Ruled out: path closed for good: the pause and allowlist are owner settings (lines 109-115) and the owner is an EOA with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
