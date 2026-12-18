---
id: cryptoidserc721-1427db97-rotate-signer-before-migrating
format: 2
title: Cryptoids presale stops if its whitelist signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  name: CryptoidsERC721
  code: verified
  code_url: https://etherscan.io/address/0x1427db973f9428d8a9211e177d9e53b21f314bcd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7edf8b28ec46fecf6cb37af4222fa277dfbb8383'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the whitelist signer with setWhitelistSigningAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  file: EIP712Whitelist.sol
  line: 61
  has: address recoveredAddress = digest.recover(signature);
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  file: EIP712Whitelist.sol
  line: 62
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored whitelist key
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  file: EIP712Whitelist.sol
  lines:
  - 31
  - 35
  has: whitelistSigningKey = newSigningKey;
  says: setWhitelistSigningAddress, owner only, replaces the stored key
  for:
  - action
  - evidence-1
  - justification
- id: presale
  source: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  file: ERC721Cryptoids.sol
  lines:
  - 107
  - 110
  has: requiresWhitelist(signature, nonce)
  says: normalPresale requires the whitelist signature
  for:
  - what
- id: pay
  source: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  file: ERC721Cryptoids.sol
  line: 125
  has: require( msg.value >= price * num, "Ether sent is not correct" );
  says: presale buyers pay the mint price
  for:
  - whose
- id: mint
  source: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  file: ERC721Cryptoids.sol
  line: 129
  has: _mintOne(msg.sender);
  says: presale tokens are minted to the buyer
  for:
  - whose
- id: toggle
  source: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  file: ERC721Cryptoids.sol
  lines:
  - 272
  - 277
  has: isPresaleActive = !isPresaleActive;
  says: the owner can turn the presale on
  for:
  - what
- id: signer
  storage: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  slot: 7
  is: '0x00000000000000000000000093651ef1722790ab0559c79348b42d860d9544d2'
  says: the stored whitelist key at the block
  for:
  - what
- id: signer-code
  code: '0x93651ef1722790ab0559c79348b42d860d9544d2'
  is: empty
  says: the whitelist key's account has no code at the block
  for:
  - what
- id: counter
  storage: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  slot: 10
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 1,000 tokens minted, the genesis supply
  for:
  - what
- id: presale-off
  call: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: sale-off
  call: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  fn: isSaleActive()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - what
- id: owner
  call: '0x1427db973f9428d8a9211e177d9e53b21f314bcd'
  fn: owner()(address)
  is: '0x7edf8b28ec46fecf6cb37af4222fa277dfbb8383'
  says: the owner who can replace the key and toggle sales
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x7edf8b28ec46fecf6cb37af4222fa277dfbb8383'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x7edf8b28ec46fecf6cb37af4222fa277dfbb8383'
  is: 39
  says: the owner has sent 39 transactions
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1427db97, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CryptoIDs ERC721: the presale accepts only signatures of the stored whitelist key (slot 7, no
    code, nonce 0), which the live owner replaces with setWhitelistSigningAddress; dormant (genesis fully minted,
    sales off) but the owner can reopen the normal presale. PQ-17 migration notice, INFORMATIONAL (was LOW). Refuter
    agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; one stored key set a live party replaces, a PQ-17 INFORMATIONAL notice"
  claims: "e5a9f0e60ba29bb72fc42acc94c1a62dd157250bcc1a8902bed0b22b4f9f9227"
related: []
---

## What happens

Presale mints need a whitelist signature from one stored key, checked with ECDSA. Sales are off and the 1,000 genesis tokens are minted; the owner can reopen a sale. If that key's account takes real code, presale signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [requiresWhitelist](https://etherscan.io/address/0x1427db973f9428d8a9211e177d9e53b21f314bcd#code) recovers the signer with ECDSA and compares it with a stored key the owner can replace.
- The [owner](https://etherscan.io/address/0x7edf8b28ec46fecf6cb37af4222fa277dfbb8383) is an account without code that has sent 39 transactions.

## Reviewer notes

### Mechanism

genesisPresale and normalPresale carry the requiresWhitelist modifier (EIP712Whitelist.sol, lines 44-64): it builds an EIP-712 digest of the caller and a nonce, recovers it with OpenZeppelin ECDSA (plain ecrecover, all gas forwarded) and requires the result to equal whitelistSigningKey (storage slot 7, 0x93651ef1...44d2 at the block, an account without code that has never sent a transaction). setWhitelistSigningAddress (lines 31-36, onlyOwner) replaces the key. At the block genesisPhase is true, isPresaleActive and isSaleActive are false, and the token counter (slot 10) is 1,000, the genesis supply, so genesisPresale cannot mint again while the genesis phase lasts. The owner, an account without code with nonce 39, can call toggleGenesisPhase and togglePresale to open normalPresale (up to 8,000), where the signature check applies again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: requiresWhitelist only compares the ecrecover result with the stored key (EIP712Whitelist.sol, lines 61-62).
- Ruled out: path closed for good: the owner is a live account without code (nonce 39) and can reopen the presale with togglePresale and toggleGenesisPhase.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover directly (ECDSA.sol, line 173), which forwards all gas.
- Ruled out: the public sale paths (genesisSale, normalSale) and freeMint need no signature, but they are owner-controlled alternatives and do not replace a whitelist presale.
- Ruled out: the 2022 recoveries in the study's table returned the stored key 0x93651ef1722790ab0559c79348b42d860d9544d2 962 times; the key has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
