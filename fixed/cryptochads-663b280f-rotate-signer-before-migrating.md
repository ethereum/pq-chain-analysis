---
id: cryptochads-663b280f-rotate-signer-before-migrating
format: 2
title: CryptoChads minting stops if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; its holder can replace both keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  name: CryptoChads
  code: verified
  code_url: https://etherscan.io/address/0x663b280f78ddf869f0736f25a1b12457631bb21b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7858c636948bb4ba75b8cbdf3328c37eafc73168'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Move the mint signer and the owner role to new keys with updateSignerAddress and transferOwnership before
  migrating to real code.
evidence_level: source
checks:
- id: recover
  source: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  file: contracts/CryptoChads.sol
  line: 214
  has: ECDSA.recover(
  says: the signature of a mint is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: mint-cmp
  source: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  file: contracts/CryptoChads.sol
  line: 173
  has: 'require(signerOwner == signerAddress, "CC: Not authorized to mint");'
  says: mint accepts the recovered address only if it equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claim-cmp
  source: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  file: contracts/CryptoChads.sol
  line: 192
  has: require(signerOwner == owner(), "Not authorized to mint");
  says: freeclaim accepts the recovered address only if it equals the owner
  for:
  - evidence-2
  - justification
  - what
- id: set-signer
  source: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  file: contracts/CryptoChads.sol
  lines:
  - 323
  - 325
  has: function updateSignerAddress(address _signer) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - justification
- id: transfer-owner
  source: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 69
  - 72
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand the owner role to another address
  for:
  - action
  - justification
- id: owner
  call: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  fn: owner()(address)
  is: '0x7858C636948bB4BA75B8CbDF3328C37EAFc73168'
  says: the owner at the block is 0x7858...3168
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  slot: '0xa'
  is: '0x0000000000000000000000007858c636948bb4ba75b8cbdf3328c37eafc73168'
  says: the stored signer is also 0x7858...3168
  for:
  - evidence-1
  - justification
  - what
- id: owner-code
  code: '0x7858c636948bb4ba75b8cbdf3328c37eafc73168'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: withdraw
  source: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  file: contracts/CryptoChads.sol
  lines:
  - 276
  - 280
  has: _withdraw(creatorAddress, balance);
  says: sale proceeds go to a fixed creator address through an admin call
  for:
  - notes
- id: pause-decl
  source: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  file: contracts/CryptoChads.sol
  lines:
  - 40
  - 41
  has: bool private PAUSE = true;
  says: the sale and the free claim are paused by default and these two flags hold their state
  for:
  - what
- id: pause-slot
  storage: '0x663b280f78ddf869f0736f25a1b12457631bb21b'
  slot: '0xf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'both flags are false: the sale and the free claim are not paused'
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
- who: r-663b280f, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card says the sale and free claim are open but does not say the signed path looks
    dormant: the last recovery in the dossier''s traces is block 16,821,252, and the two transactions of the last
    90 days recovered nothing (coverage between blocks 24.7M and 26.34M is only those two). The registry rule asks
    a notice about a dormant contract to state the dormancy. (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CryptoChads minting stops if its signer''s account moves to real code. Public minting and free claims
    need a signature from a stored signer key or from the owner''s key, and both are the same address today. If
    that account moves to real code, both stop; its EIP-7702 delegation keeps working. The sale and free claim are
    open. Move the mint signer and the owner role to new keys with updateSignerAddress and transferOwnership before
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter disagree, objections kept as the reader''s
    notes, none a failing part: what-3: the card says the sale and free claim are open but does not say the signed
    path looks dormant: the last recovery in the dossier''s traces is block 16,821,252, and the two transactions
    of the last 90 days recovered nothing (coverage between blocks 24.7M and 26.34M is only those two). The registry
    rule asks a notice about a dormant contract to state the dormancy.. Reader (overnight rule): whose set to null
    (no check shows whose money it is).'
related: []
---

## What happens

Public minting and free claims need a signature from a stored signer key or from the owner's key, and both are the same address today. If that account moves to real code, both stop; its EIP-7702 delegation keeps working. The sale and free claim are open.

## Evidence

- [mint](https://etherscan.io/address/0x663b280f78ddf869f0736f25a1b12457631bb21b#code) requires the recovered signer to equal the stored signer key.
- [freeclaim](https://etherscan.io/address/0x663b280f78ddf869f0736f25a1b12457631bb21b#code) requires the recovered signer to equal the owner.

## Reviewer notes

### Mechanism

mint (CryptoChads.sol 151-183) recovers the signer of keccak(wallet, amount, timestamp) with ECDSA.recover (signatureWallet, line 214) and requires it to equal the private signerAddress (line 173). freeclaim recovers with signatureWalletClaim (line 228) and requires the owner() (line 192). Neither has an ERC-1271 branch. updateSignerAddress (line 323) and Ownable.transferOwnership are onlyOwner. At the block signerAddress (slot 10) and owner (slot 8) are both 0x7858..3168, whose account holds an EIP-7702 delegation (recovery still works). The recovered address in the study's table up to 2023 was this one (340 of 341 recoveries).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: signatureWallet and signatureWalletClaim only call ECDSA.recover (lines 214, 228).
- Ruled out: a direct path without a signature: giftMint (line 287) lets an admin mint without one; who the admins are needs event logs, not asked here. The owner is not an admin (hasAdminRole false).
- Ruled out: an unreachable setter: the owner address has a live account and is the key that signs; both setters are onlyOwner.
- Ruled out: a failure under the change with nobody migrating: nothing here uses a fixed gas amount or a signature of another party; the two calls in the last 90 days recovered nothing at this address.
- Ruled out: copies: none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
