---
id: aquasis-51bde723-signed-shortcut-lost
format: 2
title: Aquasis holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51bde723d5cf0ce453870ab8e0faa17e228adf1b'
  name: Aquasis
  code: verified
  code_url: https://etherscan.io/address/0x084fa49e72e024b758a5c2e2b1878c5ad7609758#code
  proxy_of: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7ad76023b5169c5b4f3d9b63a23d5e3e78a838e3'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: symbol
  call: '0x51bde723d5cf0ce453870ab8e0faa17e228adf1b'
  fn: symbol()(string)
  is: $AQS
  says: the token's symbol is $AQS
  for:
  - what
- id: supply
  call: '0x51bde723d5cf0ce453870ab8e0faa17e228adf1b'
  fn: totalSupply()(uint256)
  is: '100000000000000000'
  says: the proxy is initialized and has a supply
  for:
  - what
- id: trading
  call: '0x51bde723d5cf0ce453870ab8e0faa17e228adf1b'
  fn: tradingActive()(bool)
  is: 'true'
  says: trading is on at the block
  for:
  - what
- id: permit-body
  source: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 56
  - 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit is guarded only by its deadline
  for:
  - what
- id: recover
  source: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-own
  source: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: permit approves the holder's own tokens, so the money at stake is the holders'
  for:
  - whose
- id: deleg-body
  source: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 139
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - what
- id: deleg-recover
  source: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 155
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - action
  - what
- id: approve-body
  source: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 133
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x084fa49e72e024b758a5c2e2b1878c5ad7609758'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: init
  storage: '0x51bde723d5cf0ce453870ab8e0faa17e228adf1b'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's own storage is initialized
  for:
  - notes
- id: quiet
  logs: '0x51bde723d5cf0ce453870ab8e0faa17e228adf1b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  count: 0
  says: no Transfer event in the last 2,000 blocks before the block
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
- who: r-51bde723, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: the proxy in use runs an ECDSA-only permit or delegateBySig with
    no ERC-1271 path; direct approve or delegate open. The refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "dc125e86c68a53012ddf3c9fa7787b8ca9affde19b4952edec6627a14022c7c3"
related: []
---

## What happens

The Aquasis token, trading at the block, lets a holder approve a spender by ECDSA permit or by approve, and delegate votes by signature or directly. Permit has no pause, so the signed path is open. A holder whose account takes real code loses both signed ways; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x084fa49e72e024b758a5c2e2b1878c5ad7609758#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve and delegate](https://etherscan.io/address/0x084fa49e72e024b758a5c2e2b1878c5ad7609758#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy that runs Aquasis at 0x084fa49e. permit (draft-ERC20PermitUpgradeable.sol, line 56) has only a deadline check, recovers the signer with ECDSA on line 71, requires it to equal the holder on line 72 and approves the holder's own tokens on line 74. delegateBySig (ERC20VotesUpgradeable.sol, line 139) recovers the signer on line 148 and delegates its votes. approve (ERC20Upgradeable.sol, line 141) and delegate (ERC20VotesUpgradeable.sol, lines 132-133) do the same for the caller with no signature. Neither isValidSignature selector is in the implementation's code, so a holder with real code is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused proxy: storage slot 0 (initialized) is 1, totalSupply is 1e17 base units, owner() is an EOA and tradingActive is true at the block.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither selector is in the implementation's code, whose hash matches the dossier's.
- Ruled out: other signed functions: Aquasis.sol itself recovers nothing; only permit and delegateBySig from the OpenZeppelin bases recover.
- Ruled out: a gas fault: the recovery goes through the OpenZeppelin ECDSA library with all gas forwarded, so nothing breaks with nobody migrating.
- Ruled out: recent use: no Transfer event from this address in blocks 26,437,000 to 26,438,999; the last use of permit was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
