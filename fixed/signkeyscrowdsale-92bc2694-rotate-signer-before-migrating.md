---
id: signkeyscrowdsale-92bc2694-rotate-signer-before-migrating
format: 2
title: 'SignkeysCrowdsale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Sales are off. If the owner turns the signed sale on, a signer with real code breaks token purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  name: SignkeysCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa790ecce7988cf8e84eac0930805aee164394b66'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  file: SignkeysCrowdsale.sol
  line: 786
  has: address receivedSigner = ecrecover(
  says: buyTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  file: SignkeysCrowdsale.sol
  line: 793
  has: require(receivedSigner == signer, "Something wrong with signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  file: SignkeysCrowdsale.sol
  line: 739
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  fn: signer()(address)
  is: '0x0b30df42e49d3906f0c50916d6e99727b58a8650'
  says: The signer it keeps in storage is 0x0b30df42e49d3906f0c50916d6e99727b58a8650 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0b30df42e49d3906f0c50916d6e99727b58a8650'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-call-transfer
  source: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  file: 'SignkeysCrowdsale.sol'
  line: 799
  has: 'signkeysToken.transfer(_tokenReceiver, tokensAmount);'
  says: 'buyTokens, the signed entry, transfers the token after the signature check'
  for:
  - what
  - justification
  - notes
- id: guard-call-bonus
  source: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  file: 'SignkeysCrowdsale.sol'
  line: 802
  has: 'signkeysBonusProgram.sendBonus('
  says: 'buyTokens then calls the bonus program'
  for:
  - what
  - justification
  - notes
- id: token
  call: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  fn: 'signkeysToken()(address)'
  is: '0x3f3992435e429d81442115483d97c6474d315341'
  says: 'The token the sale transfers'
  for:
  - what
  - notes
- id: bonus-program
  call: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  fn: 'signkeysBonusProgram()(address)'
  is: '0x8b5cf5d51b118d2923ab21db2f9e26825d3123e8'
  says: 'The bonus program the sale calls'
  for:
  - what
  - notes
- id: guard-condition
  source: '0x3f3992435e429d81442115483d97c6474d315341'
  file: 'SignkeysToken.sol'
  lines:
  - 570
  - 575
  has: 'whenNotPaused'
  says: 'The token refuses every transfer while it is paused'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x3f3992435e429d81442115483d97c6474d315341'
  fn: 'paused()(bool)'
  is: true
  says: 'At the block the token is paused, so buyTokens reverts'
  for:
  - what
  - evidence-2
  - notes
- id: guard-condition-bonus
  source: '0x8b5cf5d51b118d2923ab21db2f9e26825d3123e8'
  file: 'SignkeysBonusProgram.sol'
  line: 960
  has: 'require(msg.sender == address(crowdsale), "Bonus may be sent only by crowdsale contract");'
  says: 'The bonus program accepts sendBonus only from the crowdsale it stores'
  for:
  - what
  - justification
  - notes
- id: guard-state-bonus
  storage: '0x8b5cf5d51b118d2923ab21db2f9e26825d3123e8'
  slot: 2
  is: 0
  says: 'At the block the crowdsale the bonus program stores (slot 2) is unset, so sendBonus reverts'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-balance
  call: '0x3f3992435e429d81442115483d97c6474d315341'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  is: 0
  says: 'At the block the sale holds no tokens to sell'
  for:
  - what
  - notes
- id: guard-setter
  source: '0x3f3992435e429d81442115483d97c6474d315341'
  file: 'SignkeysToken.sol'
  line: 557
  has: 'function unpause() public onlyPauser whenPaused {'
  says: 'A pauser can unpause the token'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter-bonus
  source: '0x8b5cf5d51b118d2923ab21db2f9e26825d3123e8'
  file: 'SignkeysBonusProgram.sol'
  line: 922
  has: 'function setCrowdsaleContract(address _crowdsale) public onlyOwner {'
  says: 'The bonus program''s owner can set the crowdsale it accepts'
  for:
  - what
  - evidence-2
  - notes
- id: pauser
  call: '0x3f3992435e429d81442115483d97c6474d315341'
  fn: 'isPauser(address)(bool)'
  args:
  - '0xa790ecce7988cf8e84eac0930805aee164394b66'
  is: true
  says: 'The sale''s owner is a pauser of the token'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x8b5cf5d51b118d2923ab21db2f9e26825d3123e8'
  fn: 'owner()(address)'
  is: '0xa790ecce7988cf8e84eac0930805aee164394b66'
  says: 'The bonus program''s owner is the same account'
  for:
  - what
  - evidence-2
  - notes
- id: sale-owner
  call: '0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e'
  fn: 'owner()(address)'
  is: '0xa790ecce7988cf8e84eac0930805aee164394b66'
  says: 'The sale''s owner is the same account'
  for:
  - what
  - evidence-2
  - notes
- id: owner-balance
  call: '0x3f3992435e429d81442115483d97c6474d315341'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xa790ecce7988cf8e84eac0930805aee164394b66'
  is: 19999998000000000000000000000
  says: 'That account holds nearly all the token supply'
  for:
  - what
  - notes
- id: owner-code
  code: '0xa790ecce7988cf8e84eac0930805aee164394b66'
  is: empty
  says: 'That account has no code'
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0xa790ecce7988cf8e84eac0930805aee164394b66'
  min: 1979
  says: 'That account has sent transactions'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buyTokens checks ecrecover against stored signer (lines 786, 793), no 1271 selector; owner-only setSignerAddress (739) with live EOA owner; signer 0x0b30\u20268650 has no code."
  claims: "de772fe67c8af6fbc65909c26b6f764fa863a3654d6ebd5908c685f03ee520de"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTokens reverts at the paused token's transfer (SignkeysToken.sol:575, paused true) and at sendBonus (crowdsale slot 2 zero); the owner EOA is a pauser and owns the bonus program, so it can reopen"
  claims: "745e919e8d44817ca208214b28189702ed4743827a1616821646ccee2bc5c4b5"
related: []
---

## What happens

SignkeysCrowdsale checks the signer's ECDSA signature for token purchases, but sales are off: the token is paused and the bonus program accepts no crowdsale. The owner can turn them on; then a signer with real code breaks purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [buyTokens](https://etherscan.io/address/0x92bc2694b188f38ffbe25cc3b5d2ec3291e74b7e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [unpause](https://etherscan.io/address/0x3f3992435e429d81442115483d97c6474d315341#code) and [setCrowdsaleContract](https://etherscan.io/address/0x8b5cf5d51b118d2923ab21db2f9e26825d3123e8#code) turn the signed sale on, which is off; the owner can call both, and setSignerAddress changes the signer.
- The signer at the block is [0x0b30…8650](https://etherscan.io/address/0x0b30df42e49d3906f0c50916d6e99727b58a8650), an account without code.

## Reviewer notes

### Mechanism

buyTokens (SignkeysCrowdsale.sol, line 767) recovers a signer on line 786 and tests it on line 793 against the signer it keeps in storage (signer() returns 0x0b30df42e49d3906f0c50916d6e99727b58a8650). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (SignkeysCrowdsale.sol, line 739) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the token (0x3f39…5341) is paused, so the transfer at line 799 of buyTokens reverts (SignkeysToken.sol, transfer is whenNotPaused, line 575); the bonus program (0x8b5c…23e8) stores no crowdsale (slot 2 is zero), so sendBonus, called at line 802, reverts at its line 960; and the sale holds no tokens. The owner, an account without code that has sent transactions, is a pauser who can unpause (SignkeysToken.sol, line 557), owns the bonus program and can set its crowdsale (setCrowdsaleContract, SignkeysBonusProgram.sol, line 922), and holds nearly all the supply; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
