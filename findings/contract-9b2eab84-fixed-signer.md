---
id: contract-9b2eab84-fixed-signer
format: 2
title: NFT mint stops for good if its fixed signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  code: bytecode
  code_url: https://etherscan.io/address/0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa#code
  copies: 6
  family: d786dfdeb1a5eef1b926e946e17d0fbc
  upgradeable: 'no'
  admin: '0x8fc00b61061f783512b555e5e2fc36f21369992a'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint signing key's account free of real code while the sale runs; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  has: 8116734aea7b69abb482e34bdd1d8c7a6b8dca44f6577514
  says: the recovered address is compared with the constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  has: 19457468657265756d205369676e6564204d6573736167653a
  says: the code hashes with the Ethereum Signed Message prefix before recovering
  for:
  - evidence-1
  - what
- id: price
  bytecode: '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  has: 6638d7ea4c680000
  says: the price constant is 0.016 ETH (16e15 wei) per token
  for:
  - what
- id: payout
  bytecode: '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  has: 738fc00b61061f783512b555e5e2fc36f21369992a
  says: mint payments are sent on to the constant 0x8fc0…992a, the owner
  for:
  - whose
- id: no-1271
  selector: '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path
  for:
  - action
  - evidence-1
  - what
- id: no-proxy
  storage: '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - evidence-2
- id: no-token
  call: '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  reverts_with: 'ERC721: invalid token ID'
  says: token 1, the first the counter would mint, does not exist
  for:
  - what
- id: counter
  storage: '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  slot: '0x7'
  is: 0
  says: the mint counter is zero
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa'
  is: 0
  says: the contract holds no ETH
  for:
  - what
  - whose
- id: "who-sends"
  call: "0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa"
  data: "0x3f288cb8000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006afd136e000000000000000000000000000000000000000000000000000000000000001b111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Value below price"
  says: "an account with no role is stopped only by the price, not for who it is"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-9b2eab84, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified MUE NFT: the only mint path (paid) needs a signature recovered (all gas) to the constant
    0x4aea...5775 (no code, nonce 0), no setter, no upgrade, no ERC-1271; nothing minted, sale open, payments pass
    straight through. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed; no correction
    by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified MUE NFT: the only mint path (paid) needs a signature recovered (all gas) to the constant 0x4aea...5775 (no code, nonce 0), no setter, no upgrade, no ERC-1271; nothing minted, sale open, ..."
  claims: "6d5de1ceb4678fae45f84ae580859e6b1fabb243441423952edc63448761e192"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant signer in the code (check), codeless, never sent; no token minted, no ETH held, payments forwarded to the owner; mint only; INFORMATIONAL and third-party hold; all checks ok"
  claims: "f52ce9643cb0d0cab95fdbe9d884e2948c097e7afaf47c9be5abbbdd91bdc905"
related: []
---

## What happens

This NFT collection sells at 0.016 ETH each, and minting needs an ECDSA signature from one key written into its code. If that key's account takes real code, no signature counts and minting stops for good. Minters cannot make it vouch. No token is minted yet and it holds no ETH.

## Evidence

- The [deployed code](https://etherscan.io/address/0x9b2eab84ab7115b9d568ade9ab6f75919693b8aa#code) compares the recovered signer with the constant 0x4aea…5775 and has no ERC-1271 path.
- The [signing key 0x4aea…5775](https://etherscan.io/address/0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775) has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

mint(address,string[],uint256,uint8,bytes32,bytes32) (selector 0x3f288cb8) requires msg.value of at least 0.016 ETH per token, a supply cap read from slot 10 (444), a non-empty list and a deadline, then rebuilds a hash of the recipient, the first URI and the deadline with the 'Ethereum Signed Message' prefix and recovers it with OpenZeppelin ECDSA (ecrecover through STATICCALL with all gas). The result is compared with the constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775 (bytecode 0x652: DUP2 AND PUSH20 … EQ); on a mismatch it reverts. Each token is then minted from the counter in slot 7 and the payment is split: 5% to the constant 0xd172…348a and the rest to the constant 0x8fc0…992a, also the owner. _mint (0x1038) is reached only from that loop (0x0d05, called only at 0x06ef). signatureSignerMint (0x71ca8bd3) is a view that returns the recovered address. The owner can only reveal, set the max supply and pass ownership. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: the ERC-1271 selector 0x1626ba7e is not in the code; the recovered address is only compared with the constant.
- Ruled out: an upgrade or key setter: the EIP-1967 slot is empty, there is no upgradeTo, and the signer is a PUSH20 constant, not storage.
- Ruled out: a direct or owner mint without a signature: _mint is reached only from the signed mint loop (bytecode reading).
- Ruled out: a closed path: the owner 0x8fc0…992a is an account without code (nonce 4), the cap is 444 with nothing minted, and the signer signs a fresh deadline each time, so the sale can still run.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: copies: the row names 6 copies of this code family, none listed in the dossier; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
