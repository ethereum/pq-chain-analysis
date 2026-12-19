---
id: usdi-edfec0cb-signed-shortcut-lost
format: 2
title: USDI holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its own account to real code; the direct approve keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  name: USDI
  code: verified
  code_url: https://etherscan.io/address/0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code and approve keeps working; anyone can
  still start this token.
evidence_level: source
checks:
- id: name-empty
  call: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  fn: name()(string)
  is: ''
  says: 'the token''s name was never written: name() is the empty string at block 26,438,999'
  for:
  - what
- id: owner-unset
  call: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner exists at the block
  for:
  - notes
- id: supply-zero
  call: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: reserve-unset
  call: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  fn: reserveAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the USDC reserve address was never set
  for:
  - notes
- id: controller-unset
  call: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  fn: getVaultController()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the vault controller was never set
  for:
  - notes
- id: pauser-unset
  call: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  fn: pauser()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pauser was never set
  for:
  - notes
- id: init-slot-zero
  storage: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  slot: '0x0'
  is: 0
  says: Initializable's _initialized and _initializing are both false at the block (slot 0 zero)
  for:
  - what
- id: initialize-open
  call: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  data: '0xc4d66de80000000000000000000000000000000000000000000000000000000000000001'
  is: ''
  says: 'a simulated initialize(address) call at the block succeeds (0x): anyone can still initialize this token'
  for:
  - action
  - evidence-2
  - what
- id: initialize-no-guard
  source: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  file: USDI.sol
  line: 45
  has: function initialize(address reserveAddr) public override initializer {
  says: initialize(address) has no access control beyond the once-only initializer guard
  for:
  - evidence-2
  - what
- id: init-sets-owner
  source: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  file: UFragments.sol
  line: 89
  has: __Ownable_init();
  says: initializing makes the caller the owner via __Ownable_init
  for:
  - evidence-2
  - what
- id: permit-ecrecover
  source: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  file: UFragments.sol
  line: 359
  has: require(owner == ecrecover(digest, v, r, s));
  says: permit requires the recovered address to equal the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-beside
  source: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  file: UFragments.sol
  line: 299
  has: function approve(address spender, uint256 value) external override returns (bool) {
  says: approve is the direct path beside permit
  for:
  - action
  - justification
  - what
- id: erc1271-absent
  selector: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - justification
  - what
- id: erc1271-legacy-absent
  selector: '0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xedfec0cb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the state reads are right, but they prove only dormancy — the initializer is permissionless
    (USDI.sol line 45) and a simulated initialize(address) still succeeds at block 26,438,999 (0x), it makes its
    caller owner (__Ownable_init, UFragments.sol line 89) and its public deposit mints holders (USDI.sol line 121),
    so anyone can start this token and a code-account holder then loses permit beside a working approve (UFragments.sol
    lines 359 and 299); a contract that could be restarted keeps  (the card was edited after this answer)'
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDI, an uninitialized deployment whose permit recovers with ecreover beside a direct approve
    (neither ERC-1271 selector in the runtime code): the author read the empty state (name, supply, owner, reserve,
    vault controller and pauser all unset) as a removal; the refuter objected that the initializer is permissionless
    with no guard and a simulated call still succeeds at the pinned block, making its caller the owner whose deposit
    mints holders (USDI.sol lines 45 and 121), so the removal recipe''s disabled-initializer shape does not apply
    and a contract anyone can start keeps its finding as a dormant notice. I corrected the draft to a dormant PQ-19
    migration notice (INFORMATIONAL), keeping the refuter''s answer as refute-before-edit.json: nobody holds any
    at the block, anyone can start the token, and a holder whose account takes real code then loses permit while
    approve keeps working; an EIP-7702 delegation still recovers. The corrected checks re-read the empty state,
    the open initializer and the owner-setting at the block; no correction was otherwise needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims settled: permit needs owner==ecrecover (UFragments.sol:359) beside direct approve (:299), no ERC-1271 selector, and node reads show the token dormant yet restartable via open initialize."
  claims: "d9a7259ef87488f075e83147bf612a69e7285fbda2dd4917c42495b3ba222cef"
related: []
---

## What happens

permit recovers the holder's signature with ecrecover and requires it to equal the holder named in the call; approve is direct. A holder whose account takes real code loses permit and keeps approve. The token is dormant here: nobody holds any, and anyone can start it, so the path can come back.

## Evidence

- [permit](https://etherscan.io/address/0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a#code) recovers the signer with ECDSA and requires it to equal the holder named in the call.
- [initialize](https://etherscan.io/address/0xedfec0cb12b39ea11e477e722e06d9cd99a9d57a#code) is open to anyone and makes its caller the owner, so the token can start.

## Reviewer notes

### Mechanism

USDI's permit (UFragments.sol, lines 359 and 299) recovers the signature with the precompile ecrecover and requires the recovered signer to equal the owner named in the call, then sets that holder's allowance; approve needs no signature, so the same act stays open directly. Under EIP-8151 ecrecover returns no address for an account with real code, so a holder whose account takes real code fails the comparison and permit reverts for it; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the runtime code. At the block the deployment is uninitialized (name and symbol empty, supply 0, owner, reserve, vault controller and pauser unset), so nobody holds or moves the token here; but the initializer is permissionless with no guard and a simulated call still succeeds at the pinned block, making its caller the owner, whose deposit mints holders (USDI.sol, lines 45 and 121). So the token is dormant, not closed: anyone can start it and the signed path can come back into use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder whose account has code: neither isValidSignature selector is in the runtime code.
- Ruled out: a closed path: the initializer is permissionless and still succeeds at the block, so the token can start.
- Ruled out: a holder today: the deployment is uninitialized, so supply is 0 and nobody holds any.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
