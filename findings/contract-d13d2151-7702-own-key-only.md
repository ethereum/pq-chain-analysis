---
id: contract-d13d2151-7702-own-key-only
format: 2
title: BatchCallAndSponsor account loses its batches if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x276572aafdf484482758cdbb170eaea29e71fb35#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0'
  is: delegation
  target: '0x276572aafdf484482758cdbb170eaea29e71fb35'
  says: the account's code is an EIP-7702 delegation to BatchCallAndSponsor
  for:
  - evidence-3
  - justification
  - what
  - name
- id: nonce
  nonce: '0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0'
  is: '187098909626932'
  says: the account holds 0.00019 ETH
  for:
  - evidence-3
- id: name
  source: '0x276572aafdf484482758cdbb170eaea29e71fb35'
  file: src/BatchCallAndSponsor.sol
  line: 24
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: own
  source: '0x276572aafdf484482758cdbb170eaea29e71fb35'
  file: src/BatchCallAndSponsor.sol
  lines:
  - 72
  - 73
  has: require(recovered == address(this), "Invalid signature");
  says: a signed batch runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x276572aafdf484482758cdbb170eaea29e71fb35'
  file: src/BatchCallAndSponsor.sol
  line: 85
  has: require(msg.sender == address(this), "Invalid authority");
  says: an unsigned batch runs only when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == ADDRESS, or CALLER == an allowed relayer constant (ALLOWED_RELAYER_1/2, lines 38-39) together with a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "d24f623875f8a39625315129173c402baa67a9eae77a28ae26011495dab27f81"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x276572aafdf484482758cdbb170eaea29e71fb35#code) runs a signed batch only when the signature recovers the account itself.
- The [same code](https://etherscan.io/address/0x276572aafdf484482758cdbb170eaea29e71fb35#code) runs an unsigned batch only when the account calls itself.
- The [account](https://etherscan.io/address/0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0) delegates to this logic, has nonce 2 and holds 0.00019 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x276572aafdf484482758cdbb170eaea29e71fb35 (verified on Etherscan). execute(calls, signature) hashes the batch with the stored nonce, recovers the signer with ECDSA and requires it to equal address(this) (lines 72-73). execute(calls) runs a batch only when msg.sender is the account itself (line 85). The only state is the nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x276572aafdf484482758cdbb170eaea29e71fb35)
- the delegate 0x276572aafdf484482758cdbb170eaea29e71fb35 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0: not verified
- Sourcify/Blockscout/Routescan for 0x276572aafdf484482758cdbb170eaea29e71fb35: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: verified as BatchCallAndSponsor (solc 0.8.30), src/BatchCallAndSponsor.sol.
- Ruled out: another key, owner or module: the only state is the nonce, and the signed path compares the recovered address with address(this) (lines 72-73).
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == ADDRESS, or CALLER == an allowed relayer constant (ALLOWED_RELAYER_1/2, lines 38-39) together with a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
