---
id: multisigwalletv3-4fd9dba1-rotate-signer-before-migrating
format: 2
title: 'MultiSigWalletV3: replace a signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the signers can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  name: MultiSigWalletV3
  code: verified
  code_url: https://etherscan.io/address/0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8#code
  proxy_of: '0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8'
  copies: 41
  family: c69b7f5d207aa559d77f5611c681bdee
  upgradeable: 'no'
value:
  usd: 103854
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace a signer via its own migrate call or setSigner before its account takes real code; a delegated signer
  clears its delegation first.
evidence_level: source
checks:
- id: clone
  bytecode: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  has: 363d3d373d3d3d363d7343ffaa65fe273d2ef9edd78418091d41b1aa40e85af4
  says: the address is a minimal clone delegating to 0x43ffaa65…40e8
  for:
  - notes
- id: execute
  source: '0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8'
  file: src/multisig/MultiSigWalletV3.sol
  lines:
  - 72
  - 73
  has: address[] memory found = verifySignatures(transactionHash, v, r, s);
  says: execute checks the signatures before it makes the call
  for:
  - what
- id: ecdsa
  source: '0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8'
  file: src/multisig/MultiSigWalletV3.sol
  line: 130
  has: address signer = ecrecover(transactionHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: level
  source: '0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8'
  file: src/multisig/MultiSigWalletV3.sol
  lines:
  - 131
  - 132
  has: require(signaturesNeeded > 0 && signaturesNeeded <= r.length, "cosigner error");
  says: the recovered address must be a stored signer whose needed count is at most the number of signatures
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8'
  file: src/multisig/MultiSigWalletV3.sol
  line: 150
  has: function setSigner(address signer, uint8 signaturesNeeded) external authorized {
  says: setSigner adds, changes or removes a signer
  for:
  - action
  - evidence-2
  - justification
- id: authorized
  source: '0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8'
  file: src/multisig/MultiSigWalletV3.sol
  line: 183
  has: require(address(this) == msg.sender || signers[msg.sender] == 1, "not authorized");
  says: authorized means the wallet itself or a signer whose needed count is 1
  for:
  - action
  - evidence-2
- id: migrate
  source: '0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8'
  file: src/multisig/MultiSigWalletV3.sol
  lines:
  - 163
  - 166
  has: _setSigner(destination, signers[source]);
  says: migrate moves a signer's count to a new address and removes the old one
  for:
  - action
  - evidence-2
  - justification
- id: nocontract
  source: '0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8'
  file: src/multisig/MultiSigWalletV3.sol
  line: 170
  has: require(!Address.isContract(signer), "signer cannot be a contract");
  says: every signer change refuses an account with code, whether adding or removing it
  for:
  - action
  - evidence-2
  - what
- id: iscontract
  source: '0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8'
  file: src/utils/Address.sol
  line: 29
  has: return account.code.length > 0;
  says: any code at the account, a delegation included, counts as a contract
  for:
  - what
- id: migrate-ok
  call: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  data: '0xce5494bb0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xf9005f6500639ade2eca93d819ee938ea1b2e3ba'
  is: 0x
  says: a signer without code can migrate itself to a new address by its own call at the block
  for:
  - action
  - justification
- id: migrate-deleg
  call: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  data: '0xce5494bb0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772'
  reverts_with: signer cannot be a contract
  says: a signer with a delegation cannot migrate itself
  for:
  - action
- id: direct-set
  call: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  data: '0x0f43d67800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x29fe8914e76da5ce2d90de98a64d0055f199d06d'
  is: 0x
  says: the signer with count 1 can call setSigner directly
  for:
  - action
  - evidence-2
- id: remove-deleg
  call: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  fn: setSigner(address,uint8)()
  args:
  - '0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772'
  - 0
  from: '0x29fe8914e76da5ce2d90de98a64d0055f199d06d'
  reverts_with: signer cannot be a contract
  says: a signer with code cannot be removed
  for:
  - evidence-2
  - what
- id: count
  call: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  fn: signerCount()(uint16)
  is: 4
  says: the wallet has four signers
  for:
  - what
- id: lvl-29fe
  call: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  fn: signers(address)(uint8)
  args:
  - '0x29fe8914e76da5ce2d90de98a64d0055f199d06d'
  is: 1
  says: 0x29fe8914… signs alone
  for:
  - what
- id: lvl-f900
  call: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  fn: signers(address)(uint8)
  args:
  - '0xf9005f6500639ade2eca93d819ee938ea1b2e3ba'
  is: 2
  says: 0xf9005f65… needs two signatures
  for:
  - what
- id: lvl-4651
  call: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  fn: signers(address)(uint8)
  args:
  - '0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772'
  is: 2
  says: 0x4651e7d5… needs two signatures
  for:
  - what
- id: lvl-5a57
  call: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  fn: signers(address)(uint8)
  args:
  - '0x5a57dd9c623e1403af1d810673183d89724a4e0c'
  is: 2
  says: 0x5a57dd9c… needs two signatures
  for:
  - what
- id: code-29fe
  code: '0x29fe8914e76da5ce2d90de98a64d0055f199d06d'
  is: empty
  says: signer 0x29fe8914… has no code
  for:
  - notes
- id: code-f900
  code: '0xf9005f6500639ade2eca93d819ee938ea1b2e3ba'
  is: empty
  says: signer 0xf9005f65… has no code
  for:
  - notes
- id: code-4651
  code: '0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772'
  is: delegation
  says: signer 0x4651e7d5… holds an EIP-7702 delegation
  for:
  - evidence-3
  - what
- id: code-5a57
  code: '0x5a57dd9c623e1403af1d810673183d89724a4e0c'
  is: delegation
  says: signer 0x5a57dd9c… holds an EIP-7702 delegation
  for:
  - notes
- id: last-tx
  tx: '0xd886b081f88c78520f2e817dabdb33144d2607e2a8f272412b36fcb4a6abab13'
  to: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  ok: true
  says: a transaction to the wallet at block 26,305,539 succeeded
  for:
  - evidence-3
- id: signed-deleg
  logs: '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  topic: '0x64ada3f9bcd41ebd407b399dc401184273a19bc294825172626af05a15c95d25'
  from: 26305539
  to: 26305539
  has: 4651e7d54bd93b6acee700d9ec1e7dc382cf0772
  says: the Transacted event of that transaction lists the delegated signer 0x4651e7d5… among its signers
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4fd9dba1d53b7e6cc933a2fdd12b1c012a0654f6'
  is: '57550757287369598360'
  says: the wallet holds 57.55 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4fd9dba1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''stops counting'' is too broad. Only its signatures stop counting: authorized (line
    183) has no code check, so the count-1 signer 0x29fe8914, once its account has real code, still calls setSigner
    directly (it can add a fresh key at count 1 and keep the wallet). Say instead: ''A signer whose account takes
    real code can no longer sign, and it can no longer be removed, as the wallet refuses accounts with code; the
    signer that acts alone keeps its direct setSigner call. An EIP-7702 delegation  (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSigWalletV3 clone family (impl 0x43ff...40e8; 41 addresses, this the richest: 57.55 ETH).
    execute recovers each signature by ecrecover against stored signers with per-signer counts (one count-1 signer,
    three count-2; no ERC-1271; no direct fund-moving path). A signer with real code can no longer sign or be removed
    (_setSigner refuses accounts with code); the count-1 signer keeps its direct setSigner call; the others keep
    the wallet running. Re-rated LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected only to what-2''s ''stops
    counting'' overreach; the reader reworded and resubmitted ACCEPTED.'
related: []
---

## What happens

This wallet holds 57.55 ETH and runs a transaction when one designated signer, or any two of its four signers, sign it with ECDSA. A signer with real code can no longer sign or be removed (the wallet refuses accounts with code); the lone signer keeps direct setSigner. Delegations keep signing.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8#code) recovers each signature with ecrecover and requires a stored signer whose needed count is met.
- [setSigner and migrate](https://etherscan.io/address/0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8#code) replace signers but refuse accounts with code; the signer that may act alone can call setSigner directly.
- [A transaction](https://etherscan.io/tx/0xd886b081f88c78520f2e817dabdb33144d2607e2a8f272412b36fcb4a6abab13) on 2026-10-30 ran on two signatures, one from a signer with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The address is a 45-byte clone that delegates every call to MultiSigWalletV3 0x43ffaa65fe273d2ef9edd78418091d41b1aa40e8. execute (lines 70-77) hashes the call with the nonce and contract id and calls verifySignatures (125-137): each (v, r, s) is recovered with ecrecover (line 130), and the recovered address must be stored in signers with a needed count between 1 and the number of signatures given (132); no address may repeat. A passing call is then made with no gas cap (Address.sol line 35). At the block signerCount is 4: 0x29fe8914e76da5ce2d90de98a64d0055f199d06d needs 1 (it signs alone), and 0xf9005f6500639ade2eca93d819ee938ea1b2e3ba, 0x4651e7d54bd93b6acee700d9ec1e7dc382cf0772 and 0x5a57dd9c623e1403af1d810673183d89724a4e0c need 2. The last two hold EIP-7702 delegations (23 bytes of code), which EIP-8151 still recovers. Signers change by setSigner and migrate(source, destination) (authorized: the wallet itself through execute, or a signer whose count is 1), and by migrate(destination), which a signer sends for itself. All go through _setSigner, which refuses any account with code (line 170), both to add and to remove. So a signer that takes real code stops counting and also cannot be removed; one that holds a delegation today cannot be removed or migrate until it clears it.

### Checks

- Header facts: this address alone, at block 26,438,999; 41 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for signers with code: verifySignatures only recovers with ecrecover and reads signers (lines 129-134).
- Ruled out: a direct path for the same act (signed shortcut): no function moves the wallet's funds without signatures; checkExecution always reverts (line 67), and the authorized functions only change signers. A signer with count 1 that takes real code keeps calling setSigner directly (authorized checks only signers[msg.sender]), so it can add a new key, but its signatures on execute stop counting.
- Ruled out: an unused address: it holds 57.55 ETH and ran a transaction at block 26,305,539 that succeeded.
- Ruled out: the family replay 0x849c95cbe2299a5c0f77d15cb16090007c005ac5814f6faa8982d33b5fa7de66: it calls another copy, 0x66e17bb356d4f86da1feae8c449db0ded8ca0cd7, signed by 0x30055001a124a0008bd418fad7a4944813c1c433, which is not a signer here; not cited. It succeeds under EIP-8151 alone in the dossier, so nothing breaks with nobody migrating.
- Ruled out: copies: 41 addresses run this code; this card speaks of this address alone, the richest copy.
- Ruled out: the filed bulk card multisigwalletv4-0af55121-rotate-signer-before-migrating rates another wallet code LOW by an older rule; this card follows the migration-notice rule (INFORMATIONAL).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
