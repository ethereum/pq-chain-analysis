---
id: battleroyaledao-35a779cc-signed-shortcut-lost
format: 2
title: Battle Royale DAO token holders with real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses the signed approval; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35a779cccf47ea0a6c3970fd572394dd18119fbc'
  name: BattleRoyaleDao
  code: verified
  code_url: https://etherscan.io/address/0x35a779cccf47ea0a6c3970fd572394dd18119fbc#code
  copies: 2
  family: 053d736fa2c5d34ff748c7fbc7daa297
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: approve spenders with a direct approve call once your account takes real code; permit stops working.'
evidence_level: source
checks:
- id: recover
  source: '0x35a779cccf47ea0a6c3970fd572394dd18119fbc'
  file: src/BattleRoyaleDao.flattened.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the permit digest with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x35a779cccf47ea0a6c3970fd572394dd18119fbc'
  file: src/BattleRoyaleDao.flattened.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x35a779cccf47ea0a6c3970fd572394dd18119fbc'
  file: src/BattleRoyaleDao.flattened.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x35a779cccf47ea0a6c3970fd572394dd18119fbc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: symbol
  call: '0x35a779cccf47ea0a6c3970fd572394dd18119fbc'
  fn: symbol()(string)
  is: BRDT
  says: the token's symbol is BRDT
  for:
  - what
- id: supply
  call: '0x35a779cccf47ea0a6c3970fd572394dd18119fbc'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x35a779cccf47ea0a6c3970fd572394dd18119fbc'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: no-proxy
  storage: '0x35a779cccf47ea0a6c3970fd572394dd18119fbc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-35a779cc1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BattleRoyaleDao token BRDT: permit accepts only an ecrecover match, approve stays open: PQ-19 INFORMATIONAL
    notice. Supply 0 at the block. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (BattleRoyaleDao.flattened.sol:130,154), approve sets allowance directly (68-69); permit has only a deadline guard, and the card states supply 0"
  claims: "cb6fdacca674679fe9b1024a573d8bbcb6775995f027cb0ea409e0cce9e97885"
related: []
---

## What happens

The Battle Royale DAO token (BRDT) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x35a779cccf47ea0a6c3970fd572394dd18119fbc#code) recovers the signer with ECDSA and reverts unless it is the holder; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

BattleRoyaleDao inherits Solmate's ERC20. permit (lines 116-160) builds the EIP-712 digest, recovers the signer with ecrecover (line 130) and requires it to be non-zero and equal to owner (line 154) before setting the allowance. approve (lines 68-74) sets allowance[msg.sender][spender] with no signature. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so permit reverts INVALID_SIGNER for that holder; the direct approve stays open. The DAO functions (enter, flee, heal, killShot, claim, withdraw) act on msg.sender and recover no signature. totalSupply is 0 at the block and the address holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 116-160) and the code has no isValidSignature selector.
- Ruled out: a second recovery: ecrecover appears once in the source (line 130), in permit.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code is not delegated.
- Ruled out: copies: the study's run table lists no proxy, delegate or EIP-7702 account running this code; no other address of its family was found in the review data.
- Ruled out: a rated effect: no gas amount is fixed for the recovery (Solidity ecrecover forwards all gas), and nothing is locked by a holder migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
