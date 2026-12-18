---
id: cofixpair-893554c9-signed-shortcut-lost
format: 2
title: Pool token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still works for that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  name: CoFiXPair
  code: verified
  code_url: https://etherscan.io/address/0x893554c9d24583dc4a926a0e6f5118028f4145eb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1867
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: permit
  source: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  file: CoFiXPair.sol
  line: 443
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
    external override {
  says: 'permit is external with no modifier: no pause, owner or phase guards it'
  for:
  - what
- id: deadline
  source: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  file: CoFiXPair.sol
  line: 444
  has: 'require(deadline >= block.timestamp, ''CERC20: EXPIRED'');'
  says: the only time guard is the deadline the signer picks
  for:
  - what
- id: nonce
  source: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  file: CoFiXPair.sol
  line: 449
  has: keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, nonces[owner]++, deadline))
  says: the signed message uses the holder's own nonce, incremented on use
  for:
  - what
- id: recover
  source: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  file: CoFiXPair.sol
  line: 452
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  file: CoFiXPair.sol
  line: 453
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''CERC20: INVALID_SIGNATURE'');'
  says: the recovered address must be non-zero and equal the holder; nothing asks a holder with code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  file: CoFiXPair.sol
  line: 454
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
- id: approve
  source: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  file: CoFiXPair.sol
  line: 425
  has: function approve(address spender, uint value) external override returns (bool) {
  says: approve is the direct call for the same act
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  file: CoFiXPair.sol
  line: 426
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance through the same _approve, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn-share
  source: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  file: CoFiXPair.sol
  line: 598
  has: uint liquidity = balanceOf[address(this)];
  says: burn redeems pool tokens sent to the pair by liquidity providers
  for:
  - whose
- id: burn-pay
  source: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  file: CoFiXPair.sol
  line: 619
  has: _safeTransfer(outToken, to, amountOut);
  says: burn pays the pair's tokens out to the liquidity provider's chosen address
  for:
  - whose
- id: supply
  call: '0x893554c9d24583dc4a926a0e6f5118028f4145eb'
  fn: totalSupply()(uint256)
  is: '3532573067352601492'
  says: the pool token has a supply of about 3.53 tokens at the block, so holders exist who could use permit
  for:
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
- who: r-893554c9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoFiX pair pool token with supply and LP reserves: permit ECDSA-only, approve the direct twin,
    no pause or owner, live. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == holder, approve direct; no modifier on permit; supply read; whose backed by burn paying LPs"
  claims: "715405fabb31f9de5e211d9660fd4b8b697797641992d1fa6171176916d23bd1"
related: []
---

## What happens

This pair's pool token lets a holder approve a spender by an ECDSA signature (permit) or by calling approve. Permit has no pause or owner switch, and the token has supply. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x893554c9d24583dc4a926a0e6f5118028f4145eb#code) recovers the signer with ecrecover and requires it to equal the holder, then sets the allowance.
- [approve](https://etherscan.io/address/0x893554c9d24583dc4a926a0e6f5118028f4145eb#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (CoFiXPair.sol, lines 443-455, in CoFiXERC20 which CoFiXPair inherits) checks the deadline, builds the EIP-712 digest with the holder's nonce (incremented in the same line), recovers the signer with the ecrecover precompile and requires it to be non-zero and equal to the holder named in the call, then calls _approve. approve (lines 425-428) calls the same _approve for msg.sender. Under EIP-8151 a holder with real code recovers to nothing and permit reverts; approve, transfer and transferFrom are unaffected. The path is live at the block: permit has no modifier and the token's supply is non-zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares only the recovered address with the holder (line 453) and the file has no isValidSignature.
- Ruled out: a pause, owner or phase on permit: the function has no modifier (line 443); its only guards are the signer's deadline (line 444) and the holder's own nonce (line 449).
- Ruled out: a proxy or upgrade path: the pair has no owner or governance in its token code (line 368 comment aside, permit and approve carry no modifier); the header facts read no proxy and no upgrade path.
- Ruled out: a gas amount fixed for the recovery: permit calls ecrecover directly with all gas (line 452), compiled with Solidity 0.6.12 (line 13).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
