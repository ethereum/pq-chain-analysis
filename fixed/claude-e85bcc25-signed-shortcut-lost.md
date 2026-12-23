---
id: claude-e85bcc25-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, and only by moving the account to real code; a direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  name: Claude
  code: verified
  code_url: https://etherscan.io/address/0xe85bcc25f69326e772177e2a142c0994769bc58f#code
  copies: 7
  family: 23f104fc91c7d38647c77760d7d98176
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use a direct approve call once your account takes real code; permit stops then, an EIP-7702 delegation keeps
  it.
evidence_level: source
checks:
- id: code-at-address
  code: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  is: contract
  bytes: 4283
  says: The address holds the 4,283-byte contract whose verified source this card reads.
  for:
  - notes
- id: token-name
  call: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  fn: name()(string)
  is: Claude
  says: The token's name on chain is Claude.
  for:
  - name
- id: token-symbol
  call: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  fn: symbol()(string)
  is: CLAUDE
  says: The token's symbol on chain is CLAUDE.
  for:
  - notes
- id: owner-empty
  call: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: The owner seat is empty at the block.
  for:
  - admin
- id: owner-setter-dead
  call: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  fn: removeLimits()
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'An outside address cannot call the owner-only function: the seat is empty.'
  for:
  - notes
- id: supply
  call: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: The token's total supply is 100 million tokens (18 decimals).
  for:
  - notes
- id: token-holds-none
  call: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  is: 0
  says: The token contract holds none of its own supply.
  for:
  - notes
- id: zero-holds-none
  call: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: The zero address holds none of the supply.
  for:
  - notes
- id: permit-ecrecover
  source: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  file: contracts/Hungry.sol
  line: 453
  has: address signer = ecrecover(hash, v, r, s);
  says: Permit recovers the signature with the ECDSA precompile.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  file: contracts/Hungry.sol
  lines:
  - 458
  - 459
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner);
  says: Permit reverts unless the recovered address is the holder the call names.
  for:
  - evidence-1
  - justification
  - what
- id: permit-approves
  source: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  file: contracts/Hungry.sol
  line: 462
  has: _approve(owner, spender, value);
  says: A matching permit sets the allowance the call describes.
  for:
  - what
- id: approve-direct
  source: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  file: contracts/Hungry.sol
  lines:
  - 394
  - 395
  has: function approve(address spender, uint256 amount) public override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: Approve sets the allowance from the caller's own address, with no signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-erc1271
  bytecode: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  has: 1626ba7e
  absent: true
  says: The final smart-wallet signature selector is absent from the runtime code.
  for:
  - evidence-2
  - justification
  - what
- id: no-erc1271-legacy
  bytecode: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  has: 20c13b0b
  absent: true
  says: The legacy smart-wallet signature selector is absent from the runtime code.
  for:
  - evidence-2
  - justification
  - what
- id: permit-deadline
  source: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  file: contracts/Hungry.sol
  lines:
  - 441
  - 442
  has: if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline);
  says: Permit's other guard is the deadline.
  for:
  - notes
- id: limits-fn
  source: '0xe85bcc25f69326e772177e2a142c0994769bc58f'
  file: contracts/Hungry.sol
  lines:
  - 428
  - 429
  has: function removeLimits() external onlyOwner { _maxTxAmount = _tTotal;
  says: The only owner-gated function writes the transaction limit; it touches no signature path.
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e85bcc25, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — token whose on-chain name() is ''Claude'' (the card states it with
    a call check; the study''s table said Loto and the tool''s fact StandardToken, disclosed, not hidden): permit
    recovers by plain ECDSA and must match the holder the call names, so it stops for a holder whose account takes
    real code, while a direct approve keeps working and an EIP-7702 delegation still recovers; both ERC-1271 selectors
    absent from the 4,283-byte runtime code, admin none; at block 26438999 the owner seat is empty and the owner-only
    function reverts when executed; confirmed INFORMATIONAL PQ-19 migration notice, value 0. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: permit recovers by plain ECDSA and must match the holder the call names, no ERC-1271 selector in the 4,283-byte runtime code, direct approve signature-free, owner seat empty with the owner-only function reverting; the on-chain name divergence is backed by the token-name call check and re-read by the refuter."
  claims: "7a334f1fd4fb0060a253611f766e8b9ff145c17e03b7d3268c55ba0d14d1cdf8"
related: []
---

## What happens

The token lets a holder set a spending allowance by signed permit or by calling approve directly. Permit checks the signature with ECDSA and reverts unless it recovers the holder the call names. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [Permit](https://etherscan.io/address/0xe85bcc25f69326e772177e2a142c0994769bc58f#code) recovers the signature with ECDSA and reverts unless it matches the holder named in the call.
- [Approve](https://etherscan.io/address/0xe85bcc25f69326e772177e2a142c0994769bc58f#code) sets the caller's own allowance without a signature; the code never asks the holder's account.

## Reviewer notes

### Mechanism

permit (lines 432-462) checks the deadline, spends the holder's nonce, hashes with the EIP-712 domain and recovers the signature with ecrecover; it reverts on a zero result (line 454) and unless the recovered address is the holder the call names (lines 458-459), then sets that allowance (line 462). approve (lines 394-397) sets the same allowance from the caller's own address. Under EIP-8151 a recovery of an account with real code returns nothing, so permit stops for a holder whose account takes real code; an EIP-7702 delegation still recovers, and such a holder can always fall back to approve. The runtime code holds neither smart-wallet signature selector, and the comparison is with the owner argument of the call, so no stored key is involved and no key holder loses anything but the shortcut.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: A smart-wallet signature path: the runtime code holds neither the final ERC-1271 selector nor the legacy overload (no-erc1271, no-erc1271-legacy), and permit's only comparison is with the owner argument of the call (permit-match).
- Ruled out: The address is not implementation code behind proxies: the token's own state lives here, the tool's scan shows no proxy, no implementation and no dependents; the seven other addresses running this code are their own rows.
- Ruled out: The signed path is not closed: permit's guards are the deadline (lines 441-442) and the per-holder nonce, and the source reads no flag on either path; the trading flag is only declared (line 315) and the only limit function writes the limit and cannot be called now (owner-empty, owner-setter-dead).
- Ruled out: Nothing is re-checked later on chain: permit sets the allowance inside the same call, so this is a notice, not a signature another party already holds.
- Ruled out: An empty and quiet token: the supply sits with holders other than the token and the zero address (supply, token-holds-none, zero-holds-none), but nobody called the token in the 90 days to the block (the tool's read); the study's table last saw a call on 2026-09-04.
- Ruled out: Nothing here fails with nobody migrating: a recovery returns nothing only for an account that has already taken real code, permit gives the precompile no fixed gas, and the dossier lists no replay for this family.
- Ruled out: The card reads the verified source of the code at this address; the code at the address is the 4,283-byte contract the tool read (code-at-address).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
