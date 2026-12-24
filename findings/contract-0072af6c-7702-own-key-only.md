---
id: contract-0072af6c-7702-own-key-only
format: 2
title: Wallet's built-in signature check stops working if the account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works under its EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0072af6c18c3504b76272301b4170af8b0af02fa'
  code: verified
  code_url: https://etherscan.io/address/0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458#code
  copies: 15
  family: '0x1767d1a1b6ff193f2beb95d1bb7e09c2b9cbd957db69cf6c34c1e2572ca9be74'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or register a validator with another key via addValidator, before moving this
  account to real code.
evidence_level: source
checks:
- id: deleg
  code: '0x0072af6c18c3504b76272301b4170af8b0af02fa'
  is: delegation
  target: '0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458'
  says: the account holds an EIP-7702 delegation to WalletCore
  for:
  - justification
  - what
- id: self
  source: '0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458'
  file: src/lib/WalletCoreLib.sol
  lines:
  - 79
  - 80
  has: return recoveredSigner == address(this);
  says: the built-in check accepts only a signature recovering the account itself
  for:
  - evidence-1
  - justification
  - what
- id: selfsel
  source: '0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458'
  file: src/lib/WalletCoreLib.sol
  lines:
  - 57
  - 58
  has: return _validateSelf(typedDataHash, validationData);
  says: validator address(1) selects the built-in ECDSA self check
  for:
  - evidence-1
  - what
- id: extval
  source: '0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458'
  file: src/lib/WalletCoreLib.sol
  line: 60
  has: IValidator(validator).validate(typedDataHash, validationData)
  says: any other validator is asked through its own validate function
  for:
  - action
- id: exec
  source: '0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458'
  file: src/WalletCore.sol
  lines:
  - 128
  - 134
  has: onlyValidator(calls, validator, validationData)
  says: executeWithValidator runs the batch after the validator check
  for:
  - what
- id: erc1271
  source: '0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458'
  file: src/WalletCore.sol
  lines:
  - 206
  - 208
  has: if (recovered == address(this)) return MAGIC_VALUE;
  says: ERC-1271 accepts a 65-byte signature only when it recovers the account itself
  for:
  - evidence-2
- id: addval
  source: '0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458'
  file: src/WalletCore.sol
  lines:
  - 184
  - 189
  has: function addValidator(
  says: addValidator registers another validator, callable by the account itself
  for:
  - action
- id: onlyself
  source: '0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458'
  file: src/WalletCore.sol
  line: 57
  has: if (msg.sender != address(this)) revert Errors.NotFromSelf();
  says: onlySelf functions take calls only from the account itself
  for:
  - action
- id: owner
  call: '0x897b3ec8b3332b027f5350dc51d8130754757a19'
  fn: getOwner()(address)
  is: '0x0072Af6c18C3504B76272301B4170af8b0af02FA'
  says: the wallet's storage clone names this account as its owner
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0072af6c18c3504b76272301b4170af8b0af02fa'
  is: '18917330884680'
  says: the account holds a little ETH of its own
  for:
  - whose
- id: usd1
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0072af6c18c3504b76272301b4170af8b0af02fa'
  is: '128644400000000000'
  says: the account holds about 0.13 USD1
  for:
  - whose
- id: vstat
  logs: '0x897b3ec8b3332b027f5350dc51d8130754757a19'
  topic: '0xbb6b4490fc9cad217d8a40bdd2173384b86ce8730334d4755538867fea3c0afa'
  from: 24949337
  to: 26438999
  count: 0
  says: the storage clone logged no ValidatorStatusUpdated from its creation to the block, so the account registered no validator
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
- who: r-0072af6c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EOA with an EIP-7702 delegation to WalletCore; its built-in validator (address(1)) and 65-byte
    ERC-1271 check accept only signatures recovering the account itself. Works under the delegation; stops if the
    account takes real code. PQ-20, re-rated LOW to INFORMATIONAL as a migration notice. Fix: keep the delegation,
    or register another validator before moving to real code. The refuter read the storage clone''s logs at the
    blocks where its nonce changed and saw no other validator; not a full-history read, so the author''s question
    stays and the card stays a candidate. No correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSelf (WalletCoreLib.sol:79-80) and the 65-byte isValidSignature path (WalletCore.sol:206-208) accept only address(this); the account holds a live 7702 delegation"
  claims: "14292fdd533636175ce5e9d420ae079cdcf8e6d89702d000c01d1eb0b8de5f36"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSelf and the 65-byte ERC-1271 path accept only address(this) (WalletCoreLib.sol:79-80, WalletCore.sol:206-208) and the account holds a live delegation; all 12 checks re-read ok"
  claims: "14292fdd533636175ce5e9d420ae079cdcf8e6d89702d000c01d1eb0b8de5f36"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: the storage clone logged no ValidatorStatusUpdated from its creation (block 24,949,337) to the block (vstat), so only the built-in ECDSA validator is registered. All 12 checks re-ran ok on the node at block 26,438,999."
  claims: "b519233fd166d3347e2cab72ddd4e1931b6212a7dfed2705f0b30ed5dc25a8a2"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (12 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "2426adac904f05bd9cc82ca75a682b5ffc45488a5b0441a9d1acb41b1af15e35"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 15, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "6e577955d882f002b60bba9e835cb04ce968f83be81dc310243e5c10e45cd8b3"
related: []
---

## What happens

This account delegates to wallet logic whose built-in check runs a batch of calls only when an ECDSA signature recovers the account's own address. Its EIP-7702 delegation keeps working; if the account takes real code, those signatures stop counting.

## Evidence

- [_validateSelf](https://etherscan.io/address/0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458#code) accepts a signature only when the recovered signer equals the account itself.
- [isValidSignature](https://etherscan.io/address/0xdc18e2191c1edcc232b1b7e11938cfe3aaecf458#code) answers ERC-1271 for 65-byte signatures only when they recover the account itself.

## Reviewer notes

### Mechanism

The account (an EOA with an EIP-7702 delegation to WalletCore) runs batches through executeWithValidator or executeFromExecutor. Both call WalletCoreLib.validate: with validator address(1) it runs _validateSelf, which recovers the signer with ECDSA tryRecover and returns true only if it equals address(this) (WalletCoreLib.sol 57-58, 79-80). isValidSignature (WalletCore.sol 206-208) does the same for 65-byte signatures. Any other validator address goes to IValidator.validate (line 60) and must be registered in the account's storage clone; addValidator is onlySelf (WalletCore.sol 184-189, 56-57). The storage clone 0x897b3ec8b3332b027f5350dc51d8130754757a19 exists, names this account as owner, and has consumed 6 nonces. Under EIP-8151 the delegation still recovers; if the account took real code, the address(1) path and the 65-byte ERC-1271 path would fail.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 accounts delegate to this code.
- Ruled out: an ERC-1271 call to a signer with code: the built-in path recovers and compares with address(this) only (WalletCoreLib.sol 79-80).
- Ruled out: nothing fails under EIP-8151 alone: the recovery forwards all gas through OpenZeppelin tryRecover, and the dossier lists no replays or recoveries for this address.
- Ruled out: another validator registered: the storage clone 0x897b…7a19 logged no ValidatorStatusUpdated from its creation (block 24,949,337) to the block (vstat).
- Ruled out: the 15 other addresses running this code are separate accounts with their own keys and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: the storage clone's ValidatorStatusUpdated logs from its creation (block 24,949,337) to the block are none (vstat): no validator other than the built-in ECDSA one is registered.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 16 -> 15, every account on the delegate at block 26,438,999 (#3670).
