---
id: nbean-7b2f8108-signer-upgrade-only
format: 2
title: 9Bean whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b2f81089280c81a5246408ba8a541cc86465be5'
  name: NBean
  code: verified
  code_url: https://etherscan.io/address/0x12305d63c66f31395e4e110003fb467ab510c2ee#code
  proxy_of: '0x12305d63c66f31395e4e110003fb467ab510c2ee'
  copies: 1
  upgradeable: 'yes'
  admin: '0x89884fbfce7fe20b3cf94de655e560c14c727c9f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that can replace the signer key before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x12305d63c66f31395e4e110003fb467ab510c2ee'
  file: contracts/NBean.sol
  line: 33
  has: require(ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(msg.sender))), signature) ==
    signer, "wrong signature");
  says: the signature of the caller's address is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mintwl
  source: '0x12305d63c66f31395e4e110003fb467ab510c2ee'
  file: contracts/NBean.sol
  lines:
  - 47
  - 54
  has: checkWhitelistEligibility(signature);
  says: mintWhitelist mints only after the signature check
  for:
  - evidence-1
  - what
- id: init-only
  source: '0x12305d63c66f31395e4e110003fb467ab510c2ee'
  file: contracts/NBean.sol
  lines:
  - 19
  - 26
  has: signer = s;
  says: the signer is written in initialize; the contract has no other assignment to it
  for:
  - action
  - evidence-2
  - what
- id: setphase
  source: '0x12305d63c66f31395e4e110003fb467ab510c2ee'
  file: contracts/NBean.sol
  lines:
  - 62
  - 64
  has: function setPhase(uint8 p) external onlyOwner {
  says: the owner can change the phase
  for:
  - what
- id: publicmint
  source: '0x12305d63c66f31395e4e110003fb467ab510c2ee'
  file: contracts/NBean.sol
  lines:
  - 56
  - 60
  has: function mint() external whenPublicStarted {
  says: in the public phase mint needs no signature
  for:
  - what
- id: signer
  call: '0x7b2f81089280c81a5246408ba8a541cc86465be5'
  fn: signer()(address)
  is: '0x49ca85669d78607ecc7c336153275df76b34c68b'
  says: the stored signer key at the block
  for:
  - evidence-1
  - justification
  - what
- id: nocode
  code: '0x49ca85669d78607ecc7c336153275df76b34c68b'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: name
  call: '0x7b2f81089280c81a5246408ba8a541cc86465be5'
  fn: name()(string)
  is: 9Bean
  says: the token's name on chain
  for:
  - what
- id: phase
  call: '0x7b2f81089280c81a5246408ba8a541cc86465be5'
  fn: phase()(uint8)
  is: '0'
  says: the contract is in the whitelist phase
  for:
  - what
- id: supply
  call: '0x7b2f81089280c81a5246408ba8a541cc86465be5'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token is minted yet
  for:
  - what
- id: reinit
  call: '0x7b2f81089280c81a5246408ba8a541cc86465be5'
  data: '0xe8668c52000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000'
  from: '0x4890d2473cb2642cbdc8a70159c3d195be400eb6'
  reverts_with: 'ERC721A__Initializable: contract is already initialized'
  says: initialize cannot run again, even for the owner
  for:
  - action
  - evidence-2
  - what
- id: setphase-owner
  call: '0x7b2f81089280c81a5246408ba8a541cc86465be5'
  data: '0xc03afb590000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4890d2473cb2642cbdc8a70159c3d195be400eb6'
  is: 0x
  says: the owner can switch to the public phase
  for:
  - justification
  - what
- id: admin-owner
  call: '0x89884fbfce7fe20b3cf94de655e560c14c727c9f'
  fn: owner()(address)
  is: '0x4890d2473cb2642cbdc8a70159c3d195be400eb6'
  says: the ProxyAdmin's owner at the block
  for:
  - action
  - evidence-2
- id: upgrade-owner
  call: '0x89884fbfce7fe20b3cf94de655e560c14c727c9f'
  data: '0x99a88ec40000000000000000000000007b2f81089280c81a5246408ba8a541cc86465be500000000000000000000000012305d63c66f31395e4e110003fb467ab510c2ee'
  from: '0x4890d2473cb2642cbdc8a70159c3d195be400eb6'
  is: 0x
  says: the ProxyAdmin's owner can upgrade the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-other
  call: '0x89884fbfce7fe20b3cf94de655e560c14c727c9f'
  data: '0x99a88ec40000000000000000000000007b2f81089280c81a5246408ba8a541cc86465be500000000000000000000000012305d63c66f31395e4e110003fb467ab510c2ee'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can upgrade the proxy
  for:
  - action
  - evidence-2
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b2f81089280c81a5246408ba8a541cc86465be5'
  is: '0'
  says: the proxy holds no ETH
  for:
  - what
- id: "who-sends"
  source: "0x12305d63c66f31395e4e110003fb467ab510c2ee"
  file: "contracts/NBean.sol"
  line: 53
  has: "_mint(msg.sender, 1);"
  says: "mintWhitelist acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-7b2f8108, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 9Bean (nBean) proxy: whitelist mint accepts only an ECDSA signature from one signer key (no code,
    never sent a transaction), replaceable only by an upgrade, with no ERC-1271 path. Re-rated from HIGH to INFORMATIONAL
    (PQ-17, migration notice): whitelist minting stops only if the key migrates, and the owner (also the ProxyAdmin
    owner, a live plain account) can upgrade or switch to the public phase, which needs no signature. Phase 0, nothing
    minted of 100, holds no ETH. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the ECDSA recovery against the signer set at setup, the spent initializer, the owner able to set the phase and upgrade while others are refused. PQ-17 INFORMATIONAL fits as a migration notice."
  claims: "8fdb7b5c0b015ce64e8a304a93eb6e3d4c931e70d1f0a0a268f1742a66fe8836"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; nothing minted, the proxy holds no ETH, the owner can open a public mint or upgrade the signer; allowlisted buyers cannot make it vouch: third-party holds."
  claims: "9bbf87a2055f9c663a880fcfa07e03c36a47dcecd6a0121ecf3c468c9e4d9a09"
related: []
---

## What happens

nbean's whitelist mint needs an ECDSA signature of one stored key. If its account takes real code, that mint stops and allowlisted buyers can't make it vouch; an EIP-7702 delegation still works. Nothing is minted yet. Only an upgrade replaces the key; the owner can open a public mint instead.

## Evidence

- [checkWhitelistEligibility](https://etherscan.io/address/0x12305d63c66f31395e4e110003fb467ab510c2ee#code) recovers the caller's signed address with ECDSA and requires it to equal the stored signer.
- The signer is written only in [initialize](https://etherscan.io/address/0x12305d63c66f31395e4e110003fb467ab510c2ee#code), which has already run; the proxy's admin owner can upgrade it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose admin is a ProxyAdmin owned by 0x4890d2473cb2642cbdc8a70159c3d195be400eb6 (an account without code, nonce 103), which is also the NBean owner. mintWhitelist (NBean.sol lines 47-54) requires phase 0, supply below maxSupply, no prior balance, then checkWhitelistEligibility (lines 28-35): ECDSA.recover of the eth-signed hash of msg.sender must equal the stored signer, else 'wrong signature'. The signer is written only in initialize (line 23), which already ran (a call reverts 'already initialized'); there is no setter. At the block phase is 0, totalSupply 0 of maxSupply 100, the signer 0x49ca85669d78607ecc7c336153275df76b34c68b has no code and nonce 0. setPhase (lines 62-64, onlyOwner) can switch to phase 1, where mint() (lines 56-60) needs no signature; an eth_call of setPhase(1) from the owner succeeds. ProxyAdmin.upgrade from the owner succeeds and from another address reverts 'Ownable: caller is not the owner'. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: checkWhitelistEligibility only compares the ECDSA-recovered address (line 33).
- Ruled out: a setter for the signer: NBean.sol writes signer only in initialize (line 23), which cannot run again.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the precompile through ecrecover with all remaining gas.
- Ruled out: an unused implementation: this is the initialized proxy itself (name 9Bean, signer set); the dossier lists no copies.
- Ruled out: a direct path without a signature in phase 0: mint() requires phase 1; the owner can set it, which the card states.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
