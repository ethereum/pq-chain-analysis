---
id: wrapperlocketh-aa7427d8-rotate-signer-before-migrating
format: 2
title: 'Ethfinex ETH wrapper: add a signer before a signer''s account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the live owner, itself a signer, can add
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  name: WrapperLockEth
  project: ethfinex
  label: 'deployed by Bitfinex: Deployer 3'
  code: verified
  code_url: https://etherscan.io/address/0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011#code
  copies: 2
  family: a6020f295590cea5734d9c01cbdcd28f
  admin: '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
value:
  usd: 1676990
  whose: users
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Add a new signer with addSigner from the owner or another signer before moving a signer's account to real
  code.
evidence_level: source
checks:
- id: ethfinex
  source: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  file: WrapperLockEth.sol
  line: 180
  has: Copyright Ethfinex Inc 2018
  says: the verified source is Ethfinex's
  for:
  - what
- id: ecdsa
  source: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  file: WrapperLockEth.sol
  lines:
  - 289
  - 294
  has: return isSigner[ecrecover(
  says: a signature counts only if ECDSA recovers an address marked as signer
  for:
  - evidence-1
  - justification
  - what
- id: lock-branch
  source: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  file: WrapperLockEth.sol
  lines:
  - 232
  - 235
  has: if (now > depositLock[msg.sender]) {
  says: after the depositor's lock ends, withdraw pays with no signature
  for:
  - evidence-1
  - what
- id: sig-branch
  source: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  file: WrapperLockEth.sol
  lines:
  - 236
  - 242
  has: require(isValidSignature(keccak256(msg.sender, address(this), signatureValidUntilBlock), v, r, s));
  says: before the lock ends, withdraw needs a signer's signature
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  file: WrapperLockEth.sol
  line: 242
  has: msg.sender.transfer(_value);
  says: withdraw pays the caller from the caller's own balance
  for:
  - evidence-1
  - evidence-3
  - what
  - whose
- id: deposit
  source: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  file: WrapperLockEth.sol
  line: 214
  has: balances[msg.sender] = balances[msg.sender].add(msg.value);
  says: a deposit is credited to the account that sends it
  for:
  - evidence-3
  - whose
- id: addsigner
  source: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  file: WrapperLockEth.sol
  lines:
  - 297
  - 300
  has: isSigner[_newSigner] = true;
  says: addSigner marks a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addsigner-gate
  source: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  file: WrapperLockEth.sol
  line: 298
  has: require(isSigner[msg.sender]);
  says: any current signer may call addSigner
  for:
  - action
  - evidence-2
  - justification
- id: addsigner-owner
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
  is: 0x
  says: addSigner sent by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addsigner-plain
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: anyone who is not a signer is refused
  for:
  - action
  - evidence-2
- id: owner
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  fn: owner()(address)
  is: '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
  says: the wrapper's owner
  for:
  - action
  - evidence-2
  - justification
- id: owner-signer
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  fn: isSigner(address)(bool)
  args:
  - '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
  is: true
  says: the owner is a signer
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
  is: 1854
  says: 'the owner has sent 1,854 transactions: a live key'
  for:
  - evidence-2
  - justification
- id: old-tx
  tx: '0xa2825cc19ec0b56562b783244f7725e318d5009963e3d0c6bcaccce11716f1cf'
  to: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  ok: true
  says: a signed early withdrawal from this wrapper succeeded
  for:
  - evidence-2
- id: old-recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x8ddfac11b5b0d1f7ae09a8e148c3a9725920b9d9773b2314f741de86c2ab7233000000000000000000000000000000000000000000000000000000000000001b9df2787c0db0508f8bcac89d22514a5e7d8d00ab851ab1e77f7a2064ed89af0a4a88038c40cb8328354b9dd612fd7f051c2af60842f92516ea9e529dd5590184'
  is: '0x00000000000000000000000061b9898c9b60a159fc91ae8026563cd226b7a0c1'
  says: that withdrawal's signature recovers 0x61b9...a0c1
  for:
  - evidence-2
- id: old-valid
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  fn: isValidSignature(bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0ff46ea2c28ca2d62bc8dc632d181cdbaa8702be860cdb178a7f16522b588ee0'
  - '27'
  - '0x9df2787c0db0508f8bcac89d22514a5e7d8d00ab851ab1e77f7a2064ed89af0a'
  - '0x4a88038c40cb8328354b9dd612fd7f051c2af60842f92516ea9e529dd5590184'
  is: true
  says: the wrapper still accepts that signature at the block
  for:
  - evidence-2
- id: signer2
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  fn: isSigner(address)(bool)
  args:
  - '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: true
  says: 0x61b9...a0c1 is a signer
  for:
  - evidence-2
- id: signer2-code
  code: '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: empty
  says: that signer has no code at the block
  for:
  - evidence-2
- id: signer2-nonce
  nonce: '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: 28954
  says: that signer has sent 28,954 transactions
  for:
  - evidence-2
- id: zero-not-signer
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  fn: isSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: a recovery that gives no address does not count as a signer
  for:
  - what
- id: withdraw-expired
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  fn: withdraw(uint256,uint8,bytes32,bytes32,uint256)(bool)
  args:
  - '10000000000000000'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  from: '0x00158a74921620b39e5c3afe4dca79feb2c2c143'
  is: true
  says: a depositor whose lock has ended withdraws its 0.01 ETH with no signature
  for:
  - evidence-1
  - what
- id: lock-expired
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  fn: depositLock(address)(uint256)
  args:
  - '0x00158a74921620b39e5c3afe4dca79feb2c2c143'
  is: '1563808811'
  says: that depositor's lock ended long before the block
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  is: '929264866704609355168'
  says: the wrapper holds 929.26 ETH
  for:
  - evidence-3
  - whose
- id: bal-owner
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe1f3c653248de6894d683cb2f10de7ca2253046f'
  is: '2756000000000'
  says: the owner's own balance is negligible
  for:
  - evidence-3
  - whose
- id: bal-signer2
  call: '0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011'
  fn: balanceOf(address)(uint256)
  args:
  - '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: '882190'
  says: the other known signer's balance is negligible
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-aa7427d8, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the signed early exit is dormant (no recovery by this address from block 8,200,899 in
    2019 to at least block 24,700,000, none in the latest traced transactions); the card must state that dormancy
    while keeping the notice, since live signers could restart it.; evidence-3: ''a deposit is paid back only to
    the account that made it'' is false; transferFrom lets the two transfer proxies move balances when a signer
    is a party, and withdraw pays whoever holds the balance. Say instead that withdra (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ethfinex WrapperLockEth (929.26 ETH, depositors''). Before a deposit''s lock ends, withdraw pays
    only on an ECDSA signature of a stored signer (isSigner[ecrecover], no ERC-1271); after it, with none. addSigner
    lets any signer add a key; the owner 0xe1f3...046f and the signer 0x61b9...a0c1 are live signers with no code
    (addSigner succeeds from each). Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness; the owner
    cannot move the ETH (withdrawDifferentToken refuses the wrapper token). Consistent with the filed WrapperLock
    cards. Refuter disagreed on two points, both corrected by the reader: (1) the signed early exit is dormant (4,102
    recoveries up to block 8,200,899, none after in the study''s table; the 38 recent calls recover nothing): what-2
    now says early exits are unused since 2019 and ruled_out gives the figures; the notice stays because live signers
    could sign again; (2) ''a deposit is paid back only to the account that made it'' was wrong (transferFrom lets
    the transfer proxies move balances): evidence-3 now says withdraw pays only the caller from its own balance.
    Resubmitted ACCEPTED. The other copy of this code (~$3.6k) is left to review.rows copies.'
related: []
---

## What happens

Ethfinex's ETH wrapper pays out a deposit early only on an ECDSA signature of a stored signer; once the lock ends, no signature is needed. A signer with real code is refused, so signed early exits (unused since 2019) wait until a signer adds a new key; delegations keep working.

## Evidence

- [withdraw](https://etherscan.io/address/0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011#code) needs a stored signer's ECDSA signature only while the depositor's lock runs; after it, it pays with none.
- [addSigner](https://etherscan.io/address/0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011#code) lets any signer add a key; the owner and the signer of a past early withdrawal are signers with live accounts and no code.
- The [wrapper](https://etherscan.io/address/0xaa7427d8f17d87a28f5e1ba3adbb270badbe1011) holds 929.26 ETH; withdraw pays only the caller, from its own balance.

## Reviewer notes

### Mechanism

withdraw (lines 220-245) pays msg.sender from its own balance. If now is past depositLock[msg.sender] (line 232) it pays with no signature. Otherwise it needs block.number < signatureValidUntilBlock and isValidSignature over keccak256(sender, wrapper, validUntil) (lines 237-238), which returns isSigner[ecrecover(prefixed hash, v, r, s)] (lines 289-294): ECDSA only, no ERC-1271. Under EIP-8151 a signer with real code recovers to zero, and isSigner[0] is false at the block, so its early releases revert. The lock is the depositor's own choice at deposit (at least one hour, line 216) and at least one hour after a trade credit (line 265), so a depositor waits it out and then withdraws without a signature. isSigner has no removal; addSigner (lines 297-300) lets any current signer add a key. The constructor made the deployer a signer (line 208); the owner 0xe1f3...046f is a signer, an account with no code and 1,854 transactions. The signer recovered from a 2018 early withdrawal, 0x61b9...a0c1, is still a signer, with no code and 28,954 transactions. A signer that has already moved to real code can still call addSigner from its own address, since the gate is msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only reads isSigner of the ecrecover result (lines 289-294).
- Ruled out: a lock that EIP-8151 makes permanent: every deposit's lock ends (lines 213-216, 265) and withdraw then pays with no signature; a call from a depositor whose lock ended returns true at the block.
- Ruled out: an owner path for the ETH: withdrawDifferentToken (lines 247-255) moves ERC-20 balances only; the ETH leaves only through withdraw to its depositor.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas; no fixed gas amount.
- Ruled out: the 2,300-gas transfer in withdraw (lines 235, 242) pays the depositor, not the signer who would migrate; it is not an EIP-8151 effect.
- Ruled out: copies: one other address runs this code (the family holds about $3,600 beside this one); the dossier does not name it, and its signers and state are its own.
- Ruled out: the older card for this row rated LOW; under the rulings a key holder that must move its own account to code first is a migration notice, INFORMATIONAL. Other filed WrapperLock and WrapperLockEth cards describe the same signer check and addSigner rotation.
- Ruled out: dormancy: 4,102 recoveries here up to block 8,200,899, none after (study's table, to 24,700,000); recent calls recover nothing. Live signers could sign again (reader).
- Ruled out: payout: withdraw pays the balance's holder; transferFrom (lines 261-268) lets the transfer proxies move balances (reader).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
