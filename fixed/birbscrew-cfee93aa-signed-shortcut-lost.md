---
id: birbscrew-cfee93aa-signed-shortcut-lost
format: 2
title: Birbs Crew vault mint by signature stops for vaults with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vault mint breaks for a vault that moves to real code; it can still mint by calling
  mintMoonbird.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfee93aa0ad95a0552effde1f38121916873f475'
  name: BirbsCrew
  code: verified
  code_url: https://etherscan.io/address/0xcfee93aa0ad95a0552effde1f38121916873f475#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7498040aaa94b34823b038bd7a05e9464335728'
value:
  usd: 1516
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell Moonbird vault holders to mint with their vault before moving its account to real code, or to call
  mintMoonbird from it.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcfee93aa0ad95a0552effde1f38121916873f475'
  file: BirbsCrew.sol
  line: 233
  has: return ecrecover(check, v, r, s);
  says: verifyString recovers the signer with ECDSA
  for:
  - justification
  - what
- id: vaultcmp
  source: '0xcfee93aa0ad95a0552effde1f38121916873f475'
  file: BirbsCrew.sol
  line: 248
  has: _vaultAddress == verifyString(_msg, _v, _r, _s),
  says: mintVault requires the named vault to be the recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: vaultmint
  source: '0xcfee93aa0ad95a0552effde1f38121916873f475'
  file: BirbsCrew.sol
  line: 278
  has: mint(moonbirdIds, _vaultAddress);
  says: mintVault mints to the vault
  for:
  - evidence-1
  - what
- id: vaultsel
  selector: '0xcfee93aa0ad95a0552effde1f38121916873f475'
  fn: mintVault(uint256[],uint256[],address,string,uint8,bytes32,bytes32)
  says: mintVault is in the runtime code
  for:
  - what
- id: direct
  source: '0xcfee93aa0ad95a0552effde1f38121916873f475'
  file: BirbsCrew.sol
  line: 157
  has: mint(moonbirdIds, msg.sender);
  says: mintMoonbird mints the caller's Moonbird ids to the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directsel
  selector: '0xcfee93aa0ad95a0552effde1f38121916873f475'
  fn: mintMoonbird(uint256[],uint256[])
  says: mintMoonbird is in the runtime code
  for:
  - justification
  - what
- id: open
  source: '0xcfee93aa0ad95a0552effde1f38121916873f475'
  file: BirbsCrew.sol
  line: 245
  has: require(block.timestamp < PUBLIC_START_TIME, "Minting has ended");
  says: the vault mint is open until PUBLIC_START_TIME
  for:
  - action
  - what
- id: opencall
  call: '0xcfee93aa0ad95a0552effde1f38121916873f475'
  fn: PUBLIC_START_TIME()(uint256)
  is: '4120655757'
  says: PUBLIC_START_TIME is in the year 2100, after the block
  for:
  - what
- id: withdraw
  source: '0xcfee93aa0ad95a0552effde1f38121916873f475'
  file: BirbsCrew.sol
  line: 317
  has: '(success, ) = owner().call{value: address(this).balance}("");'
  says: the ETH held is mint proceeds that the owner withdraws
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cfee93aa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Birbs Crew (verified). mintVault (lines 236-279) mints, for each Moonbird the vault owns, to a vault
    that signed a personal_sign message, checked by ecrecover (line 233), with no ERC-1271 path. mintMoonbird (lines
    126-158) does the same with msg.sender as the holder and no signature. Both are open while block.timestamp <
    PUBLIC_START_TIME (year 2100 at the block); the refuter ran mintMoonbird by eth_call. Moved entry-by-own-signature-only
    LOW -> signed-shortcut-lost INFORMATIONAL PQ-19, liveness. The ETH held is mint proceeds, which the owner withdraws
    with full gas. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintVault requires the vault to be the ecrecover signer (BirbsCrew.sol:248) while mintMoonbird (:157) mints the same ids to the vault as caller with no signature; minting open to 2100"
  claims: "e0bde5a64710adc330698c3ea28a18e6d258b8d0ab9c61ab26cf21c30fe0ae9a"
related: []
---

## What happens

Birbs Crew mints a Moonbird token per id its holder owns; mintVault mints for a vault that signed a message. A vault whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. The vault can still mint directly with mintMoonbird; minting is open at the block.

## Evidence

- [mintVault](https://etherscan.io/address/0xcfee93aa0ad95a0552effde1f38121916873f475#code) requires the vault address to equal the ECDSA signer and mints to it.
- [mintMoonbird](https://etherscan.io/address/0xcfee93aa0ad95a0552effde1f38121916873f475#code) mints the same tokens to the caller with no signature.

## Reviewer notes

### Mechanism

mintVault (lines 236-279) requires block.timestamp < PUBLIC_START_TIME, then requires _vaultAddress == verifyString(_msg, v, r, s), which rebuilds the personal_sign hash and calls ecrecover (line 233). It then claims the vault's Proof passes and mints each Moonbird id owned by the vault to the vault (line 278). mintMoonbird (lines 126-158) does the same with msg.sender as the holder, with no signature (line 157). At block 26,438,999 PUBLIC_START_TIME is 4,120,655,757 (year 2100), far after the block's time, so both paths are open; the owner, an account without code, can move it with setPublicStartTime. The ETH held comes from mint payments and leaves only through the owner's withdraw, by call with all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a vault with code: the runtime code has no isValidSignature(bytes32,bytes) selector and mintVault calls ecrecover only.
- Ruled out: Root issue entry-by-own-signature-only (the row's lead): the same mint stays open to the vault by a direct call to mintMoonbird, so the signed path is a shortcut.
- Ruled out: A 2,300-gas exit: withdraw sends ETH by call with all gas, and the ETH is the owner's mint proceeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
