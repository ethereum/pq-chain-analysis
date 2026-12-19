---
id: contract-50b2b7a6-rotate-signer-before-migrating
format: 2
title: ALIENS mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Mint signatures stop matching only if the signer moves to real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  code: bytecode
  code_url: https://etherscan.io/address/0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca#code
  proxy_of: '0x0b2145787f7382b8fdc1639f469a11df5a61d3c6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x06090ac59fb2e2c0c97be3e2fb003a2a9fdf15ea'
value:
  usd: 3
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setSigner before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x0b2145787f7382b8fdc1639f469a11df5a61d3c6'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls the ecrecover precompile (address 1) by staticcall with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp-free
  bytecode: '0x0b2145787f7382b8fdc1639f469a11df5a61d3c6'
  has: 6003546001600160a01b0316610f0b610ed0836122ee565b85858080601f0160208091040260200160405190810160405280939291908181526020018383808284375f9201919091525061231a92505050565b6001600160a01b031614610f3257604051638baa579f
  says: the first signed mint loads slot 3, recovers the signature over the digest, and reverts with InvalidSignature
    unless they are equal
  for:
  - evidence-1
  - justification
  - what
- id: cmp-paid
  bytecode: '0x0b2145787f7382b8fdc1639f469a11df5a61d3c6'
  has: 6003546001600160a01b0316611492610ed0836122ee565b6001600160a01b0316146114b957604051638baa579f
  says: the second signed mint compares the same recovery with slot 3 and reverts with InvalidSignature on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x0b2145787f7382b8fdc1639f469a11df5a61d3c6'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature call
  for:
  - what
- id: slot3
  storage: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  slot: 3
  is: '0x07c3f0fc78b17bcaf0a1d13520ee3b3a9c271cf0'
  says: the proxy's slot 3 holds the signer
  for:
  - evidence-1
  - what
- id: signer
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  fn: signer()(address)
  is: '0x07c3f0fc78b17bcaf0a1d13520ee3b3a9c271cf0'
  says: signer() returns the same address
  for:
  - what
- id: signer-code
  code: '0x07c3f0fc78b17bcaf0a1d13520ee3b3a9c271cf0'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  fn: owner()(address)
  is: '0x06090ac59fb2e2c0c97be3e2fb003a2a9fdf15ea'
  says: the owner at the block
  for:
  - justification
- id: owner-code
  code: '0x06090ac59fb2e2c0c97be3e2fb003a2a9fdf15ea'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x06090ac59fb2e2c0c97be3e2fb003a2a9fdf15ea'
  is: 44
  says: the owner has sent 44 transactions
  for:
  - notes
- id: paused
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-2
  - evidence-3
  - what
- id: free-paused
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  data: '0x207f324200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xd93c0665'
  says: the first signed mint reverts with EnforcedPause
  for:
  - evidence-2
  - what
- id: paid-paused
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  data: '0x37ceaa1f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xd93c0665'
  says: the second signed mint reverts with EnforcedPause
  for:
  - what
- id: unpause-owner
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  data: '0x3f4ba83a'
  from: '0x06090ac59fb2e2c0c97be3e2fb003a2a9fdf15ea'
  is: 0x
  says: unpause() succeeds when the owner calls it
  for:
  - evidence-2
  - what
- id: unpause-rand
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  data: '0x3f4ba83a'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: unpause() reverts with OwnableUnauthorizedAccount for anyone else
  for:
  - what
- id: setsigner-owner
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x06090ac59fb2e2c0c97be3e2fb003a2a9fdf15ea'
  is: 0x
  says: setSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
- id: setsigner-rand
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: setSigner reverts with OwnableUnauthorizedAccount for anyone else
  for:
  - action
- id: setsigner-code
  bytecode: '0x0b2145787f7382b8fdc1639f469a11df5a61d3c6'
  has: 6003546040516001600160a01b038084169216907f2d025324f0a785e8c12d0a0d91a9caa49df4ef20ff87e0df7213a1d4f3157beb905f90a3600380546001600160a01b031916
  says: setSigner emits its event with the old and new signer and overwrites slot 3
  for:
  - action
  - evidence-2
- id: minted
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  fn: totalMinted()(uint256)
  is: 624
  says: 624 tokens minted
  for:
  - notes
- id: max
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  fn: MAX_SUPPLY()(uint256)
  is: 2222
  says: the supply cap is 2,222
  for:
  - notes
- id: free-minted
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  fn: freeMinted()(uint256)
  is: 615
  says: 615 free mints used
  for:
  - notes
- id: max-free
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  fn: MAX_FREE()(uint256)
  is: 1130
  says: the free cap is 1,130
  for:
  - notes
- id: upgrade-rand
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: upgradeToAndCall reverts with OwnableUnauthorizedAccount for anyone but the owner
  for:
  - notes
- id: airdrop-owner
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  data: '0x038bea7e000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000008ae00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x06090ac59fb2e2c0c97be3e2fb003a2a9fdf15ea'
  is: 0x
  says: the owner's airdrop of unminted token 2222 succeeds while paused, with no signature
  for:
  - evidence-3
  - what
- id: airdrop-rand
  call: '0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca'
  data: '0x038bea7e000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000008ae00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: the airdrop is owner-only
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-50b2b7a6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ALIENS does not mint only with a signature: the owner''s airdrop 0x038bea7e mints unminted
    ids without one, even while paused. The card should say its public mints need the signature.; what-3: a signer
    migration stops only the signed public mints, not all minting: the owner can still mint by airdrop.; direct-path:
    the card should name the owner''s signature-free airdrop as the path that remains. (the card was edited after
    this answer)'
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ALIENS NFT proxy (unverified implementation 0x0b214578): the signed public mints (free and paid)
    need an ECDSA signature from the stored signer (slot 3, no code), no ERC-1271; the owner replaces it with setSigner.
    Paused but the owner can unpause (dormant); the owner''s airdrop mints without a signature. PQ-17, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode. Refuter''s airdrop objection fixed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both signed mints compare an ecrecover result with slot 3 (signer 0x07c3\u20261cf0, no code) and revert InvalidSignature; owner-only setSigner and unpause succeed from the owner at the block"
  claims: "2bf60b1e496137fcfa526d5296e01c9f86e4e0dd16e6bfeb1d72f74d67a9d264"
related: []
---

## What happens

ALIENS's free and paid public mints need a signature from a stored signer; the owner's airdrop mints without one. Minting is paused, and the owner can restart it. If the signer's account takes real code, its signatures stop matching and those mints stop; an EIP-7702 delegation keeps working.

## Evidence

- The [minting code](https://etherscan.io/address/0x0b2145787f7382b8fdc1639f469a11df5a61d3c6#code) recovers each public mint's signature with ECDSA and reverts unless it equals the stored signer.
- The [contract](https://etherscan.io/address/0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca#readProxyContract) is paused; its owner can unpause it and replace the signer with setSigner.
- The owner's airdrop of unminted token 2222 succeeds on the [contract](https://etherscan.io/address/0x50b2b7a6d6459a70e87b2eca6b108e1dca50feca#writeProxyContract) with no signature, even while paused.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code. Both signed mint entry points (selectors 0x207f3242 and 0x37ceaa1f) build an EIP-712 digest (domain ALIENS, version 1, verifying contract the proxy), recover it with ECDSA (a staticcall to the precompile at address 1 with all gas), and compare the result with storage slot 3 (signer()); a mismatch reverts with InvalidSignature (0x8baa579f). No ERC-1271 call exists in the code. setSigner (0x6c19e783) emits an event and writes slot 3; it is owner-only (OwnableUnauthorizedAccount for others). Both mints revert with EnforcedPause while paused() is true; unpause() succeeds from the owner, an account without code that has sent 44 transactions. The signer has no code and has sent no transaction (it signs off chain), so it is presumed live. The supply is not exhausted: 624 of 2,222 minted, 615 of 1,130 free.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation's bytecode.
- Ruled out: a closed path: the pause is a state the owner lifts with unpause() (an owner call succeeds at the block), and neither cap is reached (624 of 2,222 minted; 615 of 1,130 free mints).
- Ruled out: an unset or contract signer: slot 3 holds 0x07c3f0fc78b17bcaf0a1d13520ee3b3a9c271cf0, an account with no code.
- Ruled out: the implementation as the address in use: the proxy's EIP-1967 slot points to it and the proxy holds its own initialized state (name ALIENS, signer, owner); the implementation's own row was removed earlier.
- Ruled out: a gas effect with nobody migrating: the recovery forwards all gas (GAS before STATICCALL), so no fixed amount breaks.
- Ruled out: upgrades by others: upgradeToAndCall from an unrelated address reverts with OwnableUnauthorizedAccount, so only the owner can change the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
