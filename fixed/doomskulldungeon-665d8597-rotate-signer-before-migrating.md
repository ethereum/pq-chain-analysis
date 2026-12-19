---
id: doomskulldungeon-665d8597-rotate-signer-before-migrating
format: 2
title: 'DoomskullDungeon: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist sale is over at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  name: DoomskullDungeon
  code: verified
  code_url: https://etherscan.io/address/0x665d8597340f61816ed727ea3e0d7368468fe70b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x250d4ce99c684100d236b339e4e76877989060db'
value:
  usd: 3279
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  file: contracts/SkullDungeon.sol
  line: 172
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  file: contracts/SkullDungeon.sol
  line: 173
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  file: contracts/SkullDungeon.sol
  line: 205
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  fn: signerAddress()(address)
  is: '0x962357f63052a2b862ddc32ccbc8fb06f5689e16'
  says: The signer it keeps in storage is 0x962357f63052a2b862ddc32ccbc8fb06f5689e16 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x962357f63052a2b862ddc32ccbc8fb06f5689e16'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  file: 'SkullDungeon.sol'
  line: 132
  has: 'require(saleState == SaleState.WhitelistOnly, "Whitelist sale not active");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  fn: 'saleState()(uint8)'
  is: 2
  says: 'saleState at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  file: 'SkullDungeon.sol'
  lines: [215, 217]
  has: 'function startWhitelistSale() public onlyOwner { require(saleState != SaleState.WhitelistOnly, "Whitelist sale already active"); saleState = SaleState.WhitelistOnly;'
  says: 'the owner can start the whitelist sale again with startWhitelistSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x665d8597340f61816ed727ea3e0d7368468fe70b'
  fn: 'owner()(address)'
  is: '0x250d4ce99c684100d236b339e4e76877989060db'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (saleState() read; SkullDungeon.sol:132); the owner can reopen it with startWhitelistSale (line 215); recovery against the signer, no 1271 selector."
  claims: "922b7694b63211f843ea597c62c18c180fd54c7a2e1913395e35232c3359e382"
related: []
---

## What happens

DoomskullDungeon's whitelistMint checks the stored signer's ECDSA signature and is shut at the block: the sale state is the regular sale, not the whitelist sale. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x665d8597340f61816ed727ea3e0d7368468fe70b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and startWhitelistSale](https://etherscan.io/address/0x665d8597340f61816ed727ea3e0d7368468fe70b#code) change the signer and reopen whitelistMint, which is shut at the block.
- The signer at the block is [0x9623…9e16](https://etherscan.io/address/0x962357f63052a2b862ddc32ccbc8fb06f5689e16), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/SkullDungeon.sol, line 164) recovers a signer on line 172 and tests it on line 173 against the signer it keeps in storage (signerAddress() returns 0x962357f63052a2b862ddc32ccbc8fb06f5689e16). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/SkullDungeon.sol, line 205) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 2 at the block, so whitelistMint reverts (line 132). The owner, an account without code that has sent transactions, can start the whitelist sale again with startWhitelistSale (line 215); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
