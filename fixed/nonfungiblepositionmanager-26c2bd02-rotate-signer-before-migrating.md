---
id: nonfungiblepositionmanager-26c2bd02-rotate-signer-before-migrating
format: 2
title: Mauve positions stop if the access-token issuer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the issuer's account takes real code; the factory owner can then set a new verifier.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108'
  name: NonfungiblePositionManager
  code: verified
  code_url: https://etherscan.io/address/0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Activate a new issuer, or set a new verifier with updateVerifier, before the issuer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108'
  fn: name()(string)
  is: Mauve Positions NFT-V1
  says: the contract is Mauve's position NFT
  for:
  - what
- id: multicall-auth
  source: '0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108'
  file: '@violetprotocol/mauve-periphery/contracts/base/EATMulticall.sol'
  line: 50
  has: requiresAuth(v, r, s, expiry) multicalling()
  says: the multicall entry requires a valid access token
  for:
  - what
- id: nsmc
  source: '0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108'
  file: '@violetprotocol/mauve-periphery/contracts/NonfungiblePositionManager.sol'
  line: 108
  has: if (_callState == CallState.IDLE) revert('NSMC');
  says: outside emergency mode, position functions revert unless called inside the token multicall
  for:
  - what
- id: decrease-auth
  source: '0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108'
  file: '@violetprotocol/mauve-periphery/contracts/NonfungiblePositionManager.sol'
  line: 311
  has: checkAuthorization(ownerOf(params.tokenId));
  says: decreaseLiquidity goes through checkAuthorization
  for:
  - what
- id: emergency-off
  call: '0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108'
  fn: isEmergencyMode()(bool)
  is: 'false'
  says: emergency mode is off at the block, so the token is required
  for:
  - what
- id: eat-verify
  source: '0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108'
  file: '@violetprotocol/ethereum-access-token/contracts/AccessTokenConsumer.sol'
  line: 41
  has: return verifier.verify(token, v, r, s);
  says: the token's signature is checked by the stored verifier contract
  for:
  - evidence-1
  - justification
  - what
- id: verifier-addr
  call: '0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108'
  fn: verifier()(address)
  is: '0xe8F42626ba40be4478B4B13566E9B26faff33663'
  says: the stored verifier at the block
  for:
  - what
- id: verifier-ecrecover
  bytecode: '0xe8f42626ba40be4478b4b13566e9b26faff33663'
  has: 60019060a0016020604051602081039080840390855afa
  says: the verifier makes a staticcall to the ecrecover precompile with all gas
  for:
  - what
- id: verifier-no-1271
  selector: '0xe8f42626ba40be4478b4b13566e9b26faff33663'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the verifier has no ERC-1271 selector
  for:
  - evidence-2
  - what
- id: issuer-active
  call: '0xe8f42626ba40be4478b4b13566e9b26faff33663'
  data: '0xcba5aa9b0000000000000000000000003caa7c3fb3033dd46d8ac53951875103174a07aa'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: isActiveIssuer(0x3caa7c3f...) is true
  for:
  - evidence-2
  - justification
  - what
- id: verifier-issuers
  call: '0xe8f42626ba40be4478b4b13566e9b26faff33663'
  data: '0xbe83e763'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000003caa7c3fb3033dd46d8ac53951875103174a07aa'
  says: getActiveIssuers returns one issuer, 0x3caa7c3f...
  for:
  - action
  - evidence-2
- id: issuer-eoa
  code: '0x3caa7c3fb3033dd46d8ac53951875103174a07aa'
  is: empty
  says: the active issuer has no code at the block
  for:
  - justification
  - what
- id: update-verifier
  source: '0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108'
  file: '@violetprotocol/mauve-periphery/contracts/NonfungiblePositionManager.sol'
  line: 516
  has: function updateVerifier(address newVerifier) external override onlyFactoryOwner {
  says: the factory owner can replace the verifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: factory-owner
  call: '0x0569168709a869e7f4ba142c49bff7faa14f76c8'
  fn: roles(bytes32)(address)
  args:
  - '0x6f776e6572000000000000000000000000000000000000000000000000000000'
  is: '0xB61e4e07C3EBa5C04547578e0cBf4Be931d502D6'
  says: the factory's owner role is a live Safe, which can call updateVerifier
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-26c2bd02, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mauve position manager: mint, liquidity, collect and burn need an access token whose ECDSA signature
    a separate verifier checks against one active issuer, an account without code; PQ-17 migration notice, INFORMATIONAL,
    fixed by activating a new issuer or by the factory owner''s updateVerifier. Refuter agreed with no objections;
    the author''s two questions (recent use, the verifier''s unverified source) stay open, so the card remains a
    candidate.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Position functions need an access token checked by the verifier against one active issuer with no code (NonfungiblePositionManager.sol:108, AccessTokenConsumer.sol:41); updateVerifier is factory-owner only."
  claims: "51425087bd57f8c8602f363c40deec08372b9fa0c4c3fc5373a79610e26a6932"
related: []
---

## What happens

Mauve's position manager needs a signed access token for mint, liquidity changes, collect and burn. A separate verifier checks the token's ECDSA signature against one active issuer, an account without code today. If it takes real code, tokens fail until a new issuer or verifier is set.

## Evidence

- [The position manager](https://etherscan.io/address/0x26c2bd020bfbe8366f79ffda1a0cfac5a7b52108#code) asks its verifier to check each access token, and updateVerifier lets the factory owner replace it.
- [The verifier](https://etherscan.io/address/0xe8f42626ba40be4478b4b13566e9b26faff33663#code) lists one active issuer and has no ERC-1271 path.

## Reviewer notes

### Mechanism

EATMulticall.multicall(v,r,s,expiry,data) carries requiresAuth, which builds an access token from the call (selector, target, caller, parameters, expiry) and returns verifier.verify(token,v,r,s) (AccessTokenConsumer line 41). The plain multicall reverts NED. mint, increaseLiquidity, decreaseLiquidity, collect and burn call checkAuthorization, which outside emergency mode reverts NSMC unless inside that multicall (NonfungiblePositionManager lines 104-115). The EAT transferFrom/safeTransferFrom overloads also use requiresAuth. The verifier 0xe8f4... (unverified; selectors match Violet's AccessTokenVerifier: getRootKey, getIntermediateKey, activateIssuers, deactivateIssuers, isActiveIssuer, verify) makes one staticcall to precompile 1 and has no isValidSignature selector. At the block getActiveIssuers returns 0x3caa7c3f..., an address with no code and nonce 0; the root key and the factory's owner role are the Safe 0xb61e4e07... (1.3.0, threshold 3). updateVerifier (line 516) and setEmergencyMode (MauveCompliance line 34) are onlyFactoryOwner. In emergency mode, decreaseLiquidity, collect and burn accept VioletID holders without a token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC721 permit: owners with code are asked through ERC-1271 (ERC721Permit lines 78-79), so a holder whose account takes real code still approves by signature; not affected.
- Ruled out: A fixed gas amount: the verifier's only precompile call forwards gas() (bytecode ...5afa after the gas opcode); no fixed amount found.
- Ruled out: Plain transferFrom/safeTransferFrom need no token, only VioletID status of both parties, so NFT transfers stay open.
- Ruled out: The verifier's own key holds a row of its own (rotate-signer-before-migrating|0xe8f42626ba40be4478b4b13566e9b26faff33663); this card is the position manager's dependence on it.

### Questions

- Use: the row lists no transactions to this address in the 90 days to the block; whether the deployment is still used needs logs this review cannot read.
- The verifier's source is not verified; that it compares the recovered address with an active issuer rests on its selectors and one precompile call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
