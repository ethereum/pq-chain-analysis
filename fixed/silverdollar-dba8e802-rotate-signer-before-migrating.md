---
id: silverdollar-dba8e802-rotate-signer-before-migrating
format: 2
title: SilverDollar buying and converting stop if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code; the owner can first pass ownership to
  another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdba8e8021fe321af91fc3a08e223ef15908cb2bb'
  name: SilverDollar
  code: verified
  code_url: https://etherscan.io/address/0xdba8e8021fe321af91fc3a08e223ef15908cb2bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b836160caba8c75b5808c662d49c68a6580d12f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call transferOwnership to a plain key before the owner's account takes real code; signed purchases and conversions
  need one.
evidence_level: source
checks:
- id: buy
  source: '0xdba8e8021fe321af91fc3a08e223ef15908cb2bb'
  file: SilverDollar.sol
  line: 1251
  has: return hash.toEthSignedMessageHash().recover(signature) == owner;
  says: the purchase signature is valid only if the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: convert
  source: '0xdba8e8021fe321af91fc3a08e223ef15908cb2bb'
  file: SilverDollar.sol
  line: 1269
  has: return hash.toEthSignedMessageHash().recover(signature) == owner;
  says: the conversion signature is valid only if the recovered address is the owner
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xdba8e8021fe321af91fc3a08e223ef15908cb2bb'
  file: SilverDollar.sol
  line: 861
  has: return ecrecover(_hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile and nothing asks the owner's code
  for:
  - evidence-1
  - what
- id: transfer
  source: '0xdba8e8021fe321af91fc3a08e223ef15908cb2bb'
  file: SilverDollar.sol
  line: 327
  has: function transferOwnership(address _newOwner) public onlyOwner {
  says: the owner can hand ownership to a new address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xdba8e8021fe321af91fc3a08e223ef15908cb2bb'
  fn: owner()(address)
  is: '0x1b836160caba8c75b5808c662d49c68a6580d12f'
  says: the owner the signatures are compared with
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-plain
  code: '0x1b836160caba8c75b5808c662d49c68a6580d12f'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
  - what
- id: can-purchase
  call: '0xdba8e8021fe321af91fc3a08e223ef15908cb2bb'
  fn: canPurchase()(bool)
  is: true
  says: purchases are enabled
  for:
  - what
- id: can-convert
  call: '0xdba8e8021fe321af91fc3a08e223ef15908cb2bb'
  fn: canConvert()(bool)
  is: true
  says: conversions are enabled
  for:
  - what
- id: paused
  call: '0xdba8e8021fe321af91fc3a08e223ef15908cb2bb'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-dba8e802, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card says sales and conversion are open but not that they look dormant: the only
    call in the 90 days to the block was a plain transfer, no signed purchase or conversion; a notice about a dormant
    contract must state the dormancy'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SilverDollar buying and converting stop if its owner moves to real code. SilverDollar sells and converts
    tokens only with a signature from its owner, checked with ECDSA. The owner is an account without code, and sales
    and conversion are open. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.
    Call transferOwnership to a plain key before the owner''s account takes real code; signed purchases and conversions
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter disagree, objections kept as the reader''s
    notes, none a failing part: what-2: the card says sales and conversion are open but not that they look dormant:
    the only call in the 90 days to the block was a plain transfer, no signed purchase or conversion; a notice about
    a dormant contract must state the dormancy.'
related: []
---

## What happens

SilverDollar sells and converts tokens only with a signature from its owner, checked with ECDSA. The owner is an account without code, and sales and conversion are open. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [purchase and convertToSLVT](https://etherscan.io/address/0xdba8e8021fe321af91fc3a08e223ef15908cb2bb#code) need an ECDSA signature that recovers the owner.
- [transferOwnership](https://etherscan.io/address/0xdba8e8021fe321af91fc3a08e223ef15908cb2bb#code) lets the owner hand ownership, and signing, to another key.

## Reviewer notes

### Mechanism

purchase (line 1171) and convertToSLVT (line 1205) call isSignatureValidBuy and isSignatureValidConvert, which hash the call and return recover(signature) == owner (lines 1251, 1269). ECRecovery.recover (line 861) calls ecrecover and returns the zero address on failure, so if the owner account holds real code the comparison fails. owner is set by the constructor and replaced by transferOwnership (line 327, onlyOwner), so the owner is also the only signing key. The owner is a code-less account with nonce 107 at the block. The contract holds no ETH or priced tokens: purchase forwards msg.value to the fee address. The dossier lists one call in the last 90 days (a token transfer) and 64 earlier recoveries that returned the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: none, recover is plain ecrecover (lines 827-863).
- Ruled out: a fixed gas amount for the recovery: not found; the runtime code has no PUSH2 0x0bb8 (3,000) and the scanner records none (not a re-runnable check).
- Ruled out: a signed message another party already holds and acts on later: each signature is checked in the transaction that uses it, within 10 minutes of its timestamp.
- Ruled out: an unsigned path: purchase and convertToSLVT have none (lines 1171-1220); the owner can still mint directly with mint, which sells nothing and converts nothing.
- Ruled out: the SilverToken contract this one converts with has its own owner-signed paths; it is a separate deployment and not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
