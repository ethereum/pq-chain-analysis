---
id: uusd-61a10e85-signed-shortcut-lost
format: 2
title: UUSD permit and signed transfers stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed paths only by moving its account to real code; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61a10e8556bed032ea176330e7f17d6a12a10000'
  name: UUSD
  code: verified
  code_url: https://etherscan.io/address/0xa4f44c290cc693fc0c985d679281c61e99d9be9a#code
  proxy_of: '0xa4f44c290cc693fc0c985d679281c61e99d9be9a'
  copies: 2
  family: b50051cf4a5250e36fe8d785c015fbcf
  upgradeable: 'no'
  admin: '0x61108af7de820cace912f6aef863c19d1dc2b7fe'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and signed transfers stop once their account takes real code, and to call approve
  or transfer directly.
evidence_level: source
checks:
- id: name
  call: '0x61a10e8556bed032ea176330e7f17d6a12a10000'
  fn: name()(string)
  is: Unity USD
  says: the token's name is Unity USD
  for:
  - what
- id: permit-ecdsa
  source: '0xa4f44c290cc693fc0c985d679281c61e99d9be9a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-ecdsa
  source: '0xa4f44c290cc693fc0c985d679281c61e99d9be9a'
  file: src/UUSD.sol
  lines:
  - 443
  - 445
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: the signed transfers and cancel recover the signer with ECDSA and require it to equal the authorizer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xa4f44c290cc693fc0c985d679281c61e99d9be9a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xa4f44c290cc693fc0c985d679281c61e99d9be9a'
  file: src/UUSD.sol
  lines:
  - 292
  - 306
  has: _transfer(msg.sender, recipients[i], amounts[i]);
  says: batchTransfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x61a10e8556bed032ea176330e7f17d6a12a10000'
  fn: paused()(bool)
  is: true
  says: the token is paused
  for:
  - what
- id: supply
  call: '0x61a10e8556bed032ea176330e7f17d6a12a10000'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - what
- id: owner
  call: '0x61a10e8556bed032ea176330e7f17d6a12a10000'
  fn: owner()(address)
  is: '0x009c5467667dcd2ab8c310e84b105cc0b570a8f4'
  says: the token's owner
  for:
  - what
- id: threshold
  call: '0x009c5467667dcd2ab8c310e84b105cc0b570a8f4'
  fn: getThreshold()(uint256)
  is: '4'
  says: the owner is a Safe with threshold 4
  for:
  - what
- id: owners
  call: '0x009c5467667dcd2ab8c310e84b105cc0b570a8f4'
  fn: getOwners()(address[])
  is:
  - '0x5eeeba8d2c335c479f748aa71d5e639c13aa4404'
  - '0x8e86d58bc9455c1439cab2f9c37a95ba1837ae3e'
  - '0x2cc89432315d20ffc6973ec4fcb9dc97cc8812ac'
  - '0x887818a767c2b3ce9feff05e81236ca4a02f5afd'
  - '0x1b4c84ac3e37cad6aacc582e54bacb083a3b156f'
  - '0x06d08a182bc72719392f8c608750ed7ba355b984'
  - '0xf23c4a49e0a95ec9b0283d997c43958dc1db0c1c'
  says: the owner Safe has seven owners
  for:
  - what
- id: unpause-ok
  call: '0x61a10e8556bed032ea176330e7f17d6a12a10000'
  data: '0x3f4ba83a'
  from: '0x009c5467667dcd2ab8c310e84b105cc0b570a8f4'
  is: 0x
  says: unpause() called by the owner succeeds
  for:
  - what
- id: approve-paused
  call: '0x61a10e8556bed032ea176330e7f17d6a12a10000'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0xd93c0665'
  says: approve reverts with EnforcedPause while paused
  for:
  - what
- id: twa-paused
  call: '0x61a10e8556bed032ea176330e7f17d6a12a10000'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 0
  - 99999999999
  - '0x00000000000000000000000000000000000000000000000000000000000000aa'
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xd93c0665'
  says: transferWithAuthorization reverts with EnforcedPause while paused
  for:
  - what
- id: safe-nonce
  call: '0x009c5467667dcd2ab8c310e84b105cc0b570a8f4'
  fn: nonce()(uint256)
  is: '5'
  says: the owner Safe has executed five transactions
  for:
  - what
- id: pa1-owner
  call: '0x61108af7de820cace912f6aef863c19d1dc2b7fe'
  fn: owner()(address)
  is: '0x2d49cb4194dfa42d711699a87c10c6bbc05d94b6'
  says: the proxy's ProxyAdmin is owned by a second ProxyAdmin
  for:
  - upgradeable
  - what
- id: pa2-owner
  call: '0x2d49cb4194dfa42d711699a87c10c6bbc05d94b6'
  fn: owner()(address)
  is: '0x009c5467667dcd2ab8c310e84b105cc0b570a8f4'
  says: the second ProxyAdmin is owned by the Safe
  for:
  - upgradeable
  - what
- id: pa2-upgrade-pa1-fails
  call: '0x2d49cb4194dfa42d711699a87c10c6bbc05d94b6'
  fn: upgradeAndCall(address,address,bytes)()
  args:
  - '0x61108af7de820cace912f6aef863c19d1dc2b7fe'
  - '0xa4f44c290cc693fc0c985d679281c61e99d9be9a'
  - 0x
  from: '0x009c5467667dcd2ab8c310e84b105cc0b570a8f4'
  reverts: true
  says: the Safe's upgradeAndCall through the second ProxyAdmin, aimed at the first, reverts
  for:
  - upgradeable
  - what
- id: safe-pa1-refused
  call: '0x61108af7de820cace912f6aef863c19d1dc2b7fe'
  fn: upgradeAndCall(address,address,bytes)()
  args:
  - '0x61a10e8556bed032ea176330e7f17d6a12a10000'
  - '0xa4f44c290cc693fc0c985d679281c61e99d9be9a'
  - 0x
  from: '0x009c5467667dcd2ab8c310e84b105cc0b570a8f4'
  reverts_with: '0x118cdaa7'
  says: the Safe calling the first ProxyAdmin directly is refused as unauthorized
  for:
  - upgradeable
  - what
- id: pa2-pa1-ok
  call: '0x61108af7de820cace912f6aef863c19d1dc2b7fe'
  fn: upgradeAndCall(address,address,bytes)()
  args:
  - '0x61a10e8556bed032ea176330e7f17d6a12a10000'
  - '0xa4f44c290cc693fc0c985d679281c61e99d9be9a'
  - 0x
  from: '0x2d49cb4194dfa42d711699a87c10c6bbc05d94b6'
  is: []
  says: only a call from the second ProxyAdmin would pass the first's owner check, and the second cannot make that
    call
  for:
  - upgradeable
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
- who: r-61a10e85, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts/what-1: the proxy is not upgradeable in practice: its ProxyAdmin is owned by another ProxyAdmin
    that can only send upgradeToAndCall, which the inner admin lacks; card should say upgradeable no (owner settings
    only) and drop ''upgradeable'' from What happens; setter: no upgrade path exists, so the card must not imply
    a code fix; the notice and its action (use approve/transfer directly) still stand (the card was edited after
    this answer)'
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: UUSD permit and EIP-3009 signed transfers ECDSA-only; approve and transfer direct;
    paused, supply 0, the 4-of-7 Safe can unpause. LOW -> INFORMATIONAL. Refuter''s objection taken; corrected after
    refutation: upgradeable set to no (ProxyAdmin 0x61108af7 owned by ProxyAdmin 0x2d49cb41, upgrade reverts, direct
    call unauthorized) and the text no longer calls the token upgradeable.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: uusd-61a10e85-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "7689bd941f345d52da4383bb6ad085a03207bce693ad8942ed6269e5bd32b1ed"
related: []
---

## What happens

This Unity USD token lets a holder approve or transfer by an ECDSA signature or by a direct call. It is paused with no supply; its owner, a 4-of-7 Safe, can unpause it but cannot upgrade it. A holder whose account takes real code then loses the signed paths only; EIP-7702 delegations keep working.

## Evidence

- [permit and the signed transfers](https://etherscan.io/address/0xa4f44c290cc693fc0c985d679281c61e99d9be9a#code) accept only an ECDSA signature that recovers the holder; approve needs none.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 55-69) checks the deadline, recovers the EIP-712 digest with ECDSA.recover, requires it to equal owner, then calls _approve. transferWithAuthorization and receiveWithAuthorization (UUSD.sol, lines 322-394) check pause, freeze, window and nonce, then _validateSignature (lines 436-446) requires the ECDSA-recovered address to equal from; cancelAuthorization (lines 404-420) uses it too and is not paused. No ERC-1271 path. approve and batchTransfer need no signature. At the block paused() is true, so _approve and _update (lines 468-489) revert with EnforcedPause; totalSupply is 0. owner() is a Safe (threshold 4, nonce 5); admin() is unset; unpause from the Safe succeeds in a call. The proxy's ProxyAdmin 0x61108af7 is owned by a second ProxyAdmin 0x2d49cb41, owned by the Safe. The second can only send upgradeToAndCall, which the first does not implement, so the Safe's upgradeAndCall through the second reverts; the Safe calling the first directly is refused as unauthorized. The code cannot be upgraded; the owner can only change settings such as pause.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit (lines 55-69) and _validateSignature (UUSD.sol lines 436-446) have none.
- Ruled out: a fixed gas amount: both paths use OpenZeppelin ECDSA.recover, the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: a signature another party holds and relies on later (EIP-3009 authorizations): the signer can already take it back without migrating, by cancelAuthorization or by moving its balance, since an authorization reserves no funds; so this is a notice.
- Ruled out: the path closed for good: the contract is paused, but its owner Safe can unpause it (the call succeeds at the block).
- Ruled out: an upgrade of the proxy: only the first ProxyAdmin can upgrade it (the call from it succeeds), and its owner, the second ProxyAdmin, cannot make it act: the Safe's upgradeAndCall through the second reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
