---
id: fxusd-65d72aa8-signed-shortcut-lost
format: 2
title: rUSD holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its account to real code; a direct
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  name: FxUSD
  code: verified
  code_url: https://etherscan.io/address/0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd#code
  proxy_of: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9b54b7703551d9d0ced177a78367560a8b2edda4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that a direct approve call still
  works.
evidence_level: source
checks:
- id: code-proxy
  code: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  is: contract
  bytes: 2091
  says: the address runs 2,091 bytes of proxy code at the block
  for:
  - notes
- id: impl-slot
  storage: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  says: the EIP-1967 implementation slot names the FxUSD code at 0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd
  for:
  - notes
- id: admin-slot
  storage: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x9b54b7703551d9d0ced177a78367560a8b2edda4'
  says: the EIP-1967 admin slot holds a separate admin contract, not this address
  for:
  - notes
- id: proxy-init
  storage: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  slot: '0x0'
  is: 1
  says: the initializer counter at this address is 1, so this proxy is the address that was set up
  for:
  - notes
- id: code-impl
  code: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  is: contract
  bytes: 18905
  says: the implementation the proxy delegates to runs 18,905 bytes of contract code
  for:
  - evidence-3
- id: name
  call: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  fn: name()(string)
  args: []
  is: f(x) rUSD
  says: the token's name at this address is f(x) rUSD
  for:
  - notes
- id: symbol
  call: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  fn: symbol()(string)
  args: []
  is: rUSD
  says: the token's symbol at this address is rUSD
  for:
  - what
- id: supply
  call: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  fn: totalSupply()(uint256)
  args: []
  is: 93907694003320314054128
  says: the token answers a supply at this address, so it was initialized here
  for:
  - evidence-3
- id: holder
  call: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6dc7a100d09ddbf344fc4dd0398f79500d0c2716'
  is: 87413111730096620313620
  says: a real holder holds this token at the block
  for:
  - evidence-3
- id: permit-sel
  selector: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs carries the EIP-2612 permit entry
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  fn: approve(address,uint256)
  says: the code that runs carries a direct approve entry
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 74
  has: 'address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid
    signature"); _approve(owner, spender, value);'
  says: permit recovers the signer with ECDSA, requires it to equal the holder, and sets that holder's allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 144
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount); return true;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-nothing
  source: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  file: '@openzeppelin/contracts-upgradeable-v4/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  file: '@openzeppelin/contracts-upgradeable-v4/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 26
  - 27
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: 'permit''s recovery reverts with ECDSA: invalid signature when no address comes back'
  for:
  - what
- id: no-1271
  bytecode: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  has: '0x1626ba7e'
  absent: true
  says: the code that runs has no ERC-1271 isValidSignature entry
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  has: '0x20c13b0b'
  absent: true
  says: the code has no legacy isValidSignature entry either
  for:
  - evidence-3
- id: permit-typehash
  bytecode: '0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the EIP-2612 permit type hash is in the runtime code
  for:
  - evidence-1
- id: permit-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000065d72aa8da931f047169112fcf34f52dbaae7d18000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e4d505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b5f35c052f9cf543dfa8c6f21d8375976c6f333804fa5d74672b9a1474cb28131760c362040c98134dc258af948327d5a1f6556d3ad9a1ecec95acd8349a8c2f40000000000000000000000000000000000000000000000000000000000000000000000000000000065d72aa8da931f047169112fcf34f52dbaae7d1800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x65d72aa8da931f047169112fcf34f52dbaae7d18':
      stateDiff:
        '0x512bd46785181385ef5816963b2ce7cb7570c9c216c0a60bb051a71201231e86': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d5700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000f4240'
  says: a permit signed by the holder sets that holder's allowance in the same call, on an account holding a balance
  for:
  - evidence-1
- id: permit-other-owner
  call: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 1900000000
  - 27
  - '0x5f35c052f9cf543dfa8c6f21d8375976c6f333804fa5d74672b9a1474cb28131'
  - '0x760c362040c98134dc258af948327d5a1f6556d3ad9a1ecec95acd8349a8c2f4'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature under another holder is refused as an invalid signature
  for:
  - evidence-1
  - justification
- id: permit-zero-spender
  call: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000000'
  - 1000000
  - 1900000000
  - 27
  - '0x85c5327e7671229af7e295bf615018271ded99d3fac2851367ccc624185911ec'
  - '0x672d27957bf79b9437a30d4828d6316c8217f32cf123d4b29ada68e4e61a09b0'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: 'ERC20: approve to the zero address'
  says: permit goes through the same approval step as approve, which refuses a zero spender
  for:
  - notes
- id: approve-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba42000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000065d72aa8da931f047169112fcf34f52dbaae7d1800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000065d72aa8da931f047169112fcf34f52dbaae7d1800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000a1'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d5700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005'
  says: a contract calling approve sets its own allowance with no signature
  for:
  - action
  - evidence-2
  - what
- id: approve-code
  call: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x00'
  is: true
  says: an account that holds code approves a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
- id: nonce
  call: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  fn: nonces(address)(uint256)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0
  says: the test holder's permit nonce is zero at the block
  for:
  - notes
- id: domain
  call: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0xf7af963f84d0bf9c8afab247a0198c18456d572f27e9da7a27f410a93f5c7ded'
  says: the domain separator the test permit signature is hashed under
  for:
  - notes
- id: no-approvals
  logs: '0x65d72aa8da931f047169112fcf34f52dbaae7d18'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26437000
  to: 26438999
  count: 0
  says: no Approval event falls in the 2,000 blocks up to the block
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change drops a recovery for an account with real code and keeps it for an EIP-7702 delegation
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-65d72aa8, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: f(x) rUSD proxy 0x65d72aa8 (2,091-byte EIP-1967 proxy to the verified FxUSD code, admin a ProxyAdmin):
    the only signed path is EIP-2612 permit, which recovers with ECDSA and compares the recovered address with the
    owner argument, not the caller; approve is the direct path and works from an account with code (Multicall3 and
    a code override), and neither ERC-1271 selector nor any other signed entry is present. Kept PQ-19, INFORMATIONAL:
    a holder whose account takes real code loses only the gasless permit path, nothing is locked. Fix: call approve
    directly after migrating. Open question: whether permit was ever used, which only the logs answer and the 2,000-block
    window cannot settle; the card stays a candidate. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation and admin slots, the name and supply through the proxy, permit and approve on the implementation, a permit accepted for its owner and refused under another, a permit that still succeeds with code at the holder, a direct approve from a code-bearing caller, both ERC-1271 selectors absent, and the all-gas recovery. PQ-19 INFORMATIONAL follows: only the signed shortcut is lost, by the holder's own migration."
  claims: "392bfa36e19f1c2a77e96e284da4d5e26402a394f1439cca9cbf61ba35078fa5"
related: []
---

## What happens

The rUSD token lets a holder set a spender's allowance with an off-chain ECDSA signature (permit) or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd#code) recovers the signer with ECDSA and requires it to equal the holder named in the call: a valid signature sets that holder's allowance, and another holder's is refused.
- [approve](https://etherscan.io/address/0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd#code) sets the caller's own allowance with no signature; a contract calling it gets an allowance set, so an account with real code keeps this path.
- [The code](https://etherscan.io/address/0x13d8dc5b2b45e6ff2182fbd874ceb5e27b822fbd#code) has no ERC-1271 entry, so a holder whose account takes real code is never asked another way; the token answers a supply here, and a real holder holds it.

## Reviewer notes

### Mechanism

The proxy 0x65d72aa8 delegates to FxUSD at 0x13d8dc5b. Its permit (ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-2612 digest under the domain separator the token answers, recovers the signer with ECDSAUpgradeable.recover (line 71), requires that address to equal the holder named in the call (line 72) and then sets that holder's allowance through the same _approve that approve uses (line 74). ECDSAUpgradeable.tryRecover (lines 139-142) turns a recovery that returns no address into RecoverError.InvalidSignature, and recover reverts with 'ECDSA: invalid signature' (lines 26-27): that is what EIP-8151 makes happen for a holder whose account has real code. approve (ERC20Upgradeable.sol, lines 141-144) sets the caller's own allowance with no signature and no code check. FxUSD's own source takes no signature; the runtime code holds one recovery site, in permit's body. Neither ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and permit has no such branch (lines 56-75).
- Ruled out: another signed path: the runtime code holds one ecrecover sequence, in permit's body, and FxUSD's own source takes no signature.
- Ruled out: the implementation address used alone: its own storage is uninitialized (empty name and symbol, zero supply) while the proxy's is set (initializer counter 1, a supply), so the proxy is the address in use.
- Ruled out: a fixed or capped gas amount on the way to the recovery: the library calls the ecrecover opcode with all remaining gas, so the higher price cannot make it fail; not a gas finding.
- Ruled out: a signature another party already holds and this contract checks later: permit checks the signature in the call that sets the allowance; nothing is kept for a later check.
- Ruled out: funds locked by a holder's migration: permit sets an allowance and approve sets the same one, so nothing the contract holds depends on the signature.
- Ruled out: a sender-gas-limits issue: the study's record holds no replay of a transaction of this token.
- Ruled out: another copy in use: the tool reads one address with this code.
- Ruled out: a permit test that proves nothing for a funded holder: the test call gives the signing account a balance by state override and reads the allowance back in the same call.

### Questions

- Whether permit has been used on this token, and by which holders, is not read here: permit and approve emit the same Approval event, so it takes those events and the transactions behind them, and the node refuses log ranges wider than 2,000 blocks; none falls in the 2,000 blocks up to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
