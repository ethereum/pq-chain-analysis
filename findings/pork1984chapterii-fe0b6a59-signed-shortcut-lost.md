---
id: pork1984chapterii-fe0b6a59-signed-shortcut-lost
format: 2
title: PORK1984-C2 holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  name: Pork1984ChapterII
  code: verified
  code_url: https://etherscan.io/address/0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdca119ab841e632f8bc9aa003dccdeba9c6d2907'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; calling transferFrom directly keeps
  working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - notes
- id: relay-verify
  source: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay checks the user's signature
  for:
  - evidence-1
  - what
- id: verify-user
  source: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the recovered signer must be the user
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the relay recovers the signer
  for:
  - evidence-1
  - what
- id: relay-call
  source: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: the relay calls the contract itself
  for:
  - evidence-1
  - what
- id: relay-append
  source: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay appends the user
  for:
  - evidence-1
- id: sender-override
  source: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  file: contracts/Pork1984-C2.sol
  line: 150
  has: return ContextMixin.msgSender();
  says: _msgSender is the ContextMixin one
  for:
  - evidence-1
  - justification
  - what
- id: mixin-self
  source: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: the appended user is read inside the self-call
  for:
  - evidence-1
  - what
- id: twin-body
  source: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 150
  has: function transferFrom(
  says: transferFrom is open to a direct call
  for:
  - action
  - evidence-2
- id: twin-sender
  source: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom checks _msgSender()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab'
  fn: symbol()(string)
  is: PORK1984-C2
  says: the symbol
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-fe0b6a59, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pork1984ChapterII (PORK1984-C2), used at its own address: executeMetaTransaction (NativeMetaTransaction.sol
    33) checks verify(userAddress, ...) (47), which requires the signer recovered by ecrecover (99) to be the user
    (98); it self-calls (61) with the user appended (62), and _msgSender returns ContextMixin.msgSender() (Pork1984-C2.sol
    150), which reads the appended user inside the self-call (ContentMixin.sol 11). transferFrom (ERC721.sol 150)
    and burn (ERC721Burnable.sol 21) are public direct calls that check _msgSender(), so a holder whose account
    takes real code loses only the relayed way. No ERC-1271 selector in the runtime code; not a proxy; totalSupply
    is 44 at block 26438999. INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the verified
    source; the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction checks the user's signature via ecrecover (NativeMetaTransaction.sol 47, 98, 99) and self-calls with the user appended (61, 62), read by ContextMixin.msgSender (Pork1984-C2.sol 150, ContentMixin.sol 11); transferFrom (ERC721.sol 150) is a public direct call checking _msgSender() (156)"
  claims: "2ae0b00b6349304c0bfa18fda5393e8fc8e473e9ec2419793105beb241d663da"
related: []
---

## What happens

Pork1984 Chapter II lets a relayer run a holder's call through executeMetaTransaction, which checks the holder's ECDSA signature and acts as that holder. A holder whose account takes real code loses relayed calls, but can still call transferFrom directly; an EIP-7702 delegation keeps the relay.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab#code) requires the signature of userAddress, calls the contract itself and appends the user, which _msgSender reads through ContextMixin.
- [transferFrom](https://etherscan.io/address/0xfe0b6a59174a4a79990123ddfb0aca38a8a170ab#code) lets the owner or an approved caller transfer, checking _msgSender(), so a direct call acts for the caller.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, line 33) checks verify(userAddress, ...) (47), which requires the signer recovered by ecrecover (99) to be the user (98). It then calls address(this) (61) with the user appended (62). Pork1984ChapterII overrides _msgSender (144) to return ContextMixin.msgSender() (150), which reads the appended user when msg.sender is the contract (ContentMixin.sol 11). transferFrom (ERC721.sol 150) lets the owner or an approved caller transfer, checking _msgSender() (156), and burn (ERC721Burnable.sol 21) does the same. Neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its relayed calls are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: the relay not acting as the user: _msgSender is the ContextMixin one, which reads the appended user.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
