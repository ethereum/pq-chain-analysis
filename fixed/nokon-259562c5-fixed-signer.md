---
id: nokon-259562c5-fixed-signer
format: 2
title: Nokon presale keys fixed at deployment must not both take real code
status: candidate
severity: INFORMATIONAL
justification: No setter exists; both authorised keys taking real code locks the presale ETH.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x259562c54c07aca61e12ee12c62016eaf3fd7852'
  name: Nokon
  code: verified
  code_url: https://etherscan.io/address/0x259562c54c07aca61e12ee12c62016eaf3fd7852#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 762
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Sweep the ETH with transferEth before an authorised key takes real code, while payee 0x44f6 still accepts
  2,300 gas.
evidence_level: source
checks:
- id: ctor
  source: '0x259562c54c07aca61e12ee12c62016eaf3fd7852'
  file: contracts/Nokon.sol
  lines:
  - 55
  - 56
  has: authorizedAddress[authAddress] = true;
  says: the constructor authorises the deployer and authAddress; nothing else writes the mapping
  for:
  - justification
  - what
- id: recover
  source: '0x259562c54c07aca61e12ee12c62016eaf3fd7852'
  file: contracts/Nokon.sol
  lines:
  - 232
  - 235
  has: require(authorizedAddress[senderAddress]
  says: transferEth requires a recovered authorised signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x259562c54c07aca61e12ee12c62016eaf3fd7852'
  file: contracts/Nokon.sol
  lines:
  - 239
  - 240
  has: wallet.transfer(_amount);
  says: the ETH goes only to authAddress with a 2,300-gas transfer
  for:
  - action
  - evidence-1
  - what
  - whose
- id: auth
  storage: '0x259562c54c07aca61e12ee12c62016eaf3fd7852'
  slot: '0x3'
  is: '0x00000000000000000000000044f6827aa307f4d7faeb64be47543647b3a871db'
  says: authAddress is 0x44f6...71db
  for:
  - notes
- id: a44
  call: '0x259562c54c07aca61e12ee12c62016eaf3fd7852'
  fn: authorizedAddress(address)(bool)
  args:
  - '0x44f6827aa307f4d7faeb64be47543647b3a871db'
  is: 'true'
  says: 0x44f6... is authorised
  for:
  - action
  - what
- id: a1e
  call: '0x259562c54c07aca61e12ee12c62016eaf3fd7852'
  fn: authorizedAddress(address)(bool)
  args:
  - '0x1e6afb68cdde59658b176f37523023b7c14c2853'
  is: 'true'
  says: 0x1e6a... is authorised
  for:
  - what
- id: c44
  code: '0x44f6827aa307f4d7faeb64be47543647b3a871db'
  is: empty
  says: 0x44f6... has no code
  for:
  - notes
- id: c1e
  code: '0x1e6afb68cdde59658b176f37523023b7c14c2853'
  is: empty
  says: 0x1e6a... has no code
  for:
  - notes
- id: open
  storage: '0x259562c54c07aca61e12ee12c62016eaf3fd7852'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the presale is open
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x259562c54c07aca61e12ee12c62016eaf3fd7852'
  is: '372294309617745090'
  says: the contract holds 0.372 ETH
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: RefuterB37b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: with both keys on real code the ETH is locked whatever the code accepts (no key recovers);
    the 2,300-gas condition belongs to the omitted case where authAddress 0x44f6 alone takes code (a delegation
    too) that cannot receive within 2,300 gas, which locks the ETH even though the deployer key still signs; action:
    sweep before authAddress takes any code that cannot receive within 2,300 gas, not only before both keys take
    real code; the open presale keeps taking ETH that needs the same (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nokon presale: transferEth, its only ETH exit, needs a signature from one of two keys the constructor
    set, and pays the payee 0x44f6 by a 2,300-gas transfer; the 0.372 ETH locks once both keys take real code, or
    if the payee takes code that refuses 2,300 gas. Re-rated MEDIUM to INFORMATIONAL, PQ-17, funds-locked. The refuter''s
    objections (the 2,300-gas clause, the action''s timing) were applied by the reader.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: transferEth (Nokon.sol 232-241) pays only the fixed payee authAddress 0x44f6, itself one of the two authorised signers, and the ETH is the operators'' presale proceeds: the signers send their own payout, so the signing wallet vouches and the payee is warmed or runs first (the owner''s rulings on #3455 and #3442); no buyer''s funds wait on the signature.'
related: []
---

## What happens

Nokon's presale pays out ETH only through transferEth, needing a signature of a key the constructor set. Once both authorised accounts take real code, its 0.372 ETH is locked; it also sticks if payee 0x44f6 takes code that refuses a 2,300-gas transfer.

## Evidence

- [transferEth](https://etherscan.io/address/0x259562c54c07aca61e12ee12c62016eaf3fd7852#code) recovers the signature, requires an authorised key and pays authAddress with transfer.

## Reviewer notes

### Mechanism

transferEth, openPresell, closePresell and getEthBalance (Nokon.sol lines 208-241) recover the signer with ecrecover (line 131) and require authorizedAddress[signer]. The mapping is written only in the constructor (lines 55-56): the deployer and authAddress 0x44f6827aa307f4d7faeb64be47543647b3a871db. transferEth pays authAddress with transfer (2,300 gas); no other function sends ETH. At the block 0x44f6... and 0x1e6afb68... are authorised and have no code; the presale is open (slot 5 = 1), the contract holds 0.372 ETH of buyers' payments.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: recover calls ecrecover only (lines 104-133).
- Ruled out: a second ETH exit: only transferEth sends ETH (line 240).
- Ruled out: a setter for authorizedAddress: written only at lines 55-56.

### Questions

- Is 0x1e6afb68cdde59658b176f37523023b7c14c2853 the deployer (the constructor's msg.sender)? It is authorised at the block; the creation transaction would show whether it is the second of exactly two authorised keys.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
