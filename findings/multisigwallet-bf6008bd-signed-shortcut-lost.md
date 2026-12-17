---
id: multisigwallet-bf6008bd-signed-shortcut-lost
format: 2
title: Multisig owners moving to real code lose their signed confirmation path
status: confirmed
severity: INFORMATIONAL
justification: An owner's signed confirmation stops when its account takes real code; a direct confirmation still
  counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  name: MultiSigWallet
  code: verified
  code_url: https://etherscan.io/address/0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have any owner whose account takes real code confirm transactions by calling the wallet directly.
evidence_level: source
checks:
- id: recover
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  line: 200
  has: if (!isOwner[ecrecover(transactionHash, v[i], rs[i], rs[v.length + i])])
  says: each signature is recovered with ecrecover and the call reverts unless the address is a stored owner
  for:
  - evidence-1
  - justification
  - what
- id: add-recovered
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  line: 343
  has: addConfirmation(transactionHash, ecrecover(transactionHash, v[i], rs[i], rs[i + v.length]));
  says: confirmTransactionWithSignatures adds a confirmation for each recovered owner
  for:
  - evidence-1
  - what
- id: confirm-sig
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  lines:
  - 338
  - 345
  has: function confirmTransactionWithSignatures(bytes32 transactionHash, uint8[] v, bytes32[] rs)
  says: confirmTransactionWithSignatures runs the owner-signature check and tries to execute
  for:
  - evidence-1
  - what
- id: confirm-direct
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  lines:
  - 330
  - 336
  has: addConfirmation(transactionHash, msg.sender);
  says: confirmTransaction records the calling owner's confirmation with no signature and tries to execute
  for:
  - action
  - evidence-2
  - justification
  - what
- id: submit-direct
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  lines:
  - 304
  - 311
  has: confirmTransaction(transactionHash);
  says: submitTransaction adds a transaction and confirms it for the calling owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: is-confirmed
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  lines:
  - 386
  - 397
  has: if (count == required)
  says: isConfirmed counts confirmations among the stored owners and returns true at required
  for:
  - evidence-3
  - what
- id: execute
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  lines:
  - 347
  - 357
  has: if (!txn.destination.call.value(txn.value)(txn.data))
  says: executeTransaction calls the destination once enough owners have confirmed
  for:
  - evidence-3
  - what
- id: add-owner
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  lines:
  - 249
  - 257
  has: function addOwner(address owner)
  says: addOwner adds an owner when the wallet itself calls it
  for:
  - notes
- id: remove-owner
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  lines:
  - 259
  - 274
  has: function removeOwner(address owner)
  says: removeOwner removes an owner when the wallet itself calls it
  for:
  - notes
- id: only-wallet
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  lines:
  - 192
  - 196
  has: if (msg.sender != address(this))
  says: onlyWallet accepts calls only from the wallet itself
  for:
  - notes
- id: create-coin
  source: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  file: MultiSigWallet.sol
  lines:
  - 445
  - 450
  has: CoinCreation(new DatCoin());
  says: createCoin is the wallet's only contract creation and is onlyWallet
  for:
  - notes
- id: required
  call: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  fn: required()(uint256)
  is: 2
  says: two confirmations are required
  for:
  - evidence-3
  - what
- id: owners-count
  storage: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the owners array holds three owners
  for:
  - evidence-3
  - what
- id: owner-0
  call: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  fn: isOwner(address)(bool)
  args:
  - '0x09697ddf0ef149977f4937c8b157e309f51136c2'
  is: true
  says: 0x09697ddf0ef149977f4937c8b157e309f51136c2 is a stored owner
  for:
  - evidence-3
- id: owner-1
  call: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  fn: isOwner(address)(bool)
  args:
  - '0xe0eccd269b3619630302af44b87ee0ff28b570c4'
  is: true
  says: 0xe0eccd269b3619630302af44b87ee0ff28b570c4 is a stored owner
  for:
  - evidence-3
- id: owner-2
  call: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  fn: isOwner(address)(bool)
  args:
  - '0xd62b063b5f26f6b7912b28958d3c2cda1b4463f8'
  is: true
  says: 0xd62b063b5f26f6b7912b28958d3c2cda1b4463f8 is a stored owner
  for:
  - evidence-3
- id: owner-0-code
  code: '0x09697ddf0ef149977f4937c8b157e309f51136c2'
  is: empty
  says: the first owner's account has no code at the block
  for:
  - evidence-3
- id: owner-1-code
  code: '0xe0eccd269b3619630302af44b87ee0ff28b570c4'
  is: empty
  says: the second owner's account has no code at the block
  for:
  - evidence-3
- id: owner-2-code
  code: '0xd62b063b5f26f6b7912b28958d3c2cda1b4463f8'
  is: empty
  says: the third owner's account has no code at the block
  for:
  - evidence-3
- id: zero-not-owner
  call: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  fn: isOwner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not an owner, so an empty recovery cannot pass the owner check
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: gas-forwarded
  bytecode: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  has: 61646e5a03f1
  says: each ecrecover call gets all remaining gas minus 25,710, not a fixed amount
  for:
  - notes
- id: output-zeroed
  bytecode: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  has: '604051600081526020016040526000604051602001'
  says: the code zeroes the output word before each ecrecover call
  for:
  - what
- id: txlist
  storage: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: four transactions have been submitted
  for:
  - notes
- id: nonce
  nonce: '0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9'
  is: 2
  says: the wallet's nonce is 2, so it has created at least one contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bf6008bd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to root issue signed-shortcut-lost (PQ-19, INFORMATIONAL): this 2-of-3 MultiSigWallet''s owner
    signatures stop counting once an owner''s account takes real code, but confirmTransaction and submitTransaction
    still confirm directly from the owner. At block 26,438,999 all three stored owners are accounts without code,
    required is 2, and the wallet has 4 submitted transactions and nonce 2, so it is in use. Matches the settled
    card 0x6745dde6 for the same code and owners; the owners'' ECDSA keys are a separate quantum-exposure lead named
    in ruled_out, and unpriced token holdings were not checked. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show signature path recovers ecrecover owners, direct confirm/submit works from owners; 2-of-3, owners code-less, wallet in use, no ERC-1271."
  claims: "95279cb6a64bbc083c669a9f9b317186acda2091d68ebb48dede9922e697dff7"
related: []
---

## What happens

This 2-of-3 multisig wallet executes a transaction once two stored owners confirm it, by calling the wallet or with ECDSA signatures. An owner whose account takes real code stops counting by signature but can still confirm by calling the wallet; an EIP-7702 delegation still recovers.

## Evidence

- [signaturesFromOwners](https://etherscan.io/address/0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9#code) recovers each signature with ecrecover and reverts unless the address is a stored owner.
- [confirmTransaction](https://etherscan.io/address/0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9#code) records the calling owner's confirmation with no signature.
- [The verified source](https://etherscan.io/address/0xbf6008bd7ac150e50fbb4efe6aa6af5ae47362b9#code) needs two confirmations from the three stored owners, which have no code at the block, and executes the call once confirmed.

## Reviewer notes

### Mechanism

signaturesFromOwners (MultiSigWallet.sol lines 198-203) reverts unless isOwner[ecrecover(transactionHash, v[i], rs[i], rs[v.length + i])] for every signature. confirmTransactionWithSignatures (lines 338-345) runs that modifier, adds a confirmation for each recovered owner and calls executeTransaction; submitTransactionWithSignatures (lines 313-320) adds a transaction first. Beside this, submitTransaction (lines 304-311) and confirmTransaction (lines 330-336) add the confirmation of msg.sender when isOwner[msg.sender], with no signature. executeTransaction (lines 347-357) runs destination.call when isConfirmed (lines 386-397) counts confirmations among the stored owners up to required (2). Under EIP-8151 ecrecover returns nothing once the recovered account has real code (a 7702 delegation still recovers), so that owner's signature makes the call revert; its own call still confirms, if its new code can call the wallet. addOwner and removeOwner (lines 249-274) are onlyWallet (lines 192-196), so owners change only through the wallet's own confirmed transaction; all three owners have no code at block 26,438,999. Four transactions were submitted and nonce 2, so createCoin ran.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: neither isValidSignature selector is in the code, and no recovering function asks the account itself (lines 198-203, 338-345).
- Ruled out: A fixed gas amount for the recovery: both ecrecover calls forward all remaining gas minus 25,710 (GAS - 0x646e), so the higher price breaks nothing with nobody migrating.
- Ruled out: A garbage address when the recovery returns nothing: the code zeroes the output word before each call, so an empty answer reads as address zero, which is not an owner, and the call reverts.
- Ruled out: A rotate-signer notice: an owner that takes real code loses only the signed path, since submitTransaction and confirmTransaction still take its own call; this is a signed-shortcut notice.
- Ruled out: Upgradeability: not a proxy, not upgradeable, no admin at the block; owners change only by the wallet's own confirmed transactions (addOwner and removeOwner are onlyWallet).
- Ruled out: A copy elsewhere: the dossier lists no other address running this code.
- Ruled out: Activity: four submitted transactions (transactionList length 4) and nonce 2, so createCoin ran at least once; the dossier records no calls in the last 90 days and holds no replay.
- Ruled out: The owners' ECDSA keys are also a quantum-exposure lead (a quantum computer could forge them); that is a separate issue and is not folded into this migration notice.
- Ruled out: Holdings: the tool reads 0 ETH and 0 priced tokens at the block; unpriced tokens and NFTs were not checked, so the card claims nothing about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
