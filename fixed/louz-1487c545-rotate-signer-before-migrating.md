---
id: louz-1487c545-rotate-signer-before-migrating
format: 2
title: 'Louz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Presale is dormant; renew its window and free supply before reopening, and rotate the signer before migration.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  name: Louz
  code: verified
  code_url: https://etherscan.io/address/0x1487c54567f466ece0d9bf9a766b2cad45371a25#code
  copies: 1
  upgradeable: 'no'
  admin: '0x298a2df0afd57df19beb38fd686bd13f4d0c1d19'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setPasswordSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  file: Louz.sol
  line: 138
  has: return recoverSigner(ethSignedMessageHash, signature) == passwordSigner;
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  file: Louz.sol
  line: 122
  has: function setPasswordSigner
  says: setPasswordSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  fn: passwordSigner()(address)
  is: '0x97239bdef65e556a272728a1df3e24f21e3ffe21'
  says: The signer it keeps in storage is 0x97239bdef65e556a272728a1df3e24f21e3ffe21 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x97239bdef65e556a272728a1df3e24f21e3ffe21'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-window
  source: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  file: Louz.sol
  lines: [46, 60]
  has: if(currentTime < preSaleStartTime || currentTime > saleStartTime) revert SaleNotStartedOrEnded();
  says: Presale requires its time window, wallet allowance and remaining supply.
  for: [what, evidence-1, justification, notes]
- id: ended-window
  call: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  fn: saleStartTime()(uint256)
  is: 1653854100
  says: The presale deadline precedes the snapshot timestamp 1794969479.
  for: [what, evidence-1, justification, notes]
- id: minted-supply
  call: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  fn: totalSupply()(uint256)
  is: 7777
  says: All 7777 places are currently filled.
  for: [what, evidence-1, justification, notes]
- id: supply-cap
  call: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  fn: maxSupply()(uint256)
  is: 7777
  says: The supply cap is 7777.
  for: [what, evidence-1, justification, notes]
- id: renew-window
  source: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  file: Louz.sol
  lines: [100, 104]
  has: function setTimeConfig(uint _preSaleStartTime, uint _saleStartTime, uint _revealStartTime) external onlyOwner
  says: The owner can renew the presale window.
  for: [what, evidence-2, justification, notes]
- id: free-place
  source: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  file: Louz.sol
  lines: [79, 82]
  has: _burn(tokenId);
  says: A token holder can burn its token to free supply.
  for: [what, evidence-2, justification, notes]
- id: live-owner
  call: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  fn: owner()(address)
  is: '0x298a2df0afd57df19beb38fd686bd13f4d0c1d19'
  says: The owner retains the configuration and signer setters.
  for: [action, evidence-2, justification, notes]
- id: owner-key
  code: '0x298a2df0afd57df19beb38fd686bd13f4d0c1d19'
  is: empty
  says: The owner is an account without code.
  for: [what, evidence-2, justification, notes]
- id: no-token-hook
  call: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  fn: louzToken()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: The optional external mint and burn hook is unset.
  for: [notes, justification]
- id: burn-supply-accounting
  source: '0x1487c54567f466ece0d9bf9a766b2cad45371a25'
  file: ERC721A.sol
  line: 497
  has: _burnCounter++;
  says: Burning increases the counter deducted from totalSupply.
  for: [what, evidence-2, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks and Louz.sol establish a dormant, reopenable presale using a replaceable ECDSA signer; ERC721A burn accounting frees supply, and no duplicate is listed."
  claims: "de6fd3084ac44b0a25b6ee2c539e21235da609225edff19a5c23db0662c618ec"
related: []
---

## What happens

Louz's signed presale is dormant: its window has ended and its supply is full. The owner can renew the window, and holders can burn tokens to free places. Before reopening, replace the signer if its account will take real code; delegation keeps working.

## Evidence

- [mintPreSale](https://etherscan.io/address/0x1487c54567f466ece0d9bf9a766b2cad45371a25#code) checks the window, remaining supply and stored signer; the window has ended and all 7777 places are filled.
- [setTimeConfig and burnLouz](https://etherscan.io/address/0x1487c54567f466ece0d9bf9a766b2cad45371a25#code) let the owner renew the window and holders free supply; the owner also changes the signer.
- The signer at the block is [0x9723…fe21](https://etherscan.io/address/0x97239bdef65e556a272728a1df3e24f21e3ffe21), an account without code.

## Reviewer notes

### Mechanism

isWhitelisted (Louz.sol, line 134) recovers a signer on line 138 and tests it on line 138 against the signer it keeps in storage (passwordSigner() returns 0x97239bdef65e556a272728a1df3e24f21e3ffe21). Neither isValidSignature selector is in the code, so that account is never asked. setPasswordSigner (Louz.sol, line 122) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- mintPreSale is the sole state-changing caller of isWhitelisted. Its end time is 1653854100, before block timestamp 1794969479; totalSupply and maxSupply are both 7777. setTimeConfig can renew the window; burnLouz reduces supply through ERC721A._burn. Reopening needs both actions. louzToken is zero, so the mint/burn hook has no external gate at this block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- The guard sweep missed the expired window and the exhausted supply. A holder's burn can free supply, so this is dormant rather than permanently closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading finds presale dormant behind its expired window and full supply.
