---
id: suburbancolors-7ed580eb-rotate-signer-before-migrating
format: 2
title: SuburbanColors whitelist mint stops if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; ownership can be moved to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ed580eb1134a6d404d9aca36c080c84c0a4472b'
  name: SuburbanColors
  code: verified
  code_url: https://etherscan.io/address/0x7ed580eb1134a6d404d9aca36c080c84c0a4472b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe2236f21fdab4080c95db90688f1d6075628af4a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership with transferOwnership to a key that stays an EOA before moving the owner's account to real
  code.
evidence_level: source
checks:
- id: gate
  source: '0x7ed580eb1134a6d404d9aca36c080c84c0a4472b'
  file: SuburbanColors.sol
  line: 1055
  has: require(verify(owner(), _signature), "You are not Whitelisted.");
  says: the whitelist mint requires a signature verified against the owner
  for:
  - what
- id: onlyowner
  source: '0x7ed580eb1134a6d404d9aca36c080c84c0a4472b'
  file: SuburbanColors.sol
  line: 978
  has: require(_signer == owner(), "Signer should be owner only.");
  says: verify accepts only the owner as signer
  for:
  - evidence-1
  - justification
  - what
- id: msghash
  source: '0x7ed580eb1134a6d404d9aca36c080c84c0a4472b'
  file: SuburbanColors.sol
  line: 979
  has: bytes32 messageHash = getMessageHash(msg.sender);
  says: the signed message is the caller's address
  for:
  - what
- id: compare
  source: '0x7ed580eb1134a6d404d9aca36c080c84c0a4472b'
  file: SuburbanColors.sol
  line: 982
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: verify compares the recovered address with the owner
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7ed580eb1134a6d404d9aca36c080c84c0a4472b'
  file: SuburbanColors.sol
  line: 992
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x7ed580eb1134a6d404d9aca36c080c84c0a4472b'
  file: SuburbanColors.sol
  has: _owner = newOwner;
  says: transferOwnership writes a new owner, the key verify checks
  line: 306
  for:
  - action
  - justification
- id: ownerkey
  call: '0x7ed580eb1134a6d404d9aca36c080c84c0a4472b'
  fn: owner()(address)
  is: '0xe2236f21fdab4080c95db90688f1d6075628af4a'
  says: the owner whose signature the whitelist mint needs
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0xe2236f21fdab4080c95db90688f1d6075628af4a'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xe2236f21fdab4080c95db90688f1d6075628af4a'
  is: 551
  says: the owner has sent 551 transactions, a live key
  for:
  - evidence-2
- id: supply
  call: '0x7ed580eb1134a6d404d9aca36c080c84c0a4472b'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: reserved
  call: '0x7ed580eb1134a6d404d9aca36c080c84c0a4472b'
  fn: reserved()(uint256)
  is: 300
  says: 300 tokens remain reserved for whitelist mints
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
- who: r-7ed580eb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): SuburbanColors whitelist mints need the owner''s ECDSA signature;
    transferOwnership writes the owner that verify checks, and the owner is a live key without code (551 txs). Sale
    unused (0 minted, 300 reserved), holds 0 ETH. Reader correction before the refuter: the setter check now cites
    the line that writes the owner. The refuter agrees.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "32e11857e91bba4d2290cfaf0267391dfe37104449e99de5b1f87816609c1e96"
related: []
---

## What happens

Whitelisted buyers of this NFT sale mint only with the owner's ECDSA signature over their address. If the owner's account takes real code, the signature stops counting and whitelist mints revert; an EIP-7702 delegation keeps working. Nothing is minted yet; 300 stay reserved for the whitelist.

## Evidence

- [verify](https://etherscan.io/address/0x7ed580eb1134a6d404d9aca36c080c84c0a4472b#code) requires the signer to be the owner and compares it with the ECDSA-recovered address.
- The [owner](https://etherscan.io/address/0xe2236f21fdab4080c95db90688f1d6075628af4a) is an account without code that has sent 551 transactions.

## Reviewer notes

### Mechanism

mintByWhiteAdress (line 1055) requires verify(owner(), signature). verify (lines 974-983) requires the signer argument to equal owner(), hashes msg.sender with the Ethereum signed-message prefix, recovers the signature with ecrecover (line 992) and returns whether the recovered address equals the owner. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so verify returns false and the mint reverts with 'You are not Whitelisted.'. There is no ERC-1271 path. transferOwnership (lines 295-298) writes a new owner, which replaces the signing key. At the block owner() is an account without code with nonce 551, totalSupply is 0 and reserved is 300, so the whitelist mint is open and has never minted. Each mint also sends the contract's ETH to owner() with a 2,300-gas transfer (lines 1051, 1065), so new code at the owner must also accept such a transfer or every mint reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: verify has none (lines 974-983).
- Ruled out: a closed path: reserved is 300 and totalSupply is 0 at the block, so the whitelist mint is still open.
- Ruled out: a key already with code: the owner has no code at the block.
- Ruled out: a public mint path that needs no signature exists (mintByUser), but it does not cover the 300 tokens reserved for the whitelist (line 1044 caps it at the total minus reserved).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
