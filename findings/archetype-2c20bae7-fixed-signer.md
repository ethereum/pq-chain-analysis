---
id: archetype-2c20bae7-fixed-signer
format: 2
title: Lil Skribblers referral mints stop if its fixed affiliate signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c20bae74c8f16f5d393a9501449e9b4f9347083'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0x00b1357979cba7ba18c9f9b81eb00b4232bc022b#code
  proxy_of: '0x00b1357979cba7ba18c9f9b81eb00b4232bc022b'
  copies: 68
  family: 4782398d42f4b197f26045a2739891e4
  admin: '0x2db52c6747faab7ad3feed3c9449fdd607d54088'
value:
  usd: 1371
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the affiliate signer key a plain account or an EIP-7702 delegation; changing the signer needs a new
  collection.
evidence_level: source
checks:
- id: validate
  source: '0x00b1357979cba7ba18c9f9b81eb00b4232bc022b'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 213
  - 219
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: the signature is checked only when the mint names an affiliate
  for:
  - justification
  - what
- id: recover
  source: '0x00b1357979cba7ba18c9f9b81eb00b4232bc022b'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 447
  - 451
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the recovered address must equal the configured affiliate signer, else the mint reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noset
  source: '0x00b1357979cba7ba18c9f9b81eb00b4232bc022b'
  file: contracts/Archetype.sol
  line: 88
  has: config = config_;
  says: the configuration, with its signer, is written in initialize
  for:
  - action
  - justification
  - what
- id: clone
  bytecode: '0x2c20bae74c8f16f5d393a9501449e9b4f9347083'
  has: 7300b1357979cba7ba18c9f9b81eb00b4232bc022b5af4
  says: the address is a clone that delegates to a fixed implementation
  for:
  - action
  - justification
- id: no1967
  storage: '0x2c20bae74c8f16f5d393a9501449e9b4f9347083'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: noup1
  selector: '0x00b1357979cba7ba18c9f9b81eb00b4232bc022b'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo
  for:
  - action
  - justification
- id: noup2
  selector: '0x00b1357979cba7ba18c9f9b81eb00b4232bc022b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall
  for:
  - action
  - justification
- id: signer
  call: '0x2c20bae74c8f16f5d393a9501449e9b4f9347083'
  fn: config()(string,address,address,address,uint32,uint32,uint16,uint16,uint16,(uint16,(uint16,uint16)[]))
  args: []
  is:
  - ipfs://bafybeiarz73ergl63dnwkozd477zdlgex3rvdh23cmafr5eupxwvk5xf4q/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 2500
  - 100
  - 1000
  - 500
  - 500
  - - 500
    - - - 105
        - 5000
      - - 100
        - 5000
  says: the configured affiliate signer, and a max supply of 2,500
  for:
  - what
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer has no code
  for:
  - notes
- id: invite
  call: '0x2c20bae74c8f16f5d393a9501449e9b4f9347083'
  fn: invites(bytes32)(uint128,uint128,uint128,uint32,uint32,uint32,uint32,uint32,uint32,address,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 50000000000000000
  - 50000000000000000
  - 0
  - 1724793240
  - 4294967295
  - 4294967295
  - 4294967295
  - 0
  - 1
  - '0x0000000000000000000000000000000000000000'
  - false
  says: list 0 costs 0.05 ETH, started in August 2024 and has no end, limit or cap
  for:
  - what
- id: pubkey
  source: '0x00b1357979cba7ba18c9f9b81eb00b4232bc022b'
  file: contracts/ArchetypeLogic.sol
  line: 460
  has: if (uint256(auth.key) <= 0xff
  says: list keys 0-255 are open to anyone
  for:
  - what
- id: setinvite
  source: '0x00b1357979cba7ba18c9f9b81eb00b4232bc022b'
  file: contracts/Archetype.sol
  lines:
  - 450
  - 454
  has: function setInvite(
  says: the owner can change or close a list
  for:
  - what
- id: owner
  call: '0x2c20bae74c8f16f5d393a9501449e9b4f9347083'
  fn: owner()(address)
  args: []
  is: '0x2db52c6747faab7ad3feed3c9449fdd607d54088'
  says: the owner
  for:
  - what
- id: ownernonce
  nonce: '0x2db52c6747faab7ad3feed3c9449fdd607d54088'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: total
  call: '0x2c20bae74c8f16f5d393a9501449e9b4f9347083'
  fn: totalSupply()(uint256)
  args: []
  is: 525
  says: 525 tokens are minted
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c20bae74c8f16f5d393a9501449e9b4f9347083'
  is: 760000000000000000
  says: the contract holds 0.76 ETH
  for:
  - whose
- id: ownerbal
  call: '0x2c20bae74c8f16f5d393a9501449e9b4f9347083'
  fn: ownerBalance()((uint128,uint128))
  args: []
  is:
  - 641250000000000000
  - 118750000000000000
  says: the ETH held is the owner's 0.64125 and the platform's 0.11875 withdrawable balances
  for:
  - whose
- id: "who-sends"
  source: "0x00b1357979cba7ba18c9f9b81eb00b4232bc022b"
  file: "contracts/Archetype.sol"
  line: 107
  has: "mintTo(auth, quantity, _msgSender(), affiliate, signature);"
  says: "mint acts for its sender: buyers send it with the signature"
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
reviews:
- who: r-2c20bae7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lil Skribblers, an Archetype v0.6.2 clone (verified): affiliate mints need a signature from an
    affiliate signer set only at initialization, with no setter or upgrade: migration notice, INFORMATIONAL (PQ-17,
    fixed-signer), down from the study''s LOW. Mints without an affiliate keep working; the 0.76 ETH is the owner''s
    and platform''s balance (whose: operator). The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate requires ECDSA.recover == config.affiliateSigner (ArchetypeLogic.sol:447-451); config written only in initialize (Archetype.sol:88); clone with fixed target, no upgrade"
  claims: "66602391b49604a230f0895bd672fed4814c371338656830480c6889af6f3b44"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Affiliate signer read from config(), codeless; clone, no upgrade; only affiliate mints stop; the 0.76 ETH is owner/platform balances, not behind the signature; INFORMATIONAL holds"
  claims: "fe96a75ec3794e5c0121bd5ddbeb6b134fb2f686359088b503134d8ede8bf558"
related: []
---

## What happens

Mints that name an affiliate need a signature from one key fixed at deployment. If that key's account takes real code, those mints fail, and mints without an affiliate need none. Buyers cannot make it vouch. Its public list is open at 0.05 ETH until the owner changes it.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x00b1357979cba7ba18c9f9b81eb00b4232bc022b#code) recovers the signer of the affiliate's address and requires the configured affiliate signer.

## Reviewer notes

### Mechanism

This address is a 45-byte clone that delegates every call to 0x00b13579 (Archetype v0.6.2); the target is fixed in the clone's code and the implementation has no upgrade function, so there is no upgrade. mint, mintTo and batchMintTo call ArchetypeLogic.validateMint; when affiliate is non-zero it calls validateAffiliate (ArchetypeLogic.sol 213-219), which recovers the eth-signed hash of the affiliate address with solady ECDSA and reverts unless it equals config.affiliateSigner (lines 447-451). config is written whole only in initialize (Archetype.sol line 88); the setters write baseUri, maxSupply, affiliateFee, discounts, ownerAltPayout, maxBatchSize, superAffiliatePayout and defaultRoyalty, never affiliateSigner. config() at the block returns affiliateSigner 0x1f285dd5...9383, an account with no code. invites(0) is a list open to anyone (keys 0-255 are public, ArchetypeLogic.sol 460): price 0.05 ETH, started in August 2024, end, limit and max supply at 2^32-1. The owner 0x2db52c67 (no code, has sent transactions) can change it with setInvite. totalSupply is 525 of a max supply of 2,500. The 0.76 ETH held is exactly the owner's and the platform's withdrawable balances. Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 68 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: validateAffiliate only compares the recovered address (ArchetypeLogic.sol 447-451).
- Ruled out: a setter for the signer: affiliateSigner is written only through config = config_ in initialize (Archetype.sol line 88).
- Ruled out: an upgrade: the clone's target is a constant in its code, the EIP-1967 slot is empty and the implementation has neither upgradeTo nor upgradeToAndCall.
- Ruled out: a direct path for the key holder: the signer key never mints itself; a minter can mint without an affiliate, but then no affiliate is paid, so it is not the same act.
- Ruled out: a rechecked signature (PQ-15): an affiliate's signature is checked in the same mint call that pays the referral; nobody holds value already granted on it, so this stays a notice, as on the other Archetype cards.
- Ruled out: who holds the affiliate signer key (it has sent one transaction): not established; the same signer appears on another Archetype collection with a different owner, which suggests a platform key but does not show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
