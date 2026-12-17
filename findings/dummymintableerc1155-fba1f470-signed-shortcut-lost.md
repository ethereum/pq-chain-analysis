---
id: dummymintableerc1155-fba1f470-signed-shortcut-lost
format: 2
title: PPWCBR holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  name: DummyMintableERC1155
  code: verified
  code_url: https://etherscan.io/address/0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95e915f41d106b02c79d314e19bee2275b76a2d9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; calling burn directly keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - notes
- id: relay-verify
  source: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  file: contracts/common/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay checks the user's signature
  for:
  - evidence-1
  - what
- id: verify-user
  source: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  file: contracts/common/NativeMetaTransaction.sol
  line: 99
  has: signer ==
  says: the recovered signer must be the user
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  file: contracts/common/NativeMetaTransaction.sol
  line: 100
  has: ecrecover(
  says: the relay recovers the signer
  for:
  - evidence-1
  - what
- id: relay-call
  source: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  file: contracts/common/NativeMetaTransaction.sol
  line: 62
  has: address(this).call(
  says: the relay calls the contract itself
  for:
  - evidence-1
  - what
- id: relay-append
  source: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  file: contracts/common/NativeMetaTransaction.sol
  line: 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay appends the user
  for:
  - evidence-1
- id: sender-override
  source: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  file: contracts/root/DummyMintableERC1155.sol
  line: 125
  has: return ContextMixin.msgSender();
  says: _msgSender is the ContextMixin one
  for:
  - evidence-1
  - justification
  - what
- id: mixin-self
  source: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  file: contracts/common/ContextMixin.sol
  line: 7
  has: if (msg.sender == address(this)) {
  says: the appended user is read inside the self-call
  for:
  - evidence-1
  - what
- id: burn-body
  source: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  file: contracts/root/DummyMintableERC1155.sol
  line: 94
  has: function burn(
  says: burn is open to a direct call
  for:
  - action
  - evidence-2
- id: burn-sender
  source: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  file: contracts/root/DummyMintableERC1155.sol
  line: 100
  has: account == _msgSender() || isApprovedForAll(account, _msgSender()),
  says: burn checks _msgSender()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e'
  fn: symbol()(string)
  is: PPWCBR
  says: the symbol is PPWCBR
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-fba1f470, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DummyMintableERC1155 (PPW Celebrations, PPWCBR), used at its own address: executeMetaTransaction
    (NativeMetaTransaction.sol 32) checks verify(userAddress, ...) (47), which requires the signer recovered by
    ecrecover (100) to be the user (99); it self-calls (62) with the user appended (63), and _msgSender returns
    ContextMixin.msgSender() (DummyMintableERC1155.sol 125), which reads the appended user inside the self-call
    (ContextMixin.sol 7). burn (94) is a public direct call that checks the account or an approved operator against
    _msgSender() (100), so a holder whose account takes real code loses only the relayed way. No ERC-1271 selector
    in the runtime code; not a proxy. INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the
    verified source; the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction checks the user's signature via ecrecover (NativeMetaTransaction.sol 47, 99, 100) and self-calls with the user appended (62, 63), read by ContextMixin.msgSender (DummyMintableERC1155.sol 125, ContextMixin.sol 7); burn (94) is a public direct call checking _msgSender() (100)"
  claims: "eb1b7c1eeb01fb25eedd79f4443de010d10a823c4f9f72b775dde15dd27acd17"
related: []
---

## What happens

This PPW Celebrations ERC1155 lets a relayer run a holder's call through executeMetaTransaction, which checks the holder's ECDSA signature and acts as that holder. A holder whose account takes real code loses relayed calls, but can still call burn directly; an EIP-7702 delegation keeps the relay.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e#code) requires the signature of userAddress, calls the contract itself and appends the user, which _msgSender reads through ContextMixin.
- [burn](https://etherscan.io/address/0xfba1f4708ef20b9f58ad797bc8fe4e7651ffc95e#code) lets the holder or an approved operator burn, checking _msgSender(), so a direct call acts for the caller.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, line 32) checks verify(userAddress, ...) (47), which requires the signer recovered by ecrecover (100) to be the user (99). It then calls address(this) (62) with the user appended (63). DummyMintableERC1155 overrides _msgSender to return ContextMixin.msgSender() (DummyMintableERC1155.sol 118, 125), which reads the appended user when msg.sender is the contract (ContextMixin.sol 7). burn (94) lets the account or an approved operator burn, checking _msgSender() (100), and is public. Neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its relayed calls are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: the relay not acting as the user: _msgSender is the ContextMixin one, which reads the appended user.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
