---
id: fundrequestcontract-16db68d8-rotate-signer-before-migrating
format: 2
title: Dormant FundRequestContract stops paying claims if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the signer moves to real code; the owner can set a new signer first. No signer is
  set today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  name: FundRequestContract
  code: verified
  code_url: https://etherscan.io/address/0x16db68d8143baa1609393ef2934a5bdd7369eae0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0020d8f4052358ee01ef8d4164e5c97c95744235'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with setClaimSignerAddress before its account moves to real code, if claims are
  restarted.
evidence_level: source
checks:
- id: ecdsa
  source: '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  file: FundRequestContract.sol
  line: 1736
  has: address signerAddress = ecrecover(h, v, r, s);
  says: the claim signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  file: FundRequestContract.sol
  line: 1737
  has: return claimSignerAddress == signerAddress;
  says: the recovered address must equal the stored claim signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  file: FundRequestContract.sol
  lines:
  - 1725
  - 1728
  has: require(token.transfer(solverAddress, requestBalance));
  says: a valid claim transfers the request's token balance to the solver
  for:
  - what
- id: rotate
  source: '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  file: FundRequestContract.sol
  lines:
  - 1765
  - 1766
  has: claimSignerAddress = _claimSignerAddress;
  says: setClaimSignerAddress, onlyOwner, replaces the claim signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  fn: owner()(address)
  is: '0x0020d8f4052358ee01ef8d4164e5c97c95744235'
  says: the owner who can set the signer
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x0020d8f4052358ee01ef8d4164e5c97c95744235'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x0020d8f4052358ee01ef8d4164e5c97c95744235'
  is: 530
  says: the owner has sent 530 transactions
  for:
  - action
  - evidence-2
- id: signer
  call: '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  fn: claimSignerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no claim signer is set at the block
  for:
  - justification
  - what
- id: fnd
  call: '0x4df47b4969b2911c966506e3592c41389493953b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  is: '0'
  says: the contract holds no FND tokens
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: callers-fund
  call: '0xda3493c713c99737c684e4ee5a97654a1aa80922'
  fn: callers(address)(bool)
  args:
  - '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  is: false
  says: the fund repository does not list this contract as a caller
  for:
  - what
- id: callers-claim
  call: '0xe305312618fa07a8a95643f3d79e5950d0b865fd'
  fn: callers(address)(bool)
  args:
  - '0x16db68d8143baa1609393ef2934a5bdd7369eae0'
  is: false
  says: the claim repository does not list this contract as a caller
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-16db68d8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FundRequestContract pays claims in FND only when ecrecover over the claim returns the stored
    claim signer, with no ERC-1271 path; setClaimSignerAddress is onlyOwner. At block 26,438,999 the claim signer
    is unset, the contract holds no FND or ETH, and neither the fund nor the claim repository lists it as a caller,
    so the path is dormant; the owner (no code, 530 transactions), who also owns both repositories, can restart
    it. A restarted signer moving to real code would stop claims: a migration notice, INFORMATIONAL, PQ-17 (was
    LOW). whose stays empty. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validClaim (lines 1734-1738) checks only ecrecover against claimSignerAddress, settable by the owner EOA (lines 1765-1767); signer unset, balances 0, callers false as the card says"
  claims: "9d9447debd8432839030bdb7f51d506340bee0cfe71dad2c6d2ac1aaf3db42b0"
related: []
---

## What happens

FundRequestContract pays a funded request's tokens to a solver when one stored claim signer signs the claim with ECDSA. It is dormant: no signer is set, it holds no FND or ETH, and its repositories do not list it as a caller. A signer whose account later takes real code stops counting.

## Evidence

- [validClaim](https://etherscan.io/address/0x16db68d8143baa1609393ef2934a5bdd7369eae0#code) recovers the claim signature with ecrecover and compares it with the stored claimSignerAddress.
- [setClaimSignerAddress](https://etherscan.io/address/0x16db68d8143baa1609393ef2934a5bdd7369eae0#code) lets the owner, an account without real code that has sent 530 transactions, replace the signer.

## Reviewer notes

### Mechanism

claim (line 1725) requires validClaim, which hashes the claim message and recovers its signer with ecrecover (line 1736), then compares it with the stored claimSignerAddress (line 1737). On a match it asks fundRepository.resolveFund for the request's balance, transfers that many FND tokens to the solver and records the claim in claimRepository. setClaimSignerAddress (lines 1765-1767) is onlyOwner and refuses the zero address. At the block claimSignerAddress() is the zero address, owner() is an EOA without code (nonce 530), the contract holds 0 FND and 0 ETH, and both repositories answer callers(this) = false, while their updateFunders/resolveFund/addClaim are onlyCaller in the verified source. Both repositories are owned by the same account as this contract, so that owner could re-enable the path: set a signer and list the contract as a caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: the owner EOA (nonce 530, no code) can still call setClaimSignerAddress and, as the repositories' owner, updateCaller, so the path is dormant, not closed.
- Ruled out: an ERC-1271 path or a direct-call alternative for the signer: validClaim has only ecrecover and an equality test (lines 1734-1738).
- Ruled out: a fixed or tight gas amount: ecrecover is called as the Solidity builtin, which forwards all gas; nothing breaks with nobody migrating.
- Ruled out: proxies or copies: the dossier lists no copies or dependents, and the address is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
