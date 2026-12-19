---
id: ttswap-token-proxy-62542077-signed-shortcut-lost
format: 2
title: TTS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6254207772239f6c820fc6072dd433ac4e6023a4'
  name: TTSwap_Token_Proxy
  code: verified
  code_url: https://etherscan.io/address/0x079e9a3342839842c83b4891b4c519c037e25074#code
  proxy_of: '0x079e9a3342839842c83b4891b4c519c037e25074'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: proxy-src
  source: '0x6254207772239f6c820fc6072dd433ac4e6023a4'
  file: src/TTSwap_Token_Proxy.sol
  lines:
  - 55
  - 66
  has: let result := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)
  says: the proxy's fallback delegatecalls the implementation stored in the proxy
  for:
  - evidence-1
  - proxy_of
  - what
- id: impl
  call: '0x6254207772239f6c820fc6072dd433ac4e6023a4'
  fn: implementation()(address)
  is: '0x079e9a3342839842c83b4891b4c519c037e25074'
  says: implementation() returns 0x079e9a3342839842c83b4891b4c519c037e25074
  for:
  - evidence-1
  - proxy_of
  - what
- id: impl-slot
  storage: '0x6254207772239f6c820fc6072dd433ac4e6023a4'
  slot: 6
  is: '0x000000000000000000000000079e9a3342839842c83b4891b4c519c037e25074'
  says: storage slot 6 holds the implementation address
  for:
  - proxy_of
- id: upg
  call: '0x6254207772239f6c820fc6072dd433ac4e6023a4'
  fn: upgradeable()(bool)
  is: true
  says: upgradeable() returns true
  for:
  - upgradeable
- id: upgrade-fn
  source: '0x6254207772239f6c820fc6072dd433ac4e6023a4'
  file: src/TTSwap_Token_Proxy.sol
  lines:
  - 85
  - 87
  has: function upgrade(address _implementation) external onlyTokenAdminProxy
  says: upgrade sets the implementation for a token admin while upgradeable is true
  for:
  - upgradeable
- id: only-admin
  source: '0x6254207772239f6c820fc6072dd433ac4e6023a4'
  file: src/TTSwap_Token_Proxy.sol
  lines:
  - 70
  - 74
  has: if (!userConfig[msg.sender].isTokenAdmin() || !upgradeable)
  says: only a token admin can call upgrade while upgradeable is true
  for:
  - upgradeable
- id: name
  call: '0x6254207772239f6c820fc6072dd433ac4e6023a4'
  fn: name()(string)
  is: TTSwap Token
  says: the token's name is TTSwap Token
  for:
  - what
- id: symbol
  call: '0x6254207772239f6c820fc6072dd433ac4e6023a4'
  fn: symbol()(string)
  is: TTS
  says: the token's symbol is TTS
  for:
  - what
- id: supply
  call: '0x6254207772239f6c820fc6072dd433ac4e6023a4'
  fn: totalSupply()(uint256)
  is: '30480959507090501'
  says: totalSupply() is 30,480,959,507,090,501 base units
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x079e9a3342839842c83b4891b4c519c037e25074'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - evidence-2
  - what
- id: approve-fn
  selector: '0x079e9a3342839842c83b4891b4c519c037e25074'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve function
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-head
  source: '0x079e9a3342839842c83b4891b4c519c037e25074'
  file: src/base/ERC20.sol
  lines:
  - 108
  - 110
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s)
  says: permit takes the owner, spender, value, deadline and signature
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0x079e9a3342839842c83b4891b4c519c037e25074'
  file: src/base/ERC20.sol
  line: 117
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-2
  - what
- id: permit-match
  source: '0x079e9a3342839842c83b4891b4c519c037e25074'
  file: src/base/ERC20.sol
  line: 141
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit requires the recovered address to equal the named owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-set
  source: '0x079e9a3342839842c83b4891b4c519c037e25074'
  file: src/base/ERC20.sol
  line: 143
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the spender's allowance for the recovered owner
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x079e9a3342839842c83b4891b4c519c037e25074'
  file: src/base/ERC20.sol
  lines:
  - 64
  - 70
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x079e9a3342839842c83b4891b4c519c037e25074'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x079e9a3342839842c83b4891b4c519c037e25074'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the pinned EIP text: ecrecover returns empty output for real code, except a 7702 delegation indicator'
  for:
  - action
  - justification
  - what
- id: permit-share
  source: '0x079e9a3342839842c83b4891b4c519c037e25074'
  file: src/TTSwap_Token.sol
  lines:
  - 573
  - 594
  has: signature.verify(
  says: permitShare verifies a token admin's ECDSA signature
  for:
  - notes
- id: share-recover
  source: '0x079e9a3342839842c83b4891b4c519c037e25074'
  file: src/libraries/L_SignatureVerification.sol
  line: 53
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature library recovers the signer with ecrecover
  for:
  - notes
- id: addshare
  source: '0x079e9a3342839842c83b4891b4c519c037e25074'
  file: src/TTSwap_Token.sol
  lines:
  - 287
  - 294
  has: function addShare(
  says: a token admin can call addShare directly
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
- who: r-62542077, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: TTSwap_Token proxy (slot 6 names implementation 0x079e9a33) permit
    uses ECDSA against holder with no ERC-1271, direct approve stays open; permitShare admin can call addShare directly;
    supply 30480959507090501'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; proxy slot 6 names implementation 0x079e9a33, permit uses ECDSA against holder with no ERC-1271, approve is direct, upgradeable yes via token admin; supply 30480959507090501."
  claims: "1d31f3f759960c8e0cf76d67ca6b09cda82b1223dde23a7299f3061debaf519f"
related: []
---

## What happens

The TTS token is a proxy that delegates token calls to its implementation. It lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [the proxy](https://etherscan.io/address/0x6254207772239f6c820fc6072dd433ac4e6023a4#code) delegates token calls to its implementation; totalSupply is 30,480,959,507,090,501 base units.
- [permit](https://etherscan.io/address/0x079e9a3342839842c83b4891b4c519c037e25074#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x079e9a3342839842c83b4891b4c519c037e25074#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Proxy 0x6254207772239f6c820fc6072dd433ac4e6023a4 stores its implementation at slot 6; implementation() returns 0x079e9a3342839842c83b4891b4c519c037e25074 and the fallback delegatecalls it (src/TTSwap_Token_Proxy.sol lines 55-66). The implementation's ERC20.permit (src/base/ERC20.sol lines 108-147) hashes the Permit struct, recovers the signer with ecrecover (line 117), requires recoveredAddress != address(0) && recoveredAddress == owner (line 141), then sets allowance[recoveredAddress][spender] (line 143). approve (lines 64-70) sets allowance[msg.sender][spender] with no signature. permitShare (src/TTSwap_Token.sol lines 573-594) also recovers an ECDSA signature, of a token admin, through L_SignatureVerification.verify (ecrecover at src/libraries/L_SignatureVerification.sol line 53); a token admin can call addShare directly (src/TTSwap_Token.sol lines 287-294). Neither signed path asks the signer's account: neither ERC-1271 selector is in the implementation code. Under EIP-8151 the precompile returns empty output for an account with real code, so permit fails for that owner; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation code, and ERC20.permit has no branch that calls the owner's account.
- Ruled out: a fixed-gas failure: permit calls ecrecover directly with the remaining gas (src/base/ERC20.sol line 117), not through a call given a constant amount of gas.
- Ruled out: a locked path: permit only sets an allowance, and approve (src/base/ERC20.sol lines 64-70) sets the caller's own allowance without a signature, so nothing is locked.
- Ruled out: an unused contract: name() returns TTSwap Token, symbol() returns TTS and totalSupply() is 30,480,959,507,090,501 base units at this address; upgradeable() returns true.
- Ruled out: a second signed function left out: permitShare (src/TTSwap_Token.sol lines 573-594) also recovers an ECDSA signature, of a token admin, through ecrecover; that admin can call addShare (lines 287-294) directly, so it is the same signed-shortcut notice.
- Ruled out: the implementation address as the card's subject: the code runs behind proxy 0x6254207772239f6c820fc6072dd433ac4e6023a4, which holds the supply; this card describes this proxy address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
