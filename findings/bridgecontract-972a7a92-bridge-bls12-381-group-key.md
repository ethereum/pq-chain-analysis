---
id: bridgecontract-972a7a92-bridge-bls12-381-group-key
format: 2
title: Gonka bridge trusts one BLS12-381 group key a quantum attacker could break
status: confirmed
severity: CRITICAL
justification: "A forged group key pays out the locked tokens, and can keep the owner from ever closing the bridge or changing the key."
category: classical-exposure
pattern: PQ-6
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x972a7a92d92796a98801a8818bcf91f1648f2f68'
  name: BridgeContract
  project: gonka
  code: verified
  code_url: https://etherscan.io/address/0x972a7a92d92796a98801a8818bcf91f1648f2f68#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d806d0e3c7df74c14a49d58de98c189614e1768'
value:
  usd: 883928
  whose: users
  basis: held
activity:
  txs_90d: 8848
impact: funds-loss
action: "Sign the locked tokens over to a bridge that checks post-quantum signatures, and stop using this one."
evidence_level: source
checks:
- id: c1
  source: '0x972a7a92d92796a98801a8818bcf91f1648f2f68'
  file: BridgeContract.sol
  line: 1257
  has: address constant BLS12_PAIRING = 0x000000000000000000000000000000000000000F;       // BLS12_PAIRING_CHECK
  says: The contract uses the EIP-2537 BLS12-381 pairing precompile.
  for:
  - justification
- id: c2
  source: '0x972a7a92d92796a98801a8818bcf91f1648f2f68'
  file: BridgeContract.sol
  line: 1258
  has: address constant BLS12_MAP_FP_TO_G1 = 0x0000000000000000000000000000000000000010;  // BLS12_MAP_FP_TO_G1
  says: The contract uses the EIP-2537 map-to-G1 precompile.
  for:
  - evidence-3
- id: c3
  source: '0x972a7a92d92796a98801a8818bcf91f1648f2f68'
  file: BridgeContract.sol
  line: 1754
  has: (bool success, bytes memory result) = BLS12_PAIRING.staticcall(pairingInput);
  says: Signature verification calls the BLS12-381 pairing precompile.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c4
  source: '0x972a7a92d92796a98801a8818bcf91f1648f2f68'
  file: BridgeContract.sol
  line: 1769
  has: (bool ok, bytes memory out) = BLS12_MAP_FP_TO_G1.staticcall(fp);
  says: The message hash is mapped to G1 via the precompile.
  for:
  - evidence-3
  - what
- id: c5
  source: '0x972a7a92d92796a98801a8818bcf91f1648f2f68'
  file: BridgeContract.sol
  line: 1031
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: The contract has a single Ownable owner.
  for:
  - justification
- id: pair
  source: '0x972a7a92d92796a98801a8818bcf91f1648f2f68'
  file: BridgeContract.sol
  has: e(signature, G2) * e(-H(m), pubkey) == 1
  line: 1745
  says: Signature validity is a BLS pairing equation against the group public key.
  for:
  - evidence-1
  - what
- id: g2key
  source: '0x972a7a92d92796a98801a8818bcf91f1648f2f68'
  file: BridgeContract.sol
  has: mapping(uint64 => GroupKey) public epochGroupKeys;
  line: 1242
  says: Epoch G2 group public keys are stored publicly on-chain.
  for:
  - evidence-2
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x972a7a92d92796a98801a8818bcf91f1648f2f68'
  is: '3464377993301292'
  says: the contract holds this ETH at the block, the funds it pays out to its users
  for:
  - whose
- id: "owner-key-set"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  lines: [1346, 1349]
  has: ") external onlyOwner onlyAdminControl {"
  says: "the owner can install a group key only while the bridge is closed"
  for: [justification, action, notes]
- id: "close-needs-idle"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  lines: [1606, 1607]
  has: "if (block.timestamp - epochMeta.submissionTimestamp <= TIMEOUT_DURATION) {"
  says: "within 30 days of an epoch nobody can close it"
  for: [justification, action, notes]
- id: "signers-reset-clock"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  line: 1426
  has: "require(_verifyTransitionSignature(prevGroupKeyStruct, newGroupKeyStruct, validationSig, epochId - 1), \"Invalid transition signature\");"
  says: "whoever signs with the latest group key can submit a new epoch"
  for: [justification, action, notes]
- id: "clock-restarts"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  line: 1434
  has: "submissionTimestamp: uint64(block.timestamp),"
  says: "each new epoch starts the 30 days again"
  for: [justification, action, notes]
- id: "any-stored-epoch"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  line: 1453
  has: "GroupKey memory groupKeyStruct = epochGroupKeys[cmd.epochId];"
  says: "withdraw takes the key of any stored epoch, not only the latest"
  for: [notes, what]
- id: "in-use"
  call: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  fn: "epochMeta()(uint64,uint64,uint8,uint120)"
  is: [462, 1795024859, 1, 0]
  at: 26716000
  says: "the bridge is open and its latest key is of epoch 462"
  for: [justification, action, notes]
- id: "block-run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2e90895877ee49d74ca89296b3890e5380ada107/gonka-bridges/README.md"
  says: "on a fork, one new epoch from the latest key's holder stops the owner from closing the bridge or setting a key"
  for: [justification, action, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds this ETH at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "74512f0a1d0cab0815dfa450718fa31dbc4a3be5ebac7cee5dc4f0cac60b099e"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: 20 checks pass; withdraw and mint verify the epoch BLS12-381 group key, and the fork log shows one new epoch blocks the owner from closing or resetting the key."
  claims: "13eb613e8f402830ed3555b0c62a3947db391a7bb5cb356c267a792d56d7979d"
related: []
---

## What happens

The bridge releases locked tokens and mints WGNK when a BLS12-381 signature checks against a stored epoch group key. A quantum attacker who recovers that key's secret can sign withdrawals and mints on their own.

## Evidence

- [_verifyBLSSignature](https://etherscan.io/address/0x972a7a92d92796a98801a8818bcf91f1648f2f68#code) accepts a message when the BLS12-381 pairing check against the group key passes.
- [epochGroupKeys](https://etherscan.io/address/0x972a7a92d92796a98801a8818bcf91f1648f2f68#code) stores each epoch's 256-byte G2 public key on-chain.
- [_mapMessageToG1](https://etherscan.io/address/0x972a7a92d92796a98801a8818bcf91f1648f2f68#code) hashes the message to G1 with the EIP-2537 precompile.

## Reviewer notes

### Mechanism

withdraw(WithdrawalCommand) and mintWithSignature(MintCommand) look up epochGroupKeys[cmd.epochId] (line 1242) and call _verifyBLSSignature (line 1730). It maps keccak256(message) to G1 via BLS12_MAP_FP_TO_G1 (0x10, line 1769), negates it, and checks e(sig, G2) * e(-H(m), groupKey) == 1 with BLS12_PAIRING (0x0f, line 1754). The group key is public on-chain, so recovering its discrete log lets an attacker forge withdrawals of any token or ETH and mint WGNK. submitGroupKey accepts epoch n+1's key when signed by epoch n's key, so a forged key also lets the attacker install their own next key. The owner (transferOwnership, line 1031) can set keys only in ADMIN_CONTROL and cannot change the scheme; the contract has no upgrade path.

No fix can be counted on. The owner can only install another BLS key, and only while the bridge is closed. It can close the bridge only after 30 days without a new epoch. Whoever holds the latest group key, a forger too, can submit an epoch and start the 30 days again. Run on a fork from block 26,716,000: after one such epoch the owner could neither close the bridge nor set a key. The last epoch at that block was 38 days old, so its owner could have closed it then; the next epoch ends that chance. Users can take nothing out without the group's signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No proxy or upgrade function; owner cannot replace the BLS verification.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-26: MEDIUM to CRITICAL (step 3): the owner has no lever a forger can't block, so the way out needs the forgeable group's own signature (the owner's census session, #5633).
