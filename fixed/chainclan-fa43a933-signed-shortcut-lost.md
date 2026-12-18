---
id: chainclan-fa43a933-signed-shortcut-lost
format: 2
title: ChainClan users whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the relayed way, and only by moving its account to real code; the direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  name: ChainClan
  code: verified
  code_url: https://etherscan.io/address/0xfa43a9336dea6cd29c5dc8c25b648dee1014c756#code
  copies: 1
  upgradeable: 'no'
  admin: '0x60908c4037cbb8f3aa040d9fb668ab36280eb871'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users that relayed calls stop once their account takes real code; calling claim or giveBirth directly
  keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - notes
- id: relay-verify
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 1634
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay checks the user's signature
  for:
  - evidence-1
  - what
- id: verify-user
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 1685
  has: signer ==
  says: the recovered signer must be the user
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 1686
  has: ecrecover(
  says: the relay recovers the signer
  for:
  - evidence-1
  - what
- id: relay-call
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 1648
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the relay calls the contract itself
  for:
  - evidence-1
  - what
- id: relay-append
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 1649
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay appends the user
  for:
  - evidence-1
- id: sender-override
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 1778
  has: return ContextMixin.msgSender();
  says: _msgSender is the ContextMixin one
  for:
  - evidence-1
  - justification
  - what
- id: mixin-self
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 1496
  has: if (msg.sender == address(this)) {
  says: the appended user is read inside the self-call
  for:
  - evidence-1
  - what
- id: claim-body
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 2144
  has: function claim(uint256 tokenId) public nonReentrant {
  says: claim is open to a direct call
  for:
  - action
- id: claim-sender
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 2146
  has: _safeMint(_msgSender(), tokenId);
  says: claim mints to _msgSender()
  for:
  - evidence-2
  - justification
  - what
- id: birth-body
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 2158
  has: function giveBirth(uint256 maleTokenId, uint256 femaleTokenId) public nonReentrant returns (uint256) {
  says: giveBirth is open to a direct call
  for:
  - action
- id: birth-sender
  source: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  file: ChainClan.sol
  line: 2160
  has: require(_msgSender() == ownerOf(maleTokenId)
  says: giveBirth checks _msgSender()
  for:
  - evidence-2
  - what
- id: symbol
  call: '0xfa43a9336dea6cd29c5dc8c25b648dee1014c756'
  fn: symbol()(string)
  is: CHAINCLAN
  says: the symbol is CHAINCLAN
  for:
  - notes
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
- who: r-fa43a933, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChainClan (CHAINCLAN), used at its own address: executeMetaTransaction (ChainClan.sol 1620) checks
    the user''s signature through verify (1634), which recovers with ecrecover (1686) and requires the signer to
    be the user (1685); it self-calls with the user appended (1648-1649), and _msgSender returns ContextMixin.msgSender()
    (1778), which reads the appended user inside the self-call (1496). claim (2144) and giveBirth (2158) are public
    direct calls that act for _msgSender(), so a user whose account takes real code loses only the relayed way.
    No ERC-1271 selector in the runtime code. totalSupply is 7 at block 26438999; not a proxy. INFORMATIONAL PQ-19
    notice, not LOW. Draft written by the reader from the verified source; the refuter agreed with no objection,
    and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction checks the user's signature via ecrecover (1634, 1685-1686) and self-calls with the user appended (1648-1649), read by ContextMixin.msgSender (1778, 1496); claim (2144) and giveBirth (2158) are direct calls using _msgSender()"
  claims: "5c5202d94ca365627a35be63f3dda94391e800cea6d50113da3b61cc616e6682"
related: []
---

## What happens

ChainClan lets a relayer run a user's call through executeMetaTransaction, which checks the user's ECDSA signature and then acts as that user. A user whose account takes real code can no longer use relayed calls, but can still call claim and giveBirth directly; an EIP-7702 delegation keeps relays.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xfa43a9336dea6cd29c5dc8c25b648dee1014c756#code) requires the signature of userAddress, calls the contract itself and appends the user, which _msgSender reads through ContextMixin.
- [claim](https://etherscan.io/address/0xfa43a9336dea6cd29c5dc8c25b648dee1014c756#code) mints to _msgSender(), and giveBirth requires _msgSender() to own both tokens, so a direct call acts for the caller.

## Reviewer notes

### Mechanism

executeMetaTransaction (ChainClan.sol, line 1620) checks verify(userAddress, ...) (1634), which requires the signer recovered by ecrecover (1686) to be the user (1685). It then calls address(this) (1648) with the user appended (1649). ERC721Tradable overrides _msgSender to return ContextMixin.msgSender() (1778), which reads the appended user when msg.sender is the contract (1496). claim (2144) mints to _msgSender() (2146), and giveBirth (2158) requires _msgSender() to own both tokens (2160). A user can call these directly. Neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its relayed calls are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: neither selector is in the code.
- Ruled out: the relay not acting as the user: _msgSender is the ContextMixin one, which reads the appended user.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
