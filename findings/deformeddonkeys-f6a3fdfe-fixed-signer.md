---
id: deformeddonkeys-f6a3fdfe-fixed-signer
format: 2
title: DeformedDonkeys mint stops if its fixed eligibility signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb'
  name: DeformedDonkeys
  code: verified
  code_url: https://etherscan.io/address/0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x37cf613a0ffd8115b258bc370bb9e4af687ecf57'
value:
  usd: 144
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before 0x20ff…964c takes real code, have the owner 0x37cf…cf57 mint any donkeys still owed to holders with
  reserveDonkeys.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb'
  file: DeformedDonkeys.sol
  line: 2030
  has: return ecrecover(msgHash, v, r, s) == 0x20Ff11c0383C3E84D2D251Ab77eBBaD667c2964C;
  says: the eligibility signature must recover to a constant address
  for:
  - evidence-1
  - justification
  - what
- id: adopt
  source: '0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb'
  file: DeformedDonkeys.sol
  lines:
  - 2131
  - 2132
  has: require(isValidEligibilityKey, "Eligibility key is not valid");
  says: adoptDonkey reverts without a valid eligibility key
  for:
  - justification
  - what
- id: withdraw
  source: '0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb'
  file: DeformedDonkeys.sol
  lines:
  - 2037
  - 2040
  has: msg.sender.transfer(balance);
  says: the owner withdraws the whole ETH balance by direct call
  for:
  - evidence-2
  - justification
  - whose
- id: reserve
  source: '0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb'
  file: DeformedDonkeys.sol
  lines:
  - 2042
  - 2053
  has: function reserveDonkeys(address _to, uint256 _reserveAmount) public onlyOwner {
  says: the owner mints reserved tokens to any address without a signature
  for:
  - action
  - justification
- id: owner
  call: '0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb'
  fn: owner()(address)
  is: '0x37cf613a0ffd8115b258bc370bb9e4af687ecf57'
  says: the owner is set
  for:
  - action
  - justification
  - whose
- id: ownernonce
  nonce: '0x37cf613a0ffd8115b258bc370bb9e4af687ecf57'
  is: 50
  says: the owner is a live account that has sent transactions
  for:
  - justification
- id: reserveleft
  call: '0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb'
  fn: donkeyReserve()(uint256)
  is: '35'
  says: 35 reserved tokens are left to mint
  for:
  - action
- id: sale
  call: '0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb'
  fn: publicSaleIsActive()(bool)
  is: 'true'
  says: the sale is open
  for:
  - what
- id: price
  call: '0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb'
  fn: donkeyPrice()(uint256)
  is: '0'
  says: the mint price is zero
  for:
  - what
- id: signercode
  code: '0x20ff11c0383c3e84d2d251ab77ebbad667c2964c'
  is: empty
  says: the eligibility signer has no code at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb'
  is: '80000000000000000'
  says: the contract holds 0.08 ETH
  for:
  - evidence-2
  - whose
- id: "who-sends"
  source: "0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb"
  file: "DeformedDonkeys.sol"
  line: 2131
  has: "bool isValidEligibilityKey = validateEligibilityKey(msg.sender, adoptionKey);"
  says: "adoptDonkey acts for its sender: the user sends it with the signature"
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
  rating: MEDIUM
reviews:
- who: r-f6a3fdfe, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Deformed Donkeys: adoptDonkey needs an ECDSA match to a hard-coded signer (no setter); the owner''s
    reserveDonkeys and withdraw run directly: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "0441be0a15fe25c2fc5c3a682d18f1590091638876761cc5e821f84d9f5b15e9"
related: []
---

## What happens

DeformedDonkeys mints through adoptDonkey only on a signature from one key fixed in the code. The sale is open at a price of zero. If that key's account takes real code, the mint stops for good and minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [validateEligibilityKey](https://etherscan.io/address/0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb#code) compares the recovered address with the constant 0x20ff…964c.
- [withdraw](https://etherscan.io/address/0xf6a3fdfeaa09b17dddbcff5e9b5cbc99dc4e2bbb#code) lets the owner take the 0.08 ETH balance without any signature.

## Reviewer notes

### Mechanism

adoptDonkey (lines 2124-2147) requires publicSaleIsActive and payment, then validateEligibilityKey(msg.sender, key) (lines 2026-2031), which recovers an eth_sign hash of 'Donkey-'+caller and compares it with the constant 0x20Ff11c0383C3E84D2D251Ab77eBBaD667c2964C. No setter changes it and the contract is not upgradeable. The owner (an EOA with nonce 50) can still withdraw the ETH (lines 2037-2040) and mint up to the 35 reserved tokens (lines 2042-2053) by direct calls, so nothing is locked. Amended text: holders send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a CRITICAL or HIGH rating: no fixed gas reaches the recovery and the ETH leaves by the owner's withdraw, without any signature.
- Ruled out: a signer already with real code: 0x20ff…964c has no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
