---
id: multisigwallet-6745dde6-signed-shortcut-lost
format: 2
title: Multisig owners moving to real code must confirm by calling the wallet
status: confirmed
severity: INFORMATIONAL
justification: Only an owner's signed confirmation stops when its account takes real code; a direct confirmation
  still counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  name: MultiSigWallet
  code: verified
  code_url: https://etherscan.io/address/0x6745dde69632ea1820ad6781d0a49b9670472837#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have each owner confirm with confirmTransaction from its own account once that account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  file: MultiSigWallet.sol
  line: 231
  has: if (!isOwner[ecrecover(transactionHash, v[i], rs[i], rs[v.length + i])])
  says: each signature is recovered with ecrecover and the call reverts unless the address is an owner
  for:
  - evidence-1
  - justification
  - what
- id: add-recovered
  source: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  file: MultiSigWallet.sol
  line: 374
  has: addConfirmation(transactionHash, ecrecover(transactionHash, v[i], rs[i], rs[i + v.length]));
  says: confirmTransactionWithSignatures adds a confirmation for each recovered owner
  for:
  - evidence-1
  - what
- id: confirm-direct
  source: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  file: MultiSigWallet.sol
  lines:
  - 361
  - 367
  has: addConfirmation(transactionHash, msg.sender);
  says: confirmTransaction records the calling owner's confirmation without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: submit-direct
  source: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  file: MultiSigWallet.sol
  lines:
  - 335
  - 342
  has: confirmTransaction(transactionHash);
  says: submitTransaction adds a transaction and confirms it for the calling owner
  for:
  - evidence-2
  - what
- id: required
  call: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  fn: required()(uint256)
  is: '2'
  says: two confirmations are required
  for:
  - what
- id: owners-count
  storage: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the owners array holds three owners
  for:
  - what
  - whose
- id: owner-0
  storage: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x00000000000000000000000009697ddf0ef149977f4937c8b157e309f51136c2'
  says: the first owner is 0x09697ddf0ef149977f4937c8b157e309f51136c2
  for:
  - action
  - whose
- id: owner-1
  storage: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c'
  is: '0x000000000000000000000000e0eccd269b3619630302af44b87ee0ff28b570c4'
  says: the second owner is 0xe0eccd269b3619630302af44b87ee0ff28b570c4
  for:
  - action
  - whose
- id: owner-2
  storage: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85d'
  is: '0x000000000000000000000000d62b063b5f26f6b7912b28958d3c2cda1b4463f8'
  says: the third owner is 0xd62b063b5f26f6b7912b28958d3c2cda1b4463f8
  for:
  - action
  - whose
- id: owner-0-code
  code: '0x09697ddf0ef149977f4937c8b157e309f51136c2'
  is: empty
  says: the first owner's account has no code
  for:
  - action
- id: owner-1-code
  code: '0xe0eccd269b3619630302af44b87ee0ff28b570c4'
  is: empty
  says: the second owner's account has no code
  for:
  - action
- id: owner-2-code
  code: '0xd62b063b5f26f6b7912b28958d3c2cda1b4463f8'
  is: empty
  says: the third owner's account has no code
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6745dde69632ea1820ad6781d0a49b9670472837'
  is: '100000000000000000'
  says: the wallet holds 0.1 ETH
  for:
  - what
  - whose
- id: gas-forwarded
  bytecode: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  has: 61646e5a03f1
  says: ecrecover is called with all remaining gas minus 25,710, not a fixed amount
  for:
  - notes
- id: output-zeroed
  bytecode: '0x6745dde69632ea1820ad6781d0a49b9670472837'
  has: '604051600081526020016040526000604051602001'
  says: the code writes zero to the output word before the ecrecover call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6745dde6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 2-of-3 MultiSigWallet (verified): signed confirmations recover owners by ecrecover (lines 231, 374;
    all gas but 25,710, no ERC-1271), and an owner can still confirm directly (lines 361-367). Moved from rotate-signer-before-migrating
    to signed-shortcut-lost, PQ-19, INFORMATIONAL; the three owners have no code and are live; the wallet holds
    its own 0.1 ETH. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 MultiSigWallet (verified): signed confirmations recover owners by ecrecover (lines 231, 374; all gas but 25,710, no ERC-1271), and an owner can still confirm directly (lines 361-367). Moved ..."
  claims: "b718cbf9902a62f05af4ff00413be3916f820cef88b953288b7b3df044b9d043"
related: []
---

## What happens

This 2-of-3 multisig wallet holds 0.1 ETH and runs a transaction once two owners confirm it, by their own call or by ECDSA signatures passed in a call. An owner whose account takes real code stops counting by signature but still confirms by calling the wallet; an EIP-7702 delegation keeps working.

## Evidence

- [signaturesFromOwners](https://etherscan.io/address/0x6745dde69632ea1820ad6781d0a49b9670472837#code) recovers each signature with ecrecover and reverts unless the address is an owner.
- [confirmTransaction](https://etherscan.io/address/0x6745dde69632ea1820ad6781d0a49b9670472837#code) records the calling owner's confirmation with no signature.

## Reviewer notes

### Mechanism

confirmTransactionWithSignatures (lines 369-376) runs the modifier signaturesFromOwners (lines 229-234), which recovers every signature over the transaction hash with ecrecover and reverts unless isOwner holds the recovered address; it then adds a confirmation for each recovered owner and tries to execute. submitTransactionWithSignatures (lines 344-351) adds a transaction and does the same. Beside this, submitTransaction (lines 335-342) and confirmTransaction (lines 361-367) record the confirmation of msg.sender when it is an owner, with no signature. Under EIP-8151 an owner whose account has real code recovers to nothing, so its signature makes the call revert; its own call still confirms, if its new code can call the wallet. At the block the wallet has three owners, all accounts without code, and requires two; it holds 0.1 ETH. Owners are added and removed only by the wallet itself (addOwner, removeOwner, onlyWallet), so a change needs two owners' confirmations.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: every ecrecover call gets all remaining gas minus 25,710 (GAS - 0x646e), so the higher price breaks nothing with nobody migrating.
- Ruled out: a garbage address when the recovery returns nothing: the code zeroes the output word before the call, so an empty answer reads as address zero, which is not an owner, and the call reverts.
- Ruled out: an ERC-1271 path for owners with code: signaturesFromOwners has none (lines 229-234).
- Ruled out: a rotate-signer notice: an owner that takes real code loses only the signed path, since confirmTransaction and submitTransaction still take its own call, so this is a signed-shortcut notice rather than a key to rotate.
- Ruled out: upgradeability: the wallet has no proxy or upgrade path; its owners can only be changed by its own confirmed transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
