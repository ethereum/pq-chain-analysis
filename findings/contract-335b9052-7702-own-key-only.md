---
id: contract-335b9052-7702-own-key-only
format: 2
title: Wallet-core account's funds lock if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes real code; its EIP-7702 delegation keeps working, and the holder
  can act first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x335b9052e44676ede5f12ca6cc502a0336d0801d'
  code: verified
  code_url: https://etherscan.io/address/0x6b483be98d5fca84d51dff932ec1b87a9921f756#code
  copies: 1
value:
  usd: 29
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell the holder to keep the EIP-7702 delegation, or enable a validator that does not use its key, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x335b9052e44676ede5f12ca6cc502a0336d0801d'
  is: delegation
  target: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  says: the account's code is an EIP-7702 delegation to WalletCore
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x335b9052e44676ede5f12ca6cc502a0336d0801d'
  is: 15
  says: 'the account''s nonce is 15: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x335b9052e44676ede5f12ca6cc502a0336d0801d'
  is: '10927157429891552'
  says: the account holds 0.0109 ETH
  for:
  - evidence-3
  - what
  - whose
- id: usd1
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x335b9052e44676ede5f12ca6cc502a0336d0801d'
  is: '9597737451009441454'
  says: the account holds 9.6 USD1
  for:
  - evidence-3
- id: domain
  source: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  file: src/WalletCore.sol
  line: 20
  has: contract WalletCore is
  says: the delegate is the verified WalletCore contract
  for:
  - what
- id: self
  source: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  file: src/lib/WalletCoreLib.sol
  lines:
  - 57
  - 58
  has: return _validateSelf(typedDataHash, validationData);
  says: validator address(1) takes the own-key check
  for:
  - evidence-1
  - what
- id: own
  source: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  file: src/lib/WalletCoreLib.sol
  lines:
  - 79
  - 80
  has: return recoveredSigner == address(this);
  says: the own-key check recovers the ECDSA signer and requires it to be the account itself
  for:
  - evidence-1
  - justification
  - what
- id: valcall
  source: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  file: src/lib/WalletCoreLib.sol
  line: 60
  has: try IValidator(validator).validate(typedDataHash, validationData) {
  says: any other validator is asked to validate instead
  for:
  - evidence-1
  - what
- id: gate
  source: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  file: src/ValidationLogic.sol
  line: 147
  has: if (!isValid) revert Errors.InvalidSignature();
  says: a batch reverts unless the signature check passes
  for:
  - evidence-1
  - what
- id: sess
  source: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  file: src/ExecutorLogic.sol
  line: 80
  has: if (!isValid) revert Errors.InvalidSignature();
  says: a session signature goes through the same check
  for:
  - evidence-1
- id: erc1271
  source: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  file: src/WalletCore.sol
  lines:
  - 151
  - 152
  has: if (recovered == address(this)) return MAGIC_VALUE;
  says: ERC-1271 replies first accept the account's own ECDSA key, then only an enabled validator
  for:
  - evidence-1
- id: addval
  source: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  file: src/WalletCore.sol
  lines:
  - 128
  - 132
  has: _addValidator(validatorImpl, immutableArgs);
  says: the account itself can add a validator
  for:
  - action
- id: setstat
  source: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  file: src/ValidationLogic.sol
  line: 58
  has: getMainStorage().setValidatorStatus(createdAddress, true);
  says: adding a validator sets its flag in the account's storage contract
  for:
  - action
- id: ms
  call: '0x335b9052e44676ede5f12ca6cc502a0336d0801d'
  fn: getMainStorage()(address)
  is: '0x956d505b322798f4901ee11a649393d17b3c38ba'
  says: the account's storage contract is 0x956d...38ba
  for:
  - evidence-2
- id: msowner
  call: '0x956d505b322798f4901ee11a649393d17b3c38ba'
  fn: getOwner()(address)
  is: '0x335b9052e44676ede5f12ca6cc502a0336d0801d'
  says: the storage contract's owner is the account
  for:
  - action
  - evidence-2
- id: vv
  bytecode: '0x4be37e398bb78cbd003c06724f1820aada59e6db'
  has: 5b6001600160a01b0381166001148015906101d157506001600160a01b0381165f9081526001602052604090205460ff16155b156101fd57
  says: a validator must be address(1) or carry the flag the account set
  for:
  - evidence-2
  - what
- id: vvrev
  call: '0x956d505b322798f4901ee11a649393d17b3c38ba'
  fn: validateValidator(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  reverts_with: '0x11d5c5600000000000000000000000000000000000000000000000000000000000000002'
  says: a validator the account did not enable is refused
  for:
  - evidence-2
  - what
- id: setowner
  bytecode: '0x4be37e398bb78cbd003c06724f1820aada59e6db'
  has: 5b6001600160a01b0316336001600160a01b03161461029757
  says: setValidatorStatus reverts unless the caller is the owner, the account
  for:
  - evidence-2
- id: no4337
  selector: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  absent: true
  says: the delegate has no ERC-4337 v0.6 validateUserOp
  for:
  - notes
- id: no4337b
  selector: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the delegate has no ERC-4337 v0.7 validateUserOp
  for:
  - notes
- id: msnonce
  call: '0x956d505b322798f4901ee11a649393d17b3c38ba'
  fn: getNonce()(uint256)
  is: '0'
  says: no batch has consumed the storage contract's nonce
  for:
  - notes
- id: msborn
  code: '0x956d505b322798f4901ee11a649393d17b3c38ba'
  is: empty
  at: 24039362
  says: the storage contract did not exist before block 24,039,363
  for:
  - notes
- id: ecr
  source: '0x6b483be98d5fca84d51dff932ec1b87a9921f756'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin's tryRecover calls ecrecover with all remaining gas
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: vstat
  logs: '0x956d505b322798f4901ee11a649393d17b3c38ba'
  topic: '0xbb6b4490fc9cad217d8a40bdd2173384b86ce8730334d4755538867fea3c0afa'
  from: 24039363
  to: 26438999
  count: 0
  says: the storage contract logged no validator status from its creation to the block, so the account enabled no validator
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-335b9052, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EOA (nonce 15, 0.0109 ETH and 9.6 USD1) delegated by EIP-7702 to the verified WalletCore 1.0.0:
    its own-key path uses OpenZeppelin 5.1 ECDSA.tryRecover against the account itself, and isValidSignature tries
    that before asking an enabled validator; the delegation keeps working under EIP-8151, but if the account takes
    this logic as real code its own key stops counting. LOW -> INFORMATIONAL PQ-20, candidate. Reader''s XATU reading
    for the card''s open question: the storage contract 0x956d505b emitted no log between its creation (block 24,039,363)
    and 26,438,999, so no validator was ever enabled; its nonce is 0. The refuter agrees; no correction to the author''s
    draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the EIP-7702 delegation to WalletCore, its own-key ECDSA check, and the validator setters. PQ-20 INFORMATIONAL fits; it stays a candidate."
  claims: "0f56bcf1979a4668c1dbb40ae5cc25faf4878f08ab578ab1110dc84008bbc58e"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: the storage contract logged no ValidatorStatusUpdated from its creation (block 24,039,363) to the block (vstat), so the account enabled no validator; the own-key compare and the validator gate hold. All 26 checks re-ran ok on the node at block 26,438,999."
  claims: "0bd7c24409865602886438ef7ce5a4468689bef3d6d2dbf725ab256019038c77"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "06876c9a93f5e4dc6cabccf0a3f8dc953f0ef9d831bed356c28037ece52708f7"
related: []
---

## What happens

This account runs wallet-core logic through an EIP-7702 delegation, which keeps working. Its signed batches count only if the signature recovers to the account or passes a validator it enabled. As real code its key stops counting and it cannot send; it enabled no other validator: funds lock.

## Evidence

- [WalletCore](https://etherscan.io/address/0x6b483be98d5fca84d51dff932ec1b87a9921f756#code) accepts a batch, a session or an ERC-1271 reply when the signer is the account itself or a validator it enabled.
- The account's [storage contract](https://etherscan.io/address/0x956d505b322798f4901ee11a649393d17b3c38ba#code) refuses validators the account has not enabled; only the account can enable one.
- The [account](https://etherscan.io/address/0x335b9052e44676ede5f12ca6cc502a0336d0801d) delegates to WalletCore and holds 0.0109 ETH and 9.6 USD1.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 15) whose code is the EIP-7702 indicator to the verified WalletCore 0x6b48...f756 (wallet-core 1.0.0). executeWithValidator first calls readAndUpdateNonce(validator) on the account's storage contract 0x956d...38ba, a clone of 0x4be3...e6db owned by the account; it reverts unless the validator is address(1) or carries a flag the account set. WalletCoreLib.validate (57-64) sends address(1) to _validateSelf, which recovers with OpenZeppelin 5.1 ECDSA.tryRecover and requires address(this) (79-80); another validator passes when its validate call does not revert. A failed check reverts (ValidationLogic 147). Sessions (ExecutorLogic 62-80) use the same check. isValidSignature (WalletCore 150-164) tries the own key first, then only an enabled validator. addValidator and executeFromSelf need the account as caller (57). As real code the own key recovers nothing and EIP-3607 stops sending.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: erc1271: isValidSignature tries the own key by ECDSA first, then only an enabled validator (no code-first check); no validateUserOp v0.6 or v0.7 (no4337, no4337b).
- Ruled out: breaks-by-itself: OpenZeppelin 5.1 tryRecover calls ecrecover with all gas (ecr); the family has no replays.
- Ruled out: unused-implementation: a live account (nonce 15), not the delegate; the other address on this code is its own row.
- Ruled out: key-state: the key is the account's own, an EOA with a delegation, which still recovers (deleg).
- Ruled out: direct-path: executeFromSelf needs the account as caller; with real code EIP-3607 stops it sending.
- Ruled out: a stored owner key: the recovery is compared only with address(this); the account keeps only validator flags.
- Ruled out: use: the storage nonce is 0 (msnonce): no batch ran through executeWithValidator.
- Ruled out: a validator the account enabled: its storage contract 0x956d…38ba logged no ValidatorStatusUpdated from its creation (block 24,039,363) to the block (vstat).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: the storage contract's ValidatorStatusUpdated logs from its creation (block 24,039,363) to the block are none (vstat): the account enabled no validator, so its funds lock.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
