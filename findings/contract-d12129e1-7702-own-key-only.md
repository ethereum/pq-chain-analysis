---
id: contract-d12129e1-7702-own-key-only
format: 2
title: "Shielded-wallet account stops working if it takes this logic as real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xd12129e17c1504f7d580e3f50cd85a75dc502aa8"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd12129e17c1504f7d580e3f50cd85a75dc502aa8#code
  proxy_of: 
  copies: 7
  family: '0x94ae51b753aab63e1f172bea72ffd834966d3026b4306c5dfac93c473185ebfe'
  upgradeable: 
  admin: 
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: bytecode
checks:
- id: "deleg"
  code: "0xd12129e17c1504f7d580e3f50cd85a75dc502aa8"
  is: "delegation"
  target: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  is: "contract"
  bytes: 17305
  says: "the delegate is a 17305-byte contract"
  for:
  - what
- id: "self"
  bytecode: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  has: "5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146103da57"
  says: "the value-moving functions go on only when the caller is the account itself"
  for:
  - what
  - evidence-1
- id: "own"
  bytecode: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  has: "3073ffffffffffffffffffffffffffffffffffffffff1661152d8287878080601f0160208091040260200160405190810160405280939291908181526020018383808284375f81840152601f19601f820116905080830192505050505050506119cb565b73ffffffffffffffffffffffffffffffffffffffff161461158357"
  says: "the signed batch passes the account's own address to the signature check"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  has: "6001888888886040515f8152602001604052604051611f079493929190614320565b6020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-multicall"
  selector: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  fn: "multicall(bool,(address,bytes,uint256)[],uint256,bytes)"
  says: "the delegate has a signed batch entry point"
  for:
  - what
  - notes
- id: "sel-transfer"
  selector: "0x48cf4b897f64d81212c1423d78a05e828d0ce19d"
  fn: "transfer(((uint8,address,uint256),address,uint256)[])"
  says: "the delegate has a transfer entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xd12129e17c1504f7d580e3f50cd85a75dc502aa8"
  is: "0"
  says: "the account holds no ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xd12129e17c1504f7d580e3f50cd85a75dc502aa8"
  is: 1
  says: "the account's nonce is 1: its own key has signed for it"
  for:
  - whose
  - evidence-2
- id: "eip"
  ref: "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers"
  for:
  - action
  - justification
  - what
- id: "eip3607"
  ref: "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"
  says: "an account with real code cannot send transactions"
  for:
  - what
- id: own-key-passes
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0x7a0dc2a500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041672960e8aa73ec1c940ae7795ec741211d736491333309978295e4bbdda835b72f8141a36fb51e92af099e119612627a034fa88af1ac8a2d2f51dc5af8d7a6231c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef010048cf4b897f64d81212c1423d78a05e828d0ce19d'
  is: '0x'
  says: on a stand-in account with this delegation, the signed batch runs on the stand-in's own signature
  for: [what, notes]
- id: other-key-fails
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0x7a0dc2a5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412d868af9ca629b78b711faa628e43730cdb426ffeec2db349d9a4ad8f7ef82511c58c0237f407a6ae9fda48295ec80b46e98afb8f248a6e958e4618d9a6980ec1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef010048cf4b897f64d81212c1423d78a05e828d0ce19d'
  reverts_with: 'Invalid signature'
  says: the same call signed by another key is refused
  for: [what, notes]
- id: own-key-passes-2
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0xc61e6b9d0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a865084d6647bf67f0569ef0a9120cec4795fb093e86e29d2423bc2613727b3f02e2213cb1ca845f6587c95aac0fef76790167ad8cf479a87e944e1b212112c61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef010048cf4b897f64d81212c1423d78a05e828d0ce19d'
  is: '0x'
  says: on a stand-in account with this delegation, the second signed function, 0xc61e6b9d, runs on the stand-in's own signature
  for: [what, notes]
- id: other-key-fails-2
  call: '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706'
  data: '0xc61e6b9d0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b75aca2fb689845b930de55631109376f6340cafd0c47c94f30bbeced501aa8d66fe3bffdd93983286d9e6861e11a665f93a4bae1f833e4286d6d2aea7ce69601b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4d68f36b3cd94504e1d07e5420e18ff2dc187706':
      code: '0xef010048cf4b897f64d81212c1423d78a05e828d0ce19d'
  reverts_with: 'RelayAdapt: Invalid signature'
  says: the same call signed by another key is refused
  for: [what, notes]
sources:
- who: "skylenet:T-01a28ea5-ff0c-74e0-843d-6f6cf644e3f1, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: multicall and 0xc61e6b9d run only on a recovery of the account itself; transfer, shield, wrap and unwrap refuse a stranger; the rest are views: PQ-20."
  claims: "fa0c96b129ee09e3da621a50366f15bb1c8c02c994dcf7af62b7c3f42a8ab451"
related: []
---

## What happens

This account delegates through EIP-7702 to shielded-wallet logic whose value-moving functions run only on the account's own call, and whose signed functions recover the account itself. As real code its own key recovers nothing and it cannot send transactions, so nothing runs any more.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x48cf4b897f64d81212c1423d78a05e828d0ce19d#code) runs its transfer, shield and wrap functions only on the account's own call, and its signed functions only when the signer is the account itself.
- This [account](https://etherscan.io/address/0xd12129e17c1504f7d580e3f50cd85a75dc502aa8) delegates to that code, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The delegate (17,305 bytes, no verified source) is a RAILGUN EIP-7702 delegate. Its value-moving functions (transfer, shield, wrapBase, unwrapBase) require the caller to be the account itself ("RelayAdapt: External call to onlySelf function" otherwise). Its signed batch, multicall(bool,(address,bytes,uint256)[],uint256,bytes), recovers the signer through the 0x01 precompile and goes on only when it equals ADDRESS, and so does a second signed function, 0xc61e6b9d; the account's self-call from that batch is what reaches the onlySelf functions. The remaining selectors are views (nonce, DOMAIN_SEPARATOR, hashes, adaptImplementation, railgun, wBase). No stored key and no ERC-1271 call stand beside these checks. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot move funds.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (7) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
- 2026-12-26: confirmed by a reader who is not the finder: every check re-run at the block, both signed functions run on a stand-in account, and every other state-changing function refused to a stranger. The account holds no ETH or priced token, so impact is liveness.
