---
id: contract-c10b9216-7702-own-key-only
format: 2
title: This account's own key stops working once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the account takes real code; its EIP-7702 delegation keeps working, then its funds
  lock.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  code: bytecode
  code_url: https://etherscan.io/address/0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b#code
  copies: 15
  family: '0x3006a1bc8d1e26232b95ec0307b63dd8a78fb986bad6232d096986eac18b2892'
value:
  usd: 50
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Move the account's USDC and USDe out, or keep the EIP-7702 delegation, before it takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  is: delegation
  bytes: 23
  target: '0xd6999651fc0964b9c6b444307a0ab20534a66560'
  says: the account's code is an EIP-7702 delegation to the delegate logic
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: delcode
  code: '0xd6999651fc0964b9c6b444307a0ab20534a66560'
  is: contract
  bytes: 21564
  says: the delegate holds 21,564 bytes of contract code
  for:
  - what
- id: recover
  bytecode: '0xd6999651fc0964b9c6b444307a0ab20534a66560'
  has: 602060016080600060015afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: createcmp
  bytecode: '0xd6999651fc0964b9c6b444307a0ab20534a66560'
  has: 8273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610fa257
  says: createSessionWithSig compares the recovered address with ADDRESS and succeeds only on a match
  for:
  - justification
  - what
- id: execcmp
  bytecode: '0xd6999651fc0964b9c6b444307a0ab20534a66560'
  has: 8373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146120b157
  says: executeWithSig compares the recovered address with ADDRESS and skips session validation on a match
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0xd6999651fc0964b9c6b444307a0ab20534a66560'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate has no ERC-1271 isValidSignature function
  for:
  - evidence-3
  - justification
  - what
- id: supports
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x1626ba7e'
  is: false
  says: supportsInterface(0x1626ba7e) returns false on the account
  for:
  - evidence-3
  - what
- id: own
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xba61557d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041eb19bc75e635562c3d883b027ec7ce98b6d35b57f81c257348acf0f70cf8c775642a302e79dfc15eb203e19230aa4555e302bde1e00c436a77c753b9b77bd6711c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100d6999651fc0964b9c6b444307a0ab20534a66560'
  is: 0x
  says: an account delegated to this logic accepts a call batch signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xba61557d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004188f86216ab50be3f1d64a4808d9b0489dcb6a009247c8b0e38e670237027ee046624e8c56fb14361c334c5f7d94397b47a6f9b02900d3f376a50c7107f0ddbe31b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100d6999651fc0964b9c6b444307a0ab20534a66560'
  reverts_with: '0x1fd05a4a'
  says: the same call signed by another key reverts with SessionExpired
  for:
  - evidence-3
  - justification
  - what
- id: execother
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: execute((address,uint256,bytes)[])
  args:
  - - - '0x0000000000000000000000000000000000000001'
      - 0
      - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x1fd05a4a'
  says: execute called by another address reverts with SessionExpired
  for:
  - justification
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
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  is: '0'
  says: the account holds 0 ETH
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  is: '48840112'
  says: the account holds 48.84 USDC
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  is: '998824962695172610'
  says: the account holds 0.9988 USDe
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: logs1
  logs: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  topic: '0x318bdfe8877c75f9593a41a259a14880e542274859d8ab0efe390a22e8ed135a'
  from: 23374921
  to: 23375920
  count: 12
  says: the account emitted 12 SessionCreated logs in blocks 23,374,921-23,375,920
  for:
  - justification
  - what
- id: logs2
  logs: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  topic: '0x318bdfe8877c75f9593a41a259a14880e542274859d8ab0efe390a22e8ed135a'
  from: 23375921
  to: 23376920
  count: 2
  says: the account emitted 2 SessionCreated logs in blocks 23,375,921-23,376,920
  for:
  - justification
  - what
- id: realtx
  tx: '0xa3d2a0bc69b25c48bed7a8b0d6dfee46c5e0b4374734d3fc389ad9ac10740a86'
  to: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  ok: true
  says: a relayer transaction to the account at block 23,374,921 succeeded
  for:
  - notes
- id: exp01
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0xbbbd29cfedb89fc583f246511b7bd6c44075c709'
  is: '1758103608'
  says: session signer 0xbbbd29cf... expires at 1758103608, before the block
  for:
  - justification
  - what
- id: exp02
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0x190cf3cb73ed574b6cba635f8124a86f82099f38'
  is: '1758103624'
  says: session signer 0x190cf3cb... expires at 1758103624, before the block
  for:
  - justification
  - what
- id: exp03
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0x4052597124e9732c8f82e68bd9dcd79ba70abf0b'
  is: '1758103637'
  says: session signer 0x40525971... expires at 1758103637, before the block
  for:
  - justification
  - what
- id: exp04
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0x3fffb49d01ed102d99106a610bb7ccac0b7f43a1'
  is: '1758103646'
  says: session signer 0x3fffb49d... expires at 1758103646, before the block
  for:
  - justification
  - what
- id: exp05
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0xa70dabf3e7fd345889c8fcec9ff415afe3af6928'
  is: '1758103660'
  says: session signer 0xa70dabf3... expires at 1758103660, before the block
  for:
  - justification
  - what
- id: exp06
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0x5434d19369d56dc2b5ba2947e86e002a563b10f7'
  is: '1758103672'
  says: session signer 0x5434d193... expires at 1758103672, before the block
  for:
  - justification
  - what
- id: exp07
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0xee00b9cdf502f2ceffa2dbe3943f7190683c1072'
  is: '1758103682'
  says: session signer 0xee00b9cd... expires at 1758103682, before the block
  for:
  - justification
  - what
- id: exp08
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0x8cf8eec067fb4bee76a68f0faa9449b6fba4d8c9'
  is: '1758103695'
  says: session signer 0x8cf8eec0... expires at 1758103695, before the block
  for:
  - justification
  - what
- id: exp09
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0x98d98b2009853fdec15ff2c5d9d102838738d018'
  is: '1758103706'
  says: session signer 0x98d98b20... expires at 1758103706, before the block
  for:
  - justification
  - what
- id: exp10
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0xc2aa28263d73c76d17f1eeb426ef53d324f7405a'
  is: '1758103735'
  says: session signer 0xc2aa2826... expires at 1758103735, before the block
  for:
  - justification
  - what
- id: exp11
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0x26c640e553e60cd9835bc183607e1998f78c3b18'
  is: '1758103754'
  says: session signer 0x26c640e5... expires at 1758103754, before the block
  for:
  - justification
  - what
- id: exp12
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0x86800a6c7fbea0a8abae36475ac60e8e29230848'
  is: '1758103766'
  says: session signer 0x86800a6c... expires at 1758103766, before the block
  for:
  - justification
  - what
- id: exp13
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0xbd046543b01756e8c8ceeebe8ce8f1534a210192'
  is: '1758122004'
  says: session signer 0xbd046543... expires at 1758122004, before the block
  for:
  - justification
  - what
- id: exp14
  call: '0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b'
  fn: getSessionExpirationForSigner(address)(uint256)
  args:
  - '0xba46d41ec8b88aa25f00859bd42dc516aa142d79'
  is: '1758122019'
  says: session signer 0xba46d41e... expires at 1758122019, before the block
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c10b9216, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account 0xc10b9216 delegates to unverified MinimalAccount-style logic; its own-key path
    requires ecrecover == address(this) with no ERC-1271; as real code its key recovers nothing and EIP-3607 stops
    sending, locking 48.84 USDC and 0.9988 USDe. PQ-20 INFORMATIONAL funds-locked, candidate bytecode; sessions
    expired before the block. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the account delegates to logic requiring ecrecover == address(this) with no ERC-1271; as real code its USDC and USDe lock, PQ-20 fits."
  claims: "a7e51eefb3dc8b719171abf4f388c592f22f7fbf3ae12fc65916756a6725b7c2"
related: []
---

## What happens

This account delegates by EIP-7702 to wallet logic whose owner is the account's own key. Its own-key path recovers the signer with ECDSA and requires the account itself; no ERC-1271 path exists. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate code](https://etherscan.io/address/0xd6999651fc0964b9c6b444307a0ab20534a66560#code) recovers the signer with ECDSA and runs a call batch when it equals the account itself.
- The [account](https://etherscan.io/address/0xc10b92168d15ff905fd5f31fcfcd331e521f0c4b) delegates to this code and holds 48.84 USDC and 0.9988 USDe at the block.
- A call batch signed by another key reverts, and the [delegate](https://etherscan.io/address/0xd6999651fc0964b9c6b444307a0ab20534a66560#code) has no ERC-1271 function.

## Reviewer notes

### Mechanism

The account's code is the 23-byte EIP-7702 delegation to 0xd6999651fc0964b9c6b444307a0ab20534a66560 (unverified, 21,564 bytes). The delegate's dispatcher has executeWithSig (0xba61557d), createSessionWithSig (0xb5051648), execute (0x3f707e6b), session view functions and ERC-721/1155 receivers; isValidSignature (0x1626ba7e) is absent and supportsInterface(0x1626ba7e) returns false. Both signature paths call the ecrecover precompile at 0x01 with all remaining gas and compare the recovered address with ADDRESS: createSessionWithSig reverts InvalidSignature(msg.sender, address(this)) unless it equals address(this) (bytecode 0x183b-0x186d), and executeWithSig runs the calls when it equals address(this), otherwise validating the recovered address as a session signer (bytecode 0x206c-0x20b1); execute runs only when msg.sender == address(this) or a session signer passes that validation. The account created 14 sessions in blocks 23,374,921-23,376,453 (SessionCreated logs); getSessionExpirationForSigner returns 1,758,103,608 to 1,758,122,019 for their 14 signers, all before the block's timestamp 1,794,969,479 (2026-11-18). As a delegation, ecrecover still returns the account; as real code, EIP-8151 makes it return nothing and EIP-3607 stops the account sending, so its USDC and USDe cannot move.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) is absent from the delegate and supportsInterface(0x1626ba7e) returns false.
- Ruled out: another key: executeWithSig signed by a different key reverts SessionExpired (0x1fd05a4a), since that key has no unexpired session.
- Ruled out: a direct unsigned path: execute() from an arbitrary caller reverts SessionExpired; it needs msg.sender == address(this) or an unexpired session.
- Ruled out: a live session key: the 14 SessionCreated logs (blocks 23,374,921-23,376,453) name 14 signers; getSessionExpirationForSigner for each is 1,758,103,608-1,758,122,019, before the block's timestamp 1,794,969,479.
- Ruled out: in use: a type-4 relayer transaction at block 23,374,921 set the delegation and called executeWithSig; it succeeded.
- Ruled out: a fault usable today: the session path rejects expired sessions and other keys, and the own-key path needs the account's own key; none found.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 15, every account on the delegate at block 26,438,999 (#3670).
