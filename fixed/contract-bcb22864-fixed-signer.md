---
id: contract-bcb22864-fixed-signer
format: 2
title: Holders' signed claim path stops if the fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the signed claim then fails for good, while direct
  claims still work.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  code: bytecode
  code_url: https://etherscan.io/address/0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411#code
  proxy_of: '0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the signer account 0x240a…948d free of real code (an EIP-7702 delegation is fine), or deploy a new
  clone with a new signer first.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  is: contract
  bytes: 45
  says: the address holds 45-byte minimal clone code
  for:
  - notes
- id: proxy-target
  bytecode: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  has: 363d3d373d3d3d363d7388a2259d5a1b21db47f2f3998870a2eb4d51cd605af43d82803e903d91602b57fd5bf3
  says: the clone's code is the standard EIP-1167 form delegating to the implementation
  for:
  - what
- id: impl-code
  code: '0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60'
  is: contract
  bytes: 9350
  says: the implementation holds 9,350 bytes of unverified code
  for:
  - notes
- id: ecdsa-call
  bytecode: '0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60'
  has: 6009546001600160a01b03908116911603610fff57
  says: the recovered address is compared with the address in slot 9 and the call jumps to a revert when they differ
  for:
  - evidence-1
  - justification
  - what
- id: invalid-proof
  bytecode: '0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60'
  has: 6c24b73b30b634b210383937b7b360991b
  says: the revert the comparison jumps to carries the reason Invalid proof
  for:
  - notes
- id: no-1271
  bytecode: '0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: init-store
  bytecode: '0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60'
  has: '600955'
  says: the code contains the PUSH1 0x09 SSTORE that writes the signer slot
  for:
  - what
- id: initialized
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  fn: initialized()(bool)
  is: true
  says: the clone is initialized
  for:
  - evidence-2
- id: signer
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  fn: authorizedSigner()(address)
  is: '0x240acf16b5401e2edb543b798aca6bc3041b948d'
  says: the stored signer is 0x240acf16
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: slot9
  storage: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  slot: '0x9'
  is: '0x000000000000000000000000240acf16b5401e2edb543b798aca6bc3041b948d'
  says: slot 9, which the comparison reads, holds the signer
  for:
  - evidence-1
  - what
- id: init-closed
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  data: '0xb2d4557f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Already initialized
  says: initialize, the only function that writes the signer, can no longer run
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x240acf16b5401e2edb543b798aca6bc3041b948d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer is an account with an EIP-7702 delegation, not real code, so it still signs under the change
  for:
  - action
  - justification
  - what
- id: creator
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  fn: creator()(address)
  is: '0x240acf16b5401e2edb543b798aca6bc3041b948d'
  says: the clone's creator is the same address as the signer
  for:
  - notes
- id: protocol-recipient
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  fn: protocolRecipient()(address)
  is: '0x240acf16b5401e2edb543b798aca6bc3041b948d'
  says: the clone's protocol recipient is the same address as the signer
  for:
  - notes
- id: collection
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  fn: collection()(address)
  is: '0x60a187ecf81d18c12eeea172cc835ed4415d59fd'
  says: the clone's first collection is 0x60a187ec
  for:
  - what
- id: bugs-collection
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  fn: bugsCollection()(address)
  is: '0xa870d18adc75632a9d01abdf034bbcc1d2e4cd04'
  says: the clone's second collection is 0xa870d18a
  for:
  - what
- id: collection-name
  call: '0x60a187ecf81d18c12eeea172cc835ed4415d59fd'
  fn: name()(string)
  is: Divit Test Collection
  says: the first collection is named Divit Test Collection
  for:
  - what
- id: bugs-name
  call: '0xa870d18adc75632a9d01abdf034bbcc1d2e4cd04'
  fn: name()(string)
  is: UnVault Bugs
  says: the second collection is named UnVault Bugs
  for:
  - what
- id: collection-supply
  call: '0x60a187ecf81d18c12eeea172cc835ed4415d59fd'
  fn: totalSupply()(uint256)
  is: 0
  says: the first collection has total supply 0 at the block
  for:
  - notes
- id: bugs-supply
  call: '0xa870d18adc75632a9d01abdf034bbcc1d2e4cd04'
  fn: totalSupply()(uint256)
  is: 0
  says: the second collection has total supply 0 at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  is: 0
  says: the clone holds no ETH at the block
  for:
  - evidence-3
- id: pool-balance
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  fn: poolBalance()(uint256)
  is: 0
  says: poolBalance is 0 at the block
  for:
  - notes
- id: total-claimed
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  fn: totalClaimed()(uint256)
  is: 0
  says: totalClaimed is 0 at the block
  for:
  - notes
- id: claim-period
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  fn: claimPeriod()(uint256)
  is: 0
  says: claimPeriod is 0 at the block
  for:
  - notes
- id: direct-claim
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  data: '0x4e71d92d'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Nothing to claim
  says: claim() without a signature reaches its payout check and reverts Nothing to claim for a caller with no rewards
  for:
  - evidence-3
  - justification
  - what
- id: signed-claim
  call: '0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411'
  data: '0xcecd96be00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid proof
  says: claimWithProof with a well-formed signature that does not recover to the stored signer reverts Invalid proof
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
- who: r-bcb22864-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to fixed-signer (PQ-17, INFORMATIONAL, candidate, bytecode). Clone 0xbcb22864 (EIP-1167 to
    unverified 0x88a2259d): claimWithProof (0xcecd96be) recovers with ecrecover forwarding all gas and compares
    with slot 9 (0x240acf16...948d); only initialize (0xb2d4557f) writes slot 9 and it reverts Already initialized
    (slot 30 low byte 1); target fixed, no upgrade selector; no ERC-1271. Signer holds a 23-byte EIP-7702 delegation
    (still signs); claim() (0x4e71d92d) pays the same accrued rewards without a signature; clone holds 0 ETH; both
    collections totalSupply 0. Fixed-signer migration notice: keep the signer free of real code or deploy a new
    clone with a new signer first. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: the clone 0xbcb22864 (45 bytes, EIP-1167) delegates to unverified 0x88a2259d; selector 0xcecd96be (claimWithProof) hashes (address(this), msg.sender, arg0, arg1, nonce, arg2) under the eth_sign prefix, recovers with ecrecover forwarding all gas (PUSH1 1 GAS STATICCALL), and compares with slot 9 (0x240acf16...948d); mismatch reverts Invalid proof. Only initialize (0xb2d4557f) writes slot 9 and it reverts Already initialized (slot 30 low byte 1); the clone target is fixed and the implementation has no upgrade selector; no ERC-1271 selectors. Slot 9 holds 0x240acf16...948d, an account with a 23-byte EIP-7702 delegation; claim() (0x4e71d92d) pays the same accrued rewards without a signature; override probes reach the ETH transfer (fails only because the clone holds 0 ETH). PQ-17 fixed-signer migration notice INFORMATIONAL fits; candidate status is right (bytecode evidence); no other finding for this address."
  claims: "e289eb0aa6aa62c42cca3ac89f2e84b4dd46c28f5b55c1cd15be325310e9d29f"
related: []
---

## What happens

This clone pays holders of two NFT collections their accrued rewards. Its signed claim needs the stored signer's ECDSA signature, which cannot be replaced here. If the signer's account takes real code, the signed path stops; an EIP-7702 delegation still signs, and holders can still claim directly.

## Evidence

- [The code](https://etherscan.io/address/0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60#code) recovers the signed claim with ecrecover, forwarding all gas, and compares the result with the stored signer.
- [This clone](https://etherscan.io/address/0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411#readContract) is initialized with signer 0x240a…948d, and initialize now reverts Already initialized.
- [The clone](https://etherscan.io/address/0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411#readContract) holds no ETH; claim() without a signature reverts Nothing to claim.

## Reviewer notes

### Mechanism

The clone 0xbcb2…b411 is an EIP-1167 minimal proxy to unverified 0x88a2259d…cd60. Selector 0xcecd96be is claimWithProof(uint256,uint256,uint256,bytes): it requires initialized (slot 30 low byte), requires arg2 >= block.timestamp (else Expired proof), hashes (address(this), msg.sender, arg0, arg1, nonce, arg2) with nonce = slot 29[msg.sender] under the Ethereum Signed Message prefix, recovers with ecrecover forwarding all gas (PUSH1 1 GAS STATICCALL at 0x23f7), and compares the result with slot 9; mismatch jumps to Invalid proof at 0x0fff. On success it increments the nonce, updates accrued reward mappings and pays msg.sender. claim() (0x4e71d92d) computes and pays the same accrued rewards with no signature; a simulation with accrued values paid 3000 wei through both paths with the same events. Only initialize (0xb2d4557f) writes slot 9 (one PUSH1 0x09 SSTORE at 0x11ef); the clone is initialized (slot 30 low byte 1), so initialize reverts Already initialized. The clone target is fixed and the implementation has no DELEGATECALL/CALLCODE. Slot 9 is 0x240acf16…948d (also creator and protocol recipient), an account with an EIP-7702 delegation, not real code. Both collections have totalSupply 0; the clone holds 0 ETH, totalClaimed 0 and poolBalance 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the call to precompile 1 forwards GAS (PUSH1 1 GAS STATICCALL), so activation alone does not break it.
- Ruled out: a function that replaces the signer: the only PUSH1 0x09 SSTORE is in initialize (0xb2d4557f), which reverts Already initialized because slot 30's low byte is 1.
- Ruled out: the signer already unable to sign: 0x240acf16…948d holds an EIP-7702 delegation (0xef0100…e32b), which EIP-8151 still recovers.
- Ruled out: a funds-locked impact: claim() (0x4e71d92d) pays the same accrued rewards without a signature; a zero-reward claim reverts Nothing to claim.
- Ruled out: this address being an unused implementation: it is an initialized clone with its own signer, creator and collections; the implementation 0x88a2259d is the one not used on its own.
- Ruled out: a replay in the dossier: scan is empty; evidence is bytecode and simulated calls at the block.
- Ruled out: the row's rotate-signer issue: no function replaces the signer, so the code shows a fixed signer.
- Ruled out: a paused or closed claim path: claimPeriod is 0, both collections have totalSupply 0 and the clone holds 0 ETH; claim() is callable.
- Ruled out: a dead signed-claim path: claimWithProof with a well-formed signature not recovering to slot 9 reverts Invalid proof, so the comparison is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
