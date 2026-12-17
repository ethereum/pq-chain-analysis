---
id: kyccrowdsale-941b7f6d-rotate-signer-before-migrating
format: 2
title: Atonomi crowdsale stops KYC-signed buys if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The KYC signer key stops matching once its account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  name: KYCCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x941b7f6d2f77bf472f491d96d9fdd14c294b892a#code
  copies: 2
  family: 7619d55b1de3efca30f678085e09c698
  admin: '0x7bb187351421c3affda57c7a5132e304f73167c8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the KYC signer key with setSignerAddress before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  file: KYCCrowdsale.sol
  line: 967
  has: require(ecrecover(hash, v, r, s) == signerAddress);
  says: the KYC payload signature is recovered with ECDSA and must equal the stored signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: whitelist
  source: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  file: KYCCrowdsale.sol
  lines:
  - 953
  - 958
  has: if(earlyParticipantWhitelist[msg.sender]) {
  says: callers on the early whitelist take a branch that skips the signature check
  for:
  - evidence-1
  - what
- id: signer
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  fn: signerAddress()(address)
  is: '0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278'
  says: the signer key stored at the block is 0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278'
  is: empty
  says: the signer address holds no code at the block
  for:
  - justification
  - what
- id: setter
  source: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  file: KYCCrowdsale.sol
  lines:
  - 992
  - 995
  has: function setSignerAddress(address _signerAddress) onlyOwner
  says: setSignerAddress replaces the signer key and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  fn: owner()(address)
  is: '0x7bb187351421c3affda57c7a5132e304f73167c8'
  says: the owner that can call setSignerAddress and setEndsAt is 0x7bb187351421c3affda57c7a5132e304f73167c8
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x7bb187351421c3affda57c7a5132e304f73167c8'
  is: contract
  bytes: 5172
  says: the owner is a contract, not an externally owned account
  for:
  - evidence-2
- id: owner-owners
  call: '0x7bb187351421c3affda57c7a5132e304f73167c8'
  fn: getOwners()(address[])
  is:
  - '0x9cc9c3de8e710781983a65b90b7efeaad2d3d7d8'
  - '0x61c16e0ad46a7c961ee725ae976bbe04c69bec3f'
  - '0xb8bbfc31775c9e98b3df103cab33e380acf89625'
  - '0x975c2e096a4d6c88e29cc2822d0033c6d30d7b88'
  - '0x9ed612e11eff84370ff734f3042698c3e776a755'
  says: the owner multisig has five owners
  for:
  - evidence-2
  - what
- id: owner-required
  call: '0x7bb187351421c3affda57c7a5132e304f73167c8'
  fn: required()(uint256)
  is: 3
  says: the owner multisig needs three confirmations to execute a call
  for:
  - evidence-2
  - what
- id: owner-submit
  selector: '0x7bb187351421c3affda57c7a5132e304f73167c8'
  fn: submitTransaction(address,uint256,bytes)
  says: the owner contract has submitTransaction, so it can call other contracts
  for:
  - evidence-2
- id: rotate-call
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  data: '0x046dc1660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7bb187351421c3affda57c7a5132e304f73167c8'
  is: 0x
  says: a call from the owner to setSignerAddress succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ends-at
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  fn: endsAt()(uint256)
  is: 1530378000
  says: the sale's end time is 1530378000, 30 June 2018
  for:
  - evidence-3
  - what
- id: state
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  fn: getState()(uint8)
  is: 4
  says: getState() returns 4 (Success) at the block
  for:
  - evidence-3
  - what
- id: goal
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  fn: isMinimumGoalReached()(bool)
  is: true
  says: the funding goal is reached at the block
  for:
  - evidence-3
  - what
- id: buy-state
  source: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  file: KYCCrowdsale.sol
  lines:
  - 414
  - 425
  has: '} else { // Unwanted state throw; }'
  says: buyTokens throws unless the state is PreFunding or Funding
  for:
  - evidence-3
  - what
- id: reopen
  source: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  file: KYCCrowdsale.sol
  lines:
  - 541
  - 553
  has: function setEndsAt(uint time) onlyOwner
  says: setEndsAt lets the owner set a future end time
  for:
  - evidence-3
  - what
- id: reopen-call
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  data: '0x6e50eb3f0000000000000000000000000000000000000000000000000000000077359400'
  from: '0x7bb187351421c3affda57c7a5132e304f73167c8'
  is: 0x
  says: a call from the owner to setEndsAt(2000000000) succeeds at the block
  for:
  - evidence-3
  - what
- id: reopen-state
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  fn: getState()(uint8)
  is: 3
  override:
    '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000077359400'
  says: with endsAt overridden to a future time, getState() returns 3 (Funding)
  for:
  - evidence-3
  - what
- id: tokens-left
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  fn: getTokensLeft()(uint256)
  is: 57805376451019493009
  says: 'unsold tokens left: the owner''s allowance to the crowdsale is 57805376451019493009 base units'
  for:
  - notes
- id: full
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  fn: isCrowdsaleFull()(bool)
  is: false
  says: the sale is not full, so extending the end time makes the state Funding
  for:
  - notes
- id: finalized
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  fn: finalized()(bool)
  is: false
  says: the sale has not been finalized
  for:
  - notes
- id: token-addr
  call: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  fn: token()(address)
  is: '0x97aeb5066e1a590e868b511457beb6fe99d329f5'
  says: the token sold is 0x97aeb5066e1a590e868b511457beb6fe99d329f5
  for:
  - notes
- id: token-name
  call: '0x97aeb5066e1a590e868b511457beb6fe99d329f5'
  fn: name()(string)
  is: Atonomi
  says: the token's name is Atonomi
  for:
  - notes
- id: gas
  bytecode: '0x941b7f6d2f77bf472f491d96d9fdd14c294b892a'
  has: 61646e5a03f1
  says: the call forwards GAS minus 0x646e, not a fixed gas amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-941b7f6d-1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KYCCrowdsale (Atonomi) 0x941b7f6d: buyWithKYCData (KYCCrowdsale.sol 946-988) lets earlyParticipantWhitelist
    callers skip the signature (953-956), otherwise requires ecrecover(hash, v, r, s) == signerAddress (967); signerAddress
    (929) is written only by setSignerAddress (992-995), onlyOwner. owner() is 0x7bb187351421c3affda57c7a5132e304f73167c8,
    a 5,172-byte multisig with 5 owners and required() 3, and a call from it to setSignerAddress and setEndsAt succeeds
    at the block. At the block signerAddress is 0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278 (no code). getState()
    is 4 (Success): endsAt 1530378000 (2018), goal reached, so buys revert; setEndsAt (541-553) can set a future
    end time and with endsAt overridden to 2000000000 getState() returns 3 (Funding) (getTokensLeft 57805376451019493009).
    ecrecover forwards all gas (GAS - 0x646e). PQ-17 INFORMATIONAL migration notice: the KYC signer rotates via
    setSignerAddress before its account takes real code. Refuter agreed; card check accepted. No corrections.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: buyWithKYCData (KYCCrowdsale.sol 946-988) lets early whitelist callers skip the check (953-956), otherwise requires ecrecover(hash, v, r, s) == signerAddress (967); signerAddress (929) is written only by setSignerAddress (992-995), onlyOwner behind owner 0x7bb18735... (a 3-of-5 multisig whose call to setSignerAddress/setEndsAt succeeds); signerAddress 0x8f0b56f2... holds no code at the block. The sale is in Success (ended 30 June 2018, goal met) so buys revert, but setEndsAt (541-553) can set a future end time and reopen (state Funding with endsAt overridden). Pattern PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "0d18c0e5d150be77041fc1078e09740fbc538916386ae28879586f30ec9877a2"
related: []
---

## What happens

Non-whitelisted buyers need an ECDSA-signed KYC payload matching signerAddress. The sale ended in 2018 and met its goal, so purchases revert; the owner can extend the end time and reopen it. If the signer's account takes real code, EIP-8151 breaks its signatures until the owner replaces the key.

## Evidence

- The [verified source](https://etherscan.io/address/0x941b7f6d2f77bf472f491d96d9fdd14c294b892a#code) recovers the KYC payload signature with ECDSA and requires it to equal signerAddress; whitelisted callers skip this check.
- `setSignerAddress` replaces signerAddress and is owner-only; the [owner](https://etherscan.io/address/0x7bb187351421c3affda57c7a5132e304f73167c8) is a 3-of-5 multisig.
- [setEndsAt](https://etherscan.io/address/0x941b7f6d2f77bf472f491d96d9fdd14c294b892a#code) is owner-only; the sale ended in 2018 and met its goal, so purchases revert now, but the owner can set a future end time and the state becomes Funding.

## Reviewer notes

### Mechanism

buyWithKYCData (KYCCrowdsale.sol, lines 946-988): a caller in earlyParticipantWhitelist skips the signature (lines 953-956); otherwise the contract hashes dataframe with sha256 (962), decodes the payload, and requires ecrecover(hash, v, r, s) == signerAddress (967). signerAddress is storage (929; the comment at 928 says the server holds its private key), written only by setSignerAddress (992-995), which is onlyOwner; owner() is 0x7bb187351421c3affda57c7a5132e304f73167c8, a 5,172-byte multisig with five owners and required() 3, and a call from it to setSignerAddress or setEndsAt succeeds at the block. At block 26,438,999 signerAddress 0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278 holds no code; getState() is 4 (Success): endsAt 1530378000 (30 June 2018), isMinimumGoalReached true, so buyTokens throws (414-425) and purchases revert. setEndsAt (541-553, onlyOwner) can set a future end time; with endsAt overridden to 2000000000, getState() returns 3 (Funding), because isCrowdsaleFull() is false (getTokensLeft 57805376451019493009 base units). The ecrecover call forwards GAS - 0x646e (bytecode 61646e5a03f1), not a fixed amount. An EIP-7702 delegation at the signer still recovers; only real code stops it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas: the ecrecover call compiles to CALL with GAS - 0x646e (bytecode 61646e5a03f1), not a constant below 6,100, so the extra 3,100 gas is available.
- Ruled out: signature re-checked later: the KYC signature is checked and used in the same call (buyWithKYCData); no later step re-checks it.
- Ruled out: own-signature-only: the recovered address is compared with the stored signerAddress, not the caller or a named user.
- Ruled out: direct alternative: non-whitelisted buyers have no direct call path; the early-participant whitelist (line 953) is set by the owner, not a public alternative.
- Ruled out: path closed for good: no. The sale is dormant (getState() 4, Success) but the live 3-of-5 owner multisig can call setEndsAt to a future time, unsold tokens remain approved (getTokensLeft 57805376451019493009), and finalize() has not been called.
- Ruled out: replay: the dossier has no scan, signers, use or replay leads for this address; no transaction was replayed, so the card rests on verified source and block reads.
- Ruled out: copies: the row records 2 addresses running this code; the other copy's state was not read here; this card is about this address alone.
- Ruled out: upgradeable: left empty by the tool because a DELEGATECALL opcode is present; the DELEGATECALLs target two linked libraries (0x0c7117e2341d2e3704a5be19e1569a96f249d751 and 0x1a141dd6f804d121acca724bda518d646e5fa1aa) that hold code at the block, not a settable implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
