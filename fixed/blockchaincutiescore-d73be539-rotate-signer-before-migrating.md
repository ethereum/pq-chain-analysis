---
id: blockchaincutiescore-d73be539-rotate-signer-before-migrating
format: 2
title: Blockchain Cuties' signed plugin actions need an operator key off real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the operator signs from an account with real code; the owner can replace the
  operator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  name: BlockchainCutiesCore
  label: 'Blockchain Cuties: Old BC Token'
  code: verified
  code_url: https://etherscan.io/address/0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1620
  whose: operator
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Before naming an operator that signs plugin actions, pick an account that will not take real code, or replace
  it with setOperator first.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  file: BlockchainCutiesCore.sol
  line: 959
  has: return ecrecover(msgHash, _v, _r, _s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  file: BlockchainCutiesCore.sol
  line: 977
  has: == operatorAddress;
  says: the recovered signer must be the stored operator
  for:
  - evidence-1
  - justification
  - what
- id: signed
  source: '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  file: BlockchainCutiesCore.sol
  line: 1009
  has: require (isValidSignature(
  says: runPluginSigned requires the operator's signature
  for:
  - what
- id: setop
  source: '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  file: BlockchainCutiesCore.sol
  lines:
  - 678
  - 682
  has: operatorAddress = _newOperator;
  says: the owner can replace the operator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  file: BlockchainCutiesCore.sol
  line: 662
  has: require(msg.sender == ownerAddress);
  says: onlyOwner admits the stored owner
  for:
  - action
  - justification
- id: owner
  storage: '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  slot: 9
  is: '0x00000000000000000000000045f254fd3fef54f3a5a8d601d291f2a5bf9d8d67'
  says: ownerAddress is 0x45f2...8d67
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: operator
  storage: '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  slot: 10
  is: '0x00000000000000000000000044f164f4930f06c5e16b7e54405f431fd53d8e72'
  says: operatorAddress is 0x44f1...8e72 and paused is false
  for:
  - what
- id: operator-code
  code: '0x44f164f4930f06c5e16b7e54405f431fd53d8e72'
  is: contract
  says: the operator is a contract, so no ECDSA signature recovers to it
  for:
  - what
- id: split
  source: '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  file: BlockchainCutiesCore.sol
  lines:
  - 1655
  - 1659
  has: party5address.transfer(total*510/1000);
  says: the contract's ETH is split among the five project parties
  for:
  - whose
- id: parties
  storage: '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  slot: 20
  is: '0x00000000000000000000000095d091a7fffecc1e8b38a5917cbbeba2e65edc88'
  says: party1address is set (slots 21-24 hold the same address)
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe'
  is: '897661928589675801'
  says: the contract holds about 0.90 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d73be539, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Blockchain Cuties core (verified): runPluginSigned recovers an ECDSA signature and requires operatorAddress;
    no ERC-1271 path, and the unsigned runPlugin calls the plugin''s run, not runSigned. The operator 0x44f1…8e72
    has real code (3,316 bytes) at the block, so the signed path is dormant today. The owner, an EOA (nonce 616),
    can name a new operator with setOperator, so the path is not closed for good. Re-rated LOW -> INFORMATIONAL
    PQ-17. The 0.90 ETH held is team proceeds split to five fixed parties (whose operator). The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runPluginSigned needs ecrecover == operatorAddress (BlockchainCutiesCore.sol:977,1009); setOperator onlyOwner (678); owner keyless, operator a contract at the block"
  claims: "a8d9d1c46abdfe3f9684cdbe00a8dfefaa8915c1c40d8766a2ae68c8091dec57"
related: []
---

## What happens

Blockchain Cuties runs signed plugin actions only when the stored operator signs them with ECDSA. At the block the operator is a contract, so no signature passes today; the owner can name a new operator.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xd73be539d6b2076bab83ca6ba62dfe189abc6bbe#code) compares the ECDSA signer with the stored operator; setOperator replaces it.

## Reviewer notes

### Mechanism

runPluginSigned (lines 983-1023) requires a registered plugin, an unused signId at or above minSignId, and isValidSignature (line 1009). isValidSignature (963-978) recovers the signer of keccak(plugin, signId, cutieId, value, parameter) with ecrecover (line 959) and compares it with operatorAddress (line 977). setOperator (678-682) is onlyOwner. At block 26,438,999: ownerAddress (slot 9) is 0x45f2...8d67, an account with no code and nonce 616; operatorAddress (slot 10) is 0x44f1...8e72, a contract of 3,316 bytes, so no ECDSA signature recovers to it and the signed path is dormant; paused() is false; minSignId is 9,000,000,000. The 0.90 ETH held is split by withdrawEthFromBalance to the five parties (slots 20-24, all 0x95d0...dc88), team proceeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: isValidSignature has none (lines 963-978), and the current operator is a contract, so the path is dormant, not broken by the change.
- Ruled out: a closed path: the owner is an account without code that can call setOperator, so a key can be named again.
- Ruled out: a direct path for the same act: runPlugin (lines 771-797) calls the plugin's run, not runSigned, so it is not the same act.
- Ruled out: recent use: the dossier's recoveries end at block 8,135,880 (2019); the latest traced calls recover nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
