---
id: champagnecollective-64f9ecfd-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code, and it can still delegate by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  name: ChampagneCollective
  code: verified
  code_url: https://etherscan.io/address/0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0620da5b3b853eb272beceddc97cecaef5183512'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate with a direct delegate call once their accounts take real code; signed delegation
  stops for them.
evidence_level: source
checks:
- id: ctor
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: contracts/Champagne.sol
  line: 18
  has: _initialMint();
  says: the constructor mints tokens at this address itself; it is not an implementation behind a proxy
  for:
  - notes
- id: inherit
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: contracts/Champagne.sol
  line: 10
  has: contract ChampagneCollective is ERC721, Ownable, EIP712, ERC721Votes {
  says: the NFT inherits ERC721Votes, which brings delegate and delegateBySig
  for:
  - what
- id: units
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: '@openzeppelin/contracts/token/ERC721/extensions/draft-ERC721Votes.sol'
  line: 38
  has: return balanceOf(account);
  says: a holder's voting units are its NFT balance, one vote per token
  for:
  - what
- id: direct
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 95
  - 97
  has: address account = _msgSender();
  says: delegate moves the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-mod
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 95
  has: function delegate(address delegatee) public virtual override {
  says: 'delegate carries no modifier: no pause or switch'
  for:
  - what
- id: sig-mod
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 110
  has: ) public virtual override {
  says: 'delegateBySig carries no modifier: no pause or switch'
  for:
  - what
- id: expiry
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 111
  has: 'require(block.timestamp <= expiry, "Votes: signature expired");'
  says: the signed path's first guard is the signature's own expiry
  for:
  - what
- id: recover
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 112
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 118
  has: 'require(nonce == _useNonce(signer), "Votes: invalid nonce");'
  says: the only other guard is the signer's own nonce
  for:
  - what
- id: apply
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 119
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: zero
  source: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: if (signer == address(0)) {
  says: an empty recovery is rejected, so a signer with real code is refused
  for:
  - justification
  - what
- id: code
  code: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  is: contract
  says: the address holds code at the block
  for:
  - what
- id: sel-sig
  selector: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code dispatches delegateBySig (0xc3cda520)
  for:
  - evidence-1
  - justification
  - what
- id: sel-del
  selector: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  fn: delegate(address)
  says: the runtime code dispatches delegate (0x5c19a95c)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 26438998
  is: 11
  says: 11 tokens, so 11 votes, exist at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-64f9ecfd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): ChampagneCollective''s delegateBySig checks
    ECDSA only; delegate does the same directly. Live, with 11 tokens at the block. The refuter agreed; the card
    check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (Votes.sol 103-120) recovers via ECDSA with only expiry and nonce guards; delegate (95-98) does the same act directly; no override in Champagne.sol, no 1271"
  claims: "8694e6ab9aecdb05a0df79ba82aa9ffbe584ec541547b13215a4fb7aff3ee0e4"
related: []
---

## What happens

This NFT counts each token as one vote. A holder delegates its votes by a direct call, or by an ECDSA signature anyone submits; neither has a pause or a switch. A holder whose account takes real code loses only the signed way; the direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66#code) recovers the holder with ECDSA and moves its votes; it asks no account through ERC-1271.
- [delegate](https://etherscan.io/address/0x64f9ecfd62c9ae1cc8deec41d319a18f241d4e66#code) does the same for the caller with no signature.

## Reviewer notes

### Mechanism

delegateBySig (Votes.sol 103-120, inherited unchanged through ERC721Votes) checks the expiry, recovers the signer with ECDSA.recover over an EIP-712 Delegation hash, consumes the signer's nonce and calls _delegate(signer, delegatee). ECDSA.tryRecover returns InvalidSignature when ecrecover gives the zero address (ECDSA.sol 169-171), so recover reverts for a signer whose account has real code under EIP-8151. delegate (Votes.sol 95-98) calls _delegate for msg.sender with no signature. Voting units are the holder's NFT balance (ERC721Votes 37-39). Neither function has a modifier; the only guards are the signature's own expiry and nonce, so the path is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature, and the runtime code lacks 0x1626ba7e (check no1271).
- Ruled out: a locked or rated effect: delegation moves only voting weight; no tokens or ETH move on this path, and a direct call does the same act.
- Ruled out: a proxy or an unused implementation: the constructor mints at this address (check ctor) and tokens exist at the block (check supply).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
