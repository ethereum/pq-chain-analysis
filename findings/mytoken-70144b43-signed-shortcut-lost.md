---
id: mytoken-70144b43-signed-shortcut-lost
format: 2
title: USDTZ holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its own account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x70144b43cdb7df589df39e40c9377cfb14f41418#code
  copies: 3
  family: 410d41a2e13cbfceb48603a93df2a15a
  upgradeable: 'no'
  admin: '0xc659bff99626dac6f212449e8dbcf266d6ff609a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  is: contract
  bytes: 10503
  says: the address runs 10,503 bytes of contract code
  for:
  - notes
- id: name
  call: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  fn: name()(string)
  is: MyToken
  says: the token's name is MyToken
  for:
  - what
- id: symbol
  call: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  fn: symbol()(string)
  is: USDTZ
  says: the token's symbol is USDTZ
  for:
  - notes
- id: permit-fn
  selector: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  file: '@openzeppelin/contracts@5.7.0/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: permit requires the recovered address to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: on a match permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - evidence-2
  - what
- id: approve-direct
  source: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: approve sets the caller's own allowance by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - what
- id: bridge
  call: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  fn: tokenBridge()(address)
  is: '0x4be35ec329343d7d9f548d42b0f8c17fffe07db4'
  says: the stored bridge address is 0x4be3...
  for:
  - what
- id: bridge-code
  code: '0x4be35ec329343d7d9f548d42b0f8c17fffe07db4'
  is: empty
  says: the bridge address has no contract code
  for:
  - notes
- id: bridge-mint
  source: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/draft-ERC20Bridgeable.sol'
  lines:
  - 31
  - 32
  has: function crosschainMint(address to, uint256 value) public virtual override onlyTokenBridge { _mint(to, value);
  says: crosschainMint mints tokens and is restricted to the stored bridge
  for:
  - what
- id: bridge-check
  source: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  file: USDTZ.sol
  line: 30
  has: if (caller != tokenBridge) revert Unauthorized();
  says: the bridge check accepts only the stored tokenBridge
  for:
  - what
- id: owner
  call: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  fn: owner()(address)
  is: '0xc659bff99626dac6f212449e8dbcf266d6ff609a'
  says: the owner at the block is 0xc659...
  for:
  - notes
- id: set-bridge
  source: '0x70144b43cdb7df589df39e40c9377cfb14f41418'
  file: USDTZ.sol
  line: 33
  has: function setTokenBridge(address tokenBridge_) public onlyOwner
  says: the owner can replace the bridge address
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
- who: r-70144b43, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDTZ (MyToken) at 0x70144b43 is a directly deployed OpenZeppelin 5.7 ERC20Permit token (not a proxy,
    no upgrade path): permit recovers the signer with ECDSA/ecrecover and requires it to equal the holder, with
    no ERC-1271 path, beside direct approve that writes the same allowance slot. A holder whose account takes real
    code loses permit only; approve stays and an EIP-7702 delegation keeps it. totalSupply is 0 at the block; the
    stored bridge can call crosschainMint and the owner can replace the bridge, so the path is live. Migration notice
    PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ ERC20Permit: permit recovers with ECDSA/ecrecover and requires it to equal the holder, no ERC-1271, beside direct approve; supply 0 at the block, bridge can mint."
  claims: "99f1f6d49ae2085cd338c47c642641cb993eb2049926ea380ab78c8927c2bb11"
related: []
---

## What happens

MyToken is an ERC-20 token: permit recovers the signer with ECDSA, requires it to equal the holder named in the call, and sets the allowance. A holder whose account takes real code loses permit; approve still sets the same allowance. The token has no supply at the block; its bridge can still mint.

## Evidence

- [permit](https://etherscan.io/address/0x70144b43cdb7df589df39e40c9377cfb14f41418#code) recovers the signer with ECDSA and requires it to equal the named holder before setting the allowance.
- [approve](https://etherscan.io/address/0x70144b43cdb7df589df39e40c9377cfb14f41418#code) sets the caller's own allowance without a signature, so the same act stays open by a direct call.

## Reviewer notes

### Mechanism

MyToken is an OpenZeppelin ERC-20 token with ERC20Permit (symbol USDTZ). permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 digest with the holder's current nonce, recovers the signer with ECDSA.recover (line 59), which calls the ecrecover precompile (ECDSA.sol, line 190), and reverts unless the recovered address equals the owner argument the caller named (line 60); on a match it sets that holder's allowance (line 64). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so permit fails for such a holder, while an EIP-7702 delegation still recovers. approve (ERC20.sol, lines 120-124) sets the caller's own allowance directly, so the same act stays open. The runtime code has no ERC-1271 selector, so a holder with code is never asked its account. permit is the only signature recovery in the verified source. At the block totalSupply is 0; crosschainMint (draft-ERC20Bridgeable.sol, lines 31-32) is restricted to the stored tokenBridge (USDTZ.sol, lines 29-31), which the owner can replace with setTokenBridge (USDTZ.sol, lines 33-36), so the token can gain holders later.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and permit has no such branch.
- Ruled out: another signed function: the only signature recovery in the verified source is permit's call into the ECDSA library.
- Ruled out: a stored or replaceable signer: permit compares the recovered address with the owner argument from the call; the only stored address, tokenBridge, gates crosschainMint and crosschainBurn.
- Ruled out: a fixed gas amount given to the precompile: the code calls ecrecover through Solidity with all remaining gas, so nothing fails with nobody migrating.
- Ruled out: this address being implementation code or a proxy: the scaffold found no proxy and no upgrade function, and the address is its own token with its own name, symbol, owner, bridge and supply at the block; other addresses running this code are separate copies and not judged here.
- Ruled out: not affected because the token has no supply: totalSupply is 0 at the block, but the bridge address set at the block can call crosschainMint, and the owner can set another bridge, so the token can gain holders later; the card states the zero supply.
- Ruled out: a real transaction or replay to cite: the dossier holds no replays and no recoveries for this address, so the card rests on the verified source and the state reads at the block.
- Ruled out: a PQ-18 sender-gas-limit issue beside this notice: the dossier lists no failing transaction for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
