---
id: alicenetmultisigwallet-701e55cc-signed-shortcut-lost
format: 2
title: Alicenet multisig owners moving to real code must approve on chain
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it can still approve on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  name: AlicenetMultiSigWallet
  code: verified
  code_url: https://etherscan.io/address/0x701e55ccf6ba23706cdff5db26e30c72f5d59eff#code
  copies: 3
  family: 96b42e2b9bf8072a71b70c29baf96a0c
value:
  usd: 1985
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Have each owner approve with approveHash or execute the transaction itself once its account takes real code,
  or swap that owner out first.
evidence_level: source
checks:
- id: ecdsa
  source: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  file: '@safe-global/safe-contracts/contracts/Safe.sol'
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary owner signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  file: '@safe-global/safe-contracts/contracts/Safe.sol'
  line: 321
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: an owner counts if it sends the transaction or approved the hash on chain
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  file: '@safe-global/safe-contracts/contracts/Safe.sol'
  lines:
  - 342
  - 344
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner approves a hash by its own call
  for:
  - action
  - justification
- id: exec
  source: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  file: '@safe-global/safe-contracts/contracts/Safe.sol'
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures
  for:
  - what
- id: swap
  source: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  file: '@safe-global/safe-contracts/contracts/base/OwnerManager.sol'
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: the Safe itself can replace an owner
  for:
  - action
- id: version
  call: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  fn: VERSION()(string)
  is: 1.4.1
  says: the Safe is version 1.4.1
  for:
  - what
- id: threshold
  call: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owners must approve
  for:
  - what
  - whose
- id: owners
  call: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  fn: getOwners()(address[])
  is:
  - '0xf7e5e200bab35fc37ac2301c5f8c03de7830d289'
  - '0x756fb8ab1ad73aab71147df82cfdd54336859cc0'
  - '0x2e8302fda7c1d5936b6a629994f08c6af556e77a'
  - '0x73830cc77e2b2521e8a846a4e7bc10787957d6da'
  - '0x75259b1411870edca72529840bfb58ff7a7dbb24'
  says: five owners hold the Safe
  for:
  - what
  - whose
- id: nonce
  call: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  fn: nonce()(uint256)
  is: '17'
  says: the Safe has run 17 transactions
  for:
  - notes
- id: legacy1271
  bytecode: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  has: 20c13b0b
  says: the code holds the legacy ERC-1271 magic value
  for:
  - notes
- id: no1271
  selector: '0x701e55ccf6ba23706cdff5db26e30c72f5d59eff'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-701e55cc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AlicenetMultiSigWallet (SafeL2 1.4.1 deployment, not a proxy): 2 of 5 owners, all plain accounts;
    holds 1.1 ETH; no modules or guard; nonce 17. An owner whose account takes real code loses only its ECDSA signature;
    it can still approve on chain with approveHash or send the transaction itself, and the Safe can swapOwner. Moved
    rotate-signer-before-migrating LOW -> signed-shortcut-lost INFORMATIONAL PQ-19 (patterns.md step 3: a Safe owner''s
    approveHash). The Safe checks owner contracts only through the legacy isValidSignature(bytes,bytes). Refuter
    agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures ecrecovers owners (Safe.sol:329) and also counts approveHash/msg.sender owners (Safe.sol:321,342-344); 2-of-5 Safe 1.4.1, nonce 17"
  claims: "a61000faf5ff8bdc7eb819e55ccff0ad4a2c161760ab7662a4f5fcc003fb04d0"
related: []
---

## What happens

This 2-of-5 Safe 1.4.1 multisig runs a transaction when enough owners sign it with ECDSA. An owner whose account takes real code no longer counts by signature; an EIP-7702 delegation keeps working, and on-chain approval still counts.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x701e55ccf6ba23706cdff5db26e30c72f5d59eff#code) recovers each owner signature with ecrecover and also accepts an owner's on-chain approval.

## Reviewer notes

### Mechanism

execTransaction (Safe.sol 139-) increments the nonce and calls checkSignatures on the Safe transaction hash (line 172). checkNSignatures (274-335) walks the signatures: v=0 asks the owner contract through legacy isValidSignature(bytes,bytes) (magic 0x20c13b0b, line 315); v=1 accepts an owner that is msg.sender or has called approveHash (line 321); otherwise ecrecover (lines 325, 329). Each recovered address must be an owner in ascending order (line 331). approveHash (342-345) lets an owner approve a hash by its own call. Owners are changed by swapOwner/addOwnerWithThreshold/removeOwner, gated by authorized (self call through execTransaction). At the block: threshold 2, five owners, nonce 17; the two owners that signed recent transactions have no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: not affected by ERC-1271: v=0 asks only legacy isValidSignature(bytes,bytes) (0x20c13b0b); the final selector 0x1626ba7e is absent from the code, so a signer contract answering only final ERC-1271 would not count.
- Ruled out: a rotate-signer notice (old row): owners keep a direct on-chain path for the same act (approveHash, or executing themselves), so this is the signed-shortcut case.
- Ruled out: unused: nonce is 17 and the dossier's window shows three transactions in the last 90 days with recoveries of two owners.
- Ruled out: breaks by itself: recovery is a plain ecrecover with all gas forwarded; no gas constant (scan ec_gas_const null) and no replay fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
