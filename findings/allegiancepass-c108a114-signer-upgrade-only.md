---
id: allegiancepass-c108a114-signer-upgrade-only
format: 2
title: Pass mint signer can only change by upgrade before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free pass and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc108a114c966f137ede828dff0960d8b321f6ddb'
  name: AllegiancePass
  code: verified
  code_url: https://etherscan.io/address/0x69665ef291de5d65d08111cabbadde4680c13a19#code
  proxy_of: '0x69665ef291de5d65d08111cabbadde4680c13a19'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcc00d191f77f5d9685b651cd88b54ca9623ae974'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade in a new signer key before the mint signer's account takes real code, if the allowlist or partner
  mint is reopened.
evidence_level: source
checks:
- id: impl
  storage: '0xc108a114c966f137ede828dff0960d8b321f6ddb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000069665ef291de5d65d08111cabbadde4680c13a19'
  says: the proxy runs the AllegiancePass implementation 0x69665ef2
  for:
  - notes
- id: ecdsa
  source: '0x69665ef291de5d65d08111cabbadde4680c13a19'
  file: contracts/lib/FragmentSignedRedeemerUpgradeable.sol
  lines:
  - 29
  - 30
  has: return signer == recovered;
  says: validateSignature recovers the signature with ECDSA and accepts it only if it equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ozrecover
  source: '0x69665ef291de5d65d08111cabbadde4680c13a19'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 call
  for:
  - evidence-1
  - what
- id: allowlist
  source: '0x69665ef291de5d65d08111cabbadde4680c13a19'
  file: contracts/AllegiancePass.sol
  lines:
  - 84
  - 92
  has: if (!validateSignature(signature, msg.sender, "")) revert InvalidSignature();
  says: allowlistMint mints one pass to the caller only with the signer's signature over the caller
  for:
  - what
  - whose
- id: partner
  source: '0x69665ef291de5d65d08111cabbadde4680c13a19'
  file: contracts/AllegiancePass.sol
  lines:
  - 95
  - 105
  has: if (!validateSignature(signature, msg.sender, "")) revert InvalidSignature();
  says: partnerMint mints one pass to the caller only with the signer's signature over the caller
  for:
  - what
- id: no-setter
  selector: '0x69665ef291de5d65d08111cabbadde4680c13a19'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner function
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xc108a114c966f137ede828dff0960d8b321f6ddb'
  fn: signer()(address)
  is: '0x124485fDdC8e4a3C767908AAF0a4FC0675d42241'
  says: the stored mint signer
  for:
  - notes
- id: allow-off
  call: '0xc108a114c966f137ede828dff0960d8b321f6ddb'
  fn: isAllowlistActive()(bool)
  is: false
  says: the allowlist phase is off
  for:
  - justification
  - what
- id: partner-off
  call: '0xc108a114c966f137ede828dff0960d8b321f6ddb'
  fn: isKeycardMintActive()(bool)
  is: false
  says: the keycard and partner phase is off
  for:
  - justification
  - what
- id: cap-src
  source: '0x69665ef291de5d65d08111cabbadde4680c13a19'
  file: contracts/AllegiancePass.sol
  line: 267
  has: if ((totalMinted[typeId] + quantity) > MAX_SUPPLY_PER_TYPE) revert InvalidQuantity();
  says: no mint can go past the cap per pass type
  for:
  - evidence-2
  - what
- id: cap-const
  source: '0x69665ef291de5d65d08111cabbadde4680c13a19'
  file: contracts/AllegiancePass.sol
  line: 20
  has: uint256 public constant MAX_SUPPLY_PER_TYPE = 2500;
  says: the cap is a constant of 2,500
  for:
  - evidence-2
  - what
- id: cap-lab
  call: '0xc108a114c966f137ede828dff0960d8b321f6ddb'
  fn: totalMinted(uint8)(uint256)
  args:
  - 0
  is: 2500
  says: 2,500 LAB passes are minted
  for:
  - evidence-2
  - justification
  - what
- id: cap-path
  call: '0xc108a114c966f137ede828dff0960d8b321f6ddb'
  fn: totalMinted(uint8)(uint256)
  args:
  - 1
  is: 2500
  says: 2,500 PATH passes are minted
  for:
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x69665ef291de5d65d08111cabbadde4680c13a19'
  file: contracts/lib/FragmentERC721EnumerableUpgradeable.sol
  line: 90
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOperator {}
  says: an operator can upgrade the proxy
  for:
  - action
  - justification
  - what
- id: op0
  call: '0xc108a114c966f137ede828dff0960d8b321f6ddb'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x523a704056dcd17bcf83bed8b68c59416dac1119be77755efe3bde0a64e46e0c'
  - 0
  is: '0x3f7906D1Bba4911dfFC3FA1f97F7feF4A5a3034C'
  says: the first holder of the operator role
  for:
  - action
- id: op0-nonce
  nonce: '0x3f7906d1bba4911dffc3fa1f97f7fef4a5a3034c'
  min: 5414
  says: that operator is an account that has sent 5,414 transactions
  for:
  - action
- id: "who-sends"
  source: "0x69665ef291de5d65d08111cabbadde4680c13a19"
  file: "contracts/AllegiancePass.sol"
  line: 88
  has: "if (!validateSignature(signature, msg.sender, \"\")) revert InvalidSignature();"
  says: "allowlistMint acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c108a114, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AllegiancePass proxy (initialized, the address users call; implementation locked): allowlist and
    partner mints accept only an ECDSA signature from the stored signer 0x124485fd (no code), with no ERC-1271 path.
    INFORMATIONAL PQ-17, filed under the issue signer-upgrade-only because _setSigner is internal, never called,
    and the initializer cannot run again, so only an operator UUPS upgrade replaces the signer. Path dormant at
    the block: both phases off and both pass types at the constant 2,500 cap; the live operator EOA 0x3f7906d1 can
    reopen it by upgrade. Holds $0. Refuter agreed; no corrections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSignature (FragmentSignedRedeemerUpgradeable.sol:26-31) is plain ecrecover vs stored signer, _setSigner never called; phases off and both types at constant 2,500 cap: dormant as stated"
  claims: "d05dd4414686ce5f0b51667f858fa7ee2292f6a6e601b2ecfc10e94b75d1c2db"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Free-pass mints only, both phases off and capped at 2,500 per type (constant); signer has no setter (selector absent), replaced only by an operator upgrade; no funds behind it; 17 checks ok."
  claims: "86157497d01141ade10b06a3d5bf02d6d0f700224066c9d8495ba4c9c1bbbc0a"
related: []
---

## What happens

This contract mints a free pass to a caller in its allowlist or partner phase on the stored signer's ECDSA signature. If the signer's account takes real code, those mints fail until an operator upgrade, and claimants can't make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [validateSignature](https://etherscan.io/address/0x69665ef291de5d65d08111cabbadde4680c13a19#code) recovers the signature with ECDSA and compares it with the stored signer, with no other way for a signer with code.
- [_performMint](https://etherscan.io/address/0x69665ef291de5d65d08111cabbadde4680c13a19#code) refuses a mint past 2,500 per pass type; both types have minted 2,500.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot holds 0x69665ef2 (AllegiancePass). allowlistMint (AllegiancePass.sol 84-93) and partnerMint (95-106) call validateSignature(signature, msg.sender, "") (FragmentSignedRedeemerUpgradeable.sol 26-31), which recovers with OpenZeppelin ECDSA (a plain ecrecover, ECDSAUpgradeable.sol 152) and requires the result to equal the stored signer, then mint one pass through _performMint. Guards at block 26,438,999: isAllowlistActive false and isKeycardMintActive false (setters setAllowlistActive and setKeycardMintActive, lines 221-229, onlyOperator); totalMinted is 2,500 for both LAB and PATH, and _performMint (line 267) reverts past MAX_SUPPLY_PER_TYPE = 2,500 (line 20), a constant; totalMinted only grows (line 269), burns do not lower it. So the signed path, and operatorMint and publicMint as well, can mint nothing today. The signer is set only in __FragmentSignedRedeemer_init; _setSigner (line 33) is internal and no function calls it, and no setSigner selector is in the code. _authorizeUpgrade (FragmentERC721EnumerableUpgradeable.sol 90) is onlyOperator: an operator can upgrade to code that raises the cap or replaces the signer. OPERATOR_ROLE has two members; the first, 0x3f7906d1, is an EOA with nonce 5,414, so the upgrade path is live and the path is dormant, not closed for good. Amended text: claimants need the key's signature and lose the free pass when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateSignature only compares the ECDSA recovery with the stored signer (lines 26-31).
- Ruled out: a setter for the signer: _setSigner is internal and never called; selector setSigner(address) is absent from the implementation's code. The row's old root issue (rotate) is therefore replaced by upgrade-only.
- Ruled out: an unused implementation: this proxy's EIP-1967 slot points to 0x69665ef2 and its own state is initialised (signer, operators, 2,500 minted per type).
- Ruled out: a direct path doing the same act: publicMint (no signature, 0.05 ETH) and operatorMint (operators only) mint passes too, but the same 2,500 cap blocks them today.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (OpenZeppelin ecrecover forwards all gas), and the signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
