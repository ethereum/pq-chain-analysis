---
id: mintabletoken-b1200b7a-rotate-signer-before-migrating
format: 2
title: Mint signer must hand over ownership before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting trusts one owner key; handing ownership to another key first avoids the break.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1200b7a733f1fb81c2c0a22c5c21d75d1740eb0'
  name: MintableToken
  code: verified
  code_url: https://etherscan.io/address/0xb1200b7a733f1fb81c2c0a22c5c21d75d1740eb0#code
  copies: 5
  family: 8beee1b4843d9b05139dff7614496066
  upgradeable: 'no'
  admin: '0x5470131b1c7a231b15c083795276e87efdd713cd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: sign
  source: '0xb1200b7a733f1fb81c2c0a22c5c21d75d1740eb0'
  file: contracts/1_ERC721MintableToken/MintableToken.sol
  line: 1389
  has: require(owner() == StringLibrary.getAddress(abi.encodePacked(this, tokenId), v, r, s)
  says: mint requires that the owner signed the token id
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb1200b7a733f1fb81c2c0a22c5c21d75d1740eb0'
  file: contracts/1_ERC721MintableToken/MintableToken.sol
  line: 1174
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: the signature is recovered with ECDSA and the result is compared as an address
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xb1200b7a733f1fb81c2c0a22c5c21d75d1740eb0'
  file: contracts/1_ERC721MintableToken/MintableToken.sol
  line: 91
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: the owner can transfer ownership to a new address
  for:
  - action
  - justification
  - what
- id: onlyowner
  source: '0xb1200b7a733f1fb81c2c0a22c5c21d75d1740eb0'
  file: contracts/1_ERC721MintableToken/MintableToken.sol
  line: 72
  has: return _msgSender() == _owner;
  says: onlyOwner compares the caller with the stored owner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xb1200b7a733f1fb81c2c0a22c5c21d75d1740eb0'
  fn: owner()(address)
  is: '0x5470131b1c7a231B15c083795276E87EfDd713CD'
  says: the owner at the block is this address
  for:
  - action
  - what
- id: ownercode
  code: '0x5470131b1c7a231b15c083795276e87efdd713cd'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x5470131b1c7a231b15c083795276e87efdd713cd'
  is: 0
  says: the owner has never sent a transaction
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b1200b7a, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2: the card never says the contract is dormant (patterns.md ''Choosing between patterns''):
    the dossier''s use shows 0 calls in 90 days and one signed mint ever seen (block 15573966, 2022) up to block
    24.7M; the card should say it looks dormant and that a live owner could restart it; activity: the study''s old
    row says 2 transactions in 90d with last activity 2026-09-29, the dossier says 0 in 90d; I could not reconcile
    it (not covered 24.7M-26.34M, no wide scans), so the Activity line is (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mint signer must hand over ownership before moving to real code. Minting here needs a signature by
    the contract''s owner, recovered with ECDSA. If the owner''s account takes real code, that signature stops counting
    and minting stops; an EIP-7702 delegation keeps working. The owner can hand ownership to another key. Hand ownership
    to a new key with transferOwnership before moving the owner''s account to real code. INFORMATIONAL PQ-17 (confirmed),
    kept from the old entry. Refuter disagree, objections kept as the reader''s notes, none a failing part: what-1/what-2:
    the card never says the contract is dormant (patterns.md ''Choosing between patterns''): the dossier''s use
    shows 0 calls in 90 days and one signed mint ever seen (block 15573966, 2022) up to block 24.7M; the card should
    say it looks dormant and that a live owner could restart it; activity: the study''s old row says 2 transactions
    in 90d with last activity 2026-09-29, the dossier says 0 in 90d; I could not reconcile it (not covered 24.7M-26.34M,
    no wide scans), so the Activity line is unconfirmed; action: transferOwnership also voids every unredeemed signature
    the old owner issued; . Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

Minting here needs a signature by the contract's owner, recovered with ECDSA. If the owner's account takes real code, that signature stops counting and minting stops; an EIP-7702 delegation keeps working. The owner can hand ownership to another key.

## Evidence

- [mint](https://etherscan.io/address/0xb1200b7a733f1fb81c2c0a22c5c21d75d1740eb0#code) requires the owner's ECDSA signature over the token id.
- [The owner](https://etherscan.io/address/0x5470131b1c7a231b15c083795276e87efdd713cd) has no code at the block and has never sent a transaction.

## Reviewer notes

### Mechanism

mint (MintableToken.sol, line 1388-1392) requires owner() to equal the address recovered by StringLibrary.getAddress from the signature over abi.encodePacked(this, tokenId); getAddress ends in ecrecover (line 1174) with no code-size branch or ERC-1271 call. owner() is the Ownable _owner (lines 56-58), replaceable by transferOwnership (line 91, onlyOwner, which compares msg.sender with _owner, lines 71-73). The owner is an account with no code and nonce 0 at the block, so its key is presumed live. The caller of mint receives the token.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: getAddress (lines 1166-1175) only calls ecrecover.
- Ruled out: a second way to mint: mint (line 1388) is the only public function that creates a token; the other mint functions are internal.
- Ruled out: the owner being unable to act: the owner has no code and its address is not zero or dead, so transferOwnership is callable by it.
- Ruled out: the four other addresses that run the same code: not read; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
