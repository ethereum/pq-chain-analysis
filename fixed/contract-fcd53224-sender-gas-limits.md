---
id: contract-fcd53224-sender-gas-limits
format: 2
title: 'Webabies: signed token calls need a new gas estimate after EIP-8151'
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all but 1/64 of the remaining gas, so a new estimate after
  activation fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  label: Webabies
  code: bytecode
  code_url: https://etherscan.io/address/0xfcd532240424e50687398a0838c3ee9d32f48f58#code
  proxy_of: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfdd3ecb5858c90d9b6b45d3c7087d7118cb674ce'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of signed token calls, in the site or wallet that sets it, after EIP-8151 activates.
evidence_level: bytecode
checks:
- id: name
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  fn: name()(string)
  is: Webabies
  says: the proxy's name() is Webabies
  for:
  - what
- id: entry
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 63a14dd62014611497
  says: selector 0xa14dd620 dispatches to the signed call at 0x1497
  for:
  - what
- id: holder
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 546001600160a01b031633036119ec57
  says: the signed call reverts unless the caller owns the token
  for:
  - what
- id: allgas
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 60015afa156152a857
  says: the recovery is a STATICCALL to address 1 given GAS, reverting on failure
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 5b90614e69565b506116e781939293614044565b1591821592611998575b505061198657
  says: the digest is recovered and the call reverts unless the recovered address equals the signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-load
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 6023546001600160a01b03169485156119fe57
  says: the signed call loads the signer from slot 35 and reverts if it is zero
  for:
  - what
- id: signer
  storage: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  slot: 35
  is: '0xa2a46af14922ec1755abe55689f970f67029fcb1'
  says: the signer at the block is 0xa2a46af1
  for:
  - evidence-1
  - what
- id: signer-getter
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  data: '0x7eb8e5e3'
  is: '0x000000000000000000000000a2a46af14922ec1755abe55689f970f67029fcb1'
  says: the getter of slot 35 returns the same signer
  for:
  - notes
- id: signer-code
  code: '0xa2a46af14922ec1755abe55689f970f67029fcb1'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: paused
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: pause-check
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 5416614aef5756
  says: the Pausable check reverts when the paused flag is set
  for:
  - what
- id: pause-owner
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 611fb161489a56
  says: pause() runs the owner check first
  for:
  - what
- id: pause-sel
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 638456cb5914611f99
  says: selector pause() dispatches to 0x1f99
  for:
  - notes
- id: unpause-owner
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 61322b61489a56
  says: unpause() runs the owner check first
  for:
  - notes
- id: setsigner
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 611e2761489a565b602380546001600160a01b0319166001600160a01b03929092169182179055
  says: the function at 0x1e06 runs the owner check and writes a new signer to slot 35
  for:
  - what
- id: setsigner-sel
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 638b6d8d3614611e06
  says: selector 0x8b6d8d36 dispatches to the signer setter at 0x1e06
  for:
  - notes
- id: onlyowner
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 546001600160a01b0316330361264f57
  says: the owner check compares the caller with the owner read from a fixed slot
  for:
  - what
- id: owner-slot
  storage: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  slot: '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300'
  is: '0xfdd3ecb5858c90d9b6b45d3c7087d7118cb674ce'
  says: the OpenZeppelin Ownable slot holds 0xfdd3ecb5
  for:
  - notes
- id: owner
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  fn: owner()(address)
  is: '0xfdd3ecb5858c90d9b6b45d3c7087d7118cb674ce'
  says: owner() is 0xfdd3ecb5
  for:
  - what
- id: threshold
  call: '0xfdd3ecb5858c90d9b6b45d3c7087d7118cb674ce'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe with threshold 2
  for:
  - what
- id: owners
  call: '0xfdd3ecb5858c90d9b6b45d3c7087d7118cb674ce'
  fn: getOwners()(address[])
  is:
  - '0x38b4af83548e88ea8a6c2300d969eab97bac99c5'
  - '0x9ec6a63fa0523c39a8c206989978baf2834f8d8b'
  - '0xdf9d0adcb9b77b34c2c4414c0f76b671a5429be0'
  - '0x60286b175f200fb92a615fd56689922fb4a97a5f'
  - '0x4284d374fc03e3bf5bdff7ff9231dd4f93d914f7'
  says: the Safe has five owners
  for:
  - notes
- id: supply
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  fn: totalSupply()(uint256)
  is: 609
  says: 609 tokens exist at the block
  for:
  - notes
- id: tx-66f5
  tx: '0x66f5fe41e8b17e243fa66ae6ac034e9eed2e62e75929ca6a7d20551e3c9dff3b'
  to: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  ok: true
  says: a real signed call (selector 0xa14dd620) was sent to this proxy and succeeded
  for:
  - action
  - evidence-2
  - what
- id: tx-0e4a
  tx: '0x0e4a1fc3ff6f6989876be618b5724662f913d96fad29fc18b0695ca7ea11434c'
  to: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  ok: true
  says: a second real signed call was sent to this proxy and succeeded
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fcd53224, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW PQ-18, candidate: the naming call sends all remaining gas to the recovery; a real call used
    114,807 of 116,885 (2,078 spare, under the 3,100 EIP-8151 adds), so tight calls fail and a sender fixes it with
    more gas. Live: not paused, signer set. The replays are recorded under the implementation''s row, not cited
    here. Refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allgas shows the recovery gets all but 1/64 of the gas and compare the stored signer; step 6: live, not paused, signer set"
  claims: "c85f6509ac7bf78127025c8466f581db20824bef976f2f0443c130224e846be5"
related: []
---

## What happens

Webabies lets a token's holder make a signed call on it, approved by the project's signer. The recovery gets all remaining gas but 1/64, so after EIP-8151 a call with too little gas to spare reverts. The path is live: not paused, signer set; the owner Safe can pause it or change the signer.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x6efa927316f924347222d283cf2254ed5eeb63ed#code) calls the recovery precompile with all remaining gas and compares the result with the stored signer.
- [A real signed call](https://etherscan.io/tx/0x66f5fe41e8b17e243fa66ae6ac034e9eed2e62e75929ca6a7d20551e3c9dff3b) sent to this proxy on 2026-11-17 succeeds today.

## Reviewer notes

### Mechanism

0xfcd53224 is an ERC1967Proxy (name Webabies, symbol WBABY, 609 tokens) running the unverified implementation 0x6efa9273. Read from the implementation's bytecode: selector 0xa14dd620 (entry 0x1497) takes a token id, a 1-32 byte value, a kind below 3, a deadline and a signature; after a transient reentrancy lock and the Pausable check (0x4ad7), it loads the signer from slot 35 and reverts if zero (0x1502), reverts unless the caller owns the token (0x1531), checks the deadline (0x154e) and msg.value against a fee, builds an EIP-712 digest that includes the caller and a per-token counter (mapping slot 33), recovers it (0x4e69 to 0x54c4) by STATICCALL to address 1 given GAS (0x5507), reverting with the precompile's return data on failure, and requires the recovered address to equal the signer (0x1998). It is the only call to address 1 in the code. setSigner-like selector 0x8b6d8d36 writes slot 35 behind onlyOwner (0x489a, the OpenZeppelin Ownable slot, holding the Safe 0xfdd3ecb5, threshold 2 of 5); pause 0x8456cb59 and unpause 0x3f4ba83a are owner-only. From the receipts: 0x66f5fe41 (block 26,435,840) had gas limit 116,885 and used 114,807; 0x0e4a1fc3 (block 26,424,089) had limit 130,358 and used 128,173: both left less than the 3,100 a cold recovery adds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only STATICCALL to address 1 is given GAS.
- Ruled out: an ERC-1271 path for a signer with code: the recovered address is compared with the stored signer by EQ and nothing else; the signer 0xa2a46af1 has no code at the block.
- Ruled out: an unused address: this proxy holds the collection's state (609 tokens) and real signed calls to it succeeded on 2026-11-16 and 2026-11-17; the implementation 0x6efa9273 alone is not used and its row was removed.
- Ruled out: a closed path: paused() is false, the signer is set, and the owner Safe can pause or replace the signer.
- Ruled out: the stored signer's migration notice (the signer moving to real code): a separate row of this address, not folded here.

### Questions

- This row's dossier lists no replays, so no replay check can be cited. The study's record for the implementation's row lists 0x66f5fe41e8b17e243fa66ae6ac034e9eed2e62e75929ca6a7d20551e3c9dff3b and 0x0e4a1fc3ff6f6989876be618b5724662f913d96fad29fc18b0695ca7ea11434c, both sent to this proxy, with the eip8151 run reverting and the eip8151_signer_delegated run reverting at the same gas; add them to this row so the card can say a real call reverts under EIP-8151.
- No eip8151_more_gas run of either transaction exists, so that more gas fixes it rests on the code forwarding all gas, and how much more these calls use is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
