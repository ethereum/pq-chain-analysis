---
id: nekosushi-b467e090-signed-shortcut-lost
format: 2
title: NekoSushi permit stops working for holders whose accounts take real code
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
  address: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  name: NekoSushi
  code: verified
  code_url: https://etherscan.io/address/0xb467e090e32e7319b796ab39390581b19a1c5501#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: erc20
  source: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  file: nya.sol
  line: 208
  has: contract NekoSushi is ERC20, BaseBoringBatchable {
  says: NekoSushi is an ERC-20 token contract
  for:
  - what
- id: permit-recover
  source: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  file: nya.sol
  lines:
  - 114
  - 132
  has: ecrecover(_getDigest(keccak256(abi.encode(PERMIT_SIGNATURE_HASH, owner, spender, amount, nonces[owner]++,
    deadline))), v, r, s) == owner,
  says: permit recovers the holder named in the call with ecrecover and requires a match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  file: nya.sol
  lines:
  - 130
  - 131
  has: allowance[owner][spender] = amount;
  says: permit sets the named holder's allowance to the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  file: nya.sol
  lines:
  - 100
  - 103
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-selector
  selector: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function selector
  for:
  - evidence-1
- id: approve-selector
  selector: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  fn: approve(address,uint256)
  says: the deployed code has the approve function selector
  for:
  - evidence-2
- id: no-erc1271
  bytecode: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-erc1271-legacy
  bytecode: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply at the block is zero, so no NEKO tokens exist
  for:
  - evidence-3
  - what
- id: no-proxy
  storage: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: batch-self
  source: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  file: nya.sol
  lines:
  - 156
  - 163
  has: address(this).delegatecall(calls[i])
  says: the source's delegatecall is batch() calling this same contract
  for:
  - notes
- id: mint-open
  source: '0xb467e090e32e7319b796ab39390581b19a1c5501'
  file: nya.sol
  lines:
  - 228
  - 232
  has: function nyan(address to, uint256 amount) external { ISushiBar(sushiBar).transferFrom(msg.sender, address(this),
    amount); (, uint256 shares) = bentoBox.deposit(IERC20(sushiBar), address(this), address(this), amount, 0); nyanMint(to,
    shares * multiplier); }
  says: nyan accepts an xSUSHI deposit from any caller and mints NEKO, with no access control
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
- who: r-b467e090, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NekoSushi (verified source nya.sol): permit requires owner != 0 and an unexpired deadline, calls
    ecrecover with all remaining gas and reverts unless the recovered address equals the owner, then sets the allowance;
    approve sets the caller''s own allowance directly. Under EIP-8151 permit stops for holders whose accounts take
    real code (an EIP-7702 delegation keeps working) while approve stays open. Migration notice, PQ-19, INFORMATIONAL:
    nothing is locked, the contract holds $0. At the block totalSupply is 0, but the open nyan/nyanSUSHI/nyanETH
    deposits can mint NEKO again, so the path is not closed; neither ERC-1271 selector is in the code and there
    is no proxy or upgrade path. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NekoSushi's permit requires ecrecover to equal the named owner and sets the allowance, with direct approve beside it; no ERC-1271 selector, and supply is zero at the block."
  claims: "c6770638505d3f2b3500d5c520339f4038da6c5dae79bf3cf759252dabdca731"
related: []
---

## What happens

NekoSushi is an ERC-20 token. Permit sets an allowance when an ECDSA signature recovers the holder named in the call; approve sets the same allowance directly. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation still works. Its supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0xb467e090e32e7319b796ab39390581b19a1c5501#code) sets an allowance when ecrecover recovers the holder named in the call; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0xb467e090e32e7319b796ab39390581b19a1c5501#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xb467e090e32e7319b796ab39390581b19a1c5501#readContract) has zero total supply at the block.

## Reviewer notes

### Mechanism

NekoSushi is a single-file ERC-20 in nya.sol. permit (lines 114-132) requires owner != 0 and block.timestamp < deadline, hashes the EIP-712 permit with the holder's next nonce, calls ecrecover directly (the compiled call uses GAS, all remaining gas), and reverts "ERC20: Invalid Signature" unless the recovered address equals owner; it then sets allowance[owner][spender] = amount. There is no ERC-1271 branch. approve (lines 100-104) sets allowance[msg.sender][spender] = amount from the caller, with no signature, so a holder whose account takes real code sets the same allowance by calling approve directly. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so permit reverts for that holder and approve keeps working. At the block totalSupply() is 0, so no NEKO token exists; nyan, nyanSUSHI and nyanETH accept deposits from anyone and mint NEKO, so the token can have holders again. The EIP-1967 implementation slot is empty and the source has no upgrade function; the only delegatecall is batch() calling address(this) (lines 156-163).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder whose account has real code: permit has none (nya.sol lines 114-132), and the runtime code holds neither isValidSignature selector.
- Ruled out: a direct call that does not exist: approve (lines 100-104) sets the caller's own allowance with no signature, so the same act stays open as the card says.
- Ruled out: a failure with nobody migrating: the source calls ecrecover directly (line 126) and the compiled call forwards GAS, with no fixed gas constant; the dossier holds no replay.
- Ruled out: a signature another party re-checks later: permit is the call that consumes its own signature and sets the allowance; no other party holds it for a later check.
- Ruled out: implementation code unused on its own or a copy: this address is the token itself, not a proxy (EIP-1967 implementation slot empty), with one copy in the family; totalSupply is 0 at the block but nyan, nyanSUSHI and nyanETH are open deposits that mint NEKO (lines 228-267), so the path is not closed for good.
- Ruled out: a second signed path: the only ecrecover in the source is permit (line 126).
- Ruled out: value: the address holds 0 ETH and 0 priced tokens at the block; value.usd is 0 and whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
