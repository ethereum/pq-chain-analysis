---
id: counterfeitmoney-5ae23249-signed-shortcut-lost
format: 2
title: CNTF holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  name: CounterfeitMoney
  code: verified
  code_url: https://etherscan.io/address/0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab6405423374236559f5969e93fcdaee3f14dd00'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  source: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  file: contracts/tokens/ERC20Permit.sol
  line: 46
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  file: contracts/tokens/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  file: contracts/tokens/ERC20Permit.sol
  line: 65
  has: if (signer != owner) revert InvalidSignature();
  says: the recovered signer must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-acts
  source: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  file: contracts/tokens/ERC20Permit.sol
  line: 67
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  file: contracts/utils/ECDSA.sol
  line: 47
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile
  for:
  - what
- id: approve-fn
  source: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  file: contracts/tokens/ERC20.sol
  lines:
  - 151
  - 152
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a direct approve call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  selector: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an account through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's supply is zero at the block
  for:
  - what
- id: symbol
  call: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  fn: symbol()(string)
  is: CNTF
  says: the token's symbol is CNTF
  for:
  - what
- id: name
  call: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  fn: name()(string)
  is: CounterfeitMoney
  says: the token's name is CounterfeitMoney
  for:
  - what
- id: setworker
  source: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  file: contracts/CounterfeitMoney.sol
  lines:
  - 22
  - 23
  has: workers[_worker] = _working;
  says: the owner sets which addresses may mint and burn
  for:
  - what
- id: print
  source: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  file: contracts/CounterfeitMoney.sol
  lines:
  - 30
  - 31
  has: _mint(to, amount);
  says: an authorised worker mints tokens
  for:
  - what
- id: owner
  call: '0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc'
  fn: owner()(address)
  is: '0xab6405423374236559f5969e93fcdaee3f14dd00'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0xab6405423374236559f5969e93fcdaee3f14dd00'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0xab6405423374236559f5969e93fcdaee3f14dd00'
  min: 10
  says: the owner has sent transactions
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
- who: r-5ae23249, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: CounterfeitMoney permit ECDSA-only, approve open; supply 0, live owner can set
    minters. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: counterfeitmoney-5ae23249-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "3f272e0b08520ad7caf53691d0024f2743bdea33c7d2da38be9736a1cb9c397a"
related: []
---

## What happens

CounterfeitMoney (CNTF) lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Its supply is zero at this block; its owner can let addresses mint. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc#code) recovers the signer with ECDSA, requires it to equal the holder, then sets the allowance.
- [approve](https://etherscan.io/address/0x5ae23249a4f7ec4f7087fa5ade0eb385240f8ccc#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/tokens/ERC20Permit.sol, lines 46-68) reverts if the spender is the holder or the deadline has passed (lines 55-56), builds the EIP-712 hash with the holder's nonce, recovers the signer with ECDSA.recover (line 64, which calls ecrecover at contracts/utils/ECDSA.sol line 47 and reverts on a zero result), requires it to equal the holder (line 65) and sets the allowance (line 67). approve (contracts/tokens/ERC20.sol, lines 151-152) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits revert; an EIP-7702 delegated account still recovers. No pause flag or role guards permit. The supply is zero at the block; setWorker (owner only) authorises addresses that can print (mint) and burn, and the owner is an account without code with nonce 10.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and permit has no code-size branch (lines 46-68).
- Ruled out: another signed function: no function in the source recovers a signature except permit, through the ECDSA library.
- Ruled out: a rated effect with nobody migrating: permit forwards all gas to the recovery (a plain ecrecover call), so no fixed gas amount is involved.
- Ruled out: not in use: the address is not a proxy or an implementation, the dossier lists no copies, and its live owner can authorise minters; its supply is zero and nothing called it in the 90 days, which the card states.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
