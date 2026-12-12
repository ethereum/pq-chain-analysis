---
id: pendleyearnbalancerlpsy-a47e357d-signed-shortcut-lost
format: 2
title: SY-yvBalancer-GHO-USDf holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa47e357d68523ace098366888ad6b50e8d85f431'
  name: PendleYearnBalancerLPSY
  code: verified
  code_url: https://etherscan.io/address/0xc9719693b069d197e46f477a4283205b4e98228d#code
  proxy_of: '0xc9719693b069d197e46f477a4283205b4e98228d'
  copies: 2
  family: a86e83950e7d46bc4d75f43c99302300
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xc9719693b069d197e46f477a4283205b4e98228d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc9719693b069d197e46f477a4283205b4e98228d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xc9719693b069d197e46f477a4283205b4e98228d'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 36
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-head
  source: '0xc9719693b069d197e46f477a4283205b4e98228d'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 44
  - 45
  has: ) public virtual override {
  says: permit carries no pause modifier; its first guard is the signature's own deadline
  for:
  - what
- id: recover
  source: '0xc9719693b069d197e46f477a4283205b4e98228d'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc9719693b069d197e46f477a4283205b4e98228d'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc9719693b069d197e46f477a4283205b4e98228d'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-scope
  source: '0xc9719693b069d197e46f477a4283205b4e98228d'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause acts only on transfers, mints and burns
  for:
  - what
- id: mint
  source: '0xc9719693b069d197e46f477a4283205b4e98228d'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: 'deposits mint shares to the depositor''s receiver: the tokens are users'''
  for:
  - whose
- id: no-1271
  bytecode: '0xc9719693b069d197e46f477a4283205b4e98228d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-v5
  bytecode: '0xc9719693b069d197e46f477a4283205b4e98228d'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc9719693b069d197e46f477a4283205b4e98228d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xa47e357d68523ace098366888ad6b50e8d85f431'
  fn: totalSupply()(uint256)
  is: 924438090682826524910
  says: 'the token has a supply at this address: it is in use'
  for:
  - what
- id: paused
  call: '0xa47e357d68523ace098366888ad6b50e8d85f431'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: symbol
  call: '0xa47e357d68523ace098366888ad6b50e8d85f431'
  fn: symbol()(string)
  is: SY-yvBalancer-GHO-USDf
  says: the token's symbol is SY-yvBalancer-GHO-USDf
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a47e357d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SY-yvBalancer-GHO-USDf token, the EIP-1967 proxy in use: permit recovers the signer with ECDSA only
    and requires it to equal the holder, while a direct approve does the same act, so a holder whose account takes
    real code loses permit and keeps approve; PQ-19 INFORMATIONAL. The signed path is live (supply nonzero, paused()
    false; the pause stops only transfers). Correction: the project name rested only on a source comment and was
    dropped. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (PendleERC20PermitUpg.sol:51-52), no 1271 in code; approve (PendleERC20Upg.sol:144-147) remains; pause only in _beforeTokenTransfer, paused() false"
  claims: "8afa6be137caca52e61fb7d9821b9f3af85229127442a590791524a4449a86e6"
related: []
---

## What happens

The SY-yvBalancer-GHO-USDf token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Permit is live: no pause stops it, and transfers are not paused.

## Evidence

- [permit](https://etherscan.io/address/0xc9719693b069d197e46f477a4283205b4e98228d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc9719693b069d197e46f477a4283205b4e98228d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy running PendleYearnBalancerLPSY. permit (PendleERC20PermitUpg.sol, lines 36-55) requires block.timestamp <= deadline (line 45), builds the EIP-712 digest with the holder's next nonce (line 47), recovers the signer with OpenZeppelin 4.9 ECDSA.recover (line 51), requires it to equal owner (line 52) and calls _approve (line 54), which only refuses a zero owner or spender (PendleERC20Upg.sol, lines 273-274). permit carries no whenNotPaused; the owner's pause (SYBaseUpg.sol, lines 170-178) acts only in _beforeTokenTransfer, so it stops transfers, mints and burns, not permit or approve. approve (PendleERC20Upg.sol, lines 144-147) sets the caller's own allowance. Under EIP-8151 the recovery returns no address for a holder whose account has real code, so permit reverts for it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: permit calls ECDSA.recover only (line 51); neither ERC-1271 selector (0x1626ba7e, nor its shifted form 0x0b135d3f) nor the legacy 0x20c13b0b is in the implementation's code.
- Ruled out: another signed function: the only recovery in the source outside the ECDSA library is permit's (PendleERC20PermitUpg.sol, line 51); OpenZeppelin's own ERC20Permit is imported but not inherited.
- Ruled out: a pause on the signed path: permit and approve have no whenNotPaused; the pause (owner-only) guards _beforeTokenTransfer only.
- Ruled out: an implementation used alone: this row's address is the proxy users call; the implementation's constructor calls _disableInitializers (SYBaseUpg.sol, line 28).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
