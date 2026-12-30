---
id: contract-228e764f-signer-quorum
format: 2
title: "KoreBTC's bridge trusts forgeable signatures behind a relayer role"
status: confirmed
severity: LOW
justification: "A forger needs a relayer's key too, and the admin can give that role to a post-quantum account by one call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-27
block: 26724900
contract:
  address: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x228e764f4e54c52c67e2f3d45b0675076155437d#code
  proxy_of:
  copies: 1
  family:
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
  data: "0x000000000000000000000000228e764f4e54c52c67e2f3d45b0675076155437d00000000000000000000000000000000000000000000000000000000000003220000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000046d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004bb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c30000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000011e90000000000000000000000000000000000000000000000000000000000000020"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"}}
  is: "0x018a0c59b5ac268068c88d9f38180cda51732235cadfb963ae5be352b4cffc39"
  says: "this contract's code, its immutable words zeroed, hashes to this"
  for: ["what", "evidence-1", "evidence-2", "justification", "action"]
- id: "same-code-twin"
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000788f61b9062d0e0a7ab5cceb1542451a6e7dbe3d00000000000000000000000000000000000000000000000000000000000003220000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000046d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004bb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c30000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000011e90000000000000000000000000000000000000000000000000000000000000020"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"}}
  is: "0x018a0c59b5ac268068c88d9f38180cda51732235cadfb963ae5be352b4cffc39"
  says: "so does the code of the contract the source lines are read at"
  for: ["what", "evidence-1", "evidence-2", "justification", "action"]
- id: "payout"
  source: "0x788f61b9062d0e0a7ab5cceb1542451a6e7dbe3d"
  file: "KoreBTCBridge.sol"
  line: 172
  has: "function submitPegIn("
  says: "the function that pays out"
  for: ["what", "evidence-1", "notes"]
- id: "relayer-only"
  source: "0x788f61b9062d0e0a7ab5cceb1542451a6e7dbe3d"
  file: "KoreBTCBridge.sol"
  line: 182
  has: "onlyRole(RELAYER_ROLE)"
  says: "only an account with the relayer role may send it"
  for: ["what", "evidence-2", "justification", "notes"]
- id: "recover"
  source: "0x788f61b9062d0e0a7ab5cceb1542451a6e7dbe3d"
  file: "KoreBTCBridge.sol"
  lines: [286, 287]
  has: "address signer = ethHash.recover(signatures[i]);"
  says: "each signer's signature is recovered with ECDSA"
  for: ["what", "evidence-1", "justification", "action"]
- id: "stranger"
  call: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  data: "0x253fd0c1111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "is missing role"
  says: "another account is refused before any signature is read"
  for: ["what", "evidence-2", "justification"]
- id: "admin-role"
  call: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"]
  is: true
  says: "0xf20c7a7e is an admin"
  for: ["notes", "admin"]
- id: "admin-no-relayer"
  call: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4", "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"]
  is: false
  says: "the admin does not hold the relayer role"
  for: ["notes", "action"]
- id: "threshold"
  call: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  fn: "threshold()(uint256)"
  is: 2
  says: "two signatures are needed"
  for: ["what", "evidence-1"]
- id: "name-relayer"
  call: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  data: "0x2f2ff15de2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
  is: "0x"
  says: "the admin can make another address the relayer"
  for: ["justification", "action", "evidence-2"]
- id: "drop-relayer"
  call: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  data: "0xd547741fe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
  is: "0x"
  says: "the admin can take the relayer role from an address"
  for: ["justification", "notes"]
- id: "name-admin"
  call: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  data: "0x2f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"
  is: "0x"
  says: "the admin can give its own role to another address"
  for: ["action", "notes"]
- id: "name-relayer-other"
  call: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  data: "0x2f2ff15de2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "is missing role"
  says: "nobody else can"
  for: ["justification"]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md"
  says: "the record of the fork run: forged signatures pay when sent with a relayer key too, and a new contract as the only relayer ends that"
  for: ["what", "justification", "evidence-2", "action", "notes"]
- id: "users-burn"
  source: "0x788f61b9062d0e0a7ab5cceb1542451a6e7dbe3d"
  file: "KoreBTCBridge.sol"
  line: 226
  has: "wKBTC.bridgeBurn(msg.sender, satoshis);"
  says: "a holder burns its own wrapped coins to get BTC back: the coins are users'"
  for: [whose, notes]
- id: no-signers
  call: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  fn: signerCount()(uint256)
  is: 0
  says: "no federation signer is listed at the block"
  for: [notes]
- id: mint-refused
  call: "0x61e8280a71caf6eb321c5a59a6cf266d2cf98e9a"
  data: "0x8c2a993e000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x228e764f4e54c52c67e2f3d45b0675076155437d"
  reverts: true
  says: "the bridge can't mint wKBTC until its admin gives it the right to"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: submitPegIn needs the relayer role and two ECDSA signers (same code as the verified twin, checked); the admin can name the relayer, a stranger can't: LOW as a setting that can name an account."
  claims: "bf273a553beaeac52e65f5f62d603082648d27220a661ad5e81b362aa083b7fa"
related: []
---

## What happens

This bridge mints wrapped KoreBTC when two federation signers approve a deposit with ECDSA, but only an account with its relayer role may send the approval. A quantum attacker who forges the signatures and also derives a relayer's key mints without a limit.

## Evidence

- [_verifyFederationQuorum](https://etherscan.io/address/0x788f61b9062d0e0a7ab5cceb1542451a6e7dbe3d#code) recovers each federation signature with ECDSA and needs two distinct signers.
- [submitPegIn](https://etherscan.io/address/0x788f61b9062d0e0a7ab5cceb1542451a6e7dbe3d#code) takes calls from the relayer role only. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md), forged signatures sent with a relayer's key paid a thief; with a new contract as the only relayer, they were refused.

## Reviewer notes

### Mechanism

submitPegIn (KoreBTCBridge.sol lines 172-203) requires RELAYER_ROLE (182), then two distinct holders of SIGNER_ROLE over pegInDigest (272-296), and mints wKBTC. No signer is listed at the block (signerCount is 0), and the bridge does not hold the token's minting role, so it cannot mint until its admin sets both up. settlePegOut uses the same checks and only records a settlement.

Rated LOW (exposure rubric, step 3; the census rule on #209, 2026-12-26: a setting that can name an account is LOW). The relayer role is a second lock that opens with an account's ECDSA key too, which can be recovered once that account has sent a transaction; so a forger with two signer keys and a relayer's takes everything. One grantRole call gives the role to any account, one revokeRole call takes it away, and nothing in the code limits which: the admin can give it, and its own role, to accounts with post-quantum authorisation. The signers' keys may then be forged without effect. The admin is a plain account, so it has to act before its key can be forged.

### Checks

- eth_getCode at block 26,724,900: 9,706 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,724,900: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x228e764f4e54c52c67e2f3d45b0675076155437d: not verified; Etherscan shows only a Similar Match of 0x788f61b9062d0e0a7ab5cceb1542451a6e7dbe3d, a lead
- value at block 26,724,900: 0.00 ETH + 0 priced tokens = $0
- Etherscan shows source for this address only as a Similar Match of 0x788f61b9062d0e0a7ab5cceb1542451a6e7dbe3d, which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- Role grants from creation to block 26,725,000 (XATU): the admin and pauser roles went to 0xf20c7a7e, and nobody was given the relayer role.
- The fork run added two test signers and gave the bridge the minting role before it could pay.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26724900.
- 2026-12-28: MEDIUM to LOW at step 3: first rated for the relayer's key being forgeable too, which the fork run shows; the admin can give that role to a post-quantum account by one call (the census rule on #209, 2026-12-26).
- 2026-12-28: a check now shows whose money it is (the census on #6115).
- 2026-12-29: screened for a reader: checks show that no signer is listed and that the bridge cannot mint yet (#209).
