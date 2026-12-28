---
id: gasdao-b7621435-fixed-signer
format: 2
title: GasDAO airdrop claims stop if the claim signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose their airdrop share and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7621435c7dce99a529132fd59f61ab9981a899c'
  name: GasDAO
  code: verified
  code_url: https://etherscan.io/address/0xb7621435c7dce99a529132fd59f61ab9981a899c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep cSigner 0x9a5d…de9a as a plain account or an EIP-7702 delegation while airdrop claims remain, since
  no function can replace it.
evidence_level: source
checks:
- id: rec
  source: '0xb7621435c7dce99a529132fd59f61ab9981a899c'
  file: contracts/GasDAO.sol
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "GasDAO: Invalid signer");'
  says: claim requires cSigner's signature
  line: 49
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0xb7621435c7dce99a529132fd59f61ab9981a899c'
  file: contracts/GasDAO.sol
  has: cSigner = 0x9a5da01DcF5Ae9fd5B1CB39e8dAf6512e13EdE9a;
  says: cSigner is set in the constructor
  line: 32
  for:
  - action
  - justification
  - what
- id: sig
  call: '0xb7621435c7dce99a529132fd59f61ab9981a899c'
  fn: cSigner()(address)
  is: '0x9a5da01dcf5ae9fd5b1cb39e8daf6512e13ede9a'
  says: cSigner
  for:
  - action
- id: sigcode
  code: '0x9a5da01dcf5ae9fd5b1cb39e8daf6512e13ede9a'
  is: empty
  says: cSigner has no code today
  for:
  - action
- id: supply
  call: '0xb7621435c7dce99a529132fd59f61ab9981a899c'
  fn: totalSupply()(uint256)
  is: '40100019527237000000000271609415'
  says: supply minted
  for:
  - what
- id: max
  call: '0xb7621435c7dce99a529132fd59f61ab9981a899c'
  fn: MAX_SUPPLY()(uint256)
  is: '100000000000000000000000000000000'
  says: MAX_SUPPLY is 1e32 units
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  is: '0'
  says: the contract holds no ETH
  args:
  - '0xb7621435c7dce99a529132fd59f61ab9981a899c'
  for:
  - justification
- id: "who-sends"
  source: "0xb7621435c7dce99a529132fd59f61ab9981a899c"
  file: "contracts/GasDAO.sol"
  line: 51
  has: "_mint(msg.sender, amount);"
  says: "claim acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b7621435, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GasDAO: airdrop claims need cSigner, set only in the constructor with no setter; no deadline,
    about 60% of the cap unminted, so claims stop if the signer takes code: a migration notice. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; claim mints an airdrop share, the contract holds no ETH and has no owner, so no funds sit behind the signature; claimants cannot make cSigner vouch."
  claims: "654ab9e145fed234c9003387afacf48a1a875c452079857a0a9b1721dd3d1e93"
related: []
---

## What happens

claim mints a caller's airdrop share only with a signature of cSigner, set in the constructor with no setter. About 60% of MAX_SUPPLY is not minted. If cSigner's account takes real code, it can never be claimed. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xb7621435c7dce99a529132fd59f61ab9981a899c#code) requires ecrecover to return cSigner.

## Reviewer notes

### Mechanism

claim (lines 39-52) takes v from the top byte of amountV, requires the new total to stay within MAX_SUPPLY and the caller not to have claimed, builds an EIP-712 digest of (caller, amount), requires ecrecover to equal cSigner, then mints. cSigner is written only in the constructor (line 32). The contract has no owner and no other mint. Amended text: claimants need the key's signature and lose their airdrop share when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: plain ecrecover only.
- Ruled out: a setter for cSigner: it is written only in the constructor.
- Ruled out: closed for good: totalSupply is below MAX_SUPPLY.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
