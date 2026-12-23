---
id: dmmtoken-5843c018-signed-shortcut-lost
format: 2
title: mDAI holders would lose signed requests once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct transfer and approve need no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5843c018260437068d2218477118e70d6489e589'
  name: DmmToken
  code: verified
  code_url: https://etherscan.io/address/0x5843c018260437068d2218477118e70d6489e589#code
  copies: 2
  family: 80bcb923647dd704608ac91fdd315dcf
  upgradeable: 'no'
  admin: '0xadcfec14edd9901ce328d1e3e9211ac64f774321'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before unpausing, tell holders whose accounts take real code to transfer, approve, mint and redeem by direct
  call.
evidence_level: source
checks:
- id: symbol
  call: '0x5843c018260437068d2218477118e70d6489e589'
  fn: symbol()(string)
  is: mDAI
  says: the token's symbol is mDAI
  for:
  - what
- id: ecdsa
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 1354
  has: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: every signed request is accepted only when ecrecover returns the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5843c018260437068d2218477118e70d6489e589'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5843c018260437068d2218477118e70d6489e589'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: gasless-transfer
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 2010
  has: _transfer(owner, recipient, amountLessFee);
  says: a signed transfer moves the signing holder's own tokens
  for:
  - what
- id: permit-approve
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 1985
  has: _approve(owner, spender, wad);
  says: a signed permit sets the signing holder's own allowance
  for:
  - what
- id: transfer
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  lines:
  - 1531
  - 1539
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  lines:
  - 1555
  - 1561
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  lines:
  - 1877
  - 1885
  has: return _mint(_msgSender(), _msgSender(), underlyingAmount);
  says: mint acts for the caller with no signature
  for:
  - action
  - evidence-2
  - what
- id: redeem
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  lines:
  - 1927
  - 1934
  has: return _redeem(_msgSender(), _msgSender(), amount, /* shouldUseAllowance */ false);
  says: redeem acts for the caller with no signature
  for:
  - action
  - evidence-2
  - what
- id: paused-guard
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 1487
  has: require(!IPausable(pausable()).paused(), "ECOSYSTEM_PAUSED");
  says: the signed functions stop when the controller is paused
  for:
  - what
- id: enabled-guard
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 1815
  has: require(controller.isMarketEnabledByDmmTokenAddress(address(this)), "MARKET_DISABLED");
  says: mint, signed or direct, needs the market enabled on the controller
  for:
  - notes
- id: controller
  call: '0x5843c018260437068d2218477118e70d6489e589'
  fn: controller()(address)
  is: '0xadcfec14edd9901ce328d1e3e9211ac64f774321'
  says: the controller whose pause flag the token reads
  for:
  - what
- id: paused
  call: '0xadcfec14edd9901ce328d1e3e9211ac64f774321'
  fn: paused()(bool)
  is: true
  says: the controller is paused at the block
  for:
  - action
  - what
- id: enabled
  call: '0xadcfec14edd9901ce328d1e3e9211ac64f774321'
  fn: isMarketEnabledByDmmTokenAddress(address)(bool)
  args:
  - '0x5843c018260437068d2218477118e70d6489e589'
  is: true
  says: the mDAI market is enabled at the block
  for:
  - notes
- id: active
  call: '0x5843c018260437068d2218477118e70d6489e589'
  fn: activeSupply()(uint256)
  is: '0'
  says: no mDAI is held outside the contract
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5843c018260437068d2218477118e70d6489e589'
  is: '3977581210748'
  says: the contract holds about 3.98e12 wei of DAI
  for:
  - notes
- id: liquidity-guard
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 2054
  has: INSUFFICIENT_UNDERLYING_LIQUIDITY
  says: redeem needs the contract's DAI to cover the payout
  for:
  - notes
- id: signed-paused
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 1977
  has: whenNotPaused
  says: permit stops while the controller is paused (the other signed functions carry the same guard, lines 1909,
    1948, 2002)
  for:
  - what
- id: signed-paused-2
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 2002
  has: whenNotPaused
  says: the signed transfer stops while the controller is paused
  for:
  - what
- id: direct-paused
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 1880
  has: whenNotPaused
  says: direct mint stops while the controller is paused
  for:
  - what
- id: direct-paused-2
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 1930
  has: whenNotPaused
  says: direct redeem stops while the controller is paused
  for:
  - what
- id: active-def
  source: '0x5843c018260437068d2218477118e70d6489e589'
  file: DmmToken.sol
  line: 1836
  has: return totalSupply().sub(balanceOf(address(this)));
  says: activeSupply is the supply held outside the contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: signed permit, transfer, mint and redeem check ECDSA
    only, while direct transfer and approve need no signature. mDAI (verified DmmToken); the controller is paused
    and no outside holder exists, so dormant, whose empty. Stays a candidate with its open question: who can unpause
    the controller. Refuter unsure on that question only; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only validateOffChainRequest (DmmToken.sol:1354, no 1271 selectors) beside direct transfer/approve/mint/redeem; dormant state read: controller paused, activeSupply 0"
  claims: "5a8b642f6f0942320c69417b7b1419ecd58e3b7700766abcd00b1e56cf104e1f"
related: []
---

## What happens

mDAI holders can transfer, approve, mint or redeem by ECDSA-signed request or direct call. Its controller is paused, stopping signed requests and direct mint and redeem; nobody else holds mDAI. Holders whose accounts take real code would lose signed requests; an EIP-7702 delegation still signs.

## Evidence

- [validateOffChainRequest](https://etherscan.io/address/0x5843c018260437068d2218477118e70d6489e589#code) requires the holder to equal ecrecover of the request; the holder's account is never asked.
- [transfer, approve, mint and redeem](https://etherscan.io/address/0x5843c018260437068d2218477118e70d6489e589#code) act for the caller directly, with no signature.

## Reviewer notes

### Mechanism

permit, transferFromGaslessRequest, mintFromGaslessRequest and redeemFromGaslessRequest (DmmToken.sol, lines 1897-2016) build an EIP-712 digest and call validateOffChainRequest, which requires owner == ecrecover(digest, v, r, s) (line 1354), then expiry and the owner's nonce. The zero address cannot pass as owner: _transfer and _approve reject it (lines 1655, 1681). All four signed functions, and direct mint and redeem, are whenNotPaused, which reads paused() on the controller 0xadcf...4321 (line 1487); the controller is set only in the constructor (line 1788) and has no setter. paused() is true at the block, so these paths are dormant. Direct transfer (line 1531) and approve (line 1555) carry no pause guard and act for msg.sender with no signature. activeSupply() is 0: the whole supply sits in the contract, so no outside holder exists at the block. The market is enabled. The contract holds about 3.98e12 wei of DAI; withdrawUnderlying is owner-only and also whenNotPaused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code; the check is ECDSA only.
- Ruled out: a fixed gas amount: ecrecover is called by Solidity with all remaining gas; the dossier lists no replays for this code family.
- Ruled out: a proxy or upgrade path: the scaffold reads upgradeable no; upgradeTo is not in the runtime code.
- Ruled out: the other address running this code is not covered by this card; its state was not read.
- Ruled out: the filed card for mDAI at 0x06301057d77d54b6e14c7faffb11ffc7cab4eaa7 is a different deployment with another controller; this address names controller 0xadcfec14edd9901ce328d1e3e9211ac64f774321 in its constructor arguments.
- Ruled out: a path closed for good: the pause sits on the controller, whose unpause rules are not in this dossier; see the question.

### Questions

- Who can unpause controller 0xadcfec14edd9901ce328d1e3e9211ac64f774321, and is that key live at the block? Its source is not in the dossier, so whether the paused signed paths can reopen is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
