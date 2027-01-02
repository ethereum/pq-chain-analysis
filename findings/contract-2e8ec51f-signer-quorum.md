---
id: contract-2e8ec51f-signer-quorum
format: 2
title: "Kore's mint bridge trusts forgeable signatures behind a relayer role"
status: confirmed
severity: LOW
justification: "A forger needs a relayer's key too, and the admin can give that role to a post-quantum account by one call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-27
block: 26724900
contract:
  address: "0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23"
  name: "LockMintBridge"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23#code
  proxy_of:
  copies: 3
  family: '0x2cfef2142ba8ab302d778f1a73eafc37d203f863c4ba9d4d80c011920b5da905'
  upgradeable:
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
  data: "0x0000000000000000000000002e8ec51f3f7b230bc211a06fc51a8be4b0a15a23"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"}}
  is: "0x2cfef2142ba8ab302d778f1a73eafc37d203f863c4ba9d4d80c011920b5da905"
  says: "this contract's code, hashes to this"
  for: ["what", "evidence-1", "evidence-2", "justification", "action"]
- id: "same-code-twin"
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000047ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"}}
  is: "0x2cfef2142ba8ab302d778f1a73eafc37d203f863c4ba9d4d80c011920b5da905"
  says: "so does the code of the contract the source lines are read at"
  for: ["what", "evidence-1", "evidence-2", "justification", "action"]
- id: "payout"
  source: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  file: "LockMintBridge.sol"
  line: 208
  has: "function mintFromLock("
  says: "the function that pays out"
  for: ["what", "evidence-1", "notes"]
- id: "relayer-only"
  source: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  file: "LockMintBridge.sol"
  line: 219
  has: "onlyRole(RELAYER_ROLE)"
  says: "only an account with the relayer role may send it"
  for: ["what", "evidence-2", "justification", "notes"]
- id: "recover"
  source: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  file: "LockMintBridge.sol"
  lines: [308, 309]
  has: "address signer = ethHash.recover(signatures[i]);"
  says: "each signer's signature is recovered with ECDSA"
  for: ["what", "evidence-1", "justification", "action"]
- id: "stranger"
  call: "0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23"
  data: "0xe571b5630000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "is missing role"
  says: "another account is refused before any signature is read"
  for: ["what", "evidence-2", "justification"]
- id: "admin-role"
  call: "0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"]
  is: true
  says: "0xf20c7a7e is an admin"
  for: ["notes", "admin"]
- id: "admin-no-relayer"
  call: "0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4", "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"]
  is: false
  says: "the admin does not hold the relayer role"
  for: ["notes", "action"]
- id: "threshold"
  call: "0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23"
  fn: "threshold()(uint256)"
  is: 2
  says: "two signatures are needed"
  for: ["what", "evidence-1"]
- id: "name-relayer"
  call: "0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23"
  data: "0x2f2ff15de2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
  is: "0x"
  says: "the admin can make another address the relayer"
  for: ["justification", "action", "evidence-2"]
- id: "drop-relayer"
  call: "0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23"
  data: "0xd547741fe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
  is: "0x"
  says: "the admin can take the relayer role from an address"
  for: ["justification", "notes"]
- id: "name-admin"
  call: "0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23"
  data: "0x2f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
  is: "0x"
  says: "the admin can give its own role to another address"
  for: ["action", "notes"]
- id: "name-relayer-other"
  call: "0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23"
  data: "0x2f2ff15de2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "is missing role"
  says: "nobody else can"
  for: ["justification"]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md"
  says: "the record of the fork run: forged signatures pay when sent with a relayer key too, and a new contract as the only relayer ends that"
  for: ["what", "justification", "evidence-2", "action", "notes"]
- id: "users-mint"
  source: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  file: "LockMintBridge.sol"
  line: 245
  has: "reg.wrapped.bridgeMint(recipient, amount);"
  says: "the wrapped coins go to the user who locked the originals"
  for: [whose, notes]
- id: name
  source: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  file: LockMintBridge.sol
  line: 28
  has: "contract LockMintBridge is AccessControl, Pausable, ReentrancyGuard {"
  says: "the contract's name in its verified source, which is that of the same code at another address"
  for: [name]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintFromLock needs the relayer role and two ECDSA signers; the admin can grant or revoke the relayer role, a stranger can't: LOW (a setting that names an account); whose=users backed by users-mint."
  claims: "1e6926da45342abc6f69de4c14e8a5117d1a995da13f196c11e8a4c46a868155"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 28 of LockMintBridge.sol at 0x47ab5ce1 reads `contract LockMintBridge is ...`; runtime code at both addresses is identical (keccak 0x2cfef214\u2026, 9,897 bytes) at block 26,724,900."
  claims: "a268a0f466a82cf1e479827901ed70b3b37c2eb587305c235975084da5461088"
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Name LockMintBridge: line 28 of LockMintBridge.sol at 0x47ab5ce1, Etherscan's Similar Match; runtime code identical (keccak 0x2cfef214, block 26,724,900); every check passes"
  claims: "a268a0f466a82cf1e479827901ed70b3b37c2eb587305c235975084da5461088"
related: []
---

## What happens

This bridge mints wrapped coins when two federation signers approve a lock with ECDSA, but only an account with its relayer role may send the approval. A quantum attacker who forges the signatures and also derives a relayer's key mints without a limit.

## Evidence

- [_verifyFederationQuorum](https://etherscan.io/address/0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4#code) recovers each federation signature with ECDSA and needs two distinct signers.
- [mintFromLock](https://etherscan.io/address/0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4#code) takes calls from the relayer role only. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md), forged signatures sent with a relayer's key paid a thief; with a new contract as the only relayer, they were refused.

## Reviewer notes

### Mechanism

mintFromLock (LockMintBridge.sol lines 208-247) requires RELAYER_ROLE (219), then two distinct holders of SIGNER_ROLE over mintDigest (298-318), and mints the registered wrapped asset. Two signers are listed, 0xf20c7a7e (the admin itself) and 0x1bdcf255.

Rated LOW (exposure rubric, step 3; the census rule on #209, 2026-12-26: a setting that can name an account is LOW). The relayer role is a second lock that opens with an account's ECDSA key too, which can be recovered once that account has sent a transaction; so a forger with two signer keys and a relayer's takes everything. One grantRole call gives the role to any account, one revokeRole call takes it away, and nothing in the code limits which: the admin can give it, and its own role, to accounts with post-quantum authorisation. The signers' keys may then be forged without effect. The admin is a plain account, so it has to act before its key can be forged.

### Checks

- eth_getCode at block 26,724,900: 9,897 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,724,900: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x2e8ec51f3f7b230bc211a06fc51a8be4b0a15a23: not verified; Etherscan shows only a Similar Match of 0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4, a lead
- value at block 26,724,900: 0.00 ETH + 0 priced tokens = $0
- Etherscan shows source for this address only as a Similar Match of 0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4, which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Role grants from creation to block 26,725,000 (XATU): the admin and pauser roles went to 0xf20c7a7e, and nobody was given the relayer role.
- Three assets are registered; Wrapped Amitis (0x35754624) has no supply, and the bridge may mint it.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26724900.
- 2026-12-28: MEDIUM to LOW at step 3: first rated for the relayer's key being forgeable too, which the fork run shows; the admin can give that role to a post-quantum account by one call (the census rule on #209, 2026-12-26).
- 2026-12-28: a check now shows whose money it is (the census on #6115).
- 2027-01-01: contract.name filled in from the source of the contract with the same code (#7253).
