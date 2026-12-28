---
id: archetype-02517d51-fixed-signer
format: 2
title: BTM Pass referral mints stop if its fixed affiliate signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02517d51c01e2f7ed56a4ae1f12e1509be70396a'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0x6b97348a2fbec7d61b17fc045d603f9de63d420f#code
  proxy_of: '0x6b97348a2fbec7d61b17fc045d603f9de63d420f'
  copies: 17
  family: b05b37310b0163b0020df1c3b0bd6693
  upgradeable: 'no'
  admin: '0x7395d5ce2e2247ecf73e39f277177747ecae2704'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the affiliate signer key a plain account or an EIP-7702 delegation; changing the signer needs a new
  collection.
evidence_level: source
checks:
- id: validate
  source: '0x6b97348a2fbec7d61b17fc045d603f9de63d420f'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 192
  - 199
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: the signature is checked only when the mint names an affiliate
  for:
  - justification
  - what
- id: recover
  source: '0x6b97348a2fbec7d61b17fc045d603f9de63d420f'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 400
  - 404
  has: address signer = ECDSA.recover(signedMessagehash, signature); if (signer != affiliateSigner) { revert InvalidSignature();
  says: the recovered address must equal the configured affiliate signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noset
  source: '0x6b97348a2fbec7d61b17fc045d603f9de63d420f'
  file: contracts/Archetype.sol
  line: 90
  has: config = config_;
  says: the configuration, with its signer, is written in initialize
  for:
  - action
  - justification
  - what
- id: clone
  bytecode: '0x02517d51c01e2f7ed56a4ae1f12e1509be70396a'
  has: 736b97348a2fbec7d61b17fc045d603f9de63d420f5af4
  says: the address is a clone that delegates to a fixed implementation
  for:
  - action
  - justification
  - upgradeable
  - what
- id: signer
  call: '0x02517d51c01e2f7ed56a4ae1f12e1509be70396a'
  fn: config()(string,address,address,address,uint32,uint16,uint16,uint16,(uint16,(uint16,uint16)[]))
  args: []
  is:
  - ipfs://bafybeifjgfcnweusnrysn7awgachc6257ny5xx5fpqc7ecljyar7gzyxgi/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - '0x7395d5ce2e2247ecf73e39f277177747ecae2704'
  - '0x0000000000000000000000000000000000000000'
  - 4294967295
  - 2500
  - 500
  - 1000
  - - 5000
    - []
  says: the configured affiliate signer
  for:
  - what
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer has no code
  for:
  - notes
- id: invite
  call: '0x02517d51c01e2f7ed56a4ae1f12e1509be70396a'
  fn: invites(bytes32)(uint128,uint128,uint128,uint32,uint32,uint32,uint32,uint32,uint32,bool,address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 20000000000000000
  - 20000000000000000
  - 0
  - 1700270844
  - 4294967295
  - 4294967295
  - 4294967295
  - 0
  - 0
  - false
  - '0x0000000000000000000000000000000000000000'
  says: list 0 costs 0.02 ETH, started in November 2023 and has no end, limit or cap
  for:
  - what
- id: pubkey
  source: '0x6b97348a2fbec7d61b17fc045d603f9de63d420f'
  file: contracts/ArchetypeLogic.sol
  line: 413
  has: if (uint256(auth.key) <= 0xff
  says: list keys 0-255 are open to anyone
  for:
  - what
- id: setinvite
  source: '0x6b97348a2fbec7d61b17fc045d603f9de63d420f'
  file: contracts/Archetype.sol
  lines:
  - 470
  - 474
  has: function setInvite( bytes32 _key, bytes32 _cid, Invite calldata _invite ) external _onlyOwner {
  says: the owner can change or close a list
  for:
  - what
- id: owner
  call: '0x02517d51c01e2f7ed56a4ae1f12e1509be70396a'
  fn: owner()(address)
  args: []
  is: '0x7395d5ce2e2247ecf73e39f277177747ecae2704'
  says: the owner
  for:
  - what
- id: ownernonce
  nonce: '0x7395d5ce2e2247ecf73e39f277177747ecae2704'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: total
  call: '0x02517d51c01e2f7ed56a4ae1f12e1509be70396a'
  fn: totalSupply()(uint256)
  args: []
  is: 10
  says: 10 tokens are minted
  for:
  - notes
- id: no1967
  storage: '0x02517d51c01e2f7ed56a4ae1f12e1509be70396a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - upgradeable
- id: noup1
  selector: '0x6b97348a2fbec7d61b17fc045d603f9de63d420f'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo
  for:
  - action
  - upgradeable
- id: noup2
  selector: '0x6b97348a2fbec7d61b17fc045d603f9de63d420f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall
  for:
  - action
  - upgradeable
- id: "who-sends"
  source: "0x6b97348a2fbec7d61b17fc045d603f9de63d420f"
  file: "contracts/Archetype.sol"
  line: 112
  has: "mintTo(auth, quantity, _msgSender(), 0, affiliate, signature);"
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
- who: r46-02517d51, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, though certain from the code; it should say to keep the affiliate signer key a
    plain account or an EIP-7702 delegation, since nothing can replace it (else deploy a new collection); facts:
    Upgradeable shows not established; the clone''s constant target with no upgrade function and an empty EIP-1967
    slot make it no, as the justification already says (the card was edited after this answer)'
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Wstrn Woorld BTM Pass (Archetype clone): affiliate mints need a signature from a signer set once
    at initialize; no setter, no upgrade, and the signer has no direct call doing the same act. Moved to fixed-signer,
    PQ-17, INFORMATIONAL. Refuter agreed on pattern and rating; its two points (action from the code, upgradeable:
    no with checks) are added.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: affiliate signature checked against a signer written only in initialize; clone target fixed, empty 1967 slot, no upgrade selectors; owner sets lists"
  claims: "bdb7d6009df72e89756372d487c8b5980fa0f1814715acd2ad8b874277c3f2fe"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks re-ran ok; referral mints are a refused act on a signer fixed in initialize (clone, no upgrade, no setter); no funds held (usd 0); public list needs no signature."
  claims: "3509a1db63d36f2f2af9f881906f83103e4fb7c73851f9ab948bc3c8d83ce197"
related: []
---

## What happens

Mints that name an affiliate need a signature from one key fixed at deployment. If that key's account takes real code, those mints fail, and mints without an affiliate need none. Buyers cannot make it vouch. Its public list is open at 0.02 ETH until the owner changes it.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x6b97348a2fbec7d61b17fc045d603f9de63d420f#code) recovers the signer of the affiliate's address and requires the configured affiliate signer.

## Reviewer notes

### Mechanism

This address is a 45-byte clone that delegates every call to 0x6b97348a (Archetype ERC1155 v0.6.0); the target is fixed in the clone's code, so there is no upgrade. mint, mintToken and batchMintTo call ArchetypeLogic.validateMint; when affiliate is non-zero it calls validateAffiliate (ArchetypeLogic.sol 192-199), which recovers the eth-signed hash of the affiliate address with solady ECDSA and reverts unless it equals config.affiliateSigner (lines 400-404). config is written whole only in initialize (Archetype.sol line 90); the setters write baseUri, maxSupply, affiliateFee, discounts, ownerAltPayout, maxBatchSize, superAffiliatePayout and defaultRoyalty, never affiliateSigner. config() at the block returns affiliateSigner 0x1f285dd5...9383, an account with no code. invites(0) is a list open to anyone (keys 0-255 are public, ArchetypeLogic.sol 413): price 0.02 ETH, started in November 2023, end, limit and max supply at 2^32-1. The owner 0x7395d5ce (no code, 186 sent transactions) can change it with setInvite. totalSupply is 10. Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: validateAffiliate only compares the recovered address (lines 400-404).
- Ruled out: a setter for the signer: affiliateSigner is written only through config = config_ in initialize (Archetype.sol line 90).
- Ruled out: a fixed gas amount: solady ECDSA calls the precompile with gas() (ECDSA.sol line 25).
- Ruled out: a direct path for the key holder: the signer key never mints itself; a minter can mint without an affiliate, but then no affiliate is paid, so this is not the same act.
- Ruled out: an implementation never used alone: this address is an initialized clone with its own owner, an open list and 10 minted tokens.
- Ruled out: who holds the affiliate signer key (it has sent one transaction) and whose money passes through: not established, so action and whose are left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
