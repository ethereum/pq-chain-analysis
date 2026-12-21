---
id: jokintheboxstaking-65a003a3-rotate-signer-before-migrating
format: 2
title: Staking reward signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Reward withdrawals stop only if the signer moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  name: JokInTheBoxStaking
  code: verified
  code_url: https://etherscan.io/address/0x65a003a37fb538a0a924a602a339c141f143caf3#code
  copies: 2
  family: 049fd437c078c37ccb1e6cafdc8acd01
  upgradeable: 'no'
  admin: '0x9d438a53b2e4e9d453331da806ec4ae31eba1a0a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setStakingSigner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: gate
  source: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  file: JokInTheBoxStaking (1).sol
  line: 375
  has: require(isValidSignature(msg.sender, totalEarnings, inETH, message, _v, _r, _s), "Invalid signature!");
  says: withdraw pays earnings only after the signature check passes
  for:
  - what
- id: ecdsa
  source: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  file: JokInTheBoxStaking (1).sol
  line: 473
  has: address recoveredSigner = ecrecover(prefixedHash, _v, _r, _s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  file: JokInTheBoxStaking (1).sol
  line: 475
  has: return recoveredSigner == stakingSigner;
  says: the recovered address must equal the stored stakingSigner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  file: JokInTheBoxStaking (1).sol
  lines:
  - 505
  - 506
  has: stakingSigner = _stakingSigner;
  says: setStakingSigner, owner-only, replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  file: JokInTheBoxStaking (1).sol
  line: 92
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner functions can be called by the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unstake
  source: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  file: JokInTheBoxStaking (1).sol
  line: 429
  has: require(jokToken.transfer(msg.sender, currentStake.amountStaked), "Token transfer failed!");
  says: unstake returns the staked JOK without a signature
  for:
  - what
- id: owner
  call: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  fn: owner()(address)
  is: '0x9d438a53b2e4e9d453331da806ec4ae31eba1a0a'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x9d438a53b2e4e9d453331da806ec4ae31eba1a0a'
  is: 285
  says: the owner is a live EOA that has sent transactions
  for:
  - justification
- id: signer
  call: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  fn: stakingSigner()(address)
  is: '0x8aabaf348b299e759d091f17100a95a0f9cad89c'
  says: the stored signer at the block
  for:
  - action
- id: signercode
  code: '0x8aabaf348b299e759d091f17100a95a0f9cad89c'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
- id: staked
  call: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  fn: totalStaked()(uint256)
  is: '0'
  says: nothing is staked at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65a003a37fb538a0a924a602a339c141f143caf3'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: jok
  call: '0x65a003a37fb538a0a924a602a339c141f143caf3'
  fn: jokToken()(address)
  is: '0xa728aa2de568766e2fa4544ec7a77f79c0bf9f97'
  says: the staking token at the block is JOK at 0xa728…9f97
  for:
  - what
- id: jokbal
  call: '0xa728aa2de568766e2fa4544ec7a77f79c0bf9f97'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65a003a37fb538a0a924a602a339c141f143caf3'
  is: '0'
  says: the contract holds no JOK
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
- who: r-65a003a3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: JokInTheBox staking (verified): reward withdrawals need ECDSA from stakingSigner; the live owner
    can replace it with setStakingSigner; unstake needs no signature. Dormant at the block (holds nothing). PQ-17,
    INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires ecrecover == stakingSigner (lines 375, 473-475); owner-only setStakingSigner (505-506) rotates it; owner is a live EOA (nonce 285) and the signer has no code"
  claims: "1805bde8d9954d0ab252dc3a818599f326398e810046efa350005ca98d6a852a"
related: []
---

## What happens

This staking contract pays rewards in ETH or JOK only when a stored key signs the withdrawal with ECDSA; staked JOK comes back without a signature. If that key's account moves to real code, reward withdrawals stop until the owner sets a new key. At the block it holds nothing and nothing is staked.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x65a003a37fb538a0a924a602a339c141f143caf3#code) recovers the signer with ecrecover and compares it with the stored key; the owner-only setStakingSigner replaces it.

## Reviewer notes

### Mechanism

withdraw (line 375) requires isValidSignature, which hashes this contract, the caller, the amount, the ETH flag, a message and the caller's nonce, adds the personal-sign prefix, recovers the address with ecrecover (line 473) and compares it with stakingSigner (line 475). On a match it pays the earnings in ETH or JOK, capped at maxPercentage of the balance. setStakingSigner (lines 505-506) is onlyOwner; the owner at the block is an EOA with nonce 285, and stakingSigner is an EOA with no code. unstake (lines 417-429) returns staked JOK after the lock period without any signature. At the block the contract holds 0 ETH and 0 JOK, totalStaked is 0 and totalDeposits is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature has none (lines 467-475).
- Ruled out: a second way to pay rewards: only withdraw sends earnings, and it always requires the signature (line 375); there is no owner withdrawal function.
- Ruled out: a fixed gas amount: the Solidity ecrecover call forwards all available gas.
- Ruled out: the key unset or already code: stakingSigner() is an EOA with empty code at the block.
- Ruled out: the owner unable to act: owner() is an EOA that has sent 285 transactions.
- Ruled out: copies: the row counts 2 addresses with this code, but the dossier names no other address; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
