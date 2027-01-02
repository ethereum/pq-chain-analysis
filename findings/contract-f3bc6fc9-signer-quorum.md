---
id: contract-f3bc6fc9-signer-quorum
format: 2
title: "Kore's escrow vault trusts forgeable signatures behind a relayer role"
status: confirmed
severity: LOW
justification: "Once a relayer is named, a forger needs its key too; the admin can name one with post-quantum authorisation."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-27
block: 26724900
contract:
  address: "0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e#code
  proxy_of:
  copies: 2
  family: '0x6705e97c11fca55065fbebaf981c1cc4f59ce06faac9a629ab9ba58d23a0401a'
  upgradeable: "no"
  admin: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the relayer and admin roles only to accounts with post-quantum authorisation."
evidence_level: executed
checks:
- id: "same-code"
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000f3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"}}
  is: "0x6705e97c11fca55065fbebaf981c1cc4f59ce06faac9a629ab9ba58d23a0401a"
  says: "this contract's code, hashes to this"
  for: ["what", "evidence-1", "evidence-2", "justification", "action"]
- id: "same-code-twin"
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000215b6fb3abaa85eb210eb3990a326d939679db4f"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"}}
  is: "0x6705e97c11fca55065fbebaf981c1cc4f59ce06faac9a629ab9ba58d23a0401a"
  says: "so does the code of the contract the source lines are read at"
  for: ["what", "evidence-1", "evidence-2", "justification", "action"]
- id: "payout"
  source: "0x215b6fb3abaa85eb210eb3990a326d939679db4f"
  file: "EscrowVault.sol"
  line: 235
  has: "function releaseFromBurn("
  says: "the function that pays out"
  for: ["what", "evidence-1", "notes"]
- id: "relayer-only"
  source: "0x215b6fb3abaa85eb210eb3990a326d939679db4f"
  file: "EscrowVault.sol"
  line: 246
  has: "onlyRole(RELAYER_ROLE)"
  says: "only an account with the relayer role may send it"
  for: ["what", "evidence-2", "justification", "notes"]
- id: "recover"
  source: "0x215b6fb3abaa85eb210eb3990a326d939679db4f"
  file: "EscrowVault.sol"
  lines: [280, 281]
  has: "address signer = ethHash.recover(signatures[i]);"
  says: "each signer's signature is recovered with ECDSA"
  for: ["what", "evidence-1", "justification", "action"]
- id: "stranger"
  call: "0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e"
  data: "0xa45853d20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "is missing role"
  says: "another account is refused before any signature is read"
  for: ["what", "evidence-2", "justification"]
- id: "admin-role"
  call: "0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"]
  is: true
  says: "0xf20c7a7e is an admin"
  for: ["notes", "admin"]
- id: "admin-no-relayer"
  call: "0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4", "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"]
  is: false
  says: "the admin does not hold the relayer role"
  for: ["notes", "action"]
- id: "admin-delegated"
  code: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
  is: delegation
  target: "0x3ae1f70cf6da80955936f5599d103fcf62162d10"
  says: "the admin has an EIP-7702 delegation but still signs with its own ECDSA key"
  for: ["notes"]
- id: "threshold"
  call: "0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e"
  fn: "threshold()(uint256)"
  is: 2
  says: "two signatures are needed"
  for: ["what", "evidence-1"]
- id: "name-relayer"
  call: "0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e"
  data: "0x2f2ff15de2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
  is: "0x"
  says: "the admin can make another address the relayer"
  for: ["justification", "action", "evidence-2"]
- id: "drop-relayer"
  call: "0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e"
  data: "0xd547741fe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
  is: "0x"
  says: "the admin can take the relayer role from an address"
  for: ["justification", "notes"]
- id: "name-admin"
  call: "0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e"
  data: "0x2f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
  is: "0x"
  says: "the admin can give its own role to another address"
  for: ["action", "notes"]
- id: "name-relayer-other"
  call: "0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e"
  data: "0x2f2ff15de2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "is missing role"
  says: "nobody else can"
  for: ["justification"]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md"
  says: "the record of the fork run: forged signatures pay when sent with a relayer key too, and a new contract as the only relayer ends that"
  for: ["what", "justification", "evidence-2", "action", "notes"]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim is backed and re-read ok: payout/relayer-only/recover/threshold on the twin's verified source, same-code/same-code-twin match the hash, header facts match (bytecode holds for this address)."
  claims: "ce2626b4f9ca9a8e086430a2d7a91563e95393f6b494e42b02cb3a27b6a89806"
related: []
---

## What happens

This vault releases locked coins when two federation signers approve with ECDSA, but only an account with its relayer role may send the approval. A quantum attacker who forges the signatures and also derives a relayer's key takes all it holds.

## Evidence

- [_verifyFederationQuorum](https://etherscan.io/address/0x215b6fb3abaa85eb210eb3990a326d939679db4f#code) recovers each federation signature with ECDSA and needs two distinct signers.
- [releaseFromBurn](https://etherscan.io/address/0x215b6fb3abaa85eb210eb3990a326d939679db4f#code) takes calls from the relayer role only. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md), forged signatures sent with a relayer's key paid a thief; with a new contract as the only relayer, they were refused.

## Reviewer notes

### Mechanism

releaseFromBurn (EscrowVault.sol lines 235-267) requires RELAYER_ROLE (246), then two distinct holders of SIGNER_ROLE over releaseDigest (270-290), and sends ETH or tokens. No signer is listed at the block (signerCount is 0), and nothing was ever locked (nextLockId is 0).

Rated LOW (exposure rubric, step 3; the census rule on #209, 2026-12-26: a setting that can name an account is LOW). No account holds the relayer role at this block, so nobody can call releaseFromBurn until the admin names one; once a relayer is named, a forger needs its key too, which can be recovered once that account has sent a transaction, so a forger with two signer keys and a relayer's takes everything. One grantRole call gives the role to any account, one revokeRole call takes it away, and nothing in the code limits which: the admin can give it, and its own role, to accounts with post-quantum authorisation. The signers' keys may then be forged without effect. The admin is one key: it has an EIP-7702 delegation (to 0x3ae1f70c…) but still signs with its own ECDSA key, so it has to act before that key can be forged.

### Checks

- eth_getCode at block 26,724,900: 9,551 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,724,900: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xf3bc6fc90a2c1d1cf2e8c7f255474152c23fa38e: not verified; Etherscan shows only a Similar Match of 0x215b6fb3abaa85eb210eb3990a326d939679db4f, a lead
- value at block 26,724,900: 0.00 ETH + 0 priced tokens = $0
- Etherscan shows source for this address only as a Similar Match of 0x215b6fb3abaa85eb210eb3990a326d939679db4f, which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Role grants from creation to block 26,725,000 (XATU): the admin and pauser roles went to 0xf20c7a7e, and nobody was given the relayer role.
- The fork run added two test signers and put 1 ETH in the vault before it paid.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26724900.
- 2026-12-28: MEDIUM to LOW at step 3: first rated for the relayer's key being forgeable too, which the fork run shows; the admin can give that role to a post-quantum account by one call (the census rule on #209, 2026-12-26).
- 2026-12-28: second reading for #5935. Corrected: no account holds the relayer role at this block (parithosh), so a forger needs it only once one is named; the admin carries an EIP-7702 delegation to 0x3ae1f70c… but still signs with its own key. Rating/action unchanged. Confirmed LOW.
