---
id: coin-def44623-signed-shortcut-lost
format: 2
title: chfUSD permit stops for holders whose accounts take real code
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
  address: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  name: Coin
  project: monolith
  code: verified
  code_url: https://etherscan.io/address/0xdef446239bd40d4dc0d4313cdad864edc4f543cd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code-here
  code: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  is: contract
  bytes: 2988
  says: the address runs its own 2,988-byte token code
  for:
  - notes
- id: not-proxy
  storage: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: permit-fn
  selector: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  file: ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined in the verified source the address runs
  for:
  - notes
- id: recover
  source: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  file: ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  file: ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: writes
  source: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  file: ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit then writes the allowance it was signed for
  for:
  - notes
- id: approve-body
  source: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  file: ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is 0 at the block
  for:
  - evidence-3
  - what
- id: minter
  call: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  fn: minter()(address)
  is: '0x876691f156e530a7913a8ec417956c55141c22d0'
  says: the token's minter is the Lender of its instance
  for:
  - evidence-3
  - project
  - what
- id: lender-coin
  call: '0x876691f156e530a7913a8ec417956c55141c22d0'
  fn: coin()(address)
  is: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  says: the Lender names this token as its coin
  for:
  - evidence-3
- id: lender-factory
  call: '0x876691f156e530a7913a8ec417956c55141c22d0'
  fn: factory()(address)
  is: '0xc68f3e777f28c52ff9db0276a14f59d96aa2f931'
  says: the Lender's factory is the address the team's documentation names as the current factory
  for:
  - project
- id: mint-guard
  source: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  file: Coin.sol
  line: 15
  has: require(msg.sender == minter, "Only minter can mint");
  says: only the minter can mint the token
  for:
  - what
- id: symbol
  call: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  fn: symbol()(string)
  is: chfUSD
  says: the token's symbol is chfUSD
  for:
  - notes
- id: team
  ref: https://github.com/MonolithMarket/docs/blob/e8de529e25ff2b20b3103ca302b795e2b640bb14/developers/contract-addresses.mdx
  says: Monolith's documentation names 0xc68f3e777f28c52ff9db0276a14f59d96aa2f931 the current factory deploying
    each Lender, Coin and Vault.
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-def44623, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Frankencoin''s chfUSD Dollar Coin is not a proxy: the EIP-1967 slot is empty and the 15 runtime selectors
    all match the verified solmate ERC20 plus Coin source; the row''s original proxy claim was wrong and the card
    corrects it. The token still has the PQ-19 shape: permit recovers with plain ECDSA and requires equality with
    the named holder, no ERC-1271, so a holder whose account takes real code loses permit while direct approve survives;
    supply is 0 and minter is Monolith''s Lender, nothing held, so the migration notice stays INFORMATIONAL. Fix:
    holders moving to real code use direct approve. Project monolith (deployer Monolith Lender); refuter agreed,
    re-deriving the whole dispatcher.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26438999 and the card correctly corrects the row's original proxy claim: the EIP-1967 slot is empty (not-proxy ok), the address runs its own 2,988-byte verified token, permit recovers with ecrecover and requires equality with the owner named (lines 130/154) with neither ERC-1271 selector present, approve writes the caller's allowance from line 69 with no signature, supply is 0 and only the minter (Monolith's Lender, whose coin() names this token) can mint. PQ-19 migration notice at INFORMATIONAL follows from the code and state."
  claims: "12455e62dc0e64fc2889c5b10cfcc53b76522ad4345f4fef7e8956e2b1dcaeec"
related: []
---

## What happens

The chfUSD token sets allowances by signed permit or by direct approve. Permit recovers the signature with ECDSA and requires it to equal the holder in the call. A holder whose account takes real code loses permit; approve keeps working. Its supply is 0 and only its minter, the Lender, can mint.

## Evidence

- [permit](https://etherscan.io/address/0xdef446239bd40d4dc0d4313cdad864edc4f543cd#code) recovers the signature with ECDSA and requires it to equal the holder; the code holds no ERC-1271 path.
- [approve](https://etherscan.io/address/0xdef446239bd40d4dc0d4313cdad864edc4f543cd#code) sets the same allowance from the caller with no signature.
- [The Lender](https://etherscan.io/address/0x876691f156e530a7913a8ec417956c55141c22d0#code) is the token's minter and names this token as its coin; the token's supply is 0.

## Reviewer notes

### Mechanism

permit (ERC20.sol, line 116) hashes the EIP-2612 Permit struct with the holder's nonce, recovers the signer with ecrecover (line 130) and requires the recovered address to equal the owner named in the call (line 154), then writes the allowance it was signed for (line 156). approve (line 69) sets the caller's own allowance with no signature. Nothing in the code calls the holder's account: neither isValidSignature selector is in the runtime code. The recovery is a Solidity ecrecover, which forwards all its gas. The token has minted nothing: its total supply is 0 at the block, and only the minter can mint (Coin.sol, line 15); the minter is the Lender of this instance, whose coin() returns this token. Under EIP-8151 the recovery returns no address for a holder whose account takes real code, so permit refuses that holder; an account with an EIP-7702 delegation still recovers, and approve still works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither the current nor the legacy isValidSignature selector, and permit (lines 116-158) has no branch that asks the holder's account.
- Ruled out: a stored signer compared with the recovered address: the comparison is against the owner argument of the same call (line 154); the code holds no key storage.
- Ruled out: a fixed gas amount on the recovery: the recovery is a Solidity ecrecover, which forwards all its gas, so nothing fails by itself on activation day.
- Ruled out: a signature another party holds and the contract checks later: permit recovers and writes the allowance in the same call, so no one holds the signature first.
- Ruled out: a closed path: the code has no pause and no owner function; the 0 supply is a state the minter can change by minting (Coin.sol, line 15).
- Ruled out: another signed function left out of this card: no other function in the verified source recovers a signature.
- Ruled out: that this address is a proxy whose implementation holds the token code: its EIP-1967 slot is empty at the block and it runs the Coin itself; the Lender reviewed beside it is a separate contract that names this token as its coin.
- Ruled out: a dependence on the instance's other parts: the Lender's vault() names a separate Vault contract, and this token calls no contract but the signature precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
