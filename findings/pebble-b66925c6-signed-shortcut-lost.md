---
id: pebble-b66925c6-signed-shortcut-lost
format: 2
title: Pebble holders whose accounts take real code lose gasless permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  name: Pebble
  code: bytecode
  code_url: https://etherscan.io/address/0xb66925c6195316c47f974bfeae71a4bbfca2ec30#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Tell holders to call approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: bytecode
checks:
- id: name
  call: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  fn: name()(string)
  is: Pebble
  says: the token's on-chain name is Pebble
  for:
  - name
  - what
- id: permit-sel
  selector: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard Permit(owner,spender,value,nonce,deadline) type
  for:
  - evidence-1
- id: deadline
  bytecode: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  has: 4285106102cc57
  says: 'permit''s first test: it reverts when the deadline given in the call is before the block''s time'
  for:
  - what
- id: recover
  bytecode: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  has: 82805260015afa156102c1575f516001600160a01b0316801515806102b8575b1561028257
  says: permit staticcalls the ecrecover precompile with all gas, then requires a non-zero result that passes the
    test at 0x02b8
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  has: 5b5082811461023a56
  says: the test at 0x02b8 compares the recovered address with the owner argument of the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  has: 600e60248201526d24a72b20a624a22fa9a4a3a722a96091
  says: when that test fails permit reverts with the 14-character reason INVALID_SIGNER
  for:
  - evidence-1
  - what
- id: permit-write
  bytecode: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  has: 5f526004825260405f20855f5282528060405f2055
  says: on success permit stores the value as the recovered owner's allowance for the spender (mapping at slot 4)
  for:
  - what
- id: no1271
  bytecode: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271-shifted
  bytecode: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-2
  - what
- id: approve-code
  bytecode: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  has: 5b335f8181526004602090815260408083206001600160a01b039095168084529482529182902060243590819055
  says: approve stores the amount as the caller's allowance for the spender, the same mapping, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: an account sets a spender's allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens (18 decimals) exist at the block
  for:
  - notes
- id: nonce-code
  bytecode: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  has: 9687855260058652604085209889549960018b019055
  says: 'permit''s one storage read before the recovery: it loads the owner''s nonce (mapping at slot 5) and stores
    it plus one'
  for:
  - what
- id: no-owner
  selector: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - what
- id: no-pause
  selector: '0xb66925c6195316c47f974bfeae71a4bbfca2ec30'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b66925c6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Reopened and confirmed after dropping two unbacked figures: permit is live and ECDSA-only; the card
    check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit requires ecrecover == owner (INVALID_SIGNER), no 1271 selector in either form, approve sets the same allowance directly; path live, only deadline and nonce read"
  claims: "f1536cd11c5c171239f893cc245d2467c1f0d788af79ce9fceac687f4a71f620"
related: []
---

## What happens

Pebble is a token whose holders set a spender's allowance by a signed permit or by calling approve. Permit accepts only an ECDSA signature that recovers to the holder, and it is live. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit.

## Evidence

- The [contract's unverified code](https://etherscan.io/address/0xb66925c6195316c47f974bfeae71a4bbfca2ec30#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNER unless it is the holder named in the call.
- The [code](https://etherscan.io/address/0xb66925c6195316c47f974bfeae71a4bbfca2ec30#code) holds no ERC-1271 selector in either compiled form, and its approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified solmate-style ERC20 (solc 0.8.26, 3,398 bytes, 14 selectors, no owner, pause, mint or burn; decimals 18). permit (0xd505accf, code 0x0107-0x0281) reverts PERMIT_DEADLINE_EXPIRED when the deadline argument is below block.timestamp, loads and increments nonces[owner] (mapping slot 5), hashes the standard Permit struct under DOMAIN_SEPARATOR (a constant while the chain id is 1), and staticcalls precompile 1 with all gas (0x021e-0x0221). It requires recovered != 0 and recovered == owner (0x0227-0x023f, 0x02b8-0x02c0), else INVALID_SIGNER; then writes allowance[owner][spender] (slot 4) and emits Approval. The deadline comes from the call and the nonce only counts: no stored flag, window, cap or pause is read, so nothing can close or reopen the path. Under EIP-8151 the precompile returns nothing for an owner with real code, the result reads as zero and permit reverts for that owner. approve (0x095ea7b3, 0x099c-0x0a14) writes allowance[msg.sender][spender], the same act by a plain call. The supply, 1e27, is minted once in the constructor; the address is the token itself, not a proxy or a logic contract. Live at the block: no stored guard is on the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor the shifted form 0x0b135d3f, and its one call instruction is the STATICCALL to precompile 1 at 0x0221 (no CALL, DELEGATECALL or EXTCODESIZE), so the holder's account is never asked.
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: a second signed path: permit is the only one of the 14 selectors that reaches the precompile.
- Ruled out: a stored or fixed signer, or an exit only by signature: the recovered address is compared with the owner argument, and approve does the same act for msg.sender; transfer and transferFrom take no signature.
- Ruled out: an implementation or retired copy: no DELEGATECALL and no initializer, the constructor mints the supply here, and the dossier lists no proxy, clone or copy.
- Ruled out: a replay: the dossier lists none for this code; none is cited.
- Ruled out: a guard that closes permit: from entry to the allowance write the path tests the deadline argument and reads nonces[owner], nothing else stored; the 14 selectors hold no owner, pause, flag or setter, so nothing can close or reopen it.
- Ruled out: whose money: left empty. No check reads who holds the supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
