---
id: mneesmartwallet-834a788a-signed-shortcut-lost
format: 2
title: Owner with real code loses this wallet's signed operations, keeps direct calls
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the holder can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x834a788ab3d879956382a7e6425fad46dba1cc3b'
  name: MneeSmartWallet
  code: verified
  code_url: https://etherscan.io/address/0x361c9a7be56cbe7c5092b95567bc6bb921d46a0d#code
  proxy_of: '0x361c9a7be56cbe7c5092b95567bc6bb921d46a0d'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Call execute directly from the owner account once it moves to real code: signed user operations stop then.'
evidence_level: source
checks:
- id: userop-recover
  source: '0x361c9a7be56cbe7c5092b95567bc6bb921d46a0d'
  file: src/MneeSmartWallet.sol
  line: 241
  has: (address signer, ECDSA.RecoverError err,) = ECDSA.tryRecover(ethSignedMessageHash, userOp.signature);
  says: validateUserOp recovers the signer of the user operation with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: userop-cmp
  source: '0x361c9a7be56cbe7c5092b95567bc6bb921d46a0d'
  file: src/MneeSmartWallet.sol
  lines:
  - 247
  - 249
  has: if (signer != s_owner) {
  says: validation fails unless the recovered address equals the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyep
  source: '0x361c9a7be56cbe7c5092b95567bc6bb921d46a0d'
  file: src/MneeSmartWallet.sol
  lines:
  - 143
  - 146
  has: if (msg.sender != entryPoint()) {
  says: validateUserOp's modifier accepts only the EntryPoint as caller
  for:
  - what
- id: ep
  call: '0x834a788ab3d879956382a7e6425fad46dba1cc3b'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the wallet's EntryPoint is v0.7
  for:
  - what
  - justification

- id: sig
  source: '0x361c9a7be56cbe7c5092b95567bc6bb921d46a0d'
  file: src/MneeSmartWallet.sol
  line: 432
  has: address recovered = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(hash), signature);
  says: isValidSignature recovers the signer with ECDSA and answers the magic value for the owner
  for:
  - evidence-1
  - what
- id: recover
  source: '0x361c9a7be56cbe7c5092b95567bc6bb921d46a0d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which forwards all gas
  for:
  - what
- id: owner-set
  source: '0x361c9a7be56cbe7c5092b95567bc6bb921d46a0d'
  file: src/MneeSmartWallet.sol
  lines:
  - 206
  - 209
  has: s_owner = _owner;
  says: initialize writes the owner
  for:
  - what
- id: init-done
  call: '0x834a788ab3d879956382a7e6425fad46dba1cc3b'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0xf92ee8a9'
  says: 'initialize reverts InvalidInitialization: the wallet is already initialized'
  for:
  - what
- id: owner-read
  call: '0x834a788ab3d879956382a7e6425fad46dba1cc3b'
  fn: s_owner()(address)
  is: '0x04909DBd23BCe3e816156211D3CF56F6A3a4C998'
  says: the wallet's owner at the block
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x04909dbd23bce3e816156211d3cf56f6a3a4c998'
  is: empty
  says: the owner has no code at the block
  for:
  - whose
- id: gate
  source: '0x361c9a7be56cbe7c5092b95567bc6bb921d46a0d'
  file: src/MneeSmartWallet.sol
  line: 152
  has: if (msg.sender != entryPoint() && msg.sender != s_owner) {
  says: execute and executeBatch accept the EntryPoint or the owner as caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-owner
  call: '0x834a788ab3d879956382a7e6425fad46dba1cc3b'
  data: '0xb61d27f60000000000000000000000008ccedbae4916b79da7f3f612efb2eb93a2bfd6cf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000004909dbd23bce3e816156211d3cf56f6a3a4c998000000000000000000000000000000000000000000000000058d15e17628000000000000000000000000000000000000000000000000000000000000'
  from: '0x04909dbd23bce3e816156211d3cf56f6a3a4c998'
  is: 0x
  says: the owner's direct execute, moving the 0.4 MNEE to itself, succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x834a788ab3d879956382a7e6425fad46dba1cc3b'
  data: '0xb61d27f60000000000000000000000008ccedbae4916b79da7f3f612efb2eb93a2bfd6cf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000004909dbd23bce3e816156211d3cf56f6a3a4c998000000000000000000000000000000000000000000000000058d15e17628000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x250d83d3'
  says: the same call from another sender reverts MneeSmartWallet__Unauthorized
  for:
  - evidence-2
  - what
- id: mnee
  call: '0x8ccedbae4916b79da7f3f612efb2eb93a2bfd6cf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x834a788ab3d879956382a7e6425fad46dba1cc3b'
  is: '400000000000000000'
  says: the wallet holds 0.4 MNEE (18 decimals), its owner's money
  for:
  - evidence-2
  - whose
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x834a788ab3d879956382a7e6425fad46dba1cc3b'
  - '0'
  is: '3'
  says: the EntryPoint has run three user operations of this wallet
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched in the transaction
  for:
  - what
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: 0x
  says: EntryPoint v0.7 handleOps accepts a coded caller (Multicall3), so an owner can send its own operation
  for:
  - what
  - justification
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-834a788a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MNEE smart wallet clone; PQ-19, INFORMATIONAL, unfixed: no-vouch. The owner''s signed operations
    are recovered in ERC-4337 validation; its direct execute still moves the 0.4 MNEE. The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and isValidSignature compare ECDSA with s_owner, written only by the locked initializer; execute accepts the owner directly."
  claims: "2b27924c06df4d799cc3ac99b61d8d607dc6cafcb31e3526f07fcba2728a3038"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its wallet runs first and vouches for the signature; the owner is its sender."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the holder can bundle its own operation, so its wallet vouches first.; checks re-ran on the node at the block"
  claims: "97db60aec212374d7d0f5c742368b254016bc67f5849b820feffbb9e9b695880"

related: []
---

## What happens

This wallet runs user operations from EntryPoint v0.7 and answers signed messages when ECDSA recovers its owner. If the owner's account takes real code, the owner can bundle its own operation, so its wallet vouches; it can also call execute directly.

## Evidence

- In the [verified source](https://etherscan.io/address/0x361c9a7be56cbe7c5092b95567bc6bb921d46a0d#code), validateUserOp and isValidSignature compare an ECDSA recovery with the owner; execute also accepts the owner as caller.
- [This wallet](https://etherscan.io/address/0x834a788ab3d879956382a7e6425fad46dba1cc3b) holds 0.4 MNEE, has run three user operations, and its owner's direct call to execute succeeds.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of MneeSmartWallet 0x361c9a7b..., initialized: s_owner is the EOA 0x04909dbd... (no code, nonce 0), and initialize reverts InvalidInitialization. s_owner is written in initialize (line 208) and nowhere else in the source. validateUserOp (lines 232-252) is onlyEntryPoint (EntryPoint v0.7 0x0000000071727De22E5E9d8BAf0edAc6f37da032, lines 143-148 and 417-419); it recovers the EIP-191 hash of userOpHash with OpenZeppelin tryRecover (Solidity ecrecover, all gas, ECDSA.sol line 190) and fails validation unless the result equals s_owner. isValidSignature (lines 431-439) recovers with ECDSA.recover and returns the magic value only for s_owner. The holder can send EntryPoint v0.7 handleOps itself (check handleops-open), so its coded wallet runs first and vouches for the signature: covered by the amended EIP-8151. execute and executeBatch are onlyEntryPointOrOwner (line 152): at the block an eth_call of execute (a transfer of the 0.4 MNEE to the owner) from the owner returns, and the same call from another sender reverts MneeSmartWallet__Unauthorized. So the owner loses user operations and ERC-1271 signatures and keeps the direct call; nothing locks. The EntryPoint nonce of the wallet is 3, so the signed path has been used, and it is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old root issue (a wallet's fixed owner that locks): execute and executeBatch accept the owner as caller (line 152), and the owner's direct call succeeds at the block, so this is a lost signed shortcut, not a lock.
- Covered by the amended text: The holder can send EntryPoint v0.7 handleOps itself (check handleops-open), so its coded wallet runs first and vouches for the signature: covered by the amended EIP-8151.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: validateUserOp and isValidSignature only compare ECDSA recoveries (lines 241-251, 432-434).
- Ruled out: a fixed gas amount: OpenZeppelin tryRecover uses Solidity ecrecover, which forwards all gas (ECDSA.sol line 190).
- Ruled out: unused implementation: this address is an initialized clone with an owner, 0.4 MNEE and an EntryPoint nonce of 3; the implementation 0x361c9a7b... is a separate row.
- Ruled out: a 2,300-gas exit: execute forwards value with a plain call (line 472), and tokens leave by the owner's own call.
- Ruled out: the intent registry 0x8ce10b9c... can call executeBatchIntentTransfer and the commitment functions (onlyRegistry); that path checks no signature in this contract, and committed MNEE is 0 at the block.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
