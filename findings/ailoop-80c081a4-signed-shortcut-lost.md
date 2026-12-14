---
id: ailoop-80c081a4-signed-shortcut-lost
format: 2
title: AI Loop (AILOOP) holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  name: AILOOP
  code: verified
  code_url: https://etherscan.io/address/0x80c081a41a65418bc784936b5ffd0395b3e70270#code
  copies: 2
  family: f1668322b0c38321c0843de354e730fd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  fn: name()(string)
  is: AI Loop
  says: the token's name is AI Loop
  for:
  - what
- id: symbol
  call: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  fn: symbol()(string)
  is: AILOOP
  says: the token's symbol is AILOOP
  for:
  - what
- id: supply
  call: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the supply is 1,000,000,000 tokens of 18 decimals
  for:
  - evidence-3
  - what
- id: supply-const
  source: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  file: AILOOP.sol
  lines:
  - 70
  - 71
  has: _balances[msg.sender] = _totalSupply;
  says: the constructor gives the whole constant supply to the deployer
  for:
  - evidence-3
  - what
- id: deployer-bal
  call: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80e8d7b6d711282f0430dbb82639222c24e27452'
  is: 1000000000000000000000000000
  says: the deployer 0x80e8d7b6 holds the whole supply at the block
  for:
  - evidence-3
  - what
- id: deployer-eoa
  code: '0x80e8d7b6d711282f0430dbb82639222c24e27452'
  is: empty
  says: the deployer has no code at the block
  for:
  - what
- id: deploy-tx
  tx: '0xe6fc3aadec4bc665f8d68b9bca15f01c9424d43b5d88fe6baf3609c08e80aa84'
  ok: true
  says: the transaction at block 22,967,006 created the token and minted the supply to 0x80e8d7b6
  for:
  - evidence-3
  - what
- id: deploy-before
  code: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  at: 22967005
  is: empty
  says: no code at the address at block 22,967,005
  for:
  - notes
- id: deploy-at
  code: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  at: 22967006
  is: contract
  says: the code is there from block 22,967,006
  for:
  - notes
- id: permit-src
  source: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  file: AILOOP.sol
  lines:
  - 123
  - 146
  has: function permit(
  says: permit has no guard but the deadline before the recovery
  for:
  - evidence-1
  - what
- id: recover
  source: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  file: AILOOP.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  file: AILOOP.sol
  lines:
  - 143
  - 145
  has: if (signer == address(0) || signer != owner) revert InvalidSignature();
  says: permit reverts unless the recovered address is the named owner and not zero, then sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  file: AILOOP.sol
  lines:
  - 103
  - 106
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x367e7b6Ea2729a9797f6f8fb7C42D27E4bA17C12'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-permit
  call: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  data: '0xd505accf000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x8baa579f'
  says: a permit whose signature recovers to zero reverts with InvalidSignature() at the block
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  data: '0xd505accf000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b6e6e59a8974270bdee81b5ca71004d953aa15503bf8262432f5b08ce90e00f5300ee64b9d2ba9684f538c9e1f5965772469e156911e931671f87a08066f2d654'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: no1271
  call: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b6e6e59a8974270bdee81b5ca71004d953aa15503bf8262432f5b08ce90e00f5300ee64b9d2ba9684f538c9e1f5965772469e156911e931671f87a08066f2d654'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x8baa579f'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - evidence-1
  - what
- id: no1271-sel
  selector: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: no1271-legacy
  bytecode: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-proxy
  storage: '0x80c081a41a65418bc784936b5ffd0395b3e70270'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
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
- who: r-80c081a4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AILOOP (AI Loop token) at 0x80c081a4, a standalone token with verified source, not a proxy, and
    no owner. Its permit function recovers the signer with ecrecover and reverts with InvalidSignature() if the
    result is zero or is not the named owner. If it matches, permit sets that owner''s allowance. A direct approve
    sets the caller''s own allowance with no signature. Nothing can change this: there is no owner, mint or pause.
    State at block 26438999: live. A permit signed by a fresh key passes an eth_call. The supply is fixed at 1e9,
    minted at block 22967006 to the deployer 0x80e8d7b6, an account without code, which still holds all of it. Rating:
    INFORMATIONAL notice under PQ-19 (signed shortcut lost). A holder whose account takes real code loses permit
    but keeps approve. An EIP-7702 delegation keeps working. There is no ERC-1271 path. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: AILOOP.sol and pinned checks confirm live ECDSA-only permit, surviving direct approve, and the deployer's full supply; PQ-19 fits and no duplicate is filed."
  claims: "d93ec1ab9edcec3a91f01548f662c735291eca4ba5d14b5244a3af50df62ff49"
related: []
---

## What happens

The AI Loop token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call; its deployer, an account without code, holds the whole supply. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x80c081a41a65418bc784936b5ffd0395b3e70270#code) recovers the signer with ecrecover and reverts unless it is the named holder; a zero recovery reverts.
- [approve](https://etherscan.io/address/0x80c081a41a65418bc784936b5ffd0395b3e70270#code) sets the caller's own allowance with no signature.
- [The deployer](https://etherscan.io/tx/0xe6fc3aadec4bc665f8d68b9bca15f01c9424d43b5d88fe6baf3609c08e80aa84) received the fixed supply of 1,000,000,000 AILOOP and still holds all of it.

## Reviewer notes

### Mechanism

permit (lines 123-146) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls ecrecover directly (line 142) and reverts with InvalidSignature() when the result is zero or differs from the named owner (line 143); only then does it set the owner's allowance through _approve (lines 170-175). approve (lines 103-106) sets the caller's own allowance with no signature. Nothing in the code calls the holder's account: neither isValidSignature selector is in the bytecode. Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so permit reverts for it; an account with an EIP-7702 delegation still recovers. The supply is a constant 1e27 base units minted to the deployer in the constructor (lines 54, 70-71); there is no mint, owner or pause.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit a fresh key signed for its own address succeeds in an eth_call at the block.
- Ruled out: an unused implementation: this address is not a proxy; its constructor minted the supply to the deployer, and it is a standalone token.
- Ruled out: another signed function: permit is the only function in the source that recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
