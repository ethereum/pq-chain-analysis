---
id: contract-f36a1461-7702-own-key-only
format: 2
title: Wallet account's funds lock if it takes WalletCore logic as real code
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
  address: '0xf36a146160ec69820542f3c4dec5c72b37403967'
  code: verified
  code_url: https://etherscan.io/address/0x80296ff8d1ed46f8e3c7992664d13b833504c2bb#code
  copies: 24442
  family: '0xfc042a3345c0f2bcd299bb051be7dbb37f5d7b5664cbaced140fbbbf546a4bbd'
value:
  usd: 8635199
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell holders to keep the EIP-7702 delegation, or enable a validator that does not use their key, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0xf36a146160ec69820542f3c4dec5c72b37403967'
  is: delegation
  target: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  says: the account's code is an EIP-7702 delegation to the verified WalletCore logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xf36a146160ec69820542f3c4dec5c72b37403967'
  is: 54
  says: 'the account has sent 54 transactions: an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf36a146160ec69820542f3c4dec5c72b37403967'
  is: '3069755236850432985698'
  says: the account holds 3,069.76 ETH
  for:
  - evidence-3
  - whose
- id: selfval
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/lib/WalletCoreLib.sol
  lines:
  - 79
  - 80
  has: (address recoveredSigner, , ) = typedDataHash.tryRecover(signature); return recoveredSigner == address(this);
  says: the built-in check recovers the signer with ECDSA and requires it to be the account the code runs in
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/lib/WalletCoreLib.sol
  lines:
  - 57
  - 60
  has: if (validator == SELF_VALIDATION_ADDRESS) { return _validateSelf(typedDataHash, validationData); } else {
    try IValidator(validator).validate(typedDataHash, validationData) {
  says: validator address(1) takes the own-key check; any other validator contract is called instead
  for:
  - action
  - evidence-1
  - what
- id: onlyval
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/ValidationLogic.sol
  lines:
  - 34
  - 35
  has: uint256 nonce = getMainStorage().readAndUpdateNonce(validator); _validateCall(nonce, calls, validator, validationData);
  says: a signed batch first passes the validator through the storage contract, then checks the signature
  for:
  - evidence-1
  - what
- id: valfail
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/ValidationLogic.sol
  lines:
  - 142
  - 147
  has: bool isValid = WalletCoreLib.validate( validator, typedDataHash, validationData ); if (!isValid) revert Errors.InvalidSignature();
  says: a batch reverts unless the validator check passes
  for:
  - what
- id: exec
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/WalletCore.sol
  lines:
  - 100
  - 106
  has: function executeWithValidator( Call[] calldata calls, address validator, bytes calldata validationData )
    external onlyValidator(calls, validator, validationData) { _batchCall(calls); }
  says: executeWithValidator runs a batch only after the validator check
  for:
  - what
- id: session
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/ExecutorLogic.sol
  lines:
  - 71
  - 80
  has: getMainStorage().validateSession(session.id, session.validator);
  says: a session batch goes through the same validator check
  for:
  - what
- id: self
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/WalletCore.sol
  line: 57
  has: if (msg.sender != address(this)) revert Errors.NotFromSelf();
  says: self-only functions accept only a call from the account itself
  for:
  - evidence-2
  - what
- id: execself
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/WalletCore.sol
  line: 88
  has: function executeFromSelf(Call[] calldata calls) external onlySelf {
  says: the direct batch is self-only
  for:
  - evidence-2
  - what
- id: addval
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/WalletCore.sol
  lines:
  - 128
  - 133
  has: function addValidator( address validatorImpl, bytes calldata immutableArgs ) external onlySelf { _addValidator(validatorImpl,
    immutableArgs); }
  says: the account itself can add a validator
  for:
  - action
- id: erc1271
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/WalletCore.sol
  lines:
  - 150
  - 153
  has: if (signature.length == 65) { (address recovered, , ) = ECDSA.tryRecover(_hash, signature); if (recovered
    == address(this)) return MAGIC_VALUE; }
  says: an ERC-1271 reply for a plain signature is the same own-key check
  for:
  - what
- id: erc1271v
  source: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  file: src/ValidationLogic.sol
  lines:
  - 81
  - 83
  has: try getMainStorage().validateValidator(validator) {} catch { return false; }
  says: an ERC-1271 reply through a validator needs a validator the account enabled
  for:
  - notes
- id: no4337
  selector: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.6 validateUserOp
  for:
  - evidence-2
  - what
- id: no4337b
  selector: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.7 validateUserOp
  for:
  - evidence-2
  - what
- id: selfrej
  call: '0xf36a146160ec69820542f3c4dec5c72b37403967'
  data: '0x893aa9f60000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xa575ba1c'
  says: a plain address cannot run a direct batch (NotFromSelf)
  for:
  - evidence-2
  - what
- id: execrej
  call: '0xf36a146160ec69820542f3c4dec5c72b37403967'
  data: '0xfcfbd33a0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a batch with a signature that does not recover to the account reverts (InvalidSignature)
  for:
  - what
- id: ms
  call: '0xf36a146160ec69820542f3c4dec5c72b37403967'
  fn: getMainStorage()(address)
  is: '0x8c0ed3314f701659e2c29821e05597e6b069e199'
  says: the account's storage contract is 0x8c0e...e199
  for:
  - notes
- id: msclone
  bytecode: '0x8c0ed3314f701659e2c29821e05597e6b069e199'
  has: 363d3d373d3d3d363d737daf91dfe55fcab363416a6e3bceb3da34ff1d305af43d82803e903d91602b57fd5bf3000000000000000000000000f36a146160ec69820542f3c4dec5c72b37403967
  says: the storage contract is a clone of 0x7daf...1d30 bound to this account
  for:
  - notes
- id: msowner
  call: '0x8c0ed3314f701659e2c29821e05597e6b069e199'
  fn: getOwner()(address)
  is: '0xf36a146160ec69820542f3c4dec5c72b37403967'
  says: the storage contract's owner is the account
  for:
  - whose
- id: msnonce
  call: '0x8c0ed3314f701659e2c29821e05597e6b069e199'
  fn: getNonce()(uint256)
  is: '0'
  says: no batch has ever run through executeWithValidator
  for:
  - notes
- id: vv
  bytecode: '0x7daf91dfe55fcab363416a6e3bceb3da34ff1d30'
  has: 5b6001600160a01b0381166001148015906101d157506001600160a01b0381165f9081526001602052604090205460ff16155b15610217
  says: a validator must be address(1) or carry the flag the account set (pc 0x019f)
  for:
  - evidence-1
  - what
- id: nonceupd
  bytecode: '0x7daf91dfe55fcab363416a6e3bceb3da34ff1d30'
  has: 5b61015c8261019f565b5f805460018101909155
  says: readAndUpdateNonce checks the validator, then adds one to the nonce
  for:
  - notes
- id: vvrev
  call: '0x8c0ed3314f701659e2c29821e05597e6b069e199'
  fn: validateValidator(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  reverts_with: '0x11d5c560'
  says: a validator the account did not enable is refused
  for:
  - evidence-1
  - what
- id: vone
  call: '0x8c0ed3314f701659e2c29821e05597e6b069e199'
  data: '0x4cf6ff040000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: validator address(1), the own-key check, is accepted
  for:
  - notes
- id: setowner
  bytecode: '0x7daf91dfe55fcab363416a6e3bceb3da34ff1d30'
  has: 5b61029961021a565b6001600160a01b0316336001600160a01b0316146102ca57
  says: setValidatorStatus reverts unless the caller is the owner, the account (pc 0x0291)
  for:
  - action
- id: setfrom
  call: '0x8c0ed3314f701659e2c29821e05597e6b069e199'
  data: '0xaca2490b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf36a146160ec69820542f3c4dec5c72b37403967'
  is: 0x
  says: the account can enable a validator at the block
  for:
  - action
- id: setplain
  call: '0x8c0ed3314f701659e2c29821e05597e6b069e199'
  data: '0xaca2490b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x49e27cff'
  says: a plain address cannot enable a validator
  for:
  - notes
- id: msborn
  code: '0x8c0ed3314f701659e2c29821e05597e6b069e199'
  is: empty
  at: 23130806
  says: the storage contract did not exist before block 23,130,807
  for:
  - what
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
- id: vnone
  logs: '0x8c0ed3314f701659e2c29821e05597e6b069e199'
  topic: '0xbb6b4490fc9cad217d8a40bdd2173384b86ce8730334d4755538867fea3c0afa'
  from: 23130807
  to: 26438999
  count: 0
  says: the account never set a validator's status in its storage contract, from the contract's creation to the
    block
  for:
  - what
- id: vaddnone
  logs: '0xf36a146160ec69820542f3c4dec5c72b37403967'
  topic: '0xe366c1c0452ed8eec96861e9e54141ebff23c9ec89fe27b996b45f5ec3884987'
  from: 23130807
  to: 26438999
  count: 0
  says: the account emitted no ValidatorAdded event over the same range
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f36a1461, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: ''has sent 54 transactions'' is false; 54 is the nonce. Block 23,130,807 holds one
    transaction from the account but three nonce steps (its 7702 self-authorisation and the CREATE2 of its storage
    contract). The card should say ''nonce 54'' or ''has sent at most 52 transactions''.; header (not an author
    part): ''Activity: 0 transactions in 90 days'' is misleading for this account: it sent a USDC approve at block
    26,406,431 (nonce 53 -> 54), about 4.5 days before the pinned block (checks n53, n5 (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 54, 3,069.76 ETH) delegated by EIP-7702 to OKX''s verified WalletCore 0x8029...:
    signed batches, sessions and ERC-1271 replies pass only if the signature recovers to the account (WalletCoreLib
    79-80, WalletCore 151-152) or passes a validator it enabled in its storage contract 0x8c0e...e199 (a clone owned
    by the account). Reader answered the author''s logs question before the refuter: no ValidatorStatusUpdated on
    the storage contract and no ValidatorAdded on the account from the storage contract''s creation (block 23,130,807)
    to the block, so only the own key signs; added both logs checks and said so in What happens. Re-rated LOW ->
    INFORMATIONAL PQ-20, impact funds-locked. Refuter''s objection resolved: evidence-3 said ''has sent 54 transactions'';
    54 is the nonce, now ''has nonce 54''. Its note that the header''s 90-day activity is 0 while the account sent
    a USDC approve itself was left: that count is the study''s (calls to the address), not a sentence of the card.
    Resubmitted ACCEPTED.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (24,451 to 24,442) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "19cc448b47b2c0d3c02d4cde8e7fb6f1a543c553f4d4d43785811d875fc50c82"
related: []
---

## What happens

This account runs WalletCore logic through an EIP-7702 delegation, which keeps working. Signed batches run only if the signature recovers to the account itself or passes a validator it enabled. As real code its key stops counting and it cannot send; it enabled no other validator: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x80296ff8d1ed46f8e3c7992664d13b833504c2bb#code) accepts its own check only if the recovered signer is the account; other validators need its flag.
- Its [direct batch](https://etherscan.io/address/0x80296ff8d1ed46f8e3c7992664d13b833504c2bb#code) runs only for a call from the account itself, and it has no user-operation entry.
- The [account](https://etherscan.io/address/0xf36a146160ec69820542f3c4dec5c72b37403967) delegates to it, has nonce 54 and holds 3,069.76 ETH.

## Reviewer notes

### Mechanism

EOA (nonce 54) delegated by EIP-7702 to verified WalletCore 0x8029...c2bb (wallet-core 1.0.0). executeWithValidator first calls readAndUpdateNonce(validator) on the account's storage contract 0x8c0e...e199 (clone of 0x7daf...1d30, owner the account): validator address(1) or one the account flagged, else revert 0x11d5c560. For address(1), tryRecover must equal address(this) (WalletCoreLib 79-80); another validator is called and passes if it does not revert. Sessions use the same check; executeFromSelf and addValidator are onlySelf; isValidSignature is the same own-key check or a flagged validator. As real code the recovery returns nothing, so batches, sessions and ERC-1271 fail and EIP-3607 stops sending: only a validator enabled before would remain. Storage nonce is 0: no signed batch ever ran; the account sends its own transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 24,442 accounts delegate to this code.
- Ruled out: fixed-gas-recovery: OpenZeppelin tryRecover forwards all gas.
- Ruled out: an ERC-1271 or user-operation route: isValidSignature checks the account or a flagged validator; no validateUserOp.
- Ruled out: a direct path: self-only functions refuse a plain caller (selfrej); real code cannot send.
- Ruled out: breaks-by-itself: the family's replays (other accounts) succeed under EIP-8151 alone; not cited.
- Ruled out: unused-implementation: a live account, not the logic; the other 24,450 accounts are their own rows.
- Ruled out: related row rotate-signer-before-migrating here: no stored signer key, only validator flags; not affected there.
- Ruled out: a validator the account enabled: needs logs (questions).
- Ruled out: a validator the account enabled: no ValidatorStatusUpdated event on its storage contract and no ValidatorAdded event on the account from the storage contract's creation (block 23,130,807) to the block; answered by the reader from the logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 24,451 -> 24,442, every account on the delegate at block 26,438,999 (#3670).
- 2026-12-30: at block 26,739,200 the account is almost empty: its ETH went to other accounts. The finding is unchanged (#6541).
