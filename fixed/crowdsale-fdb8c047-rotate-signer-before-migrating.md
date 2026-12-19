---
id: crowdsale-fdb8c047-rotate-signer-before-migrating
format: 2
title: SONNY-BOOT free mint refuses its signer once that key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  name: Crowdsale
  code: verified
  code_url: https://etherscan.io/address/0xfdb8c0479c924846271192733eea52f0f0a197b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSigningKey before the signer's account moves to real code.
evidence_level: source
checks:
- id: mint
  source: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  file: Crowdsale.sol
  lines:
  - 4025
  - 4035
  has: requiresSignature(signature)
  says: mint requires the signature and mints one token to the caller
  for:
  - what
- id: compare
  source: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  file: Crowdsale.sol
  lines:
  - 3427
  - 3432
  has: require(recoveredAddress == giftSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: digest
  source: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  file: Crowdsale.sol
  lines:
  - 3442
  - 3453
  has: return digest.recover(signature);
  says: the signature over Gift(msg.sender) is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  file: Crowdsale.sol
  lines:
  - 3423
  - 3425
  has: function setSigningKey(address newSigningKey) public onlyOwner {
  says: the owner replaces the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opening-guard
  source: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  file: Crowdsale.sol
  line: 4029
  has: require(opening, "Free mining has not yet begun");
  says: mint requires the sale to be open
  for:
  - what
- id: reopen
  source: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  file: Crowdsale.sol
  lines:
  - 4053
  - 4056
  has: function setOpening(bool _opening) external onlyOwner {
  says: the owner opens or closes the sale
  for:
  - evidence-2
  - what
- id: key
  storage: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  slot: '0x1'
  is: '0x0000000000000000000000005ed866d7d2952918bddca96aa952b5422b49a6d1'
  says: the signing key is set
  for:
  - what
- id: key-eoa
  code: '0x5ed866d7d2952918bddca96aa952b5422b49a6d1'
  is: empty
  says: the signing key's account has no code
  for:
  - justification
- id: closed
  call: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  fn: opening()(bool)
  args: []
  is: false
  says: the sale is closed at the block
  for:
  - what
- id: owner
  call: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  fn: owner()(address)
  args: []
  is: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
  min: 1340
  says: the owner is a live account that has sent transactions
  for:
  - action
  - justification
  - what
- id: cap
  call: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  fn: TOTAL_SUPPLY()(uint256)
  args: []
  is: 777
  says: the cap the sale checks
  for:
  - what
- id: minted
  call: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  fn: current()(uint256)
  args: []
  is: 777
  says: tokens minted so far
  for:
  - what
- id: minter
  call: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa952726ef2588ad078edf35b066f7c7406e207cb0003bbaba8cb53eba9553e72'
  - '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  is: true
  says: this sale still holds the minter role on the SONNY-BOOT token
  for:
  - what
- id: token-name
  call: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  fn: name()(string)
  args: []
  is: SONNY-BOOT
  says: the token this sale mints is SONNY-BOOT
  for:
  - what
- id: token
  call: '0xfdb8c0479c924846271192733eea52f0f0a197b2'
  fn: token()(address)
  args: []
  is: '0x6dbe26334df794f7837fdaa15b7389b234325ea6'
  says: the token this sale mints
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
- who: r-fdb8c047, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SONNY-BOOT Crowdsale: mint checks an ECDSA signature over the caller against the stored giftSigningKey,
    with no ERC-1271 path; the owner, a live account without code, replaces it with setSigningKey: PQ-17, INFORMATIONAL,
    liveness. The sale is closed at the block (opening false) but the owner can reopen it, the cap check still passes
    (777 of 777 with <=) and the sale still holds the token''s minter role. whose empty ($0). Refuter agreed; no
    corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requiresSignature (Crowdsale.sol:3427-3432) compares the recovered key with stored giftSigningKey; owner setSigningKey/setOpening (3423, 4053) rotate and reopen; node reads match"
  claims: "89d21e05f6dfa7259a1ba14e0505dfed1349f7232c77a251fd0b0b82fa428774"
related: []
---

## What happens

This sale mints one SONNY-BOOT NFT per caller who shows a signature from one stored signing key, recovered with ECDSA. If that key's account takes real code, mints stop until the owner sets a new key; an EIP-7702 delegation keeps working. The sale is closed; the owner can reopen it.

## Evidence

- [requiresSignature](https://etherscan.io/address/0xfdb8c0479c924846271192733eea52f0f0a197b2#code) recovers the signature and requires it to equal the stored signing key.
- [setSigningKey](https://etherscan.io/address/0xfdb8c0479c924846271192733eea52f0f0a197b2#code) lets the owner replace that key; setOpening reopens the sale.

## Reviewer notes

### Mechanism

mint(signature) runs the requiresSignature modifier: it requires giftSigningKey to be set, builds an EIP-712 digest of Gift(msg.sender) under this contract's domain, recovers it with OpenZeppelin ECDSA (ecrecover with all gas forwarded) and requires the result to equal giftSigningKey. mint then requires opening, a first mint for the caller and token.current() <= TOTAL_SUPPLY, and calls token.mint(caller, 1), for which this contract holds MINER_ROLE on the token. setSigningKey (onlyOwner) replaces the key; setOpening and setTotalSupply (onlyOwner) reopen the sale and raise the cap. At block 26,438,999: the key is 0x5ed866d7d2952918bddca96aa952b5422b49a6d1, an account without code; opening is false; current() is 777 and TOTAL_SUPPLY is 777; the owner 0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28 is an account without code that has sent 1,340 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: requiresSignature and recoverSigner have none (lines 3427-3454).
- Ruled out: a fixed gas amount for the recovery: the recovery is Solidity's ecrecover, which forwards all gas (line 3314), so nothing breaks with nobody migrating.
- Ruled out: a closed path: the sale is closed, but the owner is an account without code that has sent transactions and can call setOpening, setTotalSupply and setSigningKey; the contract still holds the token's minter role.
- Ruled out: a direct path for users: mint is the only function here that mints, and it always requires the signature; the owner holds no minter role on the token at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
