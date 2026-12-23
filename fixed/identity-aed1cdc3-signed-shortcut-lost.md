---
id: identity-aed1cdc3-signed-shortcut-lost
format: 2
title: Ambire Identity loses signed execute if its EOA signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only the signed path; the privileged signer can still call executeBySender directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xaed1cdc35085149f49a57e026d45d6b75d709f7b"
  name: "Identity"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaed1cdc35085149f49a57e026d45d6b75d709f7b#code
  proxy_of: "0x2a2b85eb1054d6f0c6c2e37da05ed3e5fea684ef"
  copies: 36
  family: "0xce58eef135585ae9ba97cba1415f8b4e53176078d3adebc5cff0378be15d5d9b"
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call executeBySender directly, or set a new privileged signer through a self-call, before the current signer's account takes real code.
evidence_level: source
checks:
- id: cloneaddr
  bytecode: "0xaed1cdc35085149f49a57e026d45d6b75d709f7b"
  has: "2a2b85eb1054d6f0c6c2e37da05ed3e5fea684ef"
  says: the clone's embedded target is the Identity implementation
  for:
  - notes
- id: clonecode
  code: "0xaed1cdc35085149f49a57e026d45d6b75d709f7b"
  is: contract
  bytes: 45
  says: a 45-byte EIP-1167 clone, not an EIP-7702 delegation
  for:
  - notes
- id: privileged
  call: "0xaed1cdc35085149f49a57e026d45d6b75d709f7b"
  fn: privileges(address)(bytes32)
  args:
  - "0xe6722e5bb6694f0e4f9b457b72ba3ec99a9202dd"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: this clone privileges one EOA signer, with the plain (non-special) value
  for:
  - justification
  - what
  - whose
- id: signer-code
  code: "0xe6722e5bb6694f0e4f9b457b72ba3ec99a9202dd"
  is: delegation
  target: "0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d"
  says: the signer is a key-held account with an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: "0xe6722e5bb6694f0e4f9b457b72ba3ec99a9202dd"
  is: 9
  says: the signer has sent transactions
  for:
  - notes
- id: nonce
  call: "0xaed1cdc35085149f49a57e026d45d6b75d709f7b"
  fn: nonce()(uint256)
  is: "1"
  says: one signed execute has already run on this clone
  for:
  - evidence-3
  - notes
- id: recover-call
  source: "0x2a2b85eb1054d6f0c6c2e37da05ed3e5fea684ef"
  file: Identity.sol
  line: 199
  has: address signer = SignatureValidator.recoverAddrImpl(hash, signature, true);
  says: execute recovers the signer through SignatureValidator
  for:
  - evidence-1
  - what
- id: recover-ecrecover
  source: "0x2a2b85eb1054d6f0c6c2e37da05ed3e5fea684ef"
  file: Identity.sol
  line: 86
  has: address signer = ecrecover(hash, v, r, s);
  says: for an EIP712 or EthSign signature, the only kind this signer has ever used, recovery is plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: privcheck
  source: "0x2a2b85eb1054d6f0c6c2e37da05ed3e5fea684ef"
  file: Identity.sol
  line: 200
  has: require(privileges[signer] != bytes32(0), 'INSUFFICIENT_PRIVILEGE');
  says: execute accepts the recovered signer only if it is privileged
  for:
  - evidence-1
  - what
- id: executebysender-src
  source: "0x2a2b85eb1054d6f0c6c2e37da05ed3e5fea684ef"
  file: Identity.sol
  line: 213
  has: require(privileges[msg.sender] != bytes32(0), 'INSUFFICIENT_PRIVILEGE');
  says: executeBySender accepts the same privileged address directly as caller, with no signature at all
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-sender-signer
  call: "0xaed1cdc35085149f49a57e026d45d6b75d709f7b"
  fn: executeBySender((address,uint256,bytes)[])()
  args:
  - - - "0x000000000000000000000000000000000000dead"
      - 0
      - "0x"
  from: "0xe6722e5bb6694f0e4f9b457b72ba3ec99a9202dd"
  is: 0x
  says: the privileged signer can call executeBySender directly, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-sender-other
  call: "0xaed1cdc35085149f49a57e026d45d6b75d709f7b"
  fn: executeBySender((address,uint256,bytes)[])()
  args:
  - - - "0x000000000000000000000000000000000000dead"
      - 0
      - "0x"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: INSUFFICIENT_PRIVILEGE
  says: a non-privileged caller cannot call executeBySender
  for:
  - evidence-2
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xaed1cdc35085149f49a57e026d45d6b75d709f7b"
  is: "643254436600000"
  says: the clone holds 0.00064 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-19
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers the privileged signer by ecrecover (lines 199-200, 86); executeBySender (lines 211-213) accepts the same signer as caller with no signature, checked on chain."
  claims: "a3f2045ca6d50afe5ad3fb6e51c612f8fdea273ca90a6387d4809e38d710128f"
related: []
---

## What happens

This Ambire Identity clone runs a signed batch only if execute recovers its one privileged signer, a plain address, by ECDSA. If that signer's account takes real code, execute fails, but the same signer can still call executeBySender directly, with no signature at all.

## Evidence

- [execute](https://sourcify.dev/server/repo-ui/1/0x2a2b85eb1054d6f0c6c2e37da05ed3e5fea684ef) recovers its signer by plain ECDSA and checks it against a stored privilege.
- [executeBySender](https://sourcify.dev/server/repo-ui/1/0x2a2b85eb1054d6f0c6c2e37da05ed3e5fea684ef) accepts the same privileged address directly as caller, with no signature at all.
- The [clone's one privileged signer](https://etherscan.io/address/0xe6722e5bb6694f0e4f9b457b72ba3ec99a9202dd) is a key-held account with an EIP-7702 delegation, which still recovers under EIP-8151.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of Identity 0x2a2b85eb1054d6f0c6c2e37da05ed3e5fea684ef, bootstrapped (at construction, not through a mapping-array constructor call) with one privileged signer, 0xe6722e5bb6694f0e4f9b457b72ba3ec99a9202dd, holding the plain privilege value (1), not the "special data" value some of this family's other rows use for a contract-based policy manager. execute (Identity.sol, lines 189-208) builds a replay-protected hash and recovers its signer through SignatureValidator.recoverAddrImpl (line 199); for the EIP712 and EthSign signature modes, the only modes a plain address can use, that function ends in a plain ecrecover (line 86), then execute requires the recovered signer to be privileged (line 200, non-zero). executeBySender (lines 211-221) skips all of that: it requires only that msg.sender itself be privileged (line 213), with no signature step, so the same signer can act directly, forever, regardless of what code its own address runs. Confirmed live: the signer's own account already carries an EIP-7702 delegation (nonce 9), which keeps recovering under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,590,000. The family (36 rows) is not uniform in whom it privileges: of the 18 distinct addresses read (18 of the 36 rows deduplicated; the other 18 have no code yet and hold nothing), the family's two richest, 0x864acd1b ($1,651) and 0xcf81789c ($1,010), along with 0x43d25ab9, 0x7f542f0c and 0x9afcc81d, all privilege the same contract-based policy manager 0xff3f6d14 with a non-plain "special data" value, through its own isValidSignature (ERC-1271), never ecrecover. Four other deployed rows (0xaed1cdc3, this one; 0x515365883; 0xb980a766; 0x3b4811975) privilege a plain EOA instead, confirmed by recovering the signer of each clone's own bootstrap execute() call and matching it against the exact storage slot the deployment transaction wrote. Among these four EOA-privileged rows, this one is the richest ($1 per review/sweeps/post-snapshot-values.tsv; the other three hold $0).
- Ruled out: a wallet fully locked by its stored key (PQ-17): executeBySender is a direct, unsigned call the same privileged address can always make, confirmed on chain (the signer succeeds, a non-privileged address reverts).
- Ruled out: an ERC-1271 route for this row: this signer's privilege is the plain value (1); recoverAddrImpl's EIP712/EthSign branch, the only modes a plain address's signature can use, is pure ecrecover with no ERC-1271 call.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: an unset signer: privileges(signer) returns 1, non-zero.

### History

- 2026-12-09: filed as the parent of the family's not-uniform EOA-privileged rows (the richest such account), from the verified source and reads at block 26,590,000; the richest account overall, 0x864acd1b, privileges only a contract (separate read, not affected).
