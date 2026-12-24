---
id: xboxnftpass-ea1e9e0b-fixed-signer
format: 2
title: Xbox NFT Pass whitelist mints end if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea1e9e0b5e24406c474e090956112d30251630ad'
  name: XBOXNFTPass
  code: verified
  code_url: https://etherscan.io/address/0xea1e9e0b5e24406c474e090956112d30251630ad#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0c47e82f0cbad61df4d8b55bcdb926e2b6e7cff6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Keep the whitelist signer''s account free of real code while whitelist mints are wanted: no function replaces
  that key.'
evidence_level: source
checks:
- id: recover
  source: '0xea1e9e0b5e24406c474e090956112d30251630ad'
  file: XBOXNFTPass.sol
  has: ).recover(signature), "Signer address mismatch.");
  says: whitelistMint requires the ECDSA-recovered signer of the caller's address to equal _signerAddress, then
    mints
  line: 690
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0xea1e9e0b5e24406c474e090956112d30251630ad'
  file: XBOXNFTPass.sol
  line: 626
  has: address private _signerAddress;
  says: the signer is a private storage variable
  for:
  - action
  - justification
  - what
- id: ctor
  source: '0xea1e9e0b5e24406c474e090956112d30251630ad'
  file: XBOXNFTPass.sol
  line: 634
  has: _signerAddress = msg.sender;
  says: the constructor sets the signer to the deployer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: public
  source: '0xea1e9e0b5e24406c474e090956112d30251630ad'
  file: XBOXNFTPass.sol
  lines:
  - 676
  - 681
  has: require(msg.value >= price * numTokens
  says: publicMint mints against payment, without a signature
  for:
  - what
- id: slot
  storage: '0xea1e9e0b5e24406c474e090956112d30251630ad'
  slot: '0xd'
  is: '0x0000000000000000000000000c47e82f0cbad61df4d8b55bcdb926e2b6e7cff6'
  says: the stored signer is 0x0c47e82f0cbad61df4d8b55bcdb926e2b6e7cff6
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xea1e9e0b5e24406c474e090956112d30251630ad'
  fn: owner()(address)
  args: []
  is: '0x0c47E82F0cBaD61Df4D8b55BCdB926e2B6e7Cff6'
  says: the owner is the same account as the signer
  for:
  - evidence-2
- id: signer-eoa
  code: '0x0c47e82f0cbad61df4d8b55bcdb926e2b6e7cff6'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
- id: who-sends
  source: '0xea1e9e0b5e24406c474e090956112d30251630ad'
  file: 'XBOXNFTPass.sol'
  line: 688
  has: 'bytes32(uint256(uint160(msg.sender)))'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-ea1e9e0b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Xbox NFT Pass: whitelistMint accepts an ECDSA signature by one signer key, which only the constructor
    sets (to the deployer, still signer and owner, an account without code); transferOwnership moves only the owner,
    so no function replaces the signer. Moved from rotate-signer-before-migrating to fixed-signer (PQ-17), INFORMATIONAL:
    if that account takes real code, whitelist mints stop, while paid public mints are unaffected. Before the refuter
    I narrowed the card to the fixed-signer notice and the facts it needs (dropped the supply and cap reads and
    the notes on mint state). The refuter agreed.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (line 685-690) compares ecrecover's result with _signerAddress, written only in the constructor (line 634); slot 13 holds the code-less signer at the block"
  claims: "c22e5bbf87ebf3a6e416b825b3af6a0c595462c5406b50b395d3055d056bbdcd"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "8d0acf5fae15f4c22e4a7381612d880e427c081bda08fe359657011b8bd950c3"
related: []
---

## What happens

Xbox NFT Pass lets whitelisted callers mint with an ECDSA signature by one signer key, set once at deployment; no function changes it. If that account takes real code, whitelist mints stop and minters can't make it vouch; paid public mints are unaffected.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xea1e9e0b5e24406c474e090956112d30251630ad#code) requires the address recovered from the signature to equal the stored signer.
- [The constructor](https://etherscan.io/address/0xea1e9e0b5e24406c474e090956112d30251630ad#code) sets the signer to the deployer, which is still the signer and the owner.

## Reviewer notes

### Mechanism

whitelistMint (lines 683-691) recovers the signer of a signed message with OpenZeppelin ECDSA.recover (ecrecover at line 590) and requires it to equal _signerAddress. _signerAddress (line 626) is written only in the constructor (line 634, msg.sender); storage slot 13 holds 0x0c47e82f0cbad61df4d8b55bcdb926e2b6e7cff6, which is also owner() and an account without code (nonce 7). transferOwnership moves only the owner, not the signer. publicMint (lines 676-681) mints against payment without any signature. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: the only write to _signerAddress in the verified source is the constructor (line 634); the old note's claim that the signer follows the owner is wrong.
- Ruled out: an ERC-1271 path for a signer with code: whitelistMint only compares the ecrecover result (lines 685-690).
- Ruled out: a direct-call alternative for the signer's act: the owner has no other whitelist-mint function; buyers can use the paid publicMint.
- Ruled out: a proxy or copies: the address is not a proxy and the study lists no copies of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
