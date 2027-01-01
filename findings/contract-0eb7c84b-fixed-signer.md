---
id: contract-0eb7c84b-fixed-signer
format: 2
title: Platform's fixed presale signer stops counting here if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the platform key takes real code, buyers with its passes lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eb7c84b565196cedfe8c20a7e9510916d58ca6e'
  name: "N2MERC721A"
  code: verified
  code_url: https://etherscan.io/address/0x0eb7c84b565196cedfe8c20a7e9510916d58ca6e#code
  copies: 9022
  family: '83c3b9236b0cc3253d4035eb6c3258bc'
  admin: '0xb918f149e75250ea48838ffe6d3b20402fc4750a'
value:
  usd: 60
  whose: operator
  basis: held
activity:
  txs_90d: 49
impact: liveness
unfixed: third-party
action: Keep the platform signer free of real code while its passes are in use, or have the collection owner sign
  presale passes instead.
evidence_level: source
checks:
- id: clone
  bytecode: '0x0eb7c84b565196cedfe8c20a7e9510916d58ca6e'
  has: 0000000000a248a99f797ec03160a76b18415074
  says: the minimal proxy's embedded target is the N2MERC721A implementation
  for:
  - notes
- id: clonecode
  code: '0x0eb7c84b565196cedfe8c20a7e9510916d58ca6e'
  is: contract
  bytes: 44
  says: a 44-byte minimal-proxy clone, not an EIP-7702 delegation
  for:
  - notes
- id: title
  source: '0x0000000000a248a99f797ec03160a76b18415074'
  file: contracts/Storage.sol
  line: 45
  has: /// @title NFTs2Me.com Smart Contracts
  says: the code, and the constants in it, are the NFTs2Me platform's
  for:
  - what
- id: signer-decl
  source: '0x0000000000a248a99f797ec03160a76b18415074'
  file: contracts/Storage.sol
  line: 99
  has: address internal constant N2M_SIGNER = 0x00000000156D54b85de04c897356026a5ff2cBc9;
  says: the platform signer is a constant in the shared code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wl-recover
  source: '0x0000000000a248a99f797ec03160a76b18415074'
  file: contracts/N2MERC721A/ConsecutiveMinting.sol
  lines:
  - 292
  - 297
  has: address signer = ECDSA.recoverCalldata(
  says: mintWhitelist recovers the pass signer by ECDSA
  for:
  - evidence-1
  - what
- id: wl
  source: '0x0000000000a248a99f797ec03160a76b18415074'
  file: contracts/N2MERC721A/ConsecutiveMinting.sol
  line: 299
  has: if (signer != N2M_SIGNER && signer != owner()) _revert(SignatureMismatch.selector);
  says: a pass counts only if signed by the platform key or the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-precompile
  source: '0x0000000000a248a99f797ec03160a76b18415074'
  file: solady/utils/ECDSA.sol
  line: 104
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: recovery calls only the ecrecover precompile, with all gas, and no ERC-1271
  for:
  - evidence-1
  - what
- id: phase-gate
  source: '0x0000000000a248a99f797ec03160a76b18415074'
  file: contracts/N2MERC721A/ConsecutiveMinting.sol
  line: 290
  has: if (_currentPhase == SalePhase.CLOSED) revert PresaleNotOpen();
  says: presale minting is refused only while the phase is CLOSED
  for:
  - what
- id: phase-enum
  source: '0x0000000000a248a99f797ec03160a76b18415074'
  file: contracts/interfaces/IN2MCommonStorage.sol
  lines:
  - 58
  - 60
  has: PUBLIC,
  says: phase 0 is PUBLIC and phase 1 is CLOSED
  for:
  - what
- id: phase
  call: '0x0eb7c84b565196cedfe8c20a7e9510916d58ca6e'
  fn: currentPhase()(uint8)
  is: '0'
  says: the sale is in its PUBLIC phase at the block
  for:
  - what
- id: signer-code
  code: '0x00000000156d54b85de04c897356026a5ff2cbc9'
  is: empty
  says: the platform key has no code today, so it still signs
  for:
  - what
- id: owner
  call: '0x0eb7c84b565196cedfe8c20a7e9510916d58ca6e'
  fn: owner()(address)
  is: '0xb918f149e75250ea48838ffe6d3b20402fc4750a'
  says: the collection has a set owner
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xb918f149e75250ea48838ffe6d3b20402fc4750a'
  is: empty
  says: the owner is a plain account that can sign passes
  for:
  - justification
  - what
- id: owner-replace
  source: '0x0000000000a248a99f797ec03160a76b18415074'
  file: contracts/Common.sol
  line: 97
  has: function transferOwnership(address to) external payable override onlyOwner {
  says: the owner key can be handed over
  for:
  - justification
- id: fee-tx
  tx: '0x62b5dcf7769f86eb780769854f2566ab1a3db62b14c660c1187ca2210bf5047e'
  to: '0x0eb7c84b565196cedfe8c20a7e9510916d58ca6e'
  ok: true
  says: the owner's removeProtocolFee call to this collection succeeded
  for:
  - evidence-2
  - what
- id: fee-set
  source: '0x0000000000a248a99f797ec03160a76b18415074'
  file: contracts/Common.sol
  lines:
  - 312
  - 313
  has: _feesRemoved = true;
  says: removeProtocolFee needs the platform key and sets the waiver flag
  for:
  - evidence-2
  - what
- id: fee-slot
  storage: '0x0eb7c84b565196cedfe8c20a7e9510916d58ca6e'
  slot: '0x0'
  is: '0x00000000000000000000000000000001000000000000002be001ffffffff02ee'
  says: byte 16 of slot 0, the waiver flag, is set
  for:
  - evidence-2
  - what
- id: fee-zero
  call: '0x0eb7c84b565196cedfe8c20a7e9510916d58ca6e'
  fn: protocolFee()(uint256)
  is: '0'
  says: this collection pays no protocol fee
  for:
  - evidence-2
  - what
- id: fee-imm
  call: '0x0000000000a248a99f797ec03160a76b18415074'
  fn: protocolFee()(uint256)
  is: '500000000000000'
  says: without the waiver the shared code charges 0.0005 ETH, so the zero here is the waiver
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x0000000000a248a99f797ec03160a76b18415074'
  file: contracts/Common.sol
  line: 406
  has: function withdraw() external payable override nonReentrant onlyOwner {
  says: the ETH the collection holds is mint revenue that its owner withdraws
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0eb7c84b565196cedfe8c20a7e9510916d58ca6e'
  is: '33411000000000000'
  says: the collection holds 0.033411 ETH
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: "who-sends"
  source: "0x0000000000a248a99f797ec03160a76b18415074"
  file: "contracts/N2MERC721A/ConsecutiveMinting.sol"
  line: 258
  has: "function mintWhitelist("
  says: "mintWhitelist has no gate on its sender: a buyer brings the pass"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0eb7c84b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An NFTs2Me-built collection whose presale passes count when signed by a platform key fixed in its
    code or by its owner; if the platform key''s account takes real code its passes stop for good, while owner-signed
    passes keep working: INFORMATIONAL under PQ-17, kept as fixed-signer. The fee waiver the old note named is already
    used, so the card rests on mintWhitelist. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist accepts only constant N2M_SIGNER or owner() via ecrecover-only Solady recovery (ConsecutiveMinting.sol:290-299, Storage.sol:99); phase 0 PUBLIC; fee waiver spent"
  claims: "a3c8d332caa7c4db8013a86a590f90ad3a19fb5f0892ffa7bdd0ecfc1dcca7dc"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fixed platform signer's ECDSA-only recovery, the PUBLIC phase at the block, the spent fee waiver (tx and slot) and the owner's alternative signing path are all checked"
  claims: "fbc38f63899fd7cf8f6b6fac097dd03106692a43bd672cf17f154e9de6236dab"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Presale passes are a refused act; the platform signer is a constant, the owner's own passes and public mint still work; revenue leaves by owner withdraw; 22 checks pass, the EIP ref is not re-run."
  claims: "737ee53ac8d9c596ae86c772924e96db4ee9c947322b303e65e61bf7c832007c"
related: []
---

## What happens

This NFT collection accepts presale passes signed with ECDSA by a platform key fixed in its code, or by its owner; the sale is open. If the platform key's account takes real code, its passes stop for good and buyers can't make it vouch; the owner's passes still work.

## Evidence

- [mintWhitelist](https://sourcify.dev/server/repo-ui/1/0x0000000000a248a99f797ec03160a76b18415074) recovers the pass signer by ECDSA and accepts only the fixed platform key or the owner.
- The [fee waiver](https://etherscan.io/tx/0x62b5dcf7769f86eb780769854f2566ab1a3db62b14c660c1187ca2210bf5047e), the key's only other use here, already went through: the collection pays no protocol fee.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal proxy whose embedded target is the NFTs2Me N2MERC721A implementation 0x0000000000a248a99f797ec03160a76b18415074; the target is fixed in the clone's code. mintWhitelist (ConsecutiveMinting.sol 258-310) reverts when the phase is CLOSED (line 290), recovers the pass signer with Solady ECDSA.recoverCalldata (lines 292-297; ECDSA.sol line 104 calls only precompile 1 with all gas) and reverts unless the signer is the constant N2M_SIGNER (Storage.sol line 99) or owner() (line 299). owner() is the holder of the factory's collection token (Common.sol 93-95), replaceable by transferOwnership (line 97). At the block the phase is PUBLIC (enum value 0), so the presale path is open. removeProtocolFee (Common.sol 296-324) is the key's other use: it sets _feesRemoved (line 313) and nothing clears it. The owner called it successfully in tx 0x62b5...047e; slot 0 byte 16 (_feesRemoved) is 1 and protocolFee() returns 0 here, while the implementation's own returns the 0.0005 ETH immutable fee, so the waiver is spent and a migration of the key costs this collection nothing there. The platform key has no code and nonce 0. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 9,022 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the platform key: recoverCalldata only calls the ecrecover precompile (ECDSA.sol lines 80-111).
- Ruled out: a break with nobody migrating: the recovery forwards all gas (ECDSA.sol line 104).
- Ruled out: the fee waiver as the affected path: it already went through at this address (tx 0x62b5...047e, slot 0, protocolFee() is 0) and nothing resets _feesRemoved.
- Ruled out: the owner's own key: a separate notice (the owner must transfer ownership before taking real code), not this card; the owner is a plain account with nonce 123 at the block.
- Ruled out: other mint paths: public mint, the Merkle allowlist and the owner's airdrop use no signature and are unaffected.
- Ruled out: the code's 9,022 other clones: each has its own state; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
