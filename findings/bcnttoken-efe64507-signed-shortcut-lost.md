---
id: bcnttoken-efe64507-signed-shortcut-lost
format: 2
title: BCNT holders whose accounts take real code lose presigned transfer
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the gasless signed transfer, and only by moving its account to real code; the
  direct one stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  name: BCNTToken
  project: bincentive
  code: verified
  code_url: https://etherscan.io/address/0xefe645078c259a467a3de8035be5b35f8c023e87#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the sale opens, tell holders that presigned transfers stop once an account takes real code; a direct
  transfer works.
evidence_level: source
checks:
- id: token-name
  source: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  file: BCNTToken.sol
  line: 314
  has: string public constant name = "Bincentive Token";
  says: the verified source names the token Bincentive Token
  for:
  - project
- id: symbol
  call: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  fn: symbol()(string)
  is: BCNT
  says: the token's symbol is BCNT
  for:
  - what
- id: private-token
  call: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  fn: privateToken()(address)
  is: '0x27dc36b79ee8c744d266216ec22ac65d9fccfb83'
  says: the paired private token's address, so the sale reads are of the right contract
  for:
  - evidence-3
  - what
- id: sale-unopened
  call: '0x27dc36b79ee8c744d266216ec22ac65d9fccfb83'
  fn: isPublic()(bool)
  is: false
  says: the paired private token's sale is unopened at the block
  for:
  - action
  - evidence-3
  - what
- id: sale-gate
  source: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  file: BCNTToken.sol
  lines:
  - 427
  - 428
  has: require(isPublic); require(msg.sender == admin || block.timestamp > unLockTime);
  says: a conversion requires the sale to be open, the admin's call, or a passed unlock time
  for:
  - what
- id: sale-once
  source: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  file: BCNTToken.sol
  lines:
  - 451
  - 454
  has: require(!isPublic); isPublic = true;
  says: the sale can be opened only once, from closed, by the private token's admin
  for:
  - what
- id: deposit-mints
  source: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  file: BCNTToken.sol
  lines:
  - 303
  - 308
  has: balances[_depositor] = balances[_depositor].add(_value);
  says: the paired private token's deposit call credits balances directly
  for:
  - what
- id: presigned-recover
  source: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  file: BCNTToken.sol
  line: 349
  has: address from = ECRecovery.recover(hashedTx, _signature);
  says: the presigned transfer recovers the sender with ECDSA and compares it with nothing
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presigned-debit
  source: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  file: BCNTToken.sol
  line: 351
  has: balances[from] = balances[from].sub(_value).sub(_fee);
  says: the amount and fee come out of the recovered address's own balance
  for:
  - evidence-1
  - what
- id: direct-transfer
  source: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  file: BCNTToken.sol
  line: 94
  has: require(_value <= balances[msg.sender]);
  says: a direct transfer moves only the caller's own balance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-balance
  call: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address holds no tokens, so a failed recovery makes the debit revert
  for:
  - what
- id: no-1271
  bytecode: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xefe645078c259a467a3de8035be5b35f8c023e87'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: admin-multisig
  bytecode: '0x2409f378a6dbb78bd4111e54dc66a1cc8f0d398f'
  has: c6427474
  says: the private token's admin's code holds the classic multi-signature wallet's submitTransaction selector
  for:
  - evidence-3
- id: admin-is-multisig
  call: '0x27dc36b79ee8c744d266216ec22ac65d9fccfb83'
  fn: admin()(address)
  is: '0x2409f378a6dbb78bd4111e54dc66a1cc8f0d398f'
  says: the paired private token's admin is the multisig whose code the next check reads
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xefe64507, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The BCNT token: its presigned transfer recovers the sender with bare ECDSA and debits that address,
    so it stops for an account that takes real code, while a direct transfer keeps working; no ERC-1271 selector
    in the 7,788-byte code and nothing breaks with nobody migrating. PQ-19 (signed-shortcut-lost) re-rated LOW to
    INFORMATIONAL as a migration notice. Dormant, not closed: the paired private token''s sale never opened (isPublic
    false behind a one-way admin-only opener, no balance and no Transfer from zero, the declared supply being constructor
    bookkeeping), and its admin, a live 2-of-N Gnosis multisig, can still open the sale, so the notice reaches whoever
    holds once it starts. As the reader''s correction at settle I removed the draft''s open question from the card
    (who controls the multisig backs no card sentence; noted on the task), and after the model check rejected the
    card as unproven I added the missing admin() read (0x27dc36b7''s admin is 0x2409f378) that ties the multisig
    to the private token''s admin, re-submitted and re-settled. Author and refuter agree.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles: brief's node reads match, all cited source lines check out (recover 349, debit 351, direct transfer 94), sale unopened with its one-way multisig opener stated, no duplicate filed."
  claims: "19d77567c4660cafb96fba800279d52d4947fdbd70dc590fba01743f43c89c90"
related: []
---

## What happens

BCNT never opened: the paired private token's sale is unopened, so nothing was ever minted. If it opens, a holder transfers gaslessly through a delegate paid a fee, or sends a direct transfer. A holder whose account takes real code loses the presigned path; the direct transfer still works.

## Evidence

- [transferPreSigned](https://etherscan.io/address/0xefe645078c259a467a3de8035be5b35f8c023e87#code) recovers the signer with ECDSA and debits that address; an EIP-7702 delegation still recovers.
- [transfer](https://etherscan.io/address/0xefe645078c259a467a3de8035be5b35f8c023e87#code) moves the caller's own balance with no signature.
- The paired private token's [sale](https://etherscan.io/address/0x27dc36b79ee8c744d266216ec22ac65d9fccfb83) is unopened; only its multi-signature admin can open it.

## Reviewer notes

### Mechanism

transferPreSigned (lines 330-360) requires a non-zero recipient, an unused signature and a validity block not yet passed (line 343), then recovers the sender through ECRecovery.recover, whose only recovery is the ecrecover precompile (line 44). The recovered address is never compared with anything: balances[from] is debited the amount plus the fee (line 351), the recipient is credited the amount and the calling delegate the fee, and the signature bytes are marked used (line 354). No ERC-1271 selector is in the code. transfer (lines 92-98) debits the caller's own balance with no signature, and approve plus transferFrom give a named spender the same act. The constructor (lines 399-406) mints no balances on this token; the only function that adds to a balance without taking from another address is the paired private token's deposit call (lines 303-308), which requires the sale to be public (lines 425-428). isPublic is set true only once, from closed, by startPublicSale (lines 451-454), and at the block it reads false, so no conversion ever succeeded and no balance exists. The private token's admin is a contract whose code holds the classic multi-signature wallet's submitTransaction(address,uint256,bytes), so the sale can still be opened. Under EIP-8151 ecrecover returns nothing for an account with real code, so `from` is the zero address and the debit reverts unless the amount and fee are zero; an account holding only an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for accounts with code: neither isValidSignature selector (final or legacy) is in the code, and the source has no extcodesize or contract-signature branch.
- Ruled out: a signature re-checked after another party acted on it (a voucher or channel shape): the presigned transfer recovers the signature and spends it in the same call that moves the tokens.
- Ruled out: a fixed precompile gas amount: the recovery is a plain Solidity ecrecover call that forwards all remaining gas, and no gas constant is in the code.
- Ruled out: the path closed for good: this token has no pause and no admin, and the private token's multi-signature admin can still open the sale that mints balances.
- Ruled out: another contract checking the signature on this one's behalf: the recovery and the balance moves are in this contract's own verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
