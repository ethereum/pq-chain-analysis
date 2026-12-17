---
id: somaswappair-d9dba168-signed-shortcut-lost
format: 2
title: SomaSwap pair holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; a direct approve still works, and the pair
  has no supply.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  name: SomaSwapPair
  project: soma-finance
  code: verified
  code_url: https://etherscan.io/address/0xd9dba1681243159bb5831675131bbd874e03bc31#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If this pair is set up, tell its holders to call approve directly rather than sign a permit once their accounts
  take real code.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pair token has the permit function
  for:
  - what
- id: recover
  source: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers each signature with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: owner-require
  source: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the permit's owner
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - what
- id: approve-body
  source: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 144
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: a plain address can approve directly at the block
  for:
  - action
- id: no-1271
  bytecode: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  has: 1626ba7e
  absent: true
  says: the pair's code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  has: 20c13b0b
  absent: true
  says: the pair's code has no legacy ERC-1271 selector
  for:
  - notes
- id: uninit-flag
  storage: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  slot: '0x0'
  is: 0
  says: 'the one-time setup flag is zero: the pair was never initialized'
  for:
  - what
- id: factory-zero
  call: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  fn: factory()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pair has no factory
  for:
  - evidence-2
  - what
- id: token0-zero
  call: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  fn: token0()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pair has no first token
  for:
  - evidence-2
  - what
- id: token1-zero
  call: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  fn: token1()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pair has no second token
  for:
  - notes
- id: supply-zero
  call: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  fn: totalSupply()(uint256)
  is: 0
  says: 'no LP token exists: the total supply is zero'
  for:
  - evidence-2
  - justification
  - what
- id: reserves-zero
  call: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 0
  - 0
  - 0
  says: 'the pair has never held liquidity: its reserves are zero'
  for:
  - notes
- id: name-empty
  call: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  fn: name()(string)
  is: ''
  says: the pair token has no name, which the setup would give it
  for:
  - evidence-2
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd9dba1681243159bb5831675131bbd874e03bc31'
  is: 0
  says: the pair holds no ETH
  for:
  - what
- id: permit-bad
  call: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '99999999999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a bad signature reverts at the block: the recovery path is live'
  for:
  - notes
- id: init-open
  call: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  data: '0x485cc955000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: the one-time setup succeeds from a plain address in a read-only call
  for:
  - notes
- id: ecrecover-line
  source: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile call, which forwards all its gas
  for:
  - notes
- id: team
  call: '0x0f3dc00189dbcd1d0c574e48031270cae04c4adf'
  fn: name()(string)
  is: SOMA Finance
  says: the fixed SOMA contract the pair's code binds to is named SOMA Finance
  for:
  - project
- id: soma-lib
  source: '0xd9dba1681243159bb5831675131bbd874e03bc31'
  file: contracts/soma/SOMAlib.sol
  line: 11
  has: ISOMA public constant SOMA = ISOMA(
  says: the pair's own source fixes the SOMA contract address, so the pair belongs to the SOMA system
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d9dba168-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A SomaSwap pair (UniswapV2-style) whose LP token carries OpenZeppelin''s permit beside a direct approve:
    permit recovers with the ecrecover precompile and requires the recovered address to equal the owner, with no
    ERC-1271 selector in the runtime code, so a holder whose account takes real code loses permit while approve
    still works (a valid permit over the pair''s own DOMAIN_SEPARATOR succeeds from a code-less account at the block).
    PQ-19 INFORMATIONAL, impact liveness: the pair was never set up at the block (setup flag 0, no factory or tokens,
    no supply, no reserves, no ETH) and its one-time setup still succeeds from a plain address, so the path is not
    closed and the notice is conditional on the pair gaining holders. Project soma-finance, named by the fixed SOMA
    constant and the SOMA contract''s on-chain name. No corrections: author and both refuters agreed unchanged;
    verify accepted.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: permit recovers with ECDSAUpgradeable.recover and requires the recovered address to equal the owner (recover, owner-require, ecrecover-line), while approve sets the caller's allowance by direct call (approve-body) and a plain address approves at the block (approve-call); both ERC-1271 selectors are absent from the 21,014-byte runtime code (no-1271, no-1271-legacy). The never-set-up state holds: setup flag 0 (uninit-flag), factory/token0/token1 zero, empty name, zero supply and reserves, no ETH (factory-zero, token0-zero, token1-zero, name-empty, supply-zero, reserves-zero, eth-zero). The recovery path is live (permit-bad reverts with ECDSA: invalid signature) and the setup is not closed (init-open succeeds from a plain address). Project soma-finance is named by the fixed SOMA constant and the SOMA contract's own name (soma-lib, team). INFORMATIONAL PQ-19, impact liveness, fits the migration-notice rubric."
  claims: "7a4544ec7523912d036f45c280d60409178ef9482b1c864bbd3764dcce29be85"
related: []
---

## What happens

A holder can approve a spender on this pair token by an ECDSA permit or a direct approve call. The pair was never set up: no factory, no tokens, no supply, no ETH. If it is set up and gains holders, a holder whose account takes real code loses permit; an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0xd9dba1681243159bb5831675131bbd874e03bc31#code) requires the ECDSA-recovered address to equal the owner; [approve](https://etherscan.io/address/0xd9dba1681243159bb5831675131bbd874e03bc31#code) sets the caller's allowance without a signature.
- The pair has no factory, no token addresses, no name and no supply at the block ([read](https://etherscan.io/address/0xd9dba1681243159bb5831675131bbd874e03bc31#readContract)).

## Reviewer notes

### Mechanism

0xd9dba1681243159bb5831675131bbd874e03bc31 is a UniswapV2-style pair whose LP token is an ERC20 with permit: SomaSwapPair is ERC20Security, which layers ERC20PermitUpgradeable over the token. permit (draft-ERC20PermitUpgradeable.sol) builds the EIP-712 digest from the domain and the owner's nonce, recovers with ECDSAUpgradeable.recover(hash, v, r, s) (line 71), requires the recovered address to equal the permit's owner (line 72), and calls _approve(owner, spender, value) (line 74). ECDSAUpgradeable.recover calls the ecrecover precompile with all its gas (ECDSAUpgradeable.sol line 157); an empty recovery reverts ECDSA: invalid signature. Under EIP-8151 an owner whose account takes real code recovers nothing, which cannot equal the owner, so permit reverts; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol lines 141-145) sets the allowance of the caller with no signature. At block 26,438,999 the pair was never set up: the setup flag (slot 0) is 0, factory(), token0() and token1() are zero, name() is empty, totalSupply() is 0, reserves are 0 and the address holds no ETH, so no LP holder exists and permit has no user. The setup is not closed: a read-only call of initialize from a plain address, with WETH and USDC as the tokens, succeeds at the block. The LP token's transfers are guarded by the SOMA system's guard (SOMA.guard() at 0x5fa5fE11DfEe13fb2a3E9c64D53d679bA1EDcF20); permit sets an allowance and does not read the guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares only the ECDSA recovery with the owner (lines 71-72), and neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: the recovery is the ecrecover precompile call, which forwards all its gas; nothing fails without a holder migrating.
- Ruled out: a signature another party holds and this contract rechecks later: permit checks and uses the signature in the same call, so this is a migration notice, not a rated finding.
- Ruled out: another signed path: the multicall aggregates plain calls, the ERC-2771 import is not inherited, and permit is the only function here that recovers a signature.
- Ruled out: the path being closed for good: the pair has no factory, tokens, supply, reserves or ETH at the block, but its one-time setup succeeds from a plain address in a read-only call, so no live key is needed to set it up; the finding stays and the card states the dormancy.
- Ruled out: a guard closing the path: transfers of the LP token go through the SOMA system's guard, but permit sets an allowance and never reads the guard, so the signed path itself is not gated by it.
- Ruled out: other copies: the dossier counts no other address running this code; the card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
