---
id: housdoracle-f4660b21-rotate-signer-before-migrating
format: 2
title: HOUSD oracle attestors must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless attestors' accounts take real code, and the admin timelock can replace attestors.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  name: HousdOracle
  code: verified
  code_url: https://etherscan.io/address/0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70#code
  copies: 2
  family: ef9953613fd607f92a0ce68b057d6b25
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an attestor through the admin timelock (grantRole, revokeRole) before that attestor's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  file: src/HousdOracle.sol
  line: 131
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: each attestation signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: role
  source: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  file: src/HousdOracle.sol
  line: 134
  has: if (!hasRole(ATTESTOR_ROLE, signer)) revert NotAttestor(signer);
  says: a recovered address without the attestor role makes the post revert
  for:
  - evidence-1
  - what
- id: enough
  source: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  file: src/HousdOracle.sol
  line: 123
  has: if (signatures.length < threshold) revert NotEnoughSignatures();
  says: at least threshold signatures are required
  for:
  - what
- id: push
  source: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  file: src/HousdOracle.sol
  line: 141
  has: vault.updateBookValue(bookValue);
  says: an accepted attestation pushes the book value into the vault
  for:
  - what
- id: ecrecover
  source: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile directly, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: threshold()(uint256)
  is: 2
  says: two attestor signatures are required at the block
  for:
  - justification
  - what
- id: count
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: attestorCount()(uint256)
  is: 3
  says: three addresses hold the attestor role at the block
  for:
  - justification
  - what
- id: nonce
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: nonce()(uint256)
  is: 0
  says: no book value has been posted through the oracle
  for:
  - what
- id: stale-src
  source: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  file: src/HousdOracle.sol
  line: 157
  has: if (block.timestamp - updatedAt > porStalenessThreshold) revert PorFeedStale();
  says: a post reverts when the reserve feed is older than the staleness limit
  for:
  - what
- id: stale-probe
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  data: '0xe87ec47700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd1d9700000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x9a7a91fa'
  says: 'with threshold set to 0 and no signatures, a post reverts PorFeedStale: the reserve feed is stale at the
    block'
  for:
  - what
- id: grant-src
  source: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  file: node_modules/@openzeppelin/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole is open to the holder of the role's admin role
  for:
  - action
  - evidence-2
  - justification
- id: role-admin
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xa7e0cd0f2772b23ee4c329892293a6bd99d48c306b094d6d008c9a8bb8b731e4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the attestor role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: grant-guard
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: grantRole(bytes32,address)
  args:
  - '0xa7e0cd0f2772b23ee4c329892293a6bd99d48c306b094d6d008c9a8bb8b731e4'
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xe2517d3f'
  says: a caller without the admin role cannot add an attestor (AccessControlUnauthorizedAccount)
  for:
  - action
  - evidence-2
  - justification
- id: revoke-floor
  source: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  file: src/HousdOracle.sol
  line: 268
  has: if (attestorCount < threshold) revert ThresholdExceedsAttestorCount();
  says: a removal that drops the attestors below the threshold is refused, so a replacement is added before one
    is removed when needed
  for:
  - action
- id: vault
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: vault()(address)
  is: '0x7a2a9dfdccdc8f57d6d906bb4f36bd4873197846'
  says: the vault this oracle posts to
  for:
  - evidence-3
- id: wired
  call: '0x7a2a9dfdccdc8f57d6d906bb4f36bd4873197846'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1'
  - '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  is: true
  says: the vault grants this oracle its ORACLE_ROLE at the block
  for:
  - evidence-3
- id: vault-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a2a9dfdccdc8f57d6d906bb4f36bd4873197846'
  is: 100000000
  says: the vault holds 100 USDC at the block
  for:
  - evidence-3
- id: attestor-role
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: ATTESTOR_ROLE()(bytes32)
  is: '0xa7e0cd0f2772b23ee4c329892293a6bd99d48c306b094d6d008c9a8bb8b731e4'
  says: the role hash 0xa7e0cd0f… is the oracle's ATTESTOR_ROLE
  for:
  - what
- id: admin
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd9f12c6f524e4cce9cefe00edbf5911085baa552'
  is: true
  says: the timelock 0xd9f12c6f holds DEFAULT_ADMIN_ROLE on the oracle at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-code
  code: '0xd9f12c6f524e4cce9cefe00edbf5911085baa552'
  is: contract
  says: the admin is a contract, not a key
  for:
  - evidence-2
- id: admin-delay
  call: '0xd9f12c6f524e4cce9cefe00edbf5911085baa552'
  fn: getMinDelay()(uint256)
  is: 172800
  says: the admin contract is a timelock with a two-day minimum delay
  for:
  - action
  - evidence-2
  - justification
- id: att1
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa7e0cd0f2772b23ee4c329892293a6bd99d48c306b094d6d008c9a8bb8b731e4'
  - '0xf670327678158f66895ccdc475094cdeb57faa1a'
  is: true
  says: 0xf6703276 holds the attestor role at the block
  for:
  - what
- id: att1-code
  code: '0xf670327678158f66895ccdc475094cdeb57faa1a'
  is: empty
  says: attestor 0xf6703276 has no code at the block
  for:
  - what
- id: att1-nonce
  nonce: '0xf670327678158f66895ccdc475094cdeb57faa1a'
  is: 29
  says: attestor 0xf6703276 is a key that has sent 29 transactions
  for:
  - what
- id: att2
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa7e0cd0f2772b23ee4c329892293a6bd99d48c306b094d6d008c9a8bb8b731e4'
  - '0xb8d381efe5726026b4c4c96b2d990708f8e6dc91'
  is: true
  says: 0xb8d381ef holds the attestor role at the block
  for:
  - what
- id: att2-code
  code: '0xb8d381efe5726026b4c4c96b2d990708f8e6dc91'
  is: empty
  says: attestor 0xb8d381ef has no code at the block
  for:
  - what
- id: att2-nonce
  nonce: '0xb8d381efe5726026b4c4c96b2d990708f8e6dc91'
  is: 14
  says: attestor 0xb8d381ef is a key that has sent 14 transactions
  for:
  - what
- id: att3
  call: '0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa7e0cd0f2772b23ee4c329892293a6bd99d48c306b094d6d008c9a8bb8b731e4'
  - '0x0492ed0ed1cdb4862adeb750b69d926a22d0f848'
  is: true
  says: 0x0492ed0e holds the attestor role at the block
  for:
  - what
- id: att3-code
  code: '0x0492ed0ed1cdb4862adeb750b69d926a22d0f848'
  is: empty
  says: attestor 0x0492ed0e has no code at the block
  for:
  - what
- id: att3-nonce
  nonce: '0x0492ed0ed1cdb4862adeb750b69d926a22d0f848'
  is: 131
  says: attestor 0x0492ed0e is a key that has sent 131 transactions
  for:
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
- who: r-f4660b21, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HousdOracle: posts a book value to the HOUSD vault only with ECDSA signatures from 2 of its 3
    attestors, no ERC-1271 path; none has code. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks
    only if attestors'' accounts take real code, and the admin (a two-day timelock with a live proposer) can replace
    attestors first. Dormant: nothing posted, reserve feed stale; a feed update reopens it. Role holders read from
    RoleGranted logs and confirmed by hasRole at the block. The refuter agreed; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: postBookValue recovers attestors with ECDSA.recover only (HousdOracle.sol:131,134); timelock 0xd9f12c6f holds DEFAULT_ADMIN_ROLE and can rotate attestors; 2-of-3 and stale feed read on node"
  claims: "0b7cee8fa3d5f26713a46c75e5b95389a2091211be83361cf86d90b8ff12444b"
related: []
---

## What happens

The oracle posts a book value to a HOUSD vault when 2 of its 3 attestors sign it with ECDSA. None has been posted, and its reserve feed is stale at the block. An attestor whose account takes real code stops counting; if two do, no value posts. An EIP-7702 delegation keeps working.

## Evidence

- [postBookValue](https://etherscan.io/address/0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70#code) recovers each signature with ECDSA and refuses a signer without the attestor role.
- [The oracle](https://etherscan.io/address/0xf4660b21b2608c5a19c0aeeeb8832be295ae6c70#code) lets its admin, a two-day timelock, replace attestors with grantRole and revokeRole; others are refused.
- [The HOUSD vault](https://etherscan.io/address/0x7a2a9dfdccdc8f57d6d906bb4f36bd4873197846) gives this oracle its oracle role and holds 100 USDC.

## Reviewer notes

### Mechanism

postBookValue (HousdOracle.sol, lines 105-143) checks the nonce and deadline, requires at least threshold signatures (line 123), recovers each over an EIP-712 digest with OpenZeppelin ECDSA.recover (line 131; ecrecover with all gas, ECDSA.sol line 190), requires ascending unique signers that hold ATTESTOR_ROLE (lines 133-134), then checks the Proof-of-Reserve feed (line 138, staleness at line 157) and calls vault.updateBookValue (line 141). At the block threshold is 2 and attestorCount is 3; the three attestors (0xf6703276, 0xb8d381ef, 0x0492ed0e) hold the role, have no code and have sent transactions, and nonce is 0, so no book value has ever been posted. The reserve feed is about 96 days old against a one-day limit: a probe with the threshold slot set to 0 and no signatures reverts PorFeedStale, so the path is dormant until the feed updates or the admin re-points it with setPorConfig. ATTESTOR_ROLE's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin), held at the block by 0xd9f12c6f, a timelock contract with a two-day minimum delay; it can grant and revoke attestors (AccessControl.sol lines 120, 135); a non-admin call reverts AccessControlUnauthorizedAccount. An attestor can also renounce its own role; _revokeRole refuses any removal that would drop the count below threshold (line 268). Under the studied change an attestor whose account has real code no longer recovers; an EIP-7702 delegation still does. With 2 of 3 one such attestor still leaves a quorum; two stop every post.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for an attestor with code: postBookValue only recovers with ECDSA and checks the role (lines 130-136); there is no isValidSignature call.
- Ruled out: A fixed-gas recovery: OpenZeppelin's ECDSA uses the ecrecover builtin, which forwards all remaining gas (ECDSA.sol line 190).
- Ruled out: A signature re-checked after others relied on it: an attestation names the current nonce and a deadline at most two days ahead and is verified once when posted.
- Ruled out: That the address is unused: the vault grants this oracle ORACLE_ROLE at the block and holds 100 USDC, although no book value has been posted (nonce 0).
- Ruled out: That the path is closed for good: the stale reserve feed blocks posting at the block, but an update of the feed or setPorConfig by the admin reopens it.
- Ruled out: Copies: the dossier lists no other address running this code; the earlier row's count of 2 copies was not checked here.
- Ruled out: An attestor that already has code: none of the three role holders has code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
