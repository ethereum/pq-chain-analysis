---
id: uniswapv2erc20-ece5022b-signed-shortcut-lost
format: 2
title: Honeyswap LP permit stops working for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder whose account takes real code loses only the permit shortcut and keeps
  the direct approve.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xece5022b744d87071fe96e599cc4bebc977bc260'
  name: UniswapV2ERC20
  code: verified
  code_url: https://etherscan.io/address/0xece5022b744d87071fe96e599cc4bebc977bc260#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: permit
  source: '0xece5022b744d87071fe96e599cc4bebc977bc260'
  file: core/contracts/UniswapV2ERC20.sol
  lines:
  - 81
  - 93
  has: 'address recoveredAddress = ecrecover(digest, v, r, s); require(recoveredAddress != address(0) && recoveredAddress
    == owner, ''UniswapV2: INVALID_SIGNATURE'');'
  says: permit recovers the signature with ecrecover and reverts unless it equals the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xece5022b744d87071fe96e599cc4bebc977bc260'
  file: core/contracts/UniswapV2ERC20.sol
  lines:
  - 63
  - 66
  has: function approve(address spender, uint value) external returns (bool) { _approve(msg.sender, spender, value);
    return true; }
  says: approve sets the allowance for the caller's own account and needs no signature
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xece5022b744d87071fe96e599cc4bebc977bc260'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's total supply reads 0 at the block
  for:
  - evidence-3
  - what
- id: token-name
  call: '0xece5022b744d87071fe96e599cc4bebc977bc260'
  fn: name()(string)
  is: Honeyswap LP
  says: the token's name on chain is Honeyswap LP
  for:
  - what
- id: mint-internal
  source: '0xece5022b744d87071fe96e599cc4bebc977bc260'
  file: core/contracts/UniswapV2ERC20.sol
  lines:
  - 40
  - 44
  has: function _mint(address to, uint value) internal { totalSupply = totalSupply.add(value);
  says: the function that mints is internal, so no caller outside the contract can raise the supply
  for:
  - evidence-3
  - what
- id: no-mint
  bytecode: '0xece5022b744d87071fe96e599cc4bebc977bc260'
  has: '0x40c10f19'
  absent: true
  says: the mint(address,uint256) selector is absent from the runtime code
  for:
  - what
- id: live
  call: '0xece5022b744d87071fe96e599cc4bebc977bc260'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000000000000000000000000000004'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: permit runs at the block and reverts on a signature that does not match, so only the owner comparison stops
    it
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
- who: r-0xece5022b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Uniswap V2 ERC20 copy named Honeyswap LP on chain: its permit recovers with raw ecreover against
    the owner argument (no ERC-1271 selector in the 2,178-byte code, the deployed DOMAIN_SEPARATOR and PERMIT_TYPEHASH
    match the verified source), so a holder whose account takes real code loses permit while a direct approve keeps
    working; an EIP-7702 delegation still permits. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as
    a migration notice. The token has no supply at the block and mints only internally, so the card states the zero
    supply as a read instead of claiming holders, and nothing is held or locked. As the reader''s correction at
    settle I removed the draft''s two questions from the card: who deployed this mainnet copy is a team-attribution
    question that keeps no card a candidate (project stays empty per the lead''s ruling on #209), and whether another
    contract names this address cannot change any claim, since the dispatcher holds only the ERC-20 and permit selectors
    and nothing external can mint; both stay noted on the task. Author and refuter agree.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block back every claim: permit's sole ecrecover (lines 90-91) reverts unless the owner matches, approve stays direct, supply 0, no ERC-1271, no duplicate."
  claims: "fcde5d258c9faebf5b168a6b25dfd35eb83ca6e263f55e4088f3d51bdef8305a"
related: []
---

## What happens

The token, named Honeyswap LP on chain, has no supply at the block and mints only internally. A holder can approve a spender with a signature (permit) or by calling approve directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still permits.

## Evidence

- [permit](https://etherscan.io/address/0xece5022b744d87071fe96e599cc4bebc977bc260#code) recovers the signature with ecrecover and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xece5022b744d87071fe96e599cc4bebc977bc260#code) sets the allowance from the caller's own account and needs no signature.
- [totalSupply](https://etherscan.io/address/0xece5022b744d87071fe96e599cc4bebc977bc260#code) reads 0 at the block, and only the internal mint function could raise it.

## Reviewer notes

### Mechanism

permit (lines 81-93) checks the deadline, rebuilds the EIP-712 digest over the owner, spender, value, the owner's nonce and the deadline with the contract's domain separator, and recovers with the ecrecover precompile (line 90). It reverts 'UniswapV2: INVALID_SIGNATURE' unless the recovered address is non-zero and equals the owner named in the call (line 91), then sets the allowance (line 92). approve (lines 63-66) sets the allowance for msg.sender with no signature. The verified file (94 lines) holds one ecrecover, no ERC-1271 call, no owner or admin function and no delegatecall. Only the internal _mint (lines 40-44) raises totalSupply; nothing external calls it, the mint(address,uint256) selector is absent from the runtime code, and totalSupply() reads 0 at block 26,438,999. A permit call with a garbage signature reverts 'UniswapV2: INVALID_SIGNATURE' at that block: the path runs and only the owner comparison stops it. Under EIP-8151 the precompile returns nothing for an account with real code, so permit reverts for such a signer; an EIP-7702 delegation still recovers and the direct approve keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path beside ecrecover: the verified file has no isValidSignature call; the only signature check is the require in permit.
- Ruled out: a second signed path: transfer and transferFrom take no signature, and the file's only ecrecover is in permit (line 90).
- Ruled out: a mint path that could give the token holders: only the internal _mint raises the supply, nothing external calls it, the mint(address,uint256) selector is absent, and the supply reads 0.
- Ruled out: an owner, pause or admin gate on permit: permit checks only the deadline; the contract has no owner or admin function and no proxy.
- Ruled out: wrong code: the on-chain name() and symbol() read 'Honeyswap LP' and 'HONEY-LP', and the code hash matches the verified source.
- Ruled out: a proxy or clone running this code with its own state: the code has no delegatecall and the study's records list no other copy.
- Ruled out: a replay: the study's tables hold no transaction of this address (the dossier's scan and use blocks are empty).
- Ruled out: a removal instead: the registry files an address that holds nothing like any other, and a zero-supply token card can still confirm, stating the supply as a read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
