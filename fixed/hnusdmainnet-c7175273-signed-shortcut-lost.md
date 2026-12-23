---
id: hnusdmainnet-c7175273-signed-shortcut-lost
format: 2
title: Hashnote token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code would lose permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7175273dddd9fd0b5846a86229aec9ed4c7d20d'
  name: HNUSDMainnet
  code: verified
  code_url: https://etherscan.io/address/0xfb72418333871a8f44196c1bccc86f3b7fd27a8b#code
  proxy_of: '0xfb72418333871a8f44196c1bccc86f3b7fd27a8b'
  copies: 2
  family: 6a92ec5aaebcec839d99a2744186b2ca
  upgradeable: 'yes'
  admin: '0x0e4e519691021d930072ff13c503a50626e31a8e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit
  source: '0xfb72418333871a8f44196c1bccc86f3b7fd27a8b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitcmp
  source: '0xfb72418333871a8f44196c1bccc86f3b7fd27a8b'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered signer must equal the holder; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xfb72418333871a8f44196c1bccc86f3b7fd27a8b'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0xc7175273dddd9fd0b5846a86229aec9ed4c7d20d'
  fn: name()(string)
  args: []
  is: Hashnote USD
  says: the token's name at the block
  for:
  - what
- id: supply
  call: '0xc7175273dddd9fd0b5846a86229aec9ed4c7d20d'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token exists at the block
  for:
  - what
- id: paused
  call: '0xc7175273dddd9fd0b5846a86229aec9ed4c7d20d'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: underlying
  call: '0xc7175273dddd9fd0b5846a86229aec9ed4c7d20d'
  fn: underlying()(address)
  args: []
  is: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  says: the underlying token is PayPal USD (PYUSD)
  for:
  - what
- id: pyusd
  call: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  fn: name()(string)
  args: []
  is: PayPal USD
  says: the underlying token's name
  for:
  - what
- id: deposit
  source: '0xfb72418333871a8f44196c1bccc86f3b7fd27a8b'
  file: src/HNUSDMainnet.sol
  lines:
  - 91
  - 98
  has: _mint(receiver, assets);
  says: depositFor lets any caller deposit the underlying and mint
  for:
  - what
- id: owner
  call: '0xc7175273dddd9fd0b5846a86229aec9ed4c7d20d'
  fn: owner()(address)
  args: []
  is: '0x0e4e519691021d930072ff13c503a50626e31a8e'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0x0e4e519691021d930072ff13c503a50626e31a8e'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0x0e4e519691021d930072ff13c503a50626e31a8e'
  is: 123
  says: the owner has sent 123 transactions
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
- who: r-c7175273-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice, INFORMATIONAL (study had LOW): HNUSD proxy, solmate permit with no ERC-1271
    fallback; supply 0, owner live; action to the team. Refuter objection on the action fixed; second refuter agrees.'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ecrecover and requires signer == owner (ERC20.sol:130,154), no ERC-1271; approve (68-69) is the unguarded direct twin. Not paused and supply 0 are stated; no duplicate."
  claims: "4392ff14a23e364cdd828d82f23077daa2e07a2c20c734267e87bac3457e54d1"
related: []
---

## What happens

Hashnote USD's permit lets a holder approve a spender with an ECDSA signature. A holder whose account takes real code would lose permit; an EIP-7702 delegation keeps working, and approve by direct call stays open. No token or holder exists yet; anyone can mint by depositing PayPal USD.

## Evidence

- [permit](https://etherscan.io/address/0xfb72418333871a8f44196c1bccc86f3b7fd27a8b#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes a direct call.

## Reviewer notes

### Mechanism

The proxy runs HNUSDMainnet, which inherits solmate ERC20. permit (ERC20.sol lines 116-160) recovers the EIP-712 signer with ecrecover (line 130) and requires it to be nonzero and equal to owner (line 154); there is no ERC-1271 branch and no pause or freeze guard on permit. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder cannot use permit. approve (lines 68-70) sets the allowance for msg.sender with no signature. At the block totalSupply is 0 and the token is not paused; depositFor (HNUSDMainnet.sol lines 91-98) lets anyone deposit the underlying PayPal USD and mint, and the interchain token manager can also mint (HNUSDBase.sol lines 76-82). The owner can pause and upgrade (UUPS, _authorizeUpgrade calls _checkOwner); the owner 0x0e4e519691021d930072ff13c503a50626e31a8e is an account with no code that has sent 123 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (solmate ERC20.sol lines 130-154).
- Ruled out: breaks by itself: ecrecover is called as a precompile with all gas forwarded, no fixed gas amount; the dossier lists no replays and no recoveries.
- Ruled out: path closed for good: supply is 0, but the token is not paused and depositFor lets anyone mint by depositing PayPal USD.
- Ruled out: unused implementation: this address is the initialized proxy (owner set); the implementation 0xfb72418333871a8f44196c1bccc86f3b7fd27a8b is not this card.
- Ruled out: other copies: the row counts 2 addresses with this code; this card covers this address only.
- Ruled out: owner not live: the owner has no code and has sent 123 transactions; an upgrade could add an ERC-1271 path, which does not change a notice's rating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
