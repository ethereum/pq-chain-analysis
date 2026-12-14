---
id: polygonpool-r8-cfd4b4bc-rotate-signer-before-migrating
format: 2
title: Ankr POL pool notary must rotate its key before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the notary account takes real code; the owner replaces the key, and a delegation
  still works.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  name: PolygonPool_R8
  project: ankr
  code: verified
  code_url: https://etherscan.io/address/0x82af704a46d358b979f64b2e43823097312adf3d#code
  proxy_of: '0x82af704a46d358b979f64b2e43823097312adf3d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x105dde3c9d87bd4c600c20afa0e39ea77aab0548'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the notary account free of contract code, or rotate the key with setNotary before that account takes
  real code.
evidence_level: source
checks:
- id: sigcheck
  source: '0x82af704a46d358b979f64b2e43823097312adf3d'
  file: contracts/upgrades/PolygonPool_R8.sol
  line: 488
  has: return ECDSAUpgradeable.recover(payloadHash, signature) == _notary;
  says: the unstake fee signature is recovered with ECDSA and compared with the stored notary key
  for:
  - evidence-1
  - justification
  - what
- id: feebranch
  source: '0x82af704a46d358b979f64b2e43823097312adf3d'
  file: contracts/upgrades/PolygonPool_R8.sol
  lines:
  - 333
  - 339
  has: 'PolygonPool: invalid unstake fee signature'
  says: a token-fee unstake reverts unless that check passes, then takes the fee from the staker's Ankr token balance
  for:
  - what
  - whose
- id: collectcall
  source: '0x82af704a46d358b979f64b2e43823097312adf3d'
  file: contracts/upgrades/PolygonPool_R8.sol
  lines:
  - 269
  - 270
  has: _collectFee(msg.sender, fee, useBeforeBlock, signature);
  says: each unstake entry passes the caller's fee, use-before block and signature to the fee collector
  for:
  - what
- id: zerofee
  source: '0x82af704a46d358b979f64b2e43823097312adf3d'
  file: contracts/upgrades/PolygonPool_R8.sol
  lines:
  - 328
  - 332
  has: if (fee == 0 && useBeforeBlock == 0)
  says: the fee collector's zero-fee branch reads no signature
  for:
  - what
- id: ankrname
  source: '0x82af704a46d358b979f64b2e43823097312adf3d'
  file: contracts/upgrades/PolygonPool_R8.sol
  line: 484
  has: function _checkUnstakeAnkrFeeSignature(
  says: the pool's own fee check is named for Ankr's token
  for:
  - project
- id: setnotary
  source: '0x82af704a46d358b979f64b2e43823097312adf3d'
  file: contracts/upgrades/PolygonPool_R8.sol
  lines:
  - 451
  - 452
  has: function setNotary(address notary) public onlyOwner
  says: the owner alone replaces the key, with one call
  for:
  - action
  - justification
  - what
- id: recoverzero
  source: '0x82af704a46d358b979f64b2e43823097312adf3d'
  file: cryptography/ECDSAUpgradeable.sol
  lines:
  - 170
  - 173
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0))
  says: the library treats a zero answer from the precompile as an invalid signature
  for:
  - what
- id: recoverrevert
  source: '0x82af704a46d358b979f64b2e43823097312adf3d'
  file: cryptography/ECDSAUpgradeable.sol
  lines:
  - 100
  - 102
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error);
  says: the library's recover throws that error, which reverts the call
  for:
  - what
- id: notaryslot
  storage: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  slot: '0xcc'
  is: '0x000000000000000000000000cc96eec323be48530802feb8d48b7838eccd123b'
  says: the stored notary key the signature is compared with
  for:
  - what
- id: opsame
  storage: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  slot: '0xcb'
  is: '0x000000000000000000000000cc96eec323be48530802feb8d48b7838eccd123b'
  says: the pool's operator account is the same address as the notary key
  for:
  - notes
- id: stakers
  storage: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  slot: '0xca'
  is: 507
  says: the pool has recorded 507 staker entries
  for:
  - notes
- id: stakergap
  storage: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  slot: '0xd0'
  is: 505
  says: the operator's claim sweep has consumed 505 of them, leaving two deposits pending
  for:
  - notes
- id: proxytarget
  storage: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x82af704a46d358b979f64b2e43823097312adf3d'
  says: the documented pool's implementation slot names 0x82af704a46d358b979f64b2e43823097312adf3d at the block
  for:
  - evidence-2
  - project
- id: notarycode
  code: '0xcc96eec323be48530802feb8d48b7838eccd123b'
  is: empty
  says: the notary account holds no code at the block
  for:
  - action
  - justification
  - what
- id: implcode
  code: '0x82af704a46d358b979f64b2e43823097312adf3d'
  is: contract
  bytes: 15167
  says: the implementation behind the documented pool is a 15,167-byte contract, this code's size
  for:
  - evidence-2
  - project
- id: implslice
  bytecode: '0x82af704a46d358b979f64b2e43823097312adf3d'
  has: '0x806331884332146103415780633f12b57e1461035757600080fd5b80628179701461024a57806306394c9b1461027657806306e508d21461029857806319c650'
  says: 'its code carries the family card''s distinctive runtime bytes: the same code'
  for:
  - evidence-2
  - project
- id: owner
  call: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  fn: owner()(address)
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: the pool's owner, which alone can call setNotary
  for:
  - action
  - justification
  - what
- id: safenonce
  call: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  fn: nonce()(uint256)
  is: 79
  says: 'the owner Safe''s execution counter reads 79: it has executed 79 transactions and acts'
  for:
  - action
  - justification
  - what
- id: safethresh
  call: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe with threshold 3
  for:
  - notes
- id: safeversion
  call: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  fn: VERSION()(string)
  is: 1.3.0
  says: 'the owner answers the Safe version call: it is a Safe'
  for:
  - notes
- id: adminowner
  call: '0x105dde3c9d87bd4c600c20afa0e39ea77aab0548'
  fn: owner()(address)
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: the same Safe owns the proxy's admin contract
  for:
  - notes
- id: polbal
  call: '0x455e53cbb86018ac2b8092fdcd39d8444affc3f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  is: 7303468750000000000
  says: the pool holds 7.3 POL at the block
  for:
  - evidence-3
  - whose
- id: pendstakes
  call: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  fn: getPendingStakes()(address[],uint256[])
  is:
  - - '0x4fac1acb3b89406aa07891507ab0111cf2a54e9f'
    - '0x9a980e22322bd938d95993a2f04e5db6e2aae746'
  - - 6198000000000000000
    - 1105468750000000000
  says: the two stakes still pending are 6.198 and 1.105 POL, which sum to the balance
  for:
  - evidence-3
  - whose
- id: execfalse
  call: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  fn: _checkUnstakeAnkrFeeSignature(uint256,uint256,address,bytes)(bool)
  args:
  - '1'
  - '26439000'
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0xff2de98f25fc7443161f38f38b0bebf094baf59092ad3ac1f89b384adc426bb868fa85cd89aee8774ab3e2d0ee4324cc0b0a7fa24487303e946f6a57c3d1b7751c'
  is: false
  says: 'a valid signature by another account fails: the check compares against the stored key'
  for:
  - notes
- id: execmatch
  call: '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89'
  fn: _checkUnstakeAnkrFeeSignature(uint256,uint256,address,bytes)(bool)
  args:
  - '1'
  - '26439000'
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0xff2de98f25fc7443161f38f38b0bebf094baf59092ad3ac1f89b384adc426bb868fa85cd89aee8774ab3e2d0ee4324cc0b0a7fa24487303e946f6a57c3d1b7751c'
  override:
    '0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000cc': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: 'with the stored key replaced by the signer''s address in a simulation, the check passes: the signed path
    is live at the block'
  for:
  - notes
- id: docs
  ref: https://github.com/Ankr-network/ankr-docs/blob/764618a64d51657eaa916a56d4c096488a6fcaf6/pages/staking-extra/staking-smart-contracts.mdx
  says: Ankr's own documentation names the proxy 0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89 its POL pool
  for:
  - evidence-2
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cfd4b4bc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Copy of the PolygonPool family card in use: the live Ankr POL pool proxy (named by the team''s own
    documentation at a pinned commit) whose implementation slot holds byte-identical code. This address''s own state
    is check-backed at the block: the stored notary key (slot 204) is set - an executed probe shows a valid test-key
    signature refused and the same call with the slot overridden to the signer accepted, so the notice targets the
    right key - and the notary holds no code. The owner is a live Safe (threshold 3, execution counter 79) that
    also owns the proxy admin; the pool''s whole 7.30346875 POL balance is its two pending stakes, users'' funds.
    PQ-17, INFORMATIONAL (the row was LOW): the notary key rotates with setNotary before that account takes real
    code; a delegation keeps verifying. project=ankr per the family card''s check chain, for the lead to confirm.
    Refuter agreed with no objections (13 attempts, 25 checks on the family card and this one); reader settled from
    the sheet. Re-settled unchanged after its retraction from findings/: the filing waits for the row this card
    was added from to reach main; it files once this pull request merges.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the live pool's unstake fee path requires the signature to recover to the stored notary key at slot 204 (0xcc96eec3, code-free, the same address as the operator; re-read), with the library reverting on a zero precompile answer (not PQ-14: the precompile call carries all gas per the bytecode checks), the zero-fee unstake branch skipping the signature entirely (ethUnstakeFee() 0), and the executed probes showing a valid test-key signature refused and the same call accepted with the stored key overridden - the notice targets the right key. setNotary is owner-only to the live Safe (threshold 3, execution counter 79) that also owns the proxy's admin. The pool's whole 7.30346875 POL balance is exactly its two pending user stakes (6.198, 1.105), and 505 of 507 staker entries are swept. project=ankr rests on a re-runnable chain (the team's docs at a pinned commit naming this address, its implementation slot, byte-identical code, the Ankr-named fee check). PQ-17 and INFORMATIONAL fit; an EIP-7702 delegation still verifies; the card carries no sentence beyond the dormancy and rotation facts. whose left unset is honest. No other card covers this address."
  claims: "4fab888f5cb97e288debdfad2174cd1fb708837c657ec9d52965af3d1397bdaf"
related: []
---

## What happens

The pool takes an unstake fee in the Ankr token only when a signature recovers to its stored notary key. The key is set and holds no code; if its account takes real code, those unstakes revert until the owner rotates it. An unstake whose fee and use-before block are both zero skips the signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x82af704a46d358b979f64b2e43823097312adf3d#code) requires the unstake fee signature to recover to the stored notary key.
- [Ankr's documentation](https://github.com/Ankr-network/ankr-docs/blob/764618a64d51657eaa916a56d4c096488a6fcaf6/pages/staking-extra/staking-smart-contracts.mdx) names this address its POL pool.
- The pool [holds 7.3 POL](https://etherscan.io/address/0xcfd4b4bc15c8bf0fd820b0d4558c725727b3ce89) — exactly its two pending stakes (6.198 and 1.105 tokens).

## Reviewer notes

### Mechanism

The five unstake entries (lines 269-325) hand (fee, useBeforeBlock, signature) to _collectFee. When fee and useBeforeBlock are both zero, the call pays the ETH fee (ethUnstakeFee() reads 0 at the block) and reads no signature (lines 328-332). Otherwise the fee is taken in the Ankr token from the staker only after _checkUnstakeAnkrFeeSignature (lines 333-339), which hashes (chainid, this address, fee, useBeforeBlock, staker) and requires ECDSAUpgradeable.recover(payloadHash, signature) == _notary (line 488). At block 26,438,999 slot 204 reads 0xcc96eec323be48530802feb8d48b7838eccd123b: the notary key, the same address as the operator (slot 203). That account holds no code. Under EIP-8151 real code at the recovered address makes ecrecover return nothing; the library reverts on a zero answer (ECDSAUpgradeable.sol lines 100-102, 170-173), and the fee unstake reverts until the key is replaced. The voucher carries its own use-before window (line 334). setNotary (lines 451-454, onlyOwner) replaces the key in one call; owner() reads 0xA3464e1b86EE6941A600f9F69C61A47322af918F, a Safe (threshold 3, execution counter 79) that also owns the proxy's admin. An EIP-7702 delegation on the notary still recovers. Run at the block: a valid signature by another account returns false; with the stored key replaced by the signer's address, the same call returns true. The pool has recorded 507 staker entries, 505 already swept; the two pending stakes (6.198, 1.105 POL) are the whole balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 ask for a signer with code: the fee check only calls the ECDSA library (lines 487-488); no contract is asked to validate the signature.
- Ruled out: A key unset, already a contract, or not the one checked: the stored key reads 0xcc96eec323be48530802feb8d48b7838eccd123b, its account holds no code, and replacing that slot with the signer's address flips the simulated check to true.
- Ruled out: A closed path or a pause: unstake carries no pause modifier, a matching signature passes in simulation, and the zero-fee branch is a direct path that reads no signature.
- Ruled out: A rated finding instead of a notice: the voucher is spent in the staker's own transaction, the zero-fee unstake stays open, and nothing is locked by an unprepared migration; the harm is lost fee vouchers until the owner rotates the key.
- Ruled out: The family card covers another address on this same code; this card is about the proxy Ankr's documentation names its POL pool, which holds deposits and a live owner.
- Ruled out: A fixed gas amount beside this notice: the recovery runs with the call's own gas, nothing here rests on one, and no failing transaction is listed for this address in the study's scan.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
