---
id: contract-04e65c48-signed-shortcut-lost
format: 2
title: BTC Mining DAO share holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  code: bytecode
  code_url: https://etherscan.io/address/0x04e65c4894d2e1a21c12b61f546e91320bf27ab9#code
  proxy_of: '0xffc84649842ef827e2cbe4d0d5e94ac6b81d54dc'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa5836689cb1d1fbfa027259bf19a58e01472b409'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: name()(string)
  is: BTC Mining DAO
  says: the vault's token name on chain is BTC Mining DAO
  for:
  - what
- id: permit-sel
  selector: '0xffc84649842ef827e2cbe4d0d5e94ac6b81d54dc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has an EIP-2612 permit
  for:
  - what
- id: permit-good
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cb28933acf4a0b5b4f2ae03e707b2489dd16e63e8d7e1f8513e613e3a5d7cdc5f141dce0ad6f11fe334412063814adda6bc5aedf750eb953bb95bac1913da24d2'
  is: 0x
  says: a permit signed with ECDSA by the holder 0x7e5f…5bdf (private key 1) for its own address is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong-owner
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  data: '0xd505accf000000000000000000000000d1d9ea7028326ec7886d3000e085cf85be637196000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cb28933acf4a0b5b4f2ae03e707b2489dd16e63e8d7e1f8513e613e3a5d7cdc5f141dce0ad6f11fe334412063814adda6bc5aedf750eb953bb95bac1913da24d2'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature naming another holder, the Safe 0xd1d9…7196 (a contract), is refused: the recovered
    address must equal the holder'
  for:
  - evidence-1
  - justification
  - what
- id: safe-code
  code: '0xd1d9ea7028326ec7886d3000e085cf85be637196'
  is: contract
  says: the holder named in the refused permit is a contract
  for:
  - evidence-1
- id: permit-str
  bytecode: '0xffc84649842ef827e2cbe4d0d5e94ac6b81d54dc'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text ''ERC20Permit: invalid signature'''
  for:
  - evidence-1
  - what
- id: recover-gas
  bytecode: '0xffc84649842ef827e2cbe4d0d5e94ac6b81d54dc'
  has: 6020604051602081039080840390855afa15
  says: the recovery call forwards all remaining gas (GAS then STATICCALL), no fixed amount
  for:
  - evidence-1
- id: approve-sel
  selector: '0xffc84649842ef827e2cbe4d0d5e94ac6b81d54dc'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
- id: approve-call
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: any address can approve a spender by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x04e65c4894d2e1a21c12b61f546e91320bf27ab9'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-04e65c48, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Second issue on the BTC Mining DAO vault: its share token''s permit is ECDSA-only (no ERC-1271),
    approve direct; supply 0. PQ-19, INFORMATIONAL; bytecode, candidate; distinct from the member-signer card. Refuter
    agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit accepts a holder key's own ECDSA signature and refuses it naming a contract owner; no 1271 call; approve direct; supply 0"
  claims: "c96cdabbba28219ad233cef179322fc7c284ac43ccb81db280d6c870512ae8ca"
related: []
---

## What happens

This BTC Mining DAO vault token lets a holder approve a spender by signing a permit, checked with ECDSA against the holder. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The holder can still call approve directly. No shares exist yet.

## Evidence

- [permit](https://etherscan.io/address/0x04e65c4894d2e1a21c12b61f546e91320bf27ab9#code) accepts a holder's own ECDSA signature and refuses one that does not recover the holder named in the call.
- [approve](https://etherscan.io/address/0x04e65c4894d2e1a21c12b61f546e91320bf27ab9#code) is a direct call any holder can make without a signature.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xffc84649842ef827e2cbe4d0d5e94ac6b81d54dc, an ERC-20 share token (deposit, withdraw, members, isValidSignature) with an OpenZeppelin-style EIP-2612 permit (0xd505accf, nonces, DOMAIN_SEPARATOR). An eth_call of permit signed by private key 1 for its own address 0x7e5f…5bdf, with the standard Permit typehash, the on-chain DOMAIN_SEPARATOR and nonce 0, succeeds at the block; the same signature with the owner Safe 0xd1d9…7196 named as holder reverts 'ERC20Permit: invalid signature', and malformed r,s revert 'ECDSA: invalid signature'. The code has two ecrecover calls, both forwarding all remaining gas (GAS before STATICCALL at 0x2731 and 0x2f13): one in isValidSignature, one in permit. Under EIP-8151 a holder whose account takes real code recovers to nothing, so its permits fail; approve (0x095ea7b3) stays a direct call. totalSupply is 0 at the block, so no holder exists today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is pushed only twice, both in the dispatcher (offsets 0x2ce and 0x2d9), and a permit naming the owner Safe (a contract) reverts with the ERC20Permit signature error, not a call to the Safe.
- Ruled out: a break with nobody migrating: both recoveries forward all remaining gas (GAS then STATICCALL), no constant.
- Ruled out: the vault's member signatures (isValidSignature accepting only members): a separate issue with its own card, contract-04e65c48-rotate-signer-before-migrating; not judged here.
- Ruled out: an unused implementation: this address is an initialized proxy named BTC Mining DAO with an owner.
- Ruled out: copies: the dossier lists none; the member-signer card counts 9 addresses running this code, not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
