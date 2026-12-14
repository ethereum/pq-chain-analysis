---
id: decagontimelock-ea73a0c1-rotate-signer-before-migrating
format: 2
title: Decagon token locks stop if the voucher signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the one signing key's account takes real code; two admin accounts can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  name: DecagonTimelock
  label: 'deployed by Decagon: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xea73a0c1fab72c3eb29494b0afec1554e8802afe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 254
impact: liveness
action: Replace the signer with updateSigner before that key's account takes real code; either admin account can
  do it.
evidence_level: executed
checks:
- id: lock
  source: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  file: DecagonTimelock.sol
  lines:
  - 907
  - 915
  has: signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(messageHash), signature)
  says: a voucher counts only when it recovers to the one stored signer
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  file: DecagonTimelock.sol
  lines:
  - 873
  - 879
  has: external onlyTokenOwner(tokenId)
  says: lockToken is the entry point that uses the check, open only to the token's owner
  for:
  - evidence-1
  - what
- id: owner
  source: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  file: DecagonTimelock.sol
  lines:
  - 837
  - 840
  has: if (decagon.ownerOf(tokenId) != msg.sender) revert NotTokenOwner();
  says: the caller must own the Decagon token
  for:
  - what
- id: rotate
  source: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  file: DecagonTimelock.sol
  lines:
  - 842
  - 849
  has: function updateSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: updateSigner replaces the stored signer, and only an admin role holder can call it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  slot: '0x1'
  is: '0x00000000000000000000000083d685a90b1aa4c02a376b290956eb384e0f2566'
  says: the stored signer at the block is 0x83d6…2566
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x83d685a90b1aa4c02a376b290956eb384e0f2566'
  is: empty
  bytes: 0
  says: the signer's account holds no code, so its signatures count today
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x83d685a90b1aa4c02a376b290956eb384e0f2566'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
  - what
- id: admin-a
  call: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd523545b49076807094c0718f5eba00c0ae72fd6'
  is: true
  says: 0xd523…2fd6 holds the admin role at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin-b
  call: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf8709ee6a525be2e3419aa652ca25521c33f4c35'
  is: true
  says: 0xf870…4c35 holds the admin role at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-not-admin
  call: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x83d685a90b1aa4c02a376b290956eb384e0f2566'
  is: false
  says: the signer is not an admin, so it cannot replace itself
  for:
  - notes
- id: hook
  call: '0xd93206bd0062cc054e397ecccdb8436c3fa5700e'
  fn: beforeTransferContract()(address)
  is: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  says: the Decagon token contract consults this locker before a transfer
  for:
  - what
- id: live
  tx: '0x0d763fe2d57bca84a0bd66702581e27d733c0477cbc6427343919e4a0c7dbfe7'
  to: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  ok: true
  says: a lock succeeded at block 26,431,129, 7,870 blocks before the block
  for:
  - what
- id: lock2
  tx: '0xace8dc3f63b2683a648e564c79a28ee26b1322927b8cbea61b40af0a607d24fc'
  to: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  ok: true
  says: the replayed lock succeeded at block 26,403,520
  for:
  - evidence-3
  - what
- id: replay-today
  replay: '0xace8dc3f63b2683a648e564c79a28ee26b1322927b8cbea61b40af0a607d24fc'
  run: today
  ok: true
  says: the unmodified run reproduces the real receipt
  for:
  - evidence-3
- id: replay-code
  replay: '0xace8dc3f63b2683a648e564c79a28ee26b1322927b8cbea61b40af0a607d24fc'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the same lock reverts
  for:
  - evidence-3
  - what
- id: replay-delegated
  replay: '0xace8dc3f63b2683a648e564c79a28ee26b1322927b8cbea61b40af0a607d24fc'
  run: eip8151_signer_delegated
  ok: true
  says: an EIP-7702 delegation at the signer still signs, so only real code breaks it
  for:
  - notes
- id: write
  source: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  file: DecagonTimelock.sol
  line: 902
  has: timelocks[tokenId] = expires;
  says: lockToken records the timelock, after the signature check
  for:
  - what
- id: no-1271
  bytecode: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: admin-a-code
  code: '0xd523545b49076807094c0718f5eba00c0ae72fd6'
  is: empty
  bytes: 0
  says: 0xd523…2fd6 is an account with no code, so it can call updateSigner itself
  for:
  - action
  - what
- id: admin-b-code
  code: '0xf8709ee6a525be2e3419aa652ca25521c33f4c35'
  is: empty
  bytes: 0
  says: 0xf870…4c35 is an account with no code, so it can call updateSigner itself
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea73a0c2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: this DecagonTimelock recovers a voucher signer in lockToken (DecagonTimelock.sol
    907-915) and compares it with the stored signer in slot 1 (0x83d685a90b1aa4c02a376b290956eb384e0f2566), which
    only updateSigner can replace, gated on DEFAULT_ADMIN_ROLE. Two admin accounts hold that role at the block (0xd523...2fd6
    and 0xf870...4c35, both code-less, nonces 29 and 104); the deployer no longer does, and the signer itself cannot
    rotate, so a signer whose account takes real code needs one of those admins to call updateSigner before it migrates.
    The path is live: 254 calls in the 90 days to the block and a lock succeeded at block 26,431,129, and the cited
    lock replays succeed today and under EIP-8151 alone and revert only with real code at the signer. The refuter
    agreed with no objection and re-read the slot, the role holders and the replay itself. The same change''s gas
    failure is the separate sender-gas-limits card for this address and is only named in ruled-out.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lockToken takes a voucher only from the one stored signer (DecagonTimelock.sol 907-915, slot 1 = 0x83d6...2566), updateSigner is onlyRole(DEFAULT_ADMIN_ROLE) and two live admin accounts hold it, and the path is live."
  claims: "d9c083022a2a32292ccae5e0ddbe07425f8f20cd7ae4934e031cc9870f0b34d6"
related: []
---

## What happens

Token owners still lock their Decagon tokens with a voucher from one stored key. That key is a plain account that never sent a transaction. If that account takes real code, the locker refuses its vouchers and locks stop until an admin replaces the key; two admin accounts can.

## Evidence

- The [locker's check](https://etherscan.io/address/0xea73a0c1fab72c3eb29494b0afec1554e8802afe#code) accepts a voucher only from the one stored key, and only an admin can replace that key.
- The stored key is [0x83d685a90b1aa4c02a376b290956eb384e0f2566](https://etherscan.io/address/0x83d685a90b1aa4c02a376b290956eb384e0f2566), an account with no code and no outgoing transaction.
- A lock [at block 26,403,520](https://etherscan.io/tx/0xace8dc3f63b2683a648e564c79a28ee26b1322927b8cbea61b40af0a607d24fc) succeeds under current rules and reverts once that key's account holds real code.

## Reviewer notes

### Mechanism

lockToken (DecagonTimelock.sol 873-901) is open only to the token's owner (modifier at 837-840: decagon.ownerOf(tokenId) == msg.sender), rejects a reused nonce and an expired voucher, then calls verify (907-915), which recovers the ECDSA signature of the eth-signed hash and requires it to equal the private `signer` (811); otherwise it reverts. updateSigner (842-849) writes `signer`, gated by onlyRole(DEFAULT_ADMIN_ROLE), whose members the constructor (824-836) set from admins_. At the block slot 1 is 0x83d685a90b1aa4c02a376b290956eb384e0f2566, an EOA with nonce 0 and no code, and not an admin; 0xd523545b49076807094c0718f5eba00c0ae72fd6 and 0xf8709ee6a525be2e3419aa652ca25521c33f4c35 hold the role (both EOAs, nonces 29 and 104) and the deployer 0x70feeec90d37dc73d9ded8cfafd7ede3f697b70b does not. The path is live: 254 calls in the 90 days to the block, a lock at block 26,431,129, and the replay of the lock at block 26,403,520 reverts with real code at the signer but succeeds with a 7702 delegation there. The Decagon token (0xd932…700e) names this contract as its beforeTransferContract, so a locked token cannot be transferred until its timelock expires.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verify compares the recovered address with the stored signer only; no isValidSignature call is on the path (907-915).
- Ruled out: A key nobody can replace: updateSigner replaces it, and two accounts hold the admin role at the block (hasRole true for both).
- Ruled out: The key's own holder cannot rotate it: the signer does not hold the admin role (hasRole false), so one of the two admin accounts must call updateSigner.
- Ruled out: An unset or contract signer: slot 1 holds 0x83d6…2566, code empty, nonce 0.
- Ruled out: The path is closed: it is not; a lock succeeded 7,870 blocks before the block and 254 calls reached the contract in the 90 days to it.
- Ruled out: The token owner's own account taking real code does not matter: the owner is msg.sender, checked by ownerOf, not recovered (837-840).
- Ruled out: A direct path that locks without the key: timelocks are set only in lockToken (902); removeTimelock only clears one, and only an admin can call it (854).
- Ruled out: PQ-15: the voucher is checked in the call that uses it; no other party acts on it first (873-901).
- Ruled out: PQ-16 and PQ-19: the recovered address is compared with the stored signer, not with the caller or the token owner.
- Ruled out: The sender's gas limit under the same change is a separate finding for this address (its sender-gas-limits card): 0x0d763fe2… is a lock that runs out of gas under the change at its 97,065 limit. Not folded into this card.
- Ruled out: Other copies of this code: none at the block (copies = 1); this address is in use, so the card is about it alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
