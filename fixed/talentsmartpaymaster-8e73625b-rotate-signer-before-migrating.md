---
id: talentsmartpaymaster-8e73625b-rotate-signer-before-migrating
format: 2
title: 'TalentSmartPaymaster: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Sponsorship is off, with no deposit. Once anyone funds it, a signer with real code breaks sponsorship.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e73625b88c136376afd62a40c33987d648437c9'
  name: TalentSmartPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xa1e57dab6c025846e1a404bd6f96897248843902#code
  proxy_of: '0xa1e57dab6c025846e1a404bd6f96897248843902'
  copies: 1
  upgradeable: 'yes'
  admin: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setVerifyingSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa1e57dab6c025846e1a404bd6f96897248843902'
  file: contracts/paymaster/TalentSmartPaymaster.sol
  line: 312
  has: require(hash.recover(signature) == verifyingSigner, "Invalid signature");
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa1e57dab6c025846e1a404bd6f96897248843902'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa1e57dab6c025846e1a404bd6f96897248843902'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa1e57dab6c025846e1a404bd6f96897248843902'
  file: contracts/paymaster/TalentSmartPaymaster.sol
  line: 520
  has: function setVerifyingSigner
  says: setVerifyingSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8e73625b88c136376afd62a40c33987d648437c9'
  fn: verifyingSigner()(address)
  is: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
  says: The signer it keeps in storage is 0x95746bc44c544853547c5e4da6999bdd05ce4139 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xa1e57dab6c025846e1a404bd6f96897248843902'
  file: contracts/paymaster/TalentSmartPaymaster.sol
  line: 243
  has: entryPoint.balanceOf(address(this)) >= maxCost,
  says: validatePaymasterUserOp, the signed entry, reverts before the signature unless its EntryPoint deposit covers the operation's maximum cost
  for:
  - what
  - justification
  - notes
- id: guard-cost
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  line: 412
  has: requiredPrefund = requiredGas * mUserOp.maxFeePerGas;
  says: The maximum cost passed to the paymaster is the gas times the operation's maxFeePerGas, nonzero for any operation that offers a gas price
  for:
  - what
  - notes
- id: guard-entrypoint
  call: '0x8e73625b88c136376afd62a40c33987d648437c9'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: The paymaster's EntryPoint is the v0.7 EntryPoint
  for:
  - notes
- id: guard-state
  call: '0x8e73625b88c136376afd62a40c33987d648437c9'
  fn: getDeposit()(uint256)
  is: 0
  says: At the block the paymaster's EntryPoint deposit is 0, so the guard refuses every operation with a nonzero gas price
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0xa1e57dab6c025846e1a404bd6f96897248843902'
  file: contracts/paymaster/TalentSmartPaymaster.sol
  line: 450
  has: function deposit() external payable onlyOwner {
  says: The owner can fund the deposit with deposit
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter-anyone
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/StakeManager.sol
  line: 63
  has: function depositTo(address account) public virtual payable {
  says: Anyone can fund the paymaster's deposit through the EntryPoint's depositTo
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x8e73625b88c136376afd62a40c33987d648437c9'
  fn: owner()(address)
  is: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
  says: The owner, who is also the signer, can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: The owner's account holds an EIP-7702 delegation, so an ECDSA key controls it
  for:
  - notes
- id: owner-nonce
  nonce: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
  min: 1632
  says: The owner has sent transactions
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x8e73625b88c136376afd62a40c33987d648437c9'
  fn: setVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
  is: []
  says: the owner can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x8e73625b88c136376afd62a40c33987d648437c9'
  fn: setVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp (TalentSmartPaymaster.sol:242-245) requires EntryPoint deposit >= maxCost before _verifySignature; getDeposit is 0; deposit/depositTo refund it; signer is a 7702 EOA"
  claims: "9bdb05b77d224906329535c4afa7373fc2bba032f1d730e7a1c014c53ae5c6a8"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "434e0bcae683f08663eae97e4b2d980f899916db21098e30fb6fda78635134e8"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: setVerifyingSigner is onlyOwner, owner 0x95746bc4 succeeds by direct call through the proxy, stranger refused (new checks ok); unfixed removed correctly"
  claims: "1dc86dd2832a1c10c471bdfea6eaddef755bd5c53a4b6adfd92f7a5eb84955c1"
related: []
---

## What happens

TalentSmartPaymaster checks the signer's ECDSA signature to sponsor operations, but its deposit is zero, so it refuses any operation with a nonzero gas price until funded. Then a signer with real code breaks sponsorship: the recovery runs before any code of the signer.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xa1e57dab6c025846e1a404bd6f96897248843902#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifyingSigner and deposit](https://etherscan.io/address/0xa1e57dab6c025846e1a404bd6f96897248843902#code) change the signer and fund the empty deposit that keeps sponsorship off; only the owner can call them.
- The signer at the block is [0x9574…4139](https://etherscan.io/address/0x95746bc44c544853547c5e4da6999bdd05ce4139), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

_verifySignature (contracts/paymaster/TalentSmartPaymaster.sol, line 297) recovers a signer on line 312 and tests it on line 312 against the signer it keeps in storage (verifyingSigner() returns 0x95746bc44c544853547c5e4da6999bdd05ce4139). Neither isValidSignature selector is in the code, so that account is never asked. setVerifyingSigner (contracts/paymaster/TalentSmartPaymaster.sol, line 520) writes it. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getDeposit() is 0, so validatePaymasterUserOp, the signed entry, reverts at line 243 before the signature for any operation whose maximum cost, gas times maxFeePerGas (EntryPoint line 412), is nonzero. The owner, who is also the signer and holds an EIP-7702 delegation, can fund it with deposit (line 450), and anyone can through the EntryPoint's depositTo (StakeManager line 63); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered under the census session's ruling on #5704 (AGENTS.md ruling 1 of 2026-12-23): a live owner replaces the signer by a direct call behind onlyOwner; unfixed no-vouch removed.
