---
id: centest-c34418fc-signed-shortcut-lost
format: 2
title: CNTT holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  name: CenTest
  code: verified
  code_url: https://etherscan.io/address/0xc34418fc23d8aaf2f9f2916cda275d6d243672b5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Tell holders that permit and transferWithAuthorization stop once their account takes real code; approve
  and transfer keep working.
evidence_level: source
checks:
- id: symbol
  call: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  fn: symbol()(string)
  is: CNTT
  says: the token's symbol is CNTT
  for:
  - what
- id: supply
  call: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  fn: totalSupply()(uint256)
  is: '10000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: twa-fn
  selector: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the code has transferWithAuthorization
  for:
  - what
- id: approve-fn
  selector: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: transfer-fn
  selector: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  fn: transfer(address,uint256)
  says: the code has a direct transfer
  for:
  - evidence-2
- id: recover-permit
  source: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-permit
  source: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: recover-twa
  source: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  file: contracts/CenTest.sol
  line: 81
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), v, r, s);
  says: transferWithAuthorization recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-twa
  source: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  file: contracts/CenTest.sol
  line: 82
  has: 'require(signer == from, "CNTT: invalid signature");'
  says: the recovered address must be the holder whose tokens move
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-body
  source: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/ERC20.sol'
  lines:
  - 109
  - 111
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - whose
- id: no-pause
  selector: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  fn: paused()
  absent: true
  says: the code has no pause
  for:
  - justification
- id: mint
  source: '0xc34418fc23d8aaf2f9f2916cda275d6d243672b5'
  file: contracts/CenTest.sol
  line: 32
  has: _mint(msg.sender, INITIAL_SUPPLY * 10 ** decimals());
  says: the whole supply is minted once to the deployer and then belongs to its holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-c34418fc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: ECDSA-only signed path, direct call stays open; a migration notice. Refuter
    agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithAuthorization recover and match holder, no 1271 selectors; approve and transfer direct; no pause, live"
  claims: "72bafd6f89e679fbd2b43e98f6c42455183d35c6829af862a4bd8a6562776a3b"
related: []
---

## What happens

The CNTT token lets a holder approve with an ECDSA-signed permit and move tokens with a signed transferWithAuthorization, beside direct approve and transfer calls. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc34418fc23d8aaf2f9f2916cda275d6d243672b5#code) and transferWithAuthorization recover the signer with ECDSA and require it to equal the holder; neither asks the holder's account.
- [approve and transfer](https://etherscan.io/address/0xc34418fc23d8aaf2f9f2916cda275d6d243672b5#code) act for the caller itself, without a signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit.sol, lines 44-67) recovers the signer with ECDSA on line 61 and requires it to equal the owner (line 62) before setting the allowance. transferWithAuthorization (contracts/CenTest.sol, lines 54-88) checks the signer-chosen validAfter and validBefore window and an unused nonce, recovers the signer on line 81 and requires it to equal from (line 82) before moving the tokens. Neither path calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. approve and transfer (ERC20.sol, lines 132 and 109) act for msg.sender with no signature. State at the block: the code has no owner and no pause (neither owner() nor paused() selector is present), and the only guards on the signed paths are the signer's own deadline, window and nonce, so both paths are live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector is in the runtime code, and neither signed function has such a branch.
- Ruled out: a closed or paused signed path: the code has no owner() or paused() selector; the guards are the signer's own deadline, time window and nonce.
- Ruled out: an unused address: totalSupply() is 10,000,000,000,000 base units (10,000,000 CNTT at 6 decimals) at the block, and the dossier records 23 transactions calling it in the 90 days to the block.
- Ruled out: an effect with nobody migrating: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas, and the dossier lists no replay that fails.
- Ruled out: copies or proxies: the dossier lists no copies, proxies or dependents for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
