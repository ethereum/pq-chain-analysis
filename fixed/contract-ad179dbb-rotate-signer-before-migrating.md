---
id: contract-ad179dbb-rotate-signer-before-migrating
format: 2
title: Claim vault stops paying if the owner account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the owner account takes real code; then claims stop until the key is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  code: bytecode
  code_url: https://etherscan.io/address/0xad179dbba1fac6c839c6827d072672250bcbc991#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5b8fd1a6216463be2bce90b68ecf38377faadcbe'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Replace the owner key with transferOwnership, or move the balance out with withdraw, before that account
  takes real code.
evidence_level: bytecode
checks:
- id: ownerkey
  call: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  fn: owner()(address)
  is: '0x5b8fd1a6216463be2bce90b68ecf38377faadcbe'
  says: the stored key the claim signature must recover to
  for:
  - justification
  - what
- id: ownercode
  code: '0x5b8fd1a6216463be2bce90b68ecf38377faadcbe'
  is: empty
  says: the key holder's account has no code today
  for:
  - justification
  - what
- id: tokenkey
  call: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  fn: token()(address)
  is: '0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1'
  says: the token the vault pays claims from
  for:
  - notes
- id: symbol
  call: '0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1'
  fn: symbol()(string)
  is: QBX
  says: the token's symbol
  for:
  - evidence-1
  - what
- id: held
  call: '0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xad179dbba1fac6c839c6827d072672250bcbc991'
  is: '320011982606303892697800'
  says: the vault holds 320,011.98 QBX, a token the study does not price
  for:
  - notes
- id: claimtx
  tx: '0xe2e3fa433acc8237033c4c20c252891fd2c925070b33e1246dcc396b58c874e2'
  to: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  ok: true
  says: 'a real claim: the vault paid the caller from its own balance'
  for:
  - evidence-1
  - what
- id: paidbefore
  call: '0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x893b88f0eedeeba2c2b21a84b2b7cb5cf09fdfdc'
  at: 26333461
  is: '65167104885961603846158'
  says: the sampled caller's token balance just before the claim
  for:
  - evidence-1
- id: paidafter
  call: '0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x893b88f0eedeeba2c2b21a84b2b7cb5cf09fdfdc'
  at: 26333462
  is: '65422023242125986970158'
  says: after the claim the caller holds exactly 254.918356164383124 QBX more
  for:
  - evidence-1
- id: sigamt
  call: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  data: '0x533f294200000000000000000000000000000000000000000000000dd1b3ee50f090aa210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ae9bb3800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041093a2b2e449c471a8afac9ddd37f5e377c771c566683bff7cba1eed819dd678603f1b6395ceb65ce539966eb7dfabcc9c2e83b0e2aef960efe4f5f39d121ae651b'
  from: '0x893b88f0eedeeba2c2b21a84b2b7cb5cf09fdfdc'
  at: 26333461
  reverts_with: Invalid signature
  says: 'changing the amount breaks the signature: the signed message covers the amount'
  for:
  - what
- id: sigreplay
  call: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  data: '0x533f294200000000000000000000000000000000000000000000000dd1b3ee50f090aa200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ae9bb3800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041093a2b2e449c471a8afac9ddd37f5e377c771c566683bff7cba1eed819dd678603f1b6395ceb65ce539966eb7dfabcc9c2e83b0e2aef960efe4f5f39d121ae651b'
  from: '0x00000000000000000000000000000000dead21b4'
  at: 26333461
  reverts_with: Invalid signature
  says: 'the same signature from another account is refused: the message binds the caller'
  for:
  - what
- id: otherkey
  call: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  data: '0x533f29420000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006c7aff00000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000410f539859a7453ca232a26aeb000564f692e2fd94a21bcdaed5da2247e505288a30e8899ee8335a4d04896ceb79c7b572b8ab932bf35ef056721d8c12c6af58591b'
  from: '0xbe56294278a9a794d3d9fc8e33dfbcea1b7f68b4'
  reverts_with: Invalid signature
  says: 'a valid signature from another key over the same message form is refused: only the stored owner''s counts'
  for:
  - what
- id: sigexpired
  call: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  data: '0x533f294200000000000000000000000000000000000000000000000dd1b3ee50f090aa200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ae9bb3800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041093a2b2e449c471a8afac9ddd37f5e377c771c566683bff7cba1eed819dd678603f1b6395ceb65ce539966eb7dfabcc9c2e83b0e2aef960efe4f5f39d121ae651b'
  from: '0x893b88f0eedeeba2c2b21a84b2b7cb5cf09fdfdc'
  reverts_with: Signature expired
  says: the sampled claim's deadline has passed at the pinned block; claims need fresh signatures
  for:
  - what
- id: stalenonce
  call: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  data: '0x533f2942000000000000000000000000000000000000000000001f9f6de61feac40e30800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ae9fd680000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004144ea6aa0d02083d6ca58989c06b73717510e0f10ea1912362c19cc6e7e19efcf7d1cb7d79766393424a711f9f6257ace209e2e3a919e6120525a7e6ec28b804c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8bf57ca9aafecca99591f36f667d94d027be96f4'
  at: 26334870
  reverts_with: Invalid nonce
  says: the window's two failed calls reused a spent per-user counter; the signature path is fine
  for:
  - what
- id: withdrawowner
  call: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  fn: withdraw()()
  from: '0x5b8fd1a6216463be2bce90b68ecf38377faadcbe'
  is: ''
  says: the owner can move the whole token balance out without any signature
  for:
  - action
  - whose
- id: withdrawother
  call: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  fn: withdraw()()
  from: '0x00000000000000000000000000000000dead21b4'
  reverts_with: '0x118cdaa7'
  says: 'no other account can move the balance out: the gate is the owner check'
  for:
  - whose
- id: rotate
  call: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0x5b8fd1a6216463be2bce90b68ecf38377faadcbe'
  is: ''
  says: the owner can hand the key to a fresh account before migrating
  for:
  - action
  - what
- id: recover
  bytecode: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  has: '0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0'
  says: the code recovers each claim signature with the standard ECDSA s-value check
  for:
  - evidence-2
  - justification
  - what
- id: ownercmp
  bytecode: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  has: '0x6104806106b3565b73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614'
  says: the claim path compares the recovered address with the value the owner getter reads from storage
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  has: '0x1626ba7e'
  absent: true
  says: 'no ERC-1271 selector in the code: a signer with code is never asked through its code'
  for:
  - notes
- id: codebytes
  code: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  is: contract
  bytes: 7079
  says: the vault's own 7,079-byte code, not a proxy stub
  for:
  - upgradeable
- id: no1967
  storage: '0xad179dbba1fac6c839c6827d072672250bcbc991'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the code runs here'
  for:
  - upgradeable
- id: vaultbefore
  call: '0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xad179dbba1fac6c839c6827d072672250bcbc991'
  at: 26333461
  is: '320266900962468275821800'
  says: the vault's token balance just before the claim
  for:
  - evidence-1
- id: vaultafter
  call: '0x72fdc31f4a9a1edf6b6132d3c1754f1cdcf5d9b1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xad179dbba1fac6c839c6827d072672250bcbc991'
  at: 26333462
  is: '320011982606303892697800'
  says: after the claim the vault is down by exactly what the caller gained
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ad179dbb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QBX claims vault (unverified 7,079-byte code, judged from disassembly plus executed probes):
    a claim pays QBX only against an ECDSA signature over a reconstructed EIP-712 message (caller, amount, counter,
    deadline) that must recover to the stored owner in slot 2, then transfers; no ERC-1271 path and no second claim
    path. PQ-17 migration notice, INFORMATIONAL (the row was LOW): nothing breaks until the owner''s account takes
    real code; the key is replaced with transferOwnership (owner-gated) or the balance is pulled with withdraw first;
    a delegation still verifies. The vault holds about 320,012 unpriced QBX; no team or project is named on chain,
    so the card names no team and outreach needs a label. The two reverted calls in the window were stale per-user
    counters (Invalid nonce), not signature failures, and the last owner signature had expired by the block - the
    path is open and the card says so. Refuter agreed with no objections (14 re-run checks including a dynamic binding
    probe); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the claim path requires block.timestamp <= deadline, a fresh per-caller counter, and an ECDSA signature over the EIP-712 message (domain name SignatureBasedTransfer, version 1, chainId 1, this address) that must recover to the stored owner, with no ERC-1271 selector in the 7,079-byte code and no proxy slot (both re-read); a real claim paid its caller exactly 254.918356164383124 QBX with matching balance deltas on both sides (18 decimals re-read), the executed probes prove the signature binds caller and amount and that only the stored owner's key counts, the window's two reverted calls were stale nonces rather than signature failures, and the owner (codeless, nonce present) can rotate via transferOwnership or move the whole balance out with withdraw - both executed as calls from the owner and refused from another account with the Ownable error. PQ-17 and INFORMATIONAL fit: nothing breaks until the owner's account takes real code, an EIP-7702 delegation keeps signing, and the owner can act first. The card keeps code=bytecode honestly (unverified) and stays a candidate consistent with its executed evidence. whose left empty is defensible: nothing on chain establishes whose the vault's unclaimed QBX are. No other card covers this address."
  claims: "4de3411cd478d879105d06784c569bab965321a7127062a636ae607f550bfcae"
related: []
---

## What happens

Users draw the vault's QBX with an ECDSA signature that must recover to the owner address it stores. The owner signs each claim: caller, amount, counter, deadline. If the owner's account takes real code, claims stop; an EIP-7702 delegation keeps signing, and the owner can rotate the key first.

## Evidence

- A [real claim](https://etherscan.io/tx/0xe2e3fa433acc8237033c4c20c252891fd2c925070b33e1246dcc396b58c874e2) paid the caller 254.918356164383124 QBX; the vault's balance fell by the same amount.
- The [vault's code](https://etherscan.io/address/0xad179dbba1fac6c839c6827d072672250bcbc991#code) recovers the signature and compares it with the owner it stores.

## Reviewer notes

### Mechanism

The claim function (selector 0x533f2942) takes (uint256 amount, uint256 nonce, uint256 deadline, bytes signature). It first requires block.timestamp <= deadline (revert Signature expired), then that the caller's counter in the slot-4 mapping, the one nonces(address) reads, equals nonce (revert Invalid nonce), then recovers the signature with the standard ECDSA library, giving the precompile all remaining gas, and requires the recovered address to equal the owner read from slot 2 (revert Invalid signature). The signed message is EIP-712 over the domain (name SignatureBasedTransfer, version 1, chainId 1, this address): keccak256(abi.encode(0xef103b29..., caller, amount, nonce, deadline)). Recomputing this digest for the sampled claim, its signature recovers to the owner; a signature over the same form from a fresh key is refused. The counter is then incremented and the token (slot 3) is sent to the caller. transferOwnership (onlyOwner) replaces the key, renounceOwnership clears it, withdraw (onlyOwner) sends the whole token balance out, setTokenAddress (onlyOwner) re-points the token. The code reverts any call that carries value, so it holds no ETH. Under the change, a signature from an account with real code stops recovering, so every claim reverts at the signature check until the key is replaced; an EIP-7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path and no second recovery: the code makes one precompile call and carries no 0x1626ba7e handling, so a signer with real code is never asked through its code.
- Ruled out: The signature is checked in the same call that pays, so no party holds it first and nothing is re-checked later; this is not a re-checked signature finding.
- Ruled out: The recovery call forwards all remaining gas, so no fixed gas amount fails under the change, and no real transaction of this address failed for gas.
- Ruled out: The path is not closed: the owner can still sign, the last claim was on 3 November 2026, and its signature merely expired by the pinned block.
- Ruled out: The key is set and is the one the code checks: owner() returns the address whose slot-2 read the compare uses, and it has no code today.
- Ruled out: Users have no direct claim path; the only unsigned path is the owner's withdraw, which takes the whole balance for the owner.
- Ruled out: The two reverted calls in the window reused a spent per-user counter (each reverts with Invalid nonce when replayed), not a broken signature path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
