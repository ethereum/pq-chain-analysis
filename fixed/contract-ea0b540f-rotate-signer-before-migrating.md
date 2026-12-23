---
id: contract-ea0b540f-rotate-signer-before-migrating
format: 2
title: Oracle keys must be replaced here before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an oracle key moves to real code; the registry's live admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea0b540f6a2d9df0f2d3556d7a9205f809672238'
  code: bytecode
  code_url: https://etherscan.io/address/0xea0b540f6a2d9df0f2d3556d7a9205f809672238#code
  proxy_of: '0x46b6062ad95239e30e3506f42147d5cca00b5f0e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before an oracle key's account moves to real code, add a new key with addOracle and remove the old one with
  removeOracle.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x46b6062ad95239e30e3506f42147d5cca00b5f0e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers a signature by a STATICCALL to the ecrecover precompile, forwarding all gas
  for:
  - justification
  - what
- id: prefix
  bytecode: '0x46b6062ad95239e30e3506f42147d5cca00b5f0e'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed hash carries the Ethereum signed-message prefix
  for:
  - what
- id: reg-slot
  storage: '0xea0b540f6a2d9df0f2d3556d7a9205f809672238'
  slot: '0x100'
  is: '0x00000000000000000000000063228048121877a9e0f52020834a135074e8207c'
  says: slot 0x100 of this proxy holds the registry address
  for:
  - evidence-2
  - what
- id: summon-ask
  bytecode: '0x46b6062ad95239e30e3506f42147d5cca00b5f0e'
  has: 6101005460405163e6b760c9
  says: summon (0xc02589e0) loads the registry from slot 0x100 and asks it 0xe6b760c9 about the recovered key, the
    target and the ids
  for:
  - evidence-2
  - what
- id: summon-oracle
  bytecode: '0x46b6062ad95239e30e3506f42147d5cca00b5f0e'
  has: 81612f385760405162461bcd60e51b815260206004820152601b60248201527f4d3a3a73756d6d6f6e3a206f7261636c6520666f7262696464656e0000000000
  says: 'summon reverts with ''M::summon: oracle forbidden'' when the registry''s first answer is false'
  for:
  - evidence-2
  - justification
  - what
- id: summon-mint
  bytecode: '0x46b6062ad95239e30e3506f42147d5cca00b5f0e'
  has: 600088815260fb602052604090819020805460ff191660049081179091559051631e2b10db60e01b81526001600160a01b03861691631e2b10db91613024
  says: after the checks summon marks the hash used and calls 0x1e2b10db on the target
  for:
  - what
- id: inbound-oracle
  bytecode: '0x46b6062ad95239e30e3506f42147d5cca00b5f0e'
  has: 4d3a3a696e626f756e643a206f7261636c6520666f7262696464656e
  says: the inbound path has its own 'oracle forbidden' check
  for:
  - notes
- id: export-oracle
  bytecode: '0x46b6062ad95239e30e3506f42147d5cca00b5f0e'
  has: 4d3a3a6578706f72743a206f7261636c6520666f7262696464656e
  says: the export path has its own 'oracle forbidden' check
  for:
  - notes
- id: no1271
  bytecode: '0x46b6062ad95239e30e3506f42147d5cca00b5f0e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector in the implementation
  for:
  - what
- id: no1271-legacy
  bytecode: '0x46b6062ad95239e30e3506f42147d5cca00b5f0e'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the implementation
  for:
  - what
- id: no1271-reg
  bytecode: '0xb654611f84a8dc429ba3cb4fda9fad236c505a1a'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the registry's implementation
  for:
  - what
- id: is-oracle
  call: '0x63228048121877a9e0f52020834a135074e8207c'
  fn: isOracle(address)(bool)
  args:
  - '0x606b18f9668161a7b2956d8247666a5e7871a1cf'
  is: true
  says: the registry lists 0x606b...a1cf as an oracle at the block
  for:
  - evidence-1
  - what
- id: oracle-list
  call: '0x63228048121877a9e0f52020834a135074e8207c'
  fn: oracles(bytes32)(address[])
  args:
  - '0x03b0ce3a3c09a347630b1f2803b77e8708cacbdb24f2f74961671eb476fbd57e'
  is:
  - '0x495e889d1a6ceb447a57dcc1c68410299392380c'
  - '0x8e3c2828358cc75d4cd729ae8c8f3c777845293e'
  - '0x606b18f9668161a7b2956d8247666a5e7871a1cf'
  says: the domain's oracle list holds three keys at the block
  for:
  - what
- id: ask-oracle
  call: '0x63228048121877a9e0f52020834a135074e8207c'
  data: '0xe6b760c9000000000000000000000000606b18f9668161a7b2956d8247666a5e7871a1cf000000000000000000000000710ddbaa47a4ccdc85a507a264865260e82c18ee000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  is: '000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: for this oracle, the target and id 0, the registry answers oracle, domain and asset allowed
  for:
  - what
- id: ask-other
  call: '0x63228048121877a9e0f52020834a135074e8207c'
  data: '0xe6b760c9000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000710ddbaa47a4ccdc85a507a264865260e82c18ee000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  is: '000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: for an unlisted key the registry answers false, so summon reverts
  for:
  - evidence-2
  - what
- id: oracle-code
  code: '0x606b18f9668161a7b2956d8247666a5e7871a1cf'
  is: empty
  says: the oracle key 0x606b...a1cf has no code at the block
  for:
  - evidence-1
- id: oracle2-code
  code: '0x8e3c2828358cc75d4cd729ae8c8f3c777845293e'
  is: empty
  says: the oracle key 0x8e3c...293e has no code at the block
  for:
  - notes
- id: tx
  tx: '0x424d065d4be9200825839bf16662a03c0bd4530c6da9b5581ae20216fb9706ec'
  to: '0xea0b540f6a2d9df0f2d3556d7a9205f809672238'
  ok: true
  says: a real summon to this proxy succeeded in block 24,680,742
  for:
  - evidence-1
- id: log
  logs: '0xea0b540f6a2d9df0f2d3556d7a9205f809672238'
  topic: '0xc95549c99532bfa5c818420454bf6fd4bb5319fb0e22a59ecdca5551fc4bb0ac'
  from: 24680742
  to: 24680742
  has: 606b18f9668161a7b2956d8247666a5e7871a1cf
  says: its summon event names 0x606b...a1cf, the address its signature recovers
  for:
  - evidence-1
- id: mint-ok
  call: '0x710ddbaa47a4ccdc85a507a264865260e82c18ee'
  data: '0x1e2b10db00000000000000000000000065a8f07bd9a8598e1b5b6c0a88f4779dbc077675000000000000000000000000606b18f9668161a7b2956d8247666a5e7871a1cf00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xea0b540f6a2d9df0f2d3556d7a9205f809672238'
  is: 0x
  says: the target accepts 0x1e2b10db from this proxy at the block
  for:
  - what
- id: mint-forbidden
  call: '0x710ddbaa47a4ccdc85a507a264865260e82c18ee'
  data: '0x1e2b10db00000000000000000000000065a8f07bd9a8598e1b5b6c0a88f4779dbc077675000000000000000000000000606b18f9668161a7b2956d8247666a5e7871a1cf00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'T::mint: forbidden'
  says: the target refuses the same mint call from another address
  for:
  - what
- id: add-sel
  selector: '0xb654611f84a8dc429ba3cb4fda9fad236c505a1a'
  fn: addOracle(bytes32,address)
  says: the registry's code has addOracle
  for:
  - action
- id: rm-sel
  selector: '0xb654611f84a8dc429ba3cb4fda9fad236c505a1a'
  fn: removeOracle(bytes32,address)
  says: the registry's code has removeOracle
  for:
  - action
- id: rm-gated
  call: '0x63228048121877a9e0f52020834a135074e8207c'
  fn: removeOracle(bytes32,address)(bool)
  args:
  - '0x03b0ce3a3c09a347630b1f2803b77e8708cacbdb24f2f74961671eb476fbd57e'
  - '0x606b18f9668161a7b2956d8247666a5e7871a1cf'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: is missing role 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: removeOracle needs the registry's ADMIN_ROLE
  for:
  - action
- id: admin-role
  call: '0x63228048121877a9e0f52020834a135074e8207c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x495e889d1a6ceb447a57dcc1c68410299392380c'
  is: true
  says: 0x495e...380c holds the registry's ADMIN_ROLE at the block
  for:
  - action
  - justification
- id: admin-rm
  call: '0x63228048121877a9e0f52020834a135074e8207c'
  fn: removeOracle(bytes32,address)(bool)
  args:
  - '0x03b0ce3a3c09a347630b1f2803b77e8708cacbdb24f2f74961671eb476fbd57e'
  - '0x606b18f9668161a7b2956d8247666a5e7871a1cf'
  from: '0x495e889d1a6ceb447a57dcc1c68410299392380c'
  is: true
  says: sent by 0x495e...380c, removeOracle of this key succeeds at the block
  for:
  - action
  - justification
- id: admin-add
  call: '0x63228048121877a9e0f52020834a135074e8207c'
  fn: addOracle(bytes32,address)(bool)
  args:
  - '0x03b0ce3a3c09a347630b1f2803b77e8708cacbdb24f2f74961671eb476fbd57e'
  - '0x000000000000000000000000000000000000dead'
  from: '0x495e889d1a6ceb447a57dcc1c68410299392380c'
  is: true
  says: sent by 0x495e...380c, addOracle of a new key succeeds at the block
  for:
  - action
  - justification
- id: admin-eoa
  code: '0x495e889d1a6ceb447a57dcc1c68410299392380c'
  is: empty
  says: the admin 0x495e...380c is an account without code
  for:
  - notes
- id: admin-live
  nonce: '0x495e889d1a6ceb447a57dcc1c68410299392380c'
  min: 1378
  says: the admin has sent at least 1,378 transactions and is live
  for:
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea0b540f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Summon and the contract''s other signed paths accept an ECDSA signature from any one of three oracle
    keys in registry 0x6322...207c, with no ERC-1271 path. The registry''s admin (a live account, ADMIN_ROLE) swaps
    keys with addOracle/removeOracle, both simulated at the block, and can already void held signatures by removing
    a key: PQ-17 INFORMATIONAL with no unfixed. Unverified implementation, candidate. Refuter agreed; no correction
    by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: summon recovers the signer by ecrecover and asks the registry, reverting 'oracle forbidden' (summon-ask, summon-oracle); the live code-less ADMIN_ROLE holder's addOracle and removeOracle succeed at the block."
  claims: "9a264e5cef34f404a3e31bfbd94b220e942b86fe598ecdb5a4eb7949e5733b12"
related: []
---

## What happens

This contract has a target contract mint tokens when a payload carries an ECDSA signature from an oracle key its registry lists; three keys are listed. An oracle key whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [A summon](https://etherscan.io/tx/0x424d065d4be9200825839bf16662a03c0bd4530c6da9b5581ae20216fb9706ec) in March 2026 carries a signature that recovers oracle key 0x606b…a1cf, which the registry lists.
- The [contract's code](https://etherscan.io/address/0x46b6062ad95239e30e3506f42147d5cca00b5f0e#code) is unverified; it asks its registry about the recovered key and reverts with 'oracle forbidden' if it is not listed.

## Reviewer notes

### Mechanism

Proxy 0xea0b...2238 (EIP-1967) runs unverified 0x46b6...5f0e. summon (0xc02589e0, body 0x1629) hashes the payload with the signed-message prefix (0x24c6), recovers the signer by STATICCALL to precompile 1 with all gas (0x4425), then 0x2dd0 checks the deadline, that the hash is unused (mapping slot 0xfb), and asks the registry in slot 0x100 (0x6322...207c) 0xe6b760c9(signer, target, ids), which returns (oracle, domain, asset); a false oracle answer reverts 'M::summon: oracle forbidden'. It then marks the hash and calls 0x1e2b10db on the target 0x710d...18ee, which refuses other callers ('T::mint: forbidden'). The inbound (0x2608) and export (0x3219) paths recover the same way and ask the registry 0x19a2e9c7(signer), reverting 'oracle forbidden'. At the block the domain 0x03b0...d57e lists 0x495e...380c, 0x8e3c...293e and 0x606b...a1cf; any one listed key passes. addOracle and removeOracle on the registry need its ADMIN_ROLE, held by 0x495e...380c, an account without code that has sent 1,378 transactions; eth_call from it of both succeeds at the block. The oracle 0x606b...a1cf was added in block 24,427,120 (tx 0xa892...fa00, sent by 0x495e...380c).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation, and 0x1626ba7e is not in the registry's code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x4424).
- Ruled out: a dormant path: at the block the registry allows this oracle, the target and id 0, and the target accepts the mint call from this proxy; no summon event was found in blocks 26,437,999 to 26,438,999, and use after March 2026 was not read.
- Ruled out: a break under EIP-8151 alone for the cited summon: it used 151,312 of a 230,520 gas limit, far above one more recovery's cost; no replay is on record.
- Ruled out: a rated finding for a signed summon someone already holds: each payload has a deadline, and the registry's admin, who added this oracle key and is itself a listed oracle, can already void pending signatures with removeOracle without migrating (eth_call succeeds at the block).
- Ruled out: changeSO's 'no consent' check reads a mapping at slot 0xfe and does not recover a signature at that point.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
