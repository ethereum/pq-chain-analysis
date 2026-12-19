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
- id: relayer
  source: '0x276572aafdf484482758cdbb170eaea29e71fb35'
  file: src/BatchCallAndSponsor.sol
  line: 60
  has: require(allowed, "Unauthorized relayer");
  says: a signed batch is restricted to the two allowed relayers
  for:
  - what
  - notes
- id: relayers
  source: '0x276572aafdf484482758cdbb170eaea29e71fb35'
  file: src/BatchCallAndSponsor.sol
  lines:
  - 38
  - 39
  has: ALLOWED_RELAYER_2 = 0x168B4042811f817C48285a3c6B184F3bF3988527;
  says: the allowed relayers are the constants 0x0 and 0x168B4042...
  for:
  - notes
- id: batch-nonce
  call: '0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0'
  fn: nonce()(uint256)
  is: '0'
  says: the account batch nonce is 0 at the block
  for:
  - notes
- id: relayer-gate
  call: '0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Unauthorized relayer
  says: a signed batch from an address other than the relayers reverts Unauthorized relayer
  for:
  - what
  - notes
- id: bad-sig
  call: '0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a3eb8a3051b84c92c81278bac5dc78fd5e2ac6a81052422e66857cce4f8db5ed1fb707adf6fffd4da49a83cd6b99708ef135fda19abb51a38afc6c8aa7d032161b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x168B4042811f817C48285a3c6B184F3bF3988527'
  reverts_with: Invalid signature
  says: a signed batch from an allowed relayer with another key's signature reverts Invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  call: '0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: Invalid authority
  says: the unsigned batch from an outside sender reverts Invalid authority
  for:
  - action
  - evidence-2
  - what
- id: self-run
  call: '0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0'
  is: '0x'
  says: the unsigned batch succeeds when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x276572aafdf484482758cdbb170eaea29e71fb35'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28d67-cb5d-747c-85ec-d07e05ec2967, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BatchCallAndSponsor restricts signed batches to its allowed relayers and requires a recovery equal to address(this); the unsigned batch requires msg.sender == address(this); calls confirm both; no stored key or ERC-1271 path exists."
  claims: "7650387be07af5d372326beb4a0065cf22f962832d91c97f0ca24910a9efd0ba"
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

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x276572aafdf484482758cdbb170eaea29e71fb35 (verified on Etherscan). execute(calls, signature) requires msg.sender to be ALLOWED_RELAYER_1 (address 0) or ALLOWED_RELAYER_2 (0x168B4042811f817C48285a3c6B184F3bF3988527) (lines 56-60), hashes the batch with the stored nonce (0 at the block), recovers the signer with ECDSA and requires it to equal address(this) (lines 72-73). execute(calls) runs a batch only when msg.sender is the account itself (line 85). The only state is the nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x276572aafdf484482758cdbb170eaea29e71fb35)
- the delegate 0x276572aafdf484482758cdbb170eaea29e71fb35 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xd13d2151422e041cc0a7aa316d87081cf5c8a0a0: not verified
- Sourcify/Blockscout/Routescan for 0x276572aafdf484482758cdbb170eaea29e71fb35: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: verified as BatchCallAndSponsor (solc 0.8.30), src/BatchCallAndSponsor.sol.
- Ruled out: another key, owner or module: the only state is the nonce, and the signed path compares the recovered address with address(this) (lines 72-73).
- At the block the batch nonce is 0; the signed entry refuses senders other than the two relayer constants and a wrong-key signature from an allowed relayer reverts Invalid signature; the unsigned batch reverts Invalid authority from an outside sender and succeeds from the account itself.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3625: second reading from the verified source and calls at the block: the signed entry also requires an allowed relayer, then a signature recovering the account; the unsigned entry requires the account's own call; no stored key or ERC-1271; as real code the account recovers nothing and cannot send, which settles the replay question.
