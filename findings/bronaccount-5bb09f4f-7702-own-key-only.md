---
id: bronaccount-5bb09f4f-7702-own-key-only
format: 2
title: Bron account's funds lock if it takes its smart-account logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x5bb09f4f385ea5a0f7dc67aff3855d181f4c6523'
  name: BronAccount
  project: bron
  label: null
  code: verified
  code_url: https://sourcify.dev/#/lookup/0x3f028b903b0c64badeaba7e1c9fddaef85de3933
  proxy_of: null
  copies: 12
  family: '0xff01f234d725d165e04073549d923634386992f37e0b7b6b8376e4faf7d2a3ea'
  upgradeable: null
  admin: null
value:
  usd: 87
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell Bron account holders to keep the EIP-7702 delegation, or move to logic with another key, before taking
  real code.
evidence_level: source
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignerEIP7702 accepts only address(this) (lines 22-23); execute only for EntryPoint v0.9 or the account (BronAccount.sol:40, ERC7821.sol:68); no isValidSignature selector; hash equals the twin's"
  claims: "14786d49aa1ef2cd7a8a85185816017d8741b0d3c00aee9355f8334472a1f355"
related:
- bronaccount-34839351-7702-own-key-only
checks:
- id: title
  source: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  file: project/contracts/BronAccount.sol
  line: 14
  has: /// @title Bron EIP-7702 smart account
  says: the verified logic is Bron's EIP-7702 smart account
  for:
  - action
  - what
  - project
- id: cname
  source: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  file: project/contracts/BronAccount.sol
  line: 19
  has: contract BronAccount is Account, SignerEIP7702, ERC7821, ERC721Holder, ERC1155Holder {
  says: the verified logic the account delegates to is BronAccount
  for:
  - name
- id: own
  source: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/signers/SignerEIP7702.sol
  lines:
  - 22
  - 23
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: a signature is valid only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: uop
  source: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  file: npm/@openzeppelin/contracts@5.6.1/account/Account.sol
  lines:
  - 100
  - 103
  has: _rawSignatureValidation(_signableUserOpHash(userOp, userOpHash), signature)
  says: user operations are validated by the own-key check
  for:
  - evidence-1
  - what
- id: epo
  source: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  file: npm/@openzeppelin/contracts@5.6.1/account/Account.sol
  line: 77
  has: public virtual onlyEntryPoint returns (uint256)
  says: validateUserOp runs only for the EntryPoint
  for:
  - evidence-1
- id: exec
  source: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  file: project/contracts/BronAccount.sol
  line: 40
  has: return caller == address(entryPoint()) || super._erc7821AuthorizedExecutor(caller, mode, executionData);
  says: execute accepts the EntryPoint or the inherited executor rule
  for:
  - evidence-2
  - what
- id: execself
  source: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  file: npm/@openzeppelin/contracts@5.6.1/account/extensions/draft-ERC7821.sol
  line: 68
  has: return caller == address(this);
  says: the inherited executor rule accepts only the account itself
  for:
  - evidence-2
  - what
- id: epconst
  source: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  file: project/contracts/BronAccount.sol
  line: 22
  has: return ERC4337Utils.ENTRYPOINT_V09;
  says: the trusted EntryPoint is the v0.9 constant
  for:
  - evidence-2
- id: no1271
  selector: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature function
  for:
  - evidence-2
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
- id: deleg
  code: '0x5bb09f4f385ea5a0f7dc67aff3855d181f4c6523'
  is: delegation
  target: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  says: the account's code is an EIP-7702 delegation to the verified BronAccount logic
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: dcode
  code: '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  is: contract
  bytes: 2567
  says: the delegate holds 2,567 bytes of runtime code
  for:
  - notes
- id: hash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0x3f028b903b0c64badeaba7e1c9fddaef85de3933'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0x6efc2a697c142579f95b2e678eb6a243f3cfbddc16d374551c9412294940ca31'
  says: keccak256 of the delegate's runtime code, read by EXTCODEHASH in a probe that the call places at an unused address
  for:
  - notes
  - what
- id: twinhash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0x6efc2a697c142579f95b2e678eb6a243f3cfbddc16d374551c9412294940ca31'
  says: the same probe gives the same hash for the delegate of the related card, so both run the same code
  for:
  - notes
  - what
- id: nonce
  nonce: '0x5bb09f4f385ea5a0f7dc67aff3855d181f4c6523'
  is: 2
  says: "the account's transaction nonce is 2: its own key sends its transactions, so what it holds is its holder's"
  for:
  - whose
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5bb09f4f385ea5a0f7dc67aff3855d181f4c6523'
  is: 710863065249360
  says: the account holds 0.000711 ETH
  for:
  - evidence-3
- id: tok-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5bb09f4f385ea5a0f7dc67aff3855d181f4c6523'
  is: 80942741
  says: the account holds 80.94 USDT
  for:
  - evidence-3
  - notes
- id: tok-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5bb09f4f385ea5a0f7dc67aff3855d181f4c6523'
  is: 4936399
  says: the account holds 4.94 USDC
  for:
  - evidence-3
  - notes
---

## What happens

This account runs Bron's smart-account logic through an EIP-7702 delegation, which keeps working. Its user operations count only if they recover to the account itself, and it answers no ERC-1271 request. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://sourcify.dev/#/lookup/0x3f028b903b0c64badeaba7e1c9fddaef85de3933) accepts a user operation only when ECDSA recovers the account's own address; it keeps no other key.
- It [executes calls](https://sourcify.dev/#/lookup/0x3f028b903b0c64badeaba7e1c9fddaef85de3933) only for itself and EntryPoint v0.9, and has no ERC-1271 function.
- The [account](https://etherscan.io/address/0x5bb09f4f385ea5a0f7dc67aff3855d181f4c6523) delegates to this logic, has nonce 2 and holds 0.000711 ETH, 80.94 USDT and 4.94 USDC.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to BronAccount. validateUserOp runs only for EntryPoint v0.9 and accepts the operation only when ECDSA recovers the account's own address. execute accepts only the EntryPoint or the account itself, and the logic has no ERC-1271 isValidSignature. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot act.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x3f028b903b0c64badeaba7e1c9fddaef85de3933; the delegate's runtime code is 2,567 bytes and its hash equals that of the carded twin delegate 0x14f01bbaa1dcff8f12bfe1cd54b58a7ebe211b29 (checks dcode, hash, twinhash). The account holds 0.000711 ETH, 80.94 USDT and 4.94 USDC and has nonce 2.
- The code reading is the carded twin's (bronaccount-34839351-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (bronaccount-34839351-7702-own-key-only).
- 2026-12-20: confirmed on #3735 by a reader who is not the finder: the delegate's code hash equals the twin delegate's at the block, so the twin card's reading applies; the account's delegation, nonce and holdings were re-read.
