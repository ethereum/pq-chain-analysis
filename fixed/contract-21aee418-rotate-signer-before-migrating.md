---
id: contract-21aee418-rotate-signer-before-migrating
format: 2
title: Bridge relayer keys must be replaced before they move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a relayer moves to real code; the owner can then replace that key with setRelayer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21aee418d36a7b856209c403f09118e7f3934331'
  code: bytecode
  code_url: https://etherscan.io/address/0x21aee418d36a7b856209c403f09118e7f3934331#code
  copies: 1
  upgradeable: 'no'
  admin: '0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace each relayer key with setRelayer before moving that relayer's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x21aee418d36a7b856209c403f09118e7f3934331'
  has: 9160809060015afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x21aee418d36a7b856209c403f09118e7f3934331'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the claim hash is signed as an Ethereum signed message, an ECDSA signature by a key
  for:
  - evidence-1
  - what
- id: relayer-check
  bytecode: '0x21aee418d36a7b856209c403f09118e7f3934331'
  has: 5b6001600160a01b0316600090815260036020526040902090565b610ce756
  says: the recovered address is looked up in the relayer mapping at slot 3 and the claim reverts if it is not set
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  bytecode: '0x21aee418d36a7b856209c403f09118e7f3934331'
  has: 5b6001600160a01b031690610c51813384610d5956
  says: after the check the claim transfers the token amount to the caller
  for:
  - evidence-1
  - what
- id: set-relayer
  bytecode: '0x21aee418d36a7b856209c403f09118e7f3934331'
  has: 610636610725565b60018060a01b0316600052600360205260406000209060ff801983541691151516179055
  says: setRelayer passes the onlyOwner check and writes the relayer mapping at slot 3
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x21aee418d36a7b856209c403f09118e7f3934331'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: owner
  call: '0x21aee418d36a7b856209c403f09118e7f3934331'
  fn: owner()(address)
  args: []
  is: '0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-relayer
  call: '0x21aee418d36a7b856209c403f09118e7f3934331'
  fn: isRelayer(address)(bool)
  args:
  - '0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558'
  is: true
  says: the owner is itself a relayer
  for:
  - evidence-2
  - what
- id: not-paused
  call: '0x21aee418d36a7b856209c403f09118e7f3934331'
  fn: paused()(bool)
  args: []
  is: false
  says: claims are not paused at the block
  for:
  - justification
- id: usdc-supported
  call: '0x21aee418d36a7b856209c403f09118e7f3934331'
  fn: supportedTokens(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is a supported token
  for:
  - justification
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x21aee418d36a7b856209c403f09118e7f3934331'
  is: 380741
  says: the contract holds 0.380741 USDC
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
- who: r-21aee418, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified bridge (bytecode only): a token claim pays out only when an address the owner marked
    as a relayer signs it with ECDSA, with no ERC-1271 path; the owner (a live account without code, itself a relayer)
    replaces relayers with setRelayer. PQ-17 migration notice, re-rated LOW to INFORMATIONAL; claims are not paused.
    Kept a candidate with the author''s open questions (other relayers, which setRelayer emits no event for; unpriced
    tokens held). The refuter agreed on every part; no corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode's checks show the claim recovers an eth_sign ECDSA signature and pays only a slot-3 relayer; owner() is a codeless relayer that can call onlyOwner setRelayer; the path is not paused."
  claims: "6b9a9d5b313889ceb9b9a1224609e62bec13d8f1fec609d572c4eaacdc7e9529"
related: []
---

## What happens

This token bridge pays a claim only if it carries an ECDSA signature from an address the owner marked as a relayer; the owner is one. A relayer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [claim function](https://etherscan.io/address/0x21aee418d36a7b856209c403f09118e7f3934331#code) recovers an ECDSA signature and pays only if the signer is a stored relayer.
- Its [owner](https://etherscan.io/address/0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558), an account without code, is a relayer and can add or remove relayers with setRelayer.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. claimTokens(address,uint256,bytes32,bytes) (selector 0x1811fbb4) is nonReentrant and whenNotPaused, requires the token to be supported (mapping at slot 2), a non-zero amount and an unused nonce (mapping at slot 4). It hashes the packed token, caller, amount and nonce, adds the eth_sign prefix, requires a 65-byte signature and calls the ecrecover precompile with all remaining gas. It then requires the recovered address to be set in the relayer mapping at slot 3 (revert text in Turkish: only the bridge's authorities may approve), marks the nonce used and transfers the amount of the token to the caller. setRelayer(address,bool) (0xecd8dc3a) is onlyOwner and writes slot 3; setSupportedToken and addSupportedToken write slot 2. lockTokens(address,uint256,bool) pulls tokens from the caller with transferFrom and emits an event. At the block the contract is not paused, USDC is supported, the owner is an EOA (nonce 37) and is itself a relayer, and the contract holds 0.380741 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for relayers with code: neither the final (1626ba7e) nor the legacy (20c13b0b) ERC-1271 selector is in the code.
- Ruled out: a fixed gas amount: the ecrecover call passes GAS (all remaining gas), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a closed path: paused() is false and USDC is a supported token at the block.
- Ruled out: an owner sweep: the dispatcher has 14 selectors (claimTokens, lockTokens, setRelayer, setSupportedToken, addSupportedToken, pause, unpause, ownership functions and views); none moves tokens out except claimTokens.
- Ruled out: proxies or clones of this code: none in copies_at_block.tsv.gz or runs.tsv.gz for this address; the address has no DELEGATECALL and is not a proxy.

### Questions

- Which addresses other than the owner are relayers at block 26,438,999? setRelayer emits no event, so only the calldata of the owner's setRelayer transactions would list them.
- Is the bridge in use: how many transactions called it in the 90 days to the block, and when was the last claim?
- Does the contract hold tokens other than the priced ones (it holds 0.380741 USDC)? Its token transfers were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
