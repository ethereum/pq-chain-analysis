---
id: doodstrategy-a351ee5b-signed-shortcut-lost
format: 2
title: DOODSTR holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  name: DoodStrategy
  code: verified
  code_url: https://etherscan.io/address/0xa351ee5b1922ee6e37cbefca1a2757939980a349#code
  copies: 4
  family: 05651f9a6562d0b8d75b690b1fd8b269
  upgradeable: 'no'
  admin: '0xf0cd6ed016b8ea6935512cd929aba634b98aad03'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: approve(address,uint256)
  says: the runtime code has the direct approve function
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  file: contracts/DoodStrategy.sol
  line: 3071
  has: function permit(
  says: permit is defined in the verified source
  for:
  - evidence-1
- id: permit-recover
  source: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  file: contracts/DoodStrategy.sol
  line: 3130
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-code
  bytecode: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  has: 60208060808960015afa90853d51036106ea57
  says: the runtime code calls ecrecover with all gas and checks the returned address
  for:
  - notes
- id: permit-match
  source: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  file: contracts/DoodStrategy.sol
  line: 3136
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the ecrecover result equals the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001ca31df012df27a832993fa7d8bdacb890a0d0a51f69d14cb1012b6d2d37fe87c750b299d9ffef93c2196eaa2c0f5b60c393311c3f04f2ad397727edc13d8656c3'
  is: ''
  says: a permit signed by a fresh account passes at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  data: '0xd505accf000000000000000000000000f0cd6ed016b8ea6935512cd929aba634b98aad03000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001ca31df012df27a832993fa7d8bdacb890a0d0a51f69d14cb1012b6d2d37fe87c750b299d9ffef93c2196eaa2c0f5b60c393311c3f04f2ad397727edc13d8656c3'
  reverts_with: '0xddafbaef'
  says: the same signature naming another holder reverts InvalidPermit
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  file: contracts/DoodStrategy.sol
  lines:
  - 2868
  - 2890
  has: mstore(0x00, caller()) sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the allowance under the caller's own address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xf0cd6ed016b8ea6935512cd929aba634b98aad03'
  is: true
  says: a direct approve call from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has its full supply at this address
  for:
  - evidence-3
  - what
- id: owner-balance
  call: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf0cd6ed016b8ea6935512cd929aba634b98aad03'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: owner()(address)
  is: '0xf0cd6ed016b8ea6935512cd929aba634b98aad03'
  says: the owner account is 0xf0cd6ed016b8ea6935512cd929aba634b98aad03
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xf0cd6ed016b8ea6935512cd929aba634b98aad03'
  is: empty
  says: the owner account has no code
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xf0cd6ed016b8ea6935512cd929aba634b98aad03'
  min: 1
  says: the owner account has sent transactions, so it is live
  for:
  - evidence-3
  - what
- id: collections
  call: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: getCollectionCount()(uint256)
  is: 0
  says: no collection is added to the strategy
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  is: 0
  says: the token contract holds no ETH at the block
  for:
  - evidence-3
  - what
- id: transfer-call
  call: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xf0cd6ed016b8ea6935512cd929aba634b98aad03'
  is: true
  says: a transfer call from the owner succeeds at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; a delegation still recovers
  for:
  - action
  - justification
  - what
- id: deadline
  source: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  file: contracts/DoodStrategy.sol
  line: 3097
  has: if gt(timestamp(), deadline) {
  says: permit's deadline is the only time guard before the signature check
  for:
  - notes
- id: permit2-guard
  source: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  file: contracts/DoodStrategy.sol
  lines:
  - 3080
  - 3088
  has: if iszero(or(xor(shr(96, shl(96, spender)), _PERMIT2), iszero(not(value)))) {
  says: a Permit2 spender must be approved for the maximum value
  for:
  - notes
- id: no-proxy-slot
  storage: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - upgradeable
- id: no-upgrade-fn
  selector: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade-fn2
  selector: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-upgrade-fn3
  selector: '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  fn: upgrade(address,address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - upgradeable
- id: hook-token
  call: '0xd22bdad42587c16ad94d26f10746a5f9969728c4'
  fn: strategyToken()(address)
  is: '0xd7664C81653E35d37c9e9F2325d14AfcBd71a05C'
  says: the hook names 0xd7664c81653e35d37c9e9f2325d14afcbd71a05c as its strategy token
  for:
  - notes
- id: hook-dep-ours
  call: '0xd22bdad42587c16ad94d26f10746a5f9969728c4'
  fn: deploymentBlock(address)(uint256)
  args:
  - '0xa351ee5b1922ee6e37cbefca1a2757939980a349'
  is: 0
  says: the hook records no pool deployment for this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a351ee5b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs the DOODSTR token: permit recovers the signer with ecrecover and reverts unless
    it equals the named holder, with no ERC-1271 selector in the runtime code; approve sets the caller''s own allowance
    by a direct call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.
    The token is dormant in use at the block: its owner holds the whole 1e27 supply, no collection is added, and
    it holds no ETH; a fresh-key permit succeeds at the block. Migration notice, PQ-19, INFORMATIONAL (the study''s
    LOW is replaced). The fix is a notice: use approve directly once the account takes real code. The refuter agreed
    without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: permit recovers with ecrecover and requires the holder with no ERC-1271 path, approve acts directly, and the owner holds the whole 1e27 supply."
  claims: "5d3e0eabef552a52bdf915d472262a4d92f7e9f7ec4bd6c8a066689c93accbc6"
related: []
---

## What happens

The DOODSTR token lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. It is dormant: its owner holds the whole supply, no collection is added and it holds no ETH.

## Evidence

- [permit](https://etherscan.io/address/0xa351ee5b1922ee6e37cbefca1a2757939980a349#code) recovers the signer with ecrecover and reverts unless it equals the holder; no ERC-1271 check.
- [approve](https://etherscan.io/address/0xa351ee5b1922ee6e37cbefca1a2757939980a349#code) sets the caller's own allowance without a signature.
- [This token](https://etherscan.io/address/0xa351ee5b1922ee6e37cbefca1a2757939980a349#code) is dormant: its owner holds the whole supply, no collection is added and it holds no ETH.

## Reviewer notes

### Mechanism

DoodStrategy inherits Solady ERC20 with EIP-2612 permit. permit (contracts/DoodStrategy.sol lines 3071-3152) checks the deadline argument (line 3097), builds the EIP-712 digest, calls the ecrecover precompile 0x01 in assembly with gas() (line 3130), and reverts with InvalidPermit unless mload(returndatasize()) equals the holder (lines 3136-3139); it then increments the holder's nonce and stores the allowance (lines 3141-3145). No ERC-1271 call or code-size test sits on the path. approve (lines 2868-2890) stores the allowance under caller() (lines 2884-2885) with no signature. Under EIP-8151 ecrecover returns nothing for a recovered address with real code, so returndatasize is 0, mload(0) is the digest, the comparison fails and permit reverts; an EIP-7702 delegation still recovers. The token is dormant: totalSupply is 1e27 DOODSTR, all held by the owner 0xf0cd...d03 (no code, nonce 50), no collection is added and it holds no ETH; a transfer call from the owner succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the runtime code, and permit has no such branch (lines 3071-3152).
- Ruled out: another signed function: the runtime code has no delegateBySig, bytes-permit or bool-permit selector; permit is the only recovery in the deployed contract.
- Ruled out: a fixed gas amount on the recovery: permit calls staticcall(gas(), 1, ...) (line 3130), and the runtime code holds that call sequence; the gas is not a constant below 6,100.
- Ruled out: a signature checked again later: permit checks the signature and sets the allowance in the same call (lines 3136-3145); nothing stores a signature for a later step.
- Ruled out: a closed path: permit's guards are the deadline (line 3097), the nonce, the signature, and the rule that a Permit2 spender needs the maximum value (lines 3080-3088); no pause or owner switch; a fresh-account permit and an owner transfer call succeed at the block.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the runtime code has no upgradeTo, upgradeToAndCall or upgrade selector; the source has no delegatecall; the scaffold's DELEGATECALL byte is trailing data after INVALID at 0x27bb.
- Ruled out: an idle or retired copy: this token has its full supply at this address, all held by its owner, an account with no code that has sent transactions; balanceOf(owner) equals totalSupply, so no other account holds it. The hook 0xd22b... names 0xd7664c... as its strategy token and records no pool deployment here; this address still has its own supply and live owner, so it is dormant in use, not retired.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
