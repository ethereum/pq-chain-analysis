---
id: spotlightdao-e8c806ce-rotate-signer-before-migrating
format: 2
title: Spotlight DAO signed mints stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored signer moves its account to real code; the admins can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  name: SPOTLIGHTDAO
  code: verified
  code_url: https://etherscan.io/address/0xe8c806ce5c49a966cad0378d45b23d546c520bdd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfba91973ccbcf2ec6493e43dd8b6faad0fe3bd06'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new master signer with setMasterSigConf before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  file: contracts/SPOTDAO.sol
  line: 246
  has: return ecrecover(digest, v, r, s);
  says: the approval signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  file: contracts/SPOTDAO.sol
  line: 457
  has: get_signer(m_a, _master_sig) == MASTER_SIGNER,
  says: masterSigMint requires the recovered address to be the stored master signer
  for:
  - evidence-1
  - justification
  - what
- id: cmpburn
  source: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  file: contracts/SPOTDAO.sol
  line: 492
  has: get_signer_b(m_ab, _master_sig) == MASTER_SIGNER,
  says: masterSigBurnToClaim requires the same master signer
  for:
  - what
- id: rotate
  source: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  file: contracts/SPOTDAO.sol
  lines:
  - 297
  - 301
  has: MASTER_SIGNER = _master_signer;
  says: setMasterSigConf, admin-only, replaces the master signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  fn: get_master_signer()(address)
  from: '0xfba91973ccbcf2ec6493e43dd8b6faad0fe3bd06'
  is: '0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645'
  says: the master signer is set at the block
  for:
  - what
- id: signercode
  code: '0xdd8ef10489d5a1f290e386d627ab60b0fd7e7645'
  is: empty
  says: the master signer's account has no code at the block
  for:
  - what
- id: admincount
  call: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 2
  says: the admin role has two members
  for:
  - action
  - justification
  - what
- id: admins0
  call: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xfba91973ccbcf2ec6493e43dd8b6faad0fe3bd06'
  says: first admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admins1
  call: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1
  is: '0xa94f799a34887582987ec8c050f080e252b70a21'
  says: second admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: publicclosed
  call: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  fn: PUBLIC_MINT_OPEN()(bool)
  is: false
  says: the public mint is closed at the block
  for:
  - what
- id: notpaused
  call: '0xe8c806ce5c49a966cad0378d45b23d546c520bdd'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so signed mints run at the block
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
- who: r-e8c806ce, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: SpotlightDAO signed mints and burn-to-claim check the stored master signer; two
    live admins can setMasterSigConf. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "d845a2effbf5060f9c5919781315263d7fedb762839dee565cd8fd710f0dc919"
related: []
---

## What happens

This NFT contract mints tokens for buyers holding an approval that one stored master key signed with ECDSA. If that key's account moves to real code, signed mints and swaps fail; an EIP-7702 delegation keeps working. Two admins can replace the key. The public mint is closed at this block.

## Evidence

- [masterSigMint](https://etherscan.io/address/0xe8c806ce5c49a966cad0378d45b23d546c520bdd#code) requires the ECDSA-recovered address to equal the stored master signer.
- [setMasterSigConf](https://etherscan.io/address/0xe8c806ce5c49a966cad0378d45b23d546c520bdd#code) lets an admin replace the master signer.

## Reviewer notes

### Mechanism

get_signer and get_signer_b (SPOTDAO.sol 238-258) build an EIP-712 digest and return ecrecover of a 65-byte signature. masterSigMint (452-485) and masterSigBurnToClaim (487-513) require that address to equal MASTER_SIGNER, that the approval names the caller, that it has not expired, and (when sig_nonce is non-zero) that it was not used; then they mint (and burn). _mint refuses locked token ids and, through the pause hook, a paused contract; paused() is false at the block. MASTER_SIGNER is set only by setMasterSigConf (297-301), onlyRole(DEFAULT_ADMIN_ROLE); the role has two members at the block, both accounts without code. The signer 0xdd8e...7645 has no code and nonce 7. There is no ERC-1271 path. Other ways to mint: adminMint by MINTER_ROLE and publicMint, which is closed at the block (PUBLIC_MINT_OPEN false) but an admin can open it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: get_signer only calls ecrecover (lines 238-247).
- Ruled out: an unset key: the master signer is a non-zero address without code at the block (get_master_signer called as an admin).
- Ruled out: a proxy or unused implementation: the tool read no proxy slots and the contract has its own roles and signer set.
- Ruled out: a gas finding: the recovery is a plain Solidity ecrecover that forwards all gas, no fixed amount.
- Ruled out: a rechecked signature: an approval is used at once by its buyer; nothing holds it to be checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
