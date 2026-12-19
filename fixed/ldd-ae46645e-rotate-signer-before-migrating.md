---
id: ldd-ae46645e-rotate-signer-before-migrating
format: 2
title: 'LDD: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Its signed mint waves are closed. If the owner opens one, a signer with real code breaks it; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  name: LDD
  code: verified
  code_url: https://etherscan.io/address/0xae46645e4fe4b0008b686e53a7b0ab932e16f9da#code
  copies: 1
  upgradeable: 'no'
  admin: '0x64f49931fde54852a8bef6e194546eac782b215b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  file: LDD.sol
  line: 1979
  has: ).toEthSignedMessageHash().recover(signature);
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  file: LDD.sol
  line: 1980
  has: require(signers[signer] == true, "Invalid signer");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  file: LDD.sol
  line: 2023
  has: function setSigner
  says: setSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: window-condition
  source: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  file: LDD.sol
  lines:
  - 2062
  - 2063
  has: require(block.timestamp < mintWaves[waveNum].endTime);
  says: A mint needs the block time inside the chosen wave's window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: wave-of-voucher
  source: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  file: LDD.sol
  line: 1983
  has: _mint(quantity, voucher.waveNum);
  says: whitelistMint mints in the wave its voucher names
  for:
  - what
  - evidence-1
  - notes
- id: wave-1
  call: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  fn: mintWaves(uint256)(uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '1'
  is:
  - '1656036000'
  - '1656122399'
  - '80000000000000000'
  - '57'
  - '1'
  - '100'
  says: Wave 1 ended at 1656122399 (2022-06-25), before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: wave-2
  call: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  fn: mintWaves(uint256)(uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '2'
  is:
  - '1659492000'
  - '1659502799'
  - '80000000000000000'
  - '77'
  - '4'
  - '900'
  says: Wave 2 ended at 1659502799 (2022-08-03), before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: wave-3
  call: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  fn: mintWaves(uint256)(uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '3'
  is:
  - '1659506400'
  - '1660111199'
  - '80000000000000000'
  - '10'
  - '823'
  - '823'
  says: Wave 3 ended at 1660111199 (2022-08-10), before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: wave-4
  call: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  fn: mintWaves(uint256)(uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '4'
  is:
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  says: Wave 4 has no window, so no mint fits it
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: wave-setter
  source: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  file: LDD.sol
  lines:
  - 1996
  - 2005
  has: mintWaves[waveNum] = MintWave(
  says: The owner can set a new wave's window with setMintWave
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xae46645e4fe4b0008b686e53a7b0ab932e16f9da'
  fn: owner()(address)
  is: '0x64f49931fde54852a8bef6e194546eac782b215b'
  says: The owner can open a wave and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x64f49931fde54852a8bef6e194546eac782b215b'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x64f49931fde54852a8bef6e194546eac782b215b'
  min: 1
  says: The owner has sent transactions
  for:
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (LDD.sol:1979) is the only caller of recover; waves 1-3 ended 2022, wave 4 empty (mintWaves reads); setMintWave/setSigner onlyOwner"
  claims: "8731d93daf3fe42e56e552a56265a55c906d19065ad13818f279ad1956a30ade"
related: []
---

## What happens

LDD's whitelistMint, its only function that recovers a signature, is dormant: waves 1 to 3 ended in 2022 and wave 4 has no window. The owner can open a wave; then mints need an ECDSA signature of a listed signer, and fail if that signer takes real code. The owner can replace the signer first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xae46645e4fe4b0008b686e53a7b0ab932e16f9da#code) mints in its voucher's wave only inside that wave's window, after an ECDSA signature of a listed signer.
- [setMintWave and setSigner](https://etherscan.io/address/0xae46645e4fe4b0008b686e53a7b0ab932e16f9da#code) open a wave and change who may sign; only the owner can call them.
- Waves 1 to 3 ended in 2022 and wave 4 has no window; the owner is [0x64f4…215b](https://etherscan.io/address/0x64f49931fde54852a8bef6e194546eac782b215b), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (LDD.sol, line 1966) recovers a signer on line 1979 and tests it on line 1980 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (LDD.sol, line 2023) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _mint (lines 2062-2063) needs the block time inside the voucher's wave window; waves 1 to 3 ended in 2022 and waves 0, 4 to 30, 100 and 1000 have none (a mapping, not enumerable). The owner, an account without code that has sent transactions, can set a wave with setMintWave (line 1996); the path is not closed for good. publicMint uses wave 4 on other terms.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended mint waves and the owner's setMintWave that reopens them; migration notice and rating stand.
