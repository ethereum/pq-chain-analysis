---
id: usermanager-a2f7940b-rotate-signer-before-migrating
format: 2
title: Dormant UserManager signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant and uninitialized; once set up, a signer whose account takes real code is refused until the
  owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  name: UserManager
  code: verified
  code_url: https://etherscan.io/address/0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb#code
  copies: 2
  family: af73a06594895f69461e50387b700b60
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Initialize with an owner and five signers you control, then replace any signer with updateSigners before
  its account takes real code.
evidence_level: source
checks:
- id: code
  code: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  is: contract
  bytes: 19914
  says: the address holds the 19,914-byte verified UserManager code
  for:
  - notes
- id: eip1967
  storage: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is zero: this address is not a proxy'
  for:
  - notes
- id: slot0
  storage: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  slot: 0
  is: 1
  says: ReentrancyGuard's _status is 1 at slot 0, so Initializable's packed word is slot 1
  for:
  - notes
- id: slot1
  storage: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  slot: 1
  is: 0
  says: 'Initializable''s packed _initialized/_initializing word at slot 1 is 0: the initializer has never run'
  for:
  - evidence-2
  - justification
  - what
- id: init-open
  call: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  fn: initialize(address,uint8,address,address,address,address,address,address[])()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 2
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000004'
  - '0x0000000000000000000000000000000000000005'
  - '0x0000000000000000000000000000000000000006'
  - - '0x0000000000000000000000000000000000000011'
    - '0x0000000000000000000000000000000000000012'
    - '0x0000000000000000000000000000000000000013'
    - '0x0000000000000000000000000000000000000014'
    - '0x0000000000000000000000000000000000000015'
  from: '0x0000000000000000000000000000000000000009'
  is: []
  says: 'initialize succeeds from any caller at the block: the initializer is open'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-zero
  call: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() is the zero address at the block
  for:
  - evidence-3
  - what
- id: signers-empty
  storage: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  slot: 154
  is: 0
  says: 'the signers array length at slot 154 is 0: no signers are set'
  for:
  - evidence-3
  - what
- id: setter-after-owner
  call: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  fn: updateSigners(address[])()
  args:
  - - '0x0000000000000000000000000000000000000011'
    - '0x0000000000000000000000000000000000000012'
    - '0x0000000000000000000000000000000000000013'
    - '0x0000000000000000000000000000000000000014'
    - '0x0000000000000000000000000000000000000015'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000034': '0x0000000000000000000000000000000000000000000000000000000000000009'
  is: []
  says: 'updateSigners succeeds when the owner slot (52) is set to the caller: the owner can replace the signer
    array'
  for:
  - action
  - what
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  is: 0
  says: the address holds no ETH at the block
  for:
  - evidence-3
  - what
- id: src-init-mod
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/UserManager.sol
  line: 97
  has: ) external initializer {
  says: initialize is guarded by the initializer modifier
  for:
  - what
- id: src-init-signers
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/UserManager.sol
  line: 110
  has: _validateSigners(_signers);
  says: initialize writes the signer array it is given
  for:
  - action
  - evidence-2
  - what
- id: src-init-owner
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/UserManager.sol
  line: 111
  has: _transferOwnership(_owner);
  says: initialize sets the owner it is given
  for:
  - action
  - evidence-2
  - what
- id: src-validate-count
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/UserManager.sol
  line: 826
  has: require(_signers.length == 5, "Invalid number of signers");
  says: _validateSigners requires exactly five signers
  for:
  - evidence-2
  - what
- id: src-validate
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/UserManager.sol
  line: 842
  has: signers = _signers;
  says: _validateSigners writes the signer array into storage
  for:
  - action
  - evidence-2
  - what
- id: src-setter
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/UserManager.sol
  line: 275
  has: function updateSigners(address[] calldata _signers) external onlyOwner {
  says: updateSigners is restricted to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-setter-body
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/UserManager.sol
  line: 276
  has: _validateSigners(_signers);
  says: updateSigners writes the new signer array through _validateSigners
  for:
  - notes
- id: src-invest
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/UserManager.sol
  lines:
  - 122
  - 163
  has: _verifySignatures(
  says: investInProperty calls the signature check
  for:
  - what
- id: src-verify-fn
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/UserManager.sol
  lines:
  - 699
  - 705
  has: function _verifySignatures(
  says: _verifySignatures is internal to this contract
  for:
  - what
- id: src-verify
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/UserManager.sol
  line: 730
  has: require(_signer == signers[i], "Signer mismatch");
  says: each recovered signer must equal the stored signer at the same index
  for:
  - evidence-1
  - justification
  - what
- id: src-ecrecover
  source: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  file: contracts/libraries/UtilityHelper.sol
  line: 16
  has: return ecrecover(message, v, r, s);
  says: the signature recovery uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-final
  selector: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: erc1271-legacy
  selector: '0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a2f7940b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): UserManager at this address is dormant and
    uninitialized. At block 26,438,999 the Initializable word at slot 1 is 0, owner and signers are unset, and initialize
    succeeds from any caller, setting owner and five signers; updateSigners is onlyOwner; investInProperty checks
    ECDSA recovery against the stored signers with no ERC-1271 path. No proxy runs this code (EIP-1967 slot zero).
    A signer account taking real code stops recovering until replaced, a 7702 delegation keeps working. Sent back
    from removal after the refuter showed initialize is open and the earlier slot read was wrong; fresh author wrote
    the dormant card and a refuter agreed. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: slot 1 Initializable word is 0 and initialize succeeds from any caller, setting owner and five signers; updateSigners owner-only; investInProperty compares ecrecover with signers; no ERC-1271."
  claims: "886c1cd215e8d9f07f49704e739bc40e322e4ae6d795a5ba164607503b19a20a"
related: []
---

## What happens

Dormant, uninitialized: initialize is open and sets owner and five signers. updateSigners is owner-only. investInProperty matches ecrecover recoveries to stored signers, no ERC-1271 path. A signer account with real code is refused until replaced; an EIP-7702 delegation still works. It holds no ETH.

## Evidence

- The [verified source](https://etherscan.io/address/0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb#code) makes updateSigners owner-only and checks ecrecover against the stored signers in _verifySignatures, with no ERC-1271 path.
- The [contract](https://etherscan.io/address/0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb#code) was never initialized: initialize succeeds from any caller and sets the owner and five signers.
- At the block the [contract](https://etherscan.io/address/0xa2f7940b94f58684aa5657b49ce8ab338f5e39fb#code) holds no ETH and has no owner or signers set.

## Reviewer notes

### Mechanism

Storage layout: ReentrancyGuard._status is slot 0 (value 1), Initializable's packed _initialized/_initializing word is slot 1 (value 0), ContextUpgradeable's 50-slot gap is slots 2-51, OwnableUpgradeable._owner is slot 52 (zero), signers length is slot 154 (0). initialize (UserManager.sol lines 88-111, initializer modifier line 97) sets the fee and token fields, calls _validateSigners (line 110), which requires five nonzero distinct signers (line 826) and writes signers = _signers (line 842), then _transferOwnership(_owner) (line 111). Slot 1 is zero and a call to initialize from 0x0000000000000000000000000000000000000009 succeeds at block 26,438,999: the path is dormant, not closed. updateSigners (lines 275-277) is onlyOwner and calls _validateSigners; with owner slot 52 set to the caller by a state override, updateSigners succeeds. investInProperty (lines 122-163) calls _verifySignatures (line 157). _verifySignatures (lines 699-732) hashes the request, recovers each signature with UtilityHelper.recoverSigner (ecrecover, UtilityHelper.sol line 16) and requires _signer == signers[i] (line 730). Both isValidSignature selectors are absent from the runtime code. No proxy: the EIP-1967 implementation slot is zero and the code is the 19,914-byte UserManager code. Multicall3 reports 0 ETH. Until initialize runs, usdc is zero, so investInProperty reverts at balanceCheck before any signature check.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A closed path: Initializable's packed word at slot 1 is 0 and initialize succeeds from 0x…09, so the initializer is open and the path is dormant, not closed; the earlier slot-51 read was ContextUpgradeable's gap.
- Ruled out: A live signer at the block: owner (slot 52) and the signers array length (slot 154) are zero, and signers are unset.
- Ruled out: An ERC-1271 path: both isValidSignature selectors are absent from the runtime code and _verifySignatures compares the ecrecover recovery with signers[i] and calls no ERC-1271 check.
- Ruled out: An implementation behind a proxy: the EIP-1967 implementation slot is zero and the code at this address is the 19,914-byte UserManager code; the dossier's scan is empty.
- Ruled out: A signed path currently reachable: usdc is zero, so investInProperty reverts at balanceCheck (balanceOf on address zero) until initialize is called.
- Ruled out: ETH held: Multicall3 reports 0.
- Ruled out: An EIP-7702 delegation: it still recovers under EIP-8151; an account with real code stops recovering.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
