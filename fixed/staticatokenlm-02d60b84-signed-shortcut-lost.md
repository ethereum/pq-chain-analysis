---
id: staticatokenlm-02d60b84-signed-shortcut-lost
format: 2
title: Wrapped aDAI permits and signed moves stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for a holder whose account takes real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02d60b84491589974263d922d9cc7a3152618ef6'
  name: StaticATokenLM
  code: verified
  code_url: https://etherscan.io/address/0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873#code
  proxy_of: '0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873'
  copies: 11
  family: 0e3b8bf7ddecf97cc1d8b966697097f6
  upgradeable: 'yes'
  admin: '0xee56e2b3d491590b5b31738cc34d5232f378a8d5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders that permit and signed deposits and withdrawals stop once their account has real code; approve,
  deposit and withdraw do not.
evidence_level: source
checks:
- id: name
  call: '0x02d60b84491589974263d922d9cc7a3152618ef6'
  fn: name()(string)
  is: Wrapped aDAI
  says: the proxy's token is named Wrapped aDAI
  for:
  - what
- id: atoken
  call: '0x02d60b84491589974263d922d9cc7a3152618ef6'
  fn: ATOKEN()(address)
  is: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  says: the wrapped token is Aave V2 aDAI
  for:
  - what
- id: adai-held
  call: '0x028171bca77440897b824ca71d1c56cac55b68a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x02d60b84491589974263d922d9cc7a3152618ef6'
  is: '9627117879455416376229'
  says: the wrapper holds about 9,627 aDAI
  for:
  - what
  - whose
- id: supply
  call: '0x02d60b84491589974263d922d9cc7a3152618ef6'
  fn: totalSupply()(uint256)
  is: '8074669604601918086642'
  says: about 8,075 wrapped tokens are held by users
  for:
  - what
  - whose
- id: mint
  source: '0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873'
  file: contracts/protocol/tokenization/StaticATokenLM.sol
  line: 319
  has: _mint(recipient, amountToMint);
  says: a deposit mints wrapped tokens to the depositor's recipient, so the aDAI held backs users' tokens
  for:
  - whose
- id: permit
  source: '0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873'
  file: contracts/protocol/tokenization/StaticATokenLM.sol
  line: 168
  has: require(owner == ecrecover(digest, v, r, s), StaticATokenErrors.INVALID_SIGNATURE);
  says: permit sets an allowance only if the owner is the ECDSA-recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: metadeposit
  source: '0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873'
  file: contracts/protocol/tokenization/StaticATokenLM.sol
  line: 207
  has: depositor == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s),
  says: metaDeposit deposits for a depositor only if the depositor is the ECDSA-recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: metawithdraw
  source: '0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873'
  file: contracts/protocol/tokenization/StaticATokenLM.sol
  line: 249
  has: owner == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s),
  says: metaWithdraw withdraws for an owner only if the owner is the ECDSA-recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873'
  file: contracts/dependencies/openzeppelin/contracts/ERC20.sol
  line: 143
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: deposit
  source: '0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873'
  file: contracts/protocol/tokenization/StaticATokenLM.sol
  line: 125
  has: return _deposit(msg.sender, recipient, amount, referralCode, fromUnderlying);
  says: deposit acts for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873'
  file: contracts/protocol/tokenization/StaticATokenLM.sol
  line: 134
  has: return _withdraw(msg.sender, recipient, amount, 0, toUnderlying);
  says: withdraw acts for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxy-only
  call: '0x02d60b84491589974263d922d9cc7a3152618ef6'
  fn: isImplementation()(bool)
  is: 'false'
  says: the onlyProxy guard on deposits passes at this address
  for:
  - notes
- id: pool-live
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: paused()(bool)
  is: 'false'
  says: the Aave V2 pool the wrapper uses is not paused
  for:
  - notes
- id: dai-frozen
  call: '0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'
  fn: getConfiguration(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '156797545910531047823516'
  says: the DAI reserve's configuration has the active bit (56) and the frozen bit (57) set
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02d60b84, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Wrapped aDAI (StaticATokenLM proxy) permit/metaDeposit/metaWithdraw lost
    to a migrated holder, direct approve/deposit/withdraw remain; whose users; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wrapped aDAI permits and signed moves stop for holders with real code: all 14 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers t"
  claims: "df8485c60a467e4a0f11bc86a24179cbd3ff1c7d3b8cbc726e0c0b978fb75df0"
related: []
---

## What happens

Wrapped aDAI holds aDAI for the holders of its token. Its permit, signed deposit and signed withdrawal accept an ECDSA signature of the named holder. A holder whose account takes real code loses these three; approve, deposit and withdraw by a direct call still work.

## Evidence

- [permit, metaDeposit and metaWithdraw](https://etherscan.io/address/0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873#code) require the named holder to equal the ECDSA-recovered address.
- [deposit and withdraw](https://etherscan.io/address/0x91a16914a7a3b5f0bfc66a12547d03dab9bbb873#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs StaticATokenLM. permit (lines 147-171) builds an EIP-712 digest with the owner's nonce and requires owner == ecrecover(digest, v, r, s), then sets the allowance. metaDeposit (174-212) and metaWithdraw (215-254) do the same for depositor and owner and then call _deposit or _withdraw for them. There is no ERC-1271 path. Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so these three revert for such a holder. The same acts stay open by direct calls: approve (ERC20, lines 142-143), deposit (119-126) and withdraw/withdrawDynamicAmount (129-144) act for msg.sender. Guards on the signed path: owner or depositor not zero, the caller-chosen deadline, the per-holder nonce; _deposit has onlyProxy, and isImplementation is false at this proxy. The Aave V2 pool is not paused. The DAI reserve is frozen in the pool, so a deposit from DAI (fromUnderlying true) reverts by either path, while a deposit of aDAI and every withdrawal still run; Aave's pool configurator can unfreeze it. The path is live: 7 transactions called the address in the last 90 days. The contract holds 9,627 aDAI against a supply of 8,075 wrapped tokens; the tool prices neither, so value.usd shows 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit, metaDeposit and metaWithdraw have none (lines 168, 207, 249).
- Ruled out: unused implementation: this address is a proxy initialized as Wrapped aDAI with a supply, and isImplementation is false here.
- Ruled out: path closed: the pool is not paused and no pause exists in the wrapper; only underlying deposits are blocked by the frozen DAI reserve, which affects the direct call the same way.
- Ruled out: a gas or replay issue: the dossier lists no replays and no fixed gas amount for this code.
- Ruled out: 10 other addresses run this code; each has its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
