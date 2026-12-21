---
id: contract-8a92c2d5-rotate-signer-before-migrating
format: 2
title: Attested mints stop if the attestor key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the attestor's account takes real code, and the owner can set a new attestor
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  code: bytecode
  code_url: https://etherscan.io/address/0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x964df6cc0247f2561be373164b26e7377a641b84'
value:
  usd: 36
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new attestor with setAttestor before the current attestor's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 600d549091506001600160a01b038083169116148015610fad5750600d546001
  says: the recovered address must equal the attestor in storage slot 13, which must be non-zero
  for:
  - evidence-1
  - justification
  - what
- id: badatt
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 6e3130b21030ba3a32b9ba30ba34b7b7
  says: a failed comparison reverts with the reason bad attestation
  for:
  - evidence-1
  - what
- id: attestor
  call: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  fn: attestor()(address)
  is: '0xaae8dbf5c499fbffe9ad67d596732229ac901c05'
  says: the attestor key is set at the block
  for:
  - what
- id: attestor-slot
  storage: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  slot: 13
  is: '0xaae8dbf5c499fbffe9ad67d596732229ac901c05'
  says: storage slot 13, compared with the recovered signer, holds the attestor
  for:
  - notes
- id: attestor-code
  code: '0xaae8dbf5c499fbffe9ad67d596732229ac901c05'
  is: empty
  says: the attestor's account has no code at the block, so it still signs
  for:
  - notes
- id: no1271
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 5b6112456113cb565b600d80546001600160a01b0319166001600160a01b039290921691909117905556
  says: setAttestor runs the owner check and then writes the new address into slot 13
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  selector: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  fn: setAttestor(address)
  says: setAttestor is a function of the contract
  for:
  - action
  - evidence-2
- id: onlyowner
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 5b6008546001600160a01b0316331461
  says: the owner check compares the caller with the owner in slot 8
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  fn: owner()(address)
  is: '0x964df6cc0247f2561be373164b26e7377a641b84'
  says: the owner is set at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x964df6cc0247f2561be373164b26e7377a641b84'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-nonce
  nonce: '0x964df6cc0247f2561be373164b26e7377a641b84'
  is: 1
  says: the owner account has a nonce of 1
  for:
  - notes
- id: remaining
  call: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  fn: remaining()(uint256)
  is: 9999
  says: 9,999 tokens remain to mint, so the cap is not reached
  for:
  - evidence-2
- id: minted
  call: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  fn: totalMinted()(uint256)
  is: 1
  says: one token has been minted
  for:
  - notes
- id: withdraw
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 5b6108eb6113cb56
  says: withdraw(address) runs the owner check first, so the ETH held is the operator's
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  is: 20000000000000000
  says: the contract holds 0.02 ETH of mint payments
  for:
  - whose
- id: nft
  selector: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  fn: ownerOf(uint256)
  says: the contract is an ERC-721 token collection
  for:
  - what
- id: price
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 5b83610e4b57600c54610e59565b600c54610e5990600361249d565b341015
  says: the signed mint requires msg.value of at least mintPrice, or three times it for a premium mint
  for:
  - what
- id: burn-sel
  selector: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  fn: burnAndMint(address[],uint256[],string)
  says: burnAndMint is a function of the contract
  for:
  - what
- id: burn-price
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 5b6000600c543410156109f257
  says: burnAndMint starts by requiring msg.value >= mintPrice (slot 12), with no signature step
  for:
  - what
- id: burn-dead
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 6323b872dd3361dead
  says: burnAndMint moves each given NFT from the caller to 0xdead with transferFrom
  for:
  - what
- id: burn-mint
  bytecode: '0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e'
  has: 5b50610c78338484
  says: after the burns, burnAndMint calls the shared mint routine for the caller
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a92c2d5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: not the only paid mint; burnAndMint mints for mintPrice plus three burned NFTs with no
    signature, so the card should say only attested mints need the attestor; title: ''Paid mints stop'' should be
    ''Attested mints stop''; the burn-and-mint path keeps working (the card was edited after this answer)'
- who: reader-44, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT attested mint: ECDSA attestor only, owner can setAttestor; PQ-17 INFORMATIONAL. Refuter objected
    that burnAndMint is a second paid mint without a signature; fixed: title and what now say attested mints and
    name the burn-and-mint path, backed by the refuter''s burn-sel, burn-price, burn-dead and burn-mint checks.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The attested mint requires the ECDSA-recovered attestor (bad attestation revert) with no ERC-1271, and the live owner can setAttestor. The card now names the burn-and-mint path. PQ-17 INFORMATIONAL, a candidate on bytecode."
  claims: "ce03b3cb8af4d4c3e59411c8246c244efd03bf7e035f29e164cb2a0d75d5c930"
related: []
---

## What happens

This NFT collection's attested mint needs an attestation that one stored attestor key signs, checked with ECDSA; a burn-and-mint path needs none. If that key's account moves to real code, attested mints revert until the owner sets a new attestor; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x8a92c2d5e2059392bfbceebc4b6083f6cb5fb24e#code) compares the recovered signer with the stored attestor and reverts with "bad attestation".
- The [owner](https://etherscan.io/address/0x964df6cc0247f2561be373164b26e7377a641b84) can replace the attestor with setAttestor; 9,999 of 10,000 tokens remain to mint.

## Reviewer notes

### Mechanism

The function with selector 0x895da3f7 (bytes, uint256 nonce, uint256, bool premium, bytes signature) checks that the nonce and the burn set are unused, requires msg.value of mintPrice (three times it when premium), builds an EIP-712 digest that includes the caller, and recovers the signer with OpenZeppelin 5's ECDSA (tryRecover, error codes 0xf645eedf and 0xfce698f7 in the code), which calls the precompile with all remaining gas. It then requires the recovered address to equal storage slot 13 (attestor()) and that slot to be non-zero, else it reverts with "bad attestation". The mint helper caps supply at 10,000 ("sold out"); there is no pause and no time window. setAttestor(address) writes slot 13 after the Ownable owner check (slot 8, error OwnableUnauthorizedAccount). At block 26,438,999 the attestor is 0xaae8dbf5c499fbffe9ad67d596732229ac901c05, an account without code and a nonce of 3; the owner is 0x964df6cc0247f2561be373164b26e7377a641b84, an account without code and a nonce of 1. withdraw(address) is owner-only, so the 0.02 ETH held is the operator's mint revenue.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the ERC-1271 selector 0x1626ba7e is absent from the code, and the attestation is checked by ECDSA only.
- Ruled out: a fixed gas amount: the precompile call passes all remaining gas (GAS before STATICCALL).
- Ruled out: a direct path for the attestor (patterns.md, choosing step 3): the attestor has no function that authorises a mint without a signature; burnAndMint (0x5750da21) is a separate act by the buyer, who burns three tokens of other collections and pays, so it is not the same act and the notice stays PQ-17.
- Ruled out: a closed path: remaining() is 9,999 and the attestor slot is set, so the signed mint is open at the block; nobody called the contract in the 90 days to the block, per the dossier.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
