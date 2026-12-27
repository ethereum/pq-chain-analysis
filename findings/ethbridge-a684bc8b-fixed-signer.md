---
id: ethbridge-a684bc8b-fixed-signer
format: 2
title: Users' bridged ZIG locks if the bridge's fixed owner key takes real code
status: confirmed
severity: CRITICAL
justification: The 49,000 ZIG held locks if the fixed owner key's account takes real code; no function can replace
  that key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  name: EthBridge
  code: verified
  code_url: https://etherscan.io/address/0xa684bc8bd5b130c2c32516a521ca3334951727c8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Have the owner key sign a release of the held ZIG to a new bridge with a replaceable signer before its account
  takes real code.
evidence_level: source
checks:
- id: code
  code: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  is: contract
  bytes: 3880
  says: the address runs 3,880 bytes of contract code
  for:
  - evidence-1
  - what
- id: immutable
  source: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  file: EthBridge.sol
  line: 93
  has: address immutable private bridgeOwner;
  says: the bridge owner is fixed in the code as an immutable
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  file: EthBridge.sol
  line: 102
  has: bridgeOwner = _bridgeOwner;
  says: the constructor writes the bridge owner once
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  file: EthBridge.sol
  line: 170
  has: return ecrecover(messageHash, v, r, s);
  says: the message signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  file: EthBridge.sol
  line: 114
  has: require(_signer == bridgeOwner, "BadSigner");
  says: the recovered signer must equal the fixed bridge owner or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: convert
  source: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  file: EthBridge.sol
  line: 121
  has: IERC20(token).transfer(_sender, _amount);
  says: a valid message transfers the token to the recipient named in the signed params
  for:
  - action
  - evidence-2
  - what
  - whose
- id: params
  source: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  file: EthBridge.sol
  line: 116
  has: (address _sender, uint256 _amount, uint256 _nonce, uint256 _chainId) = abi.decode(_params, (address, uint256,
    uint256, uint256));
  says: the recipient and amount come from the signed message params
  for:
  - action
  - evidence-2
  - what
  - whose
- id: deposit
  source: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  file: EthBridge.sol
  line: 106
  has: IERC20(token).transferFrom(msg.sender, address(this), _amount);
  says: depositors move their own tokens into the bridge
  for:
  - what
  - whose
- id: caller
  source: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  file: EthBridge.sol
  lines:
  - 112
  - 114
  has: function convertFromBsc(bytes calldata _params, bytes calldata _messageLength, bytes calldata _signature)
    external {
  says: the release function is external and its first check is the signature, not the caller
  for:
  - evidence-2
  - what
- id: bad-sig
  call: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  fn: convertFromBsc(bytes,bytes,bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e70000000000000000000000000000000000000000000000000000000000000001'
  - '0x01'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: BadSigner
  says: a call from an unrelated sender with a junk signature reverts BadSigner
  for:
  - what
- id: no-setter
  selector: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  fn: setBridgeOwner(address)
  absent: true
  says: the contract has no setBridgeOwner function
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-setter2
  selector: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  fn: setOwner(address)
  absent: true
  says: the contract has no setOwner function
  for:
  - what
- id: no-upgrade
  selector: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-upgrade2
  selector: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - what
- id: no-1271
  bytecode: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  has: 1626ba7e
  absent: true
  says: the bytecode holds no ERC-1271 signature check selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  has: 20c13b0b
  absent: true
  says: the bytecode holds no legacy ERC-1271 selector
  for:
  - what
- id: owner
  call: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  fn: getOwner()(address)
  is: '0x3bcd9e57ab8f5e46947811e07212a27ed00a41f6'
  says: the fixed owner is 0x3bcd9E57ab8f5E46947811e07212a27eD00A41F6 at the block
  for:
  - action
  - evidence-3
- id: owner-code
  code: '0x3bcd9e57ab8f5e46947811e07212a27ed00a41f6'
  is: empty
  says: the fixed owner's account has no code at the block
  for:
  - action
  - evidence-3
- id: owner-nonce
  nonce: '0x3bcd9e57ab8f5e46947811e07212a27ed00a41f6'
  is: 395
  says: the fixed owner has sent 395 transactions
  for:
  - action
  - evidence-3
- id: token
  call: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  fn: getToken()(address)
  is: '0x7bebd226154e865954a87650faefa8f485d36081'
  says: the token the bridge moves is 0x7BeBd226154E865954A87650FAefA8F485d36081
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x7bebd226154e865954a87650faefa8f485d36081'
  fn: symbol()(string)
  is: ZIG
  says: the token's symbol is ZIG
  for:
  - evidence-3
  - what
- id: token-balance
  call: '0x7bebd226154e865954a87650faefa8f485d36081'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  is: 49000000000000000000000
  says: the bridge holds 49,000 ZIG at the block
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: deposits
  call: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  fn: getCurrentNonce()(uint256)
  is: 39
  says: the bridge has recorded 39 deposits
  for:
  - notes
- id: processed
  call: '0xa684bc8bd5b130c2c32516a521ca3334951727c8'
  fn: getNonce(uint128)(bool)
  args:
  - 1
  is: true
  says: a signed release with nonce 1 was processed
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own code vouches
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a684bc8b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EthBridge (verified, not a proxy): convertFromBsc pays the _sender named in the signed params only
    when ecrecover recovers the immutable bridgeOwner, set only in the constructor (no setter or upgrade, no ERC-1271).
    The bridge holds 49,000 ZIG (unpriced, value.usd 0). PQ-17 fixed-signer, INFORMATIONAL, impact funds-locked,
    unfixed: third-party, whose users: convertFromBsc is external and does not restrict the caller, and never calls the owner
    account, so users submitting the call cannot make it vouch and warming does not help an empty recovery. bridgeOwner
    is 0x3bcd9E57ab8f5E46947811e07212a27eD00A41F6 (no code, nonce 395). Refuter agreed with no objection; no correction
    by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: convertFromBsc pays 49,000 ZIG only on an ecrecover matching the immutable bridgeOwner; users submit the call and cannot make the owner's key vouch."
  claims: "1c5368f1a98ff392f66e78db6c8561264fd3551cd14e19a78d30f0b372cb4f8a"
- who: "skylenet:T-01a298e2-bad3-7189-8dca-79bfd13b40cd, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge pays 49,000 ZIG only on an ecrecover matching the immutable bridgeOwner; users send the call and cannot make it vouch, so the ZIG locks if the key takes real code; checks pass."
  claims: "b5a7f82b7dd82a7afd1f123779cbc561dd6dd4b9c6c9925f81e86289d91d8458"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "83a6cd6f8a65c2c5a91721b50727b921dbb7d669e61135d424e80b716257916f"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and header facts re-ran ok, no other card covers this issue; bridgeOwner is immutable and no owner withdrawal or sweep exists: CRITICAL by R3/R4."
  claims: "83a6cd6f8a65c2c5a91721b50727b921dbb7d669e61135d424e80b716257916f"
related: []
---

## What happens

The bridge holds 49,000 ZIG and pays out only on a message signed by a fixed owner key. No function replaces it. Users sending the call cannot make the owner's account vouch; warming does not help. If the account takes real code, payouts revert and lock users' ZIG; EIP-7702 delegations still work.

## Evidence

- [The code](https://etherscan.io/address/0xa684bc8bd5b130c2c32516a521ca3334951727c8#code) recovers the signer with ecrecover and requires the immutable bridgeOwner.
- [convertFromBsc](https://etherscan.io/address/0xa684bc8bd5b130c2c32516a521ca3334951727c8#code) pays the token to the address named in the signed message; no function replaces the key.
- [The bridge](https://etherscan.io/address/0xa684bc8bd5b130c2c32516a521ca3334951727c8) holds 49,000 ZIG; its owner key 0x3bcd9E57ab8f5E46947811e07212a27eD00A41F6 has no code and 395 transactions.

## Reviewer notes

### Mechanism

EthBridge.sol (verified) has two state-changing functions: convertToBsc (105-110) pulls the token from msg.sender in; convertFromBsc (112-124) is external. convertFromBsc calls _decodeSignature (142-171), which hashes the EIP-191 prefix and _params, calls ecrecover (170), requires the recovered address to equal the immutable bridgeOwner (114), checks chain id (117) and nonce (118), marks it used (120), and transfers token to _sender and _amount from the signed params (116, 121). bridgeOwner is immutable (93), written only in the constructor (102); no function writes it and there is no upgrade selector. At the block getOwner() is 0x3bcd9E57ab8f5E46947811e07212a27eD00A41F6 (empty code, nonce 395); getToken() is ZIG 0x7BeBd226154E865954A87650FAefA8F485d36081, held 49,000 ZIG; getCurrentNonce() 39; nonces[1] true. Under EIP-8151 ecrecover returns no address for an account with real code, so _signer is address(0), the require reverts BadSigner, and the 49,000 ZIG cannot leave: convertFromBsc is the only outbound token transfer. A redeeming user sends convertFromBsc and the contract never calls bridgeOwner, so the owner's account cannot vouch; warming affects only gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode, and _decodeSignature only calls ecrecover (170); an owner with real code is never asked.
- Ruled out: A setter or upgrade: bridgeOwner is immutable (93), written only in the constructor (102); no setBridgeOwner, setOwner, upgradeTo or upgradeToAndCall selector; not a proxy.
- Ruled out: The key is not empty or a contract: getOwner() is 0x3bcd9E57ab8f5E46947811e07212a27eD00A41F6; code empty, nonce 395.
- Ruled out: An empty recovery passing: _decodeSignature returns address(0) for a bad one (144, 166, 168) and the require compares with the nonzero bridgeOwner (114); a junk signature reverts BadSigner.
- Ruled out: A direct path without a signature: the source has only convertToBsc (deposits, 106) and convertFromBsc (release, 121); no owner withdrawal or sweep.
- Ruled out: A closed path: no pause, key live (nonce 395), 49,000 ZIG held, 39 deposits, nonce 1 released. The census's last recovery is block 13,418,041, but the path is open.
- Ruled out: A fixed gas amount or sender's gas limit: ecrecover is a plain call (170) with all remaining gas; the dossier has no replay.
- Ruled out: A signature checked later: the bridge message is checked in the same call that releases the tokens (113-121); the 2026-12-19 ruling keeps it under PQ-17, unfixed third-party.
- Ruled out: An EIP-7702 delegation at the owner still recovers; only real code stops recovery (amended text).
- Ruled out: Other copies: copies 1, no dependents; this address runs its own code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: rewritten from re-run checks.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
