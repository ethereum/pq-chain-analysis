---
id: k9-d9c2b61e-rotate-signer-before-migrating
format: 2
title: K9 presale mints stop if its signer key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the key first with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  name: K9
  code: verified
  code_url: https://etherscan.io/address/0xd9c2b61ec1c7779427ea922637cc94288eee16a2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a182000b67f6ca98fb2ffe054d18aa1cd92ed9b'
value:
  usd: 217
  whose: operator
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the presale signer with setSigner before that signer's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: presale
  source: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  file: contracts/K9.sol
  line: 99
  has: if (isVerified) verifySignature(quantity.toString(), signature);
  says: a presale mint checks the signature while isVerified is true
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  file: contracts/utils/Signed.sol
  lines:
  - 30
  - 41
  has: return hash.toEthSignedMessageHash().recover( signature );
  says: the signature is recovered with ECDSA and must equal the stored signer, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  slot: 8
  is: '0x000000000000000000000000130426686aa751d4bd16df2410d67f40194a6b57'
  says: the stored signer is 0x130426686aa751d4bd16df2410d67f40194a6b57
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  file: contracts/utils/Signed.sol
  lines:
  - 21
  - 23
  has: function setSigner( address signer ) external onlyOwner{
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  fn: owner()(address)
  is: '0x1a182000B67f6CA98Fb2FFE054d18aa1CD92eD9b'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x1a182000b67f6ca98fb2ffe054d18aa1cd92ed9b'
  is: 44
  says: the owner has sent 44 transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
- id: owner-delegate
  call: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  fn: isDelegate(address)(bool)
  args:
  - '0x1a182000b67f6ca98fb2ffe054d18aa1cd92ed9b'
  from: '0x1a182000b67f6ca98fb2ffe054d18aa1cd92ed9b'
  is: true
  says: the owner is a delegate, so it can call setActive
  for:
  - what
- id: presale-off
  call: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - evidence-2
  - what
- id: mainsale-off
  call: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  fn: isMainsaleActive()(bool)
  is: false
  says: the main sale is off at the block
  for:
  - evidence-2
  - what
- id: setactive
  source: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  file: contracts/K9.sol
  lines:
  - 156
  - 168
  has: if (isVerified != isVerified_) isVerified = isVerified_;
  says: a delegate can switch the presale, the main sale and signature verification on or off
  for:
  - what
- id: withdraw
  source: '0xd9c2b61ec1c7779427ea922637cc94288eee16a2'
  file: contracts/K9.sol
  lines:
  - 42
  - 48
  has: function withdraw() external onlyDelegates {
  says: the ETH it holds is sale proceeds that a delegate pays out to the team's split addresses
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9c2b61e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: K9 presale mint accepts only an ECDSA signature from the signer in slot 8, which the owner (live,
    no code) can replace with setSigner. Both sales are off but a delegate can reopen them, so the path is dormant.
    INFORMATIONAL PQ-17 migration notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale mint (K9.sol:99) needs an ECDSA signature equal to stored _signer (Signed.sol:30-41, slot 8), owner-only setSigner (21-23) rotates it, live owner; no ERC-1271 or other finding"
  claims: "9d0c5075327738a88077801c99e0f1aa9beedac59605c20f84a8a8086dc6f4c3"
related: []
---

## What happens

K9 is an NFT whose presale mint needs an ECDSA signature from one stored signer key. Both sales are off, so that path is dormant; a delegate can reopen it. If the signer's account takes real code, presale mints fail until the owner replaces the key or a delegate turns verification off.

## Evidence

- The [verified source](https://etherscan.io/address/0xd9c2b61ec1c7779427ea922637cc94288eee16a2#code) recovers the presale signature with ECDSA and accepts only the stored signer.
- Its [owner](https://etherscan.io/address/0x1a182000b67f6ca98fb2ffe054d18aa1cd92ed9b), an account without code, can replace the signer with setSigner; both sales are off.

## Reviewer notes

### Mechanism

mint (K9.sol 80-111): with the main sale on it needs only payment; with the presale on and isVerified true it calls verifySignature (line 99). verifySignature (Signed.sol 38-41) hashes this address, the caller, the quantity and a stored string, recovers the signer with OpenZeppelin ECDSA (line 31) and requires it to equal the stored _signer (line 35, storage slot 8). setSigner (lines 21-23, onlyOwner) replaces it. setActive (K9.sol 156-168, onlyDelegates) switches the presale, the main sale and isVerified. At block 26,438,999 both sales are off, isVerified is true, supply is 1,111 of 4,444, the signer 0x1304...6b57 has no code and nonce 0, and the owner 0x1a18...ed9b has no code, nonce 44, and is a delegate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature has none (Signed.sol lines 38-41).
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA 4.4.1, which calls the precompile with all gas; the scanner found no gas constant.
- Ruled out: a failure with nobody migrating: the dossier lists no replays, and the signed path is dormant at the block.
- Ruled out: a signature others rely on later: the signature is checked in the same call that mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
